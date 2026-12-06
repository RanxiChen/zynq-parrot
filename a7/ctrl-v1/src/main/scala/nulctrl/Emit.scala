package nulctrl

import chisel3.stage.ChiselStage

object Emit extends App {
  val Array(variant, targetDirectory) = args
  val generator = variant match {
    case "fsm" => () => new NulCPUCtrlMP
    case "microcode" => () => new NulCPUCtrlMPMicrocode
    case other => sys.error(s"Unknown controller variant: $other")
  }

  (new ChiselStage).emitVerilog(generator(), Array("--target-dir", targetDirectory, "--target:fpga"))
}
