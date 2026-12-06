#pragma once

#include "link/link.hpp"

#include <array>
#include <map>
#include <string>
#include <vector>

namespace zfase {

class Controller;

struct MemorySpan {
    uint64_t address;
    size_t size;
};

enum class Access { read, write };

enum class VmRemap { disabled, fence, no_fence };

struct VmOptions {
    VmRemap remap = VmRemap::disabled;
    int text_permissions = -1;
    int data_permissions = -1;
    int heap_permissions = -1;
    int stack_permissions = -1;
    bool sparse = false;
    bool superpages = false;
    bool clear_ad = false;
    uint64_t nonleaf_bits = 0;
    uint64_t stack_bytes = 64 * 1024;
};

class AddressSpace {
public:
    AddressSpace(const std::string &elf, const std::vector<std::string> &argv,
                 VmOptions options = {});

    uint64_t entry() const { return entry_; }
    uint64_t root() const { return root_; }
    uint64_t initial_sp() const { return initial_sp_; }
    uint64_t heap_begin() const { return heap_begin_; }
    uint64_t heap_end() const { return heap_end_; }
    bool handle_vm_syscall(Controller &controller);
    void upload(Controller &controller) const;
    bool translate(uint64_t address, uint64_t size, Access access,
                   std::vector<MemorySpan> &result) const;

private:
    using Page = std::array<uint8_t, page_size>;
    struct Mapping {
        uint64_t physical;
        unsigned flags;
        unsigned leaf_shift = 12;
        int permissions = -1;
    };

    VmOptions options_;
    std::vector<Page> pages_;
    std::map<uint64_t, Mapping> mappings_;
    uint64_t entry_ = 0;
    uint64_t root_ = 0;
    uint64_t initial_sp_ = 0;
    uint64_t stack_top_ = 0;
    uint64_t heap_begin_ = 0;
    uint64_t heap_end_ = 0;

    uint64_t allocate();
    Page &page(uint64_t address);
    void map(uint64_t start, uint64_t end, unsigned flags, int permissions);
    void store(uint64_t address, const uint8_t *data, size_t size);
    void load(const std::string &elf);
    void build_stack(const std::vector<std::string> &argv);
    void build_tables();
};

}
