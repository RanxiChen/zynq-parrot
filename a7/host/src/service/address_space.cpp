#include "service/address_space.hpp"

#include "bytes.hpp"
#include "fase/controller.hpp"

#include <algorithm>
#include <cstring>
#include <elf.h>
#include <fstream>
#include <iostream>
#include <stdexcept>

namespace zfase {
namespace {
constexpr uint64_t ddr_base = 0x80000000;
constexpr uint64_t ddr_size = 16 * 1024 * 1024;
constexpr uint64_t user_limit = uint64_t{1} << 38;
constexpr uint64_t compact_stack_top = 0x80000000;
constexpr uint64_t superpage_size = 2 * 1024 * 1024;
constexpr uint64_t heap_size = 64 * 1024;

uint64_t page_floor(uint64_t address)
{
    return address & ~(uint64_t{page_size} - 1);
}

uint64_t page_ceil(uint64_t address)
{
    return page_floor(address + page_size - 1);
}

std::vector<uint8_t> file_data(const std::string &path)
{
    std::ifstream input(path, std::ios::binary | std::ios::ate);
    if (!input)
        throw std::runtime_error("cannot open ELF " + path);
    const auto size = input.tellg();
    if (size < 0 || size > 64 * 1024 * 1024)
        throw std::runtime_error("unsupported ELF file size");
    std::vector<uint8_t> data(static_cast<size_t>(size));
    if (!input.seekg(0).read(reinterpret_cast<char *>(data.data()), size))
        throw std::runtime_error("cannot read ELF " + path);
    return data;
}

template<typename T>
T header_at(const std::vector<uint8_t> &data, uint64_t offset)
{
    static_assert(__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__,
                  "ELF interface uses the Linux little-endian host structs");
    if (offset > data.size() || sizeof(T) > data.size() - offset)
        throw std::runtime_error("truncated ELF header");
    T result{};
    std::memcpy(&result, data.data() + offset, sizeof(result));
    return result;
}
}

AddressSpace::AddressSpace(const std::string &elf, const std::vector<std::string> &argv,
                           VmOptions options) : options_(options)
{
    stack_top_ = options_.sparse ? (uint64_t{3} << 30) + 4 * superpage_size : compact_stack_top;
    root_ = allocate();
    load(elf);
    map(heap_begin_, heap_end_, PF_R | PF_W, options_.heap_permissions);
    map(stack_top_ - options_.stack_bytes, stack_top_, PF_R | PF_W, options_.stack_permissions);
    build_stack(argv);
    build_tables();
}

uint64_t AddressSpace::allocate()
{
    const uint64_t next = ddr_base + pages_.size() * page_size;
    if (next >= ddr_base + ddr_size)
        throw std::runtime_error("ELF, heap and page tables exceed the reserved physical RAM");
    pages_.emplace_back();
    return next;
}

AddressSpace::Page &AddressSpace::page(uint64_t address)
{
    return pages_.at((address - ddr_base) / page_size);
}

void AddressSpace::map(uint64_t start, uint64_t end, unsigned flags, int permissions)
{
    for (uint64_t va = page_floor(start); va < end;) {
        if (options_.superpages && va >= start && va % superpage_size == 0 &&
            end - va >= superpage_size) {
            const auto next_mapping = mappings_.lower_bound(va);
            if (next_mapping == mappings_.end() || next_mapping->first >= va + superpage_size) {
                while ((ddr_base + pages_.size() * page_size) % superpage_size != 0)
                    allocate();
                for (const auto limit = va + superpage_size; va < limit; va += page_size)
                    mappings_.emplace(va, Mapping{allocate(), flags, 21, permissions});
                continue;
            }
        }
        auto found = mappings_.find(va);
        if (found == mappings_.end())
            mappings_.emplace(va, Mapping{allocate(), flags, 12, permissions});
        else {
            if (found->second.permissions != permissions)
                throw std::runtime_error("ELF segments sharing a page require the same PTE override");
            found->second.flags |= flags;
        }
        va += page_size;
    }
}

void AddressSpace::store(uint64_t address, const uint8_t *data, size_t size)
{
    while (size != 0) {
        const size_t offset = address % page_size;
        const size_t done = std::min(size, page_size - offset);
        auto &destination = page(mappings_.at(page_floor(address)).physical);
        std::copy_n(data, done, destination.data() + offset);
        address += done;
        data += done;
        size -= done;
    }
}

void AddressSpace::load(const std::string &elf_path)
{
    const auto data = file_data(elf_path);
    const auto elf = header_at<Elf64_Ehdr>(data, 0);
    if (std::memcmp(elf.e_ident, ELFMAG, SELFMAG) != 0 ||
        elf.e_ident[EI_CLASS] != ELFCLASS64 || elf.e_ident[EI_DATA] != ELFDATA2LSB ||
        elf.e_ident[EI_VERSION] != EV_CURRENT || elf.e_version != EV_CURRENT ||
        elf.e_machine != EM_RISCV || elf.e_type != ET_EXEC ||
        elf.e_phentsize != sizeof(Elf64_Phdr) || elf.e_phnum == 0 ||
        elf.e_phoff > data.size() ||
        sizeof(Elf64_Phdr) * elf.e_phnum > data.size() - elf.e_phoff)
        throw std::runtime_error("expected a static little-endian RV64 executable");

    bool valid_entry = false;
    uint64_t image_end = 0;
    std::array<bool, 2> sparse_roots{};
    std::vector<std::pair<uint64_t, uint64_t>> ranges;
    for (size_t i = 0; i < elf.e_phnum; ++i) {
        const auto segment = header_at<Elf64_Phdr>(data, elf.e_phoff + i * elf.e_phentsize);
        if (segment.p_type == PT_INTERP || segment.p_type == PT_DYNAMIC || segment.p_type == PT_TLS)
            throw std::runtime_error("unsupported ELF interpreter, dynamic segment or TLS");
        if (segment.p_type != PT_LOAD)
            continue;
        if (segment.p_filesz > segment.p_memsz || segment.p_offset > data.size() ||
            segment.p_filesz > data.size() - segment.p_offset)
            throw std::runtime_error("invalid ELF file segment size");
        if (segment.p_memsz == 0)
            continue;
        const auto start = segment.p_vaddr;
        if (start < page_size || start >= compact_stack_top ||
            segment.p_memsz > compact_stack_top - start ||
            (segment.p_flags & (PF_R | PF_W | PF_X)) == 0)
            throw std::runtime_error("ELF load segment is outside application RAM or lacks permissions");
        const auto end = start + segment.p_memsz;
        for (const auto &prior : ranges) {
            if (start < prior.second && end > prior.first)
                throw std::runtime_error("overlapping ELF load segments");
        }
        if (options_.sparse) {
            const auto index = start >> 30;
            if (index != ((end - 1) >> 30) || sparse_roots[index])
                throw std::runtime_error("sparse ELF requires distinct 1 GiB regions for its load segments");
            sparse_roots[index] = true;
        }
        ranges.emplace_back(start, end);
        image_end = std::max(image_end, end);
        map(start, end, segment.p_flags, (segment.p_flags & PF_X)
            ? options_.text_permissions : options_.data_permissions);
        store(start, data.data() + segment.p_offset, segment.p_filesz);
        valid_entry |= (segment.p_flags & PF_X) != 0 && elf.e_entry >= start &&
                       elf.e_entry - start < segment.p_filesz;
    }
    if (!valid_entry || (elf.e_entry & 1) != 0)
        throw std::runtime_error("ELF entry is not aligned executable file data");

    entry_ = elf.e_entry;
    // Match the page-rounded initial break observed in pk (pk/mmap.c and M1).
    heap_begin_ = page_ceil(image_end);
    if (options_.sparse)
        heap_begin_ = (uint64_t{2} << 30) + 2 * superpage_size;
    if (options_.superpages)
        heap_begin_ = (heap_begin_ + superpage_size - 1) & ~(superpage_size - 1);
    heap_end_ = heap_begin_ + (options_.superpages ? 2 * superpage_size : heap_size);
    if (heap_end_ > stack_top_ - options_.stack_bytes)
        throw std::runtime_error("ELF leaves insufficient space for the configured heap and stack");
}

void AddressSpace::build_stack(const std::vector<std::string> &argv)
{
    // newlib crt0 observed in M1 reads argc at SP and argv at SP+8.
    uint64_t cursor = stack_top_;
    std::vector<uint64_t> pointers(argv.size());
    for (size_t i = argv.size(); i != 0; --i) {
        const auto &arg = argv[i - 1];
        if (arg.size() >= cursor - (stack_top_ - options_.stack_bytes))
            throw std::runtime_error("program arguments exceed the stack");
        cursor -= arg.size() + 1;
        store(cursor, reinterpret_cast<const uint8_t *>(arg.c_str()), arg.size() + 1);
        pointers[i - 1] = cursor;
    }
    std::vector<uint8_t> words;
    append_le(words, argv.size(), 8);
    for (const auto pointer : pointers)
        append_le(words, pointer, 8);
    append_le(words, 0, 8);  // argv terminator
    append_le(words, 0, 8);  // empty environment
    append_le(words, 0, 8);  // AT_NULL
    append_le(words, 0, 8);
    const auto bottom = stack_top_ - options_.stack_bytes;
    if (words.size() > cursor - bottom)
        throw std::runtime_error("initial argument vector exceeds the stack");
    initial_sp_ = (cursor - words.size()) & ~uint64_t{15};
    if (initial_sp_ < bottom)
        throw std::runtime_error("initial stack alignment exceeds the stack");
    store(initial_sp_, words.data(), words.size());
}

void AddressSpace::build_tables()
{
    for (const auto &entry : mappings_) {
        const uint64_t va = entry.first;
        const auto &mapping = entry.second;
        if (mapping.leaf_shift == 21 && va % superpage_size != 0)
            continue;
        uint64_t table = root_;
        for (const unsigned shift : {30u, 21u}) {
            if (shift == mapping.leaf_shift)
                break;
            const auto offset = ((va >> shift) & 511) * 8;
            uint64_t pte = get_le(page(table).data() + offset, 8);
            if (pte == 0) {
                const auto child = allocate();
                pte = (child >> 12 << 10) | 1;
                set_le(page(table).data() + offset, pte, 8);
            }
            table = ((pte >> 10) & ((uint64_t{1} << 44) - 1)) << 12;
            if (options_.nonleaf_bits && shift == 30)
                set_le(page(root_).data() + offset, pte | options_.nonleaf_bits, 8);
        }

        uint64_t flags = options_.clear_ad ? 0x11 : 0xd1; // V, U, optionally A and D
        if (mapping.flags & (PF_R | PF_W))
            flags |= 2;
        if (mapping.flags & PF_W)
            flags |= 4;
        if (mapping.flags & PF_X)
            flags |= 8;
        if (mapping.permissions >= 0)
            flags = (flags & ~uint64_t{0x1e}) | (uint64_t(mapping.permissions) << 1);
        const auto offset = ((va >> mapping.leaf_shift) & 511) * 8;
        set_le(page(table).data() + offset, (mapping.physical >> 12 << 10) | flags, 8);
    }
}

bool AddressSpace::handle_vm_syscall(Controller &controller)
{
    constexpr uint64_t syscall_remap = 0x5a17;
    if (options_.remap == VmRemap::disabled || controller.read_register(17) != syscall_remap)
        return false;

    const auto va = controller.read_register(10);
    const auto replacement_va = controller.read_register(11);
    const auto original = mappings_.find(va);
    const auto replacement = mappings_.find(replacement_va);
    if (options_.nonleaf_bits || original == mappings_.end() ||
        replacement == mappings_.end() || original->second.leaf_shift != 12 ||
        replacement->second.leaf_shift != 12 ||
        original->second.physical == replacement->second.physical)
        throw std::runtime_error("VM remap requires two distinct mapped 4 KiB pages");

    auto table = root_;
    for (const unsigned shift : {30u, 21u}) {
        const auto offset = ((va >> shift) & 511) * 8;
        table = (get_le(page(table).data() + offset, 8) >> 10) << 12;
    }
    const auto offset = ((va >> 12) & 511) * 8;
    std::array<uint8_t, 8> word{};
    controller.read_physical(table + offset, word.data(), word.size(), false);
    const auto flags = get_le(word.data(), word.size()) & 1023;
    set_le(word.data(), (replacement->second.physical >> 12 << 10) | flags, word.size());
    controller.write_physical(table + offset, word.data(), word.size(), false);
    if (options_.remap == VmRemap::fence)
        controller.flush_translation();
    original->second.physical = replacement->second.physical;
    controller.write_register(10, 0);
    return true;
}

void AddressSpace::upload(Controller &controller) const
{
    for (size_t i = 0; i < pages_.size(); ++i)
        controller.install_page(ddr_base + i * page_size, pages_[i]);
    if (!options_.nonleaf_bits)
        return;

    const auto &root_page = pages_.front();
    size_t verified = 0;
    for (size_t offset = 0; offset < page_size; offset += 8) {
        const auto expected = get_le(root_page.data() + offset, 8);
        if (expected == 0)
            continue;
        std::array<uint8_t, 8> actual{};
        controller.read_physical(root_ + offset, actual.data(), actual.size(), false);
        if (get_le(actual.data(), actual.size()) != expected)
            throw std::runtime_error("reserved non-leaf PTE readback mismatch");
        ++verified;
    }
    std::cerr << "vm_reserved_nonleaf verified=" << verified << '\n';
}

bool AddressSpace::translate(uint64_t address, uint64_t size, Access access,
                             std::vector<MemorySpan> &result) const
{
    if (size == 0)
        return true;
    if (address >= user_limit || size > user_limit - address || size > ddr_size)
        return false;
    const unsigned permissions = access == Access::read ? (PF_R | PF_W) : PF_W;
    while (size != 0) {
        const auto mapping = mappings_.find(page_floor(address));
        if (mapping == mappings_.end())
            return false;
        const auto &entry = mapping->second;
        if (entry.permissions < 0) {
            if ((entry.flags & permissions) == 0)
                return false;
        } else {
            const unsigned required = access == Access::read ? 9 : 11; // U and R, plus W for writes
            if ((unsigned(entry.permissions) & required) != required)
                return false;
        }
        const size_t offset = address % page_size;
        const size_t done = std::min<uint64_t>(size, page_size - offset);
        result.push_back({mapping->second.physical + offset, done});
        address += done;
        size -= done;
    }
    return true;
}

}
