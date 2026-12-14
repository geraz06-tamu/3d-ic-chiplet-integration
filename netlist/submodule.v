
module PM(
  VIN,
  ENABLE,
  TESTING,
  GND,
  PGOOD,
  VDD_CLK,
  VDD_CPU,
  VDD_IO,
  VDD_MEM,
  VDD_NPU
);
  inout VIN;
  inout ENABLE;
  inout TESTING;
  inout GND;
  inout PGOOD;
  inout VDD_CLK;
  inout VDD_CPU;
  inout VDD_IO;
  inout VDD_MEM;
  inout VDD_NPU;
endmodule

module CG(
  CLK_IN,
  TESTING,
  GND,
  CLK_CPU,
  CLK_IO,
  CLK_MEM,
  CLK_NPU,
  ENABLE,
  VDD
);
  inout CLK_IN;
  inout TESTING;
  inout GND;
  inout CLK_CPU;
  inout CLK_IO;
  inout CLK_MEM;
  inout CLK_NPU;
  inout ENABLE;
  inout VDD;
endmodule

module IO(
  DATA_IN,
  DATA_OUT,
  TESTING,
  GND,
  CLK,
  CPU_TX,
  CPU_RX,
  RESET_N,
  VDD
);
  inout DATA_IN;
  inout DATA_OUT;
  inout TESTING;
  inout GND;
  inout CLK;
  inout CPU_TX;
  inout CPU_RX;
  inout RESET_N;
  inout VDD;
endmodule

module CPU(
  TESTING,
  GND,
  CLK,
  IO_RX,
  IO_TX,
  MEM_RX,
  MEM_TX,
  NPU_RX,
  NPU_TX,
  RESET_N,
  VDD
);
  inout TESTING;
  inout GND;
  inout CLK;
  inout IO_RX;
  inout IO_TX;
  inout MEM_RX;
  inout MEM_TX;
  inout NPU_RX;
  inout NPU_TX;
  inout RESET_N;
  inout VDD;
endmodule

module MEMORY(
  TESTING,
  GND,
  CLK,
  CPU_TX,
  CPU_RX,
  RESET_N,
  VDD
);
  inout TESTING;
  inout GND;
  inout CLK;
  inout CPU_TX;
  inout CPU_RX;
  inout RESET_N;
  inout VDD;
endmodule

module NPU(
  TESTING,
  GND,
  CLK,
  CPU_TX,
  CPU_RX,
  RESET_N,
  VDD
);
  inout TESTING;
  inout GND;
  inout CLK;
  inout CPU_TX;
  inout CPU_RX;
  inout RESET_N;
  inout VDD;
endmodule

module INTERPOSER(
  C4S_battery,
  C4S_Enable,
  C4S_CLK,
  C4S_DATA_IN,
  C4S_DATA_OUT,
  C4S_CPU_Testing,
  C4S_Memory_Testing,
  C4S_NPU_Testing,
  C4S_IO_Testing,
  C4S_PM_Testing,
  C4S_CG_Testing,
  GND,
  PM_VIN,
  PM_ENABLE,
  CG_CLK_IN,
  IO_DATA_IN,
  IO_DATA_OUT,
  CPU_TESTING,
  MEMORY_TESTING,
  NPU_TESTING,
  IO_TESTING,
  PM_TESTING,
  CG_TESTING,
  CPU_GND,
  NPU_GND,
  IO_GND,
  MEMORY_GND,
  CG_GND,
  PM_GND,
  CPU_CLK,
  CG_CLK_CPU,
  IO_CLK,
  CG_CLK_IO,
  MEMORY_CLK,
  CG_CLK_MEM,
  NPU_CLK,
  CG_CLK_NPU,
  CPU_IO_RX,
  IO_CPU_TX,
  CPU_IO_TX,
  IO_CPU_RX,
  CPU_MEM_RX,
  MEMORY_CPU_TX,
  CPU_MEM_TX,
  MEMORY_CPU_RX,
  CPU_NPU_RX,
  NPU_CPU_TX,
  CPU_NPU_TX,
  NPU_CPU_RX,
  CPU_RESET_N,
  NPU_RESET_N,
  IO_RESET_N,
  MEMORY_RESET_N,
  CG_ENABLE,
  PM_PGOOD,
  CG_VDD,
  PM_VDD_CLK,
  CPU_VDD,
  PM_VDD_CPU,
  IO_VDD,
  PM_VDD_IO,
  MEMORY_VDD,
  PM_VDD_MEM,
  NPU_VDD,
  PM_VDD_NPU
);
  inout C4S_battery;
  inout C4S_Enable;
  inout C4S_CLK;
  inout C4S_DATA_IN;
  inout C4S_DATA_OUT;
  inout C4S_CPU_Testing;
  inout C4S_Memory_Testing;
  inout C4S_NPU_Testing;
  inout C4S_IO_Testing;
  inout C4S_PM_Testing;
  inout C4S_CG_Testing;
  inout GND;
  inout PM_VIN;
  inout PM_ENABLE;
  inout CG_CLK_IN;
  inout IO_DATA_IN;
  inout IO_DATA_OUT;
  inout CPU_TESTING;
  inout MEMORY_TESTING;
  inout NPU_TESTING;
  inout IO_TESTING;
  inout PM_TESTING;
  inout CG_TESTING;
  inout CPU_GND;
  inout NPU_GND;
  inout IO_GND;
  inout MEMORY_GND;
  inout CG_GND;
  inout PM_GND;
  inout CPU_CLK;
  inout CG_CLK_CPU;
  inout IO_CLK;
  inout CG_CLK_IO;
  inout MEMORY_CLK;
  inout CG_CLK_MEM;
  inout NPU_CLK;
  inout CG_CLK_NPU;
  inout CPU_IO_RX;
  inout IO_CPU_TX;
  inout CPU_IO_TX;
  inout IO_CPU_RX;
  inout CPU_MEM_RX;
  inout MEMORY_CPU_TX;
  inout CPU_MEM_TX;
  inout MEMORY_CPU_RX;
  inout CPU_NPU_RX;
  inout NPU_CPU_TX;
  inout CPU_NPU_TX;
  inout NPU_CPU_RX;
  inout CPU_RESET_N;
  inout NPU_RESET_N;
  inout IO_RESET_N;
  inout MEMORY_RESET_N;
  inout CG_ENABLE;
  inout PM_PGOOD;
  inout CG_VDD;
  inout PM_VDD_CLK;
  inout CPU_VDD;
  inout PM_VDD_CPU;
  inout IO_VDD;
  inout PM_VDD_IO;
  inout MEMORY_VDD;
  inout PM_VDD_MEM;
  inout NPU_VDD;
  inout PM_VDD_NPU;

  wire CLK_CPU;
  wire CLK_IO;
  wire CLK_MEM;
  wire CLK_NPU;
  wire PGOOD;
  wire VDD_CLK;
  wire VDD_CPU;
  wire VDD_IO;
  wire VDD_MEM;
  wire VDD_NPU;

  // C4S_battery
  assign PM_VIN = C4S_battery;

  // C4S_Enable
  assign PM_ENABLE = C4S_Enable;

  // C4S_CLK
  assign CG_CLK_IN = C4S_CLK;

  // C4S_DATA_IN
  assign IO_DATA_IN = C4S_DATA_IN;

  // C4S_DATA_OUT
  assign IO_DATA_OUT = C4S_DATA_OUT;

  // C4S_CPU_Testing
  assign CPU_TESTING = C4S_CPU_Testing;

  // C4S_Memory_Testing
  assign MEMORY_TESTING = C4S_Memory_Testing;

  // C4S_NPU_Testing
  assign NPU_TESTING = C4S_NPU_Testing;

  // C4S_IO_Testing
  assign IO_TESTING = C4S_IO_Testing;

  // C4S_PM_Testing
  assign PM_TESTING = C4S_PM_Testing;

  // C4S_CG_Testing
  assign CG_TESTING = C4S_CG_Testing;

  // GND
  assign CPU_GND = GND;
  assign NPU_GND = GND;
  assign IO_GND = GND;
  assign MEMORY_GND = GND;
  assign CG_GND = GND;
  assign PM_GND = GND;

  // CLK_CPU
  assign CPU_CLK = CLK_CPU;
  assign CG_CLK_CPU = CLK_CPU;

  // CLK_IO
  assign IO_CLK = CLK_IO;
  assign CG_CLK_IO = CLK_IO;

  // CLK_MEM
  assign MEMORY_CLK = CLK_MEM;
  assign CG_CLK_MEM = CLK_MEM;

  // CLK_NPU
  assign NPU_CLK = CLK_NPU;
  assign CG_CLK_NPU = CLK_NPU;

  // CPU_IO_RX
  assign IO_CPU_TX = CPU_IO_RX;

  // CPU_IO_TX
  assign IO_CPU_RX = CPU_IO_TX;

  // CPU_MEM_RX
  assign MEMORY_CPU_TX = CPU_MEM_RX;

  // CPU_MEM_TX
  assign MEMORY_CPU_RX = CPU_MEM_TX;

  // CPU_NPU_RX
  assign NPU_CPU_TX = CPU_NPU_RX;

  // CPU_NPU_TX
  assign NPU_CPU_RX = CPU_NPU_TX;

  // PGOOD
  assign CPU_RESET_N = PGOOD;
  assign NPU_RESET_N = PGOOD;
  assign IO_RESET_N = PGOOD;
  assign MEMORY_RESET_N = PGOOD;
  assign CG_ENABLE = PGOOD;
  assign PM_PGOOD = PGOOD;

  // VDD_CLK
  assign CG_VDD = VDD_CLK;
  assign PM_VDD_CLK = VDD_CLK;

  // VDD_CPU
  assign CPU_VDD = VDD_CPU;
  assign PM_VDD_CPU = VDD_CPU;

  // VDD_IO
  assign IO_VDD = VDD_IO;
  assign PM_VDD_IO = VDD_IO;

  // VDD_MEM
  assign MEMORY_VDD = VDD_MEM;
  assign PM_VDD_MEM = VDD_MEM;

  // VDD_NPU
  assign NPU_VDD = VDD_NPU;
  assign PM_VDD_NPU = VDD_NPU;

endmodule
