
module finalproject(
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
  GND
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

  wire PM_VIN;
  wire PM_ENABLE;
  wire CG_CLK_IN;
  wire IO_DATA_IN;
  wire IO_DATA_OUT;
  wire CPU_TESTING;
  wire MEMORY_TESTING;
  wire NPU_TESTING;
  wire IO_TESTING;
  wire PM_TESTING;
  wire CG_TESTING;
  wire CPU_GND;
  wire NPU_GND;
  wire IO_GND;
  wire MEMORY_GND;
  wire CG_GND;
  wire PM_GND;
  wire CPU_CLK;
  wire CG_CLK_CPU;
  wire IO_CLK;
  wire CG_CLK_IO;
  wire MEMORY_CLK;
  wire CG_CLK_MEM;
  wire NPU_CLK;
  wire CG_CLK_NPU;
  wire CPU_IO_RX;
  wire IO_CPU_TX;
  wire CPU_IO_TX;
  wire IO_CPU_RX;
  wire CPU_MEM_RX;
  wire MEMORY_CPU_TX;
  wire CPU_MEM_TX;
  wire MEMORY_CPU_RX;
  wire CPU_NPU_RX;
  wire NPU_CPU_TX;
  wire CPU_NPU_TX;
  wire NPU_CPU_RX;
  wire CPU_RESET_N;
  wire NPU_RESET_N;
  wire IO_RESET_N;
  wire MEMORY_RESET_N;
  wire CG_ENABLE;
  wire PM_PGOOD;
  wire CG_VDD;
  wire PM_VDD_CLK;
  wire CPU_VDD;
  wire PM_VDD_CPU;
  wire IO_VDD;
  wire PM_VDD_IO;
  wire MEMORY_VDD;
  wire PM_VDD_MEM;
  wire NPU_VDD;
  wire PM_VDD_NPU;

  PM PM(
    .VIN(PM_VIN),
    .ENABLE(PM_ENABLE),
    .TESTING(PM_TESTING),
    .GND(PM_GND),
    .PGOOD(PM_PGOOD),
    .VDD_CLK(PM_VDD_CLK),
    .VDD_CPU(PM_VDD_CPU),
    .VDD_IO(PM_VDD_IO),
    .VDD_MEM(PM_VDD_MEM),
    .VDD_NPU(PM_VDD_NPU)
  );

  CG CG(
    .CLK_IN(CG_CLK_IN),
    .TESTING(CG_TESTING),
    .GND(CG_GND),
    .CLK_CPU(CG_CLK_CPU),
    .CLK_IO(CG_CLK_IO),
    .CLK_MEM(CG_CLK_MEM),
    .CLK_NPU(CG_CLK_NPU),
    .ENABLE(CG_ENABLE),
    .VDD(CG_VDD)
  );

  IO IO(
    .DATA_IN(IO_DATA_IN),
    .DATA_OUT(IO_DATA_OUT),
    .TESTING(IO_TESTING),
    .GND(IO_GND),
    .CLK(IO_CLK),
    .CPU_TX(IO_CPU_TX),
    .CPU_RX(IO_CPU_RX),
    .RESET_N(IO_RESET_N),
    .VDD(IO_VDD)
  );

  CPU CPU(
    .TESTING(CPU_TESTING),
    .GND(CPU_GND),
    .CLK(CPU_CLK),
    .IO_RX(CPU_IO_RX),
    .IO_TX(CPU_IO_TX),
    .MEM_RX(CPU_MEM_RX),
    .MEM_TX(CPU_MEM_TX),
    .NPU_RX(CPU_NPU_RX),
    .NPU_TX(CPU_NPU_TX),
    .RESET_N(CPU_RESET_N),
    .VDD(CPU_VDD)
  );

  MEMORY MEMORY(
    .TESTING(MEMORY_TESTING),
    .GND(MEMORY_GND),
    .CLK(MEMORY_CLK),
    .CPU_TX(MEMORY_CPU_TX),
    .CPU_RX(MEMORY_CPU_RX),
    .RESET_N(MEMORY_RESET_N),
    .VDD(MEMORY_VDD)
  );

  NPU NPU(
    .TESTING(NPU_TESTING),
    .GND(NPU_GND),
    .CLK(NPU_CLK),
    .CPU_TX(NPU_CPU_TX),
    .CPU_RX(NPU_CPU_RX),
    .RESET_N(NPU_RESET_N),
    .VDD(NPU_VDD)
  );

  INTERPOSER INTERPOSER(
    .C4S_battery(C4S_battery),
    .C4S_Enable(C4S_Enable),
    .C4S_CLK(C4S_CLK),
    .C4S_DATA_IN(C4S_DATA_IN),
    .C4S_DATA_OUT(C4S_DATA_OUT),
    .C4S_CPU_Testing(C4S_CPU_Testing),
    .C4S_Memory_Testing(C4S_Memory_Testing),
    .C4S_NPU_Testing(C4S_NPU_Testing),
    .C4S_IO_Testing(C4S_IO_Testing),
    .C4S_PM_Testing(C4S_PM_Testing),
    .C4S_CG_Testing(C4S_CG_Testing),
    .GND(GND),
    .PM_VIN(PM_VIN),
    .PM_ENABLE(PM_ENABLE),
    .CG_CLK_IN(CG_CLK_IN),
    .IO_DATA_IN(IO_DATA_IN),
    .IO_DATA_OUT(IO_DATA_OUT),
    .CPU_TESTING(CPU_TESTING),
    .MEMORY_TESTING(MEMORY_TESTING),
    .NPU_TESTING(NPU_TESTING),
    .IO_TESTING(IO_TESTING),
    .PM_TESTING(PM_TESTING),
    .CG_TESTING(CG_TESTING),
    .CPU_GND(CPU_GND),
    .NPU_GND(NPU_GND),
    .IO_GND(IO_GND),
    .MEMORY_GND(MEMORY_GND),
    .CG_GND(CG_GND),
    .PM_GND(PM_GND),
    .CPU_CLK(CPU_CLK),
    .CG_CLK_CPU(CG_CLK_CPU),
    .IO_CLK(IO_CLK),
    .CG_CLK_IO(CG_CLK_IO),
    .MEMORY_CLK(MEMORY_CLK),
    .CG_CLK_MEM(CG_CLK_MEM),
    .NPU_CLK(NPU_CLK),
    .CG_CLK_NPU(CG_CLK_NPU),
    .CPU_IO_RX(CPU_IO_RX),
    .IO_CPU_TX(IO_CPU_TX),
    .CPU_IO_TX(CPU_IO_TX),
    .IO_CPU_RX(IO_CPU_RX),
    .CPU_MEM_RX(CPU_MEM_RX),
    .MEMORY_CPU_TX(MEMORY_CPU_TX),
    .CPU_MEM_TX(CPU_MEM_TX),
    .MEMORY_CPU_RX(MEMORY_CPU_RX),
    .CPU_NPU_RX(CPU_NPU_RX),
    .NPU_CPU_TX(NPU_CPU_TX),
    .CPU_NPU_TX(CPU_NPU_TX),
    .NPU_CPU_RX(NPU_CPU_RX),
    .CPU_RESET_N(CPU_RESET_N),
    .NPU_RESET_N(NPU_RESET_N),
    .IO_RESET_N(IO_RESET_N),
    .MEMORY_RESET_N(MEMORY_RESET_N),
    .CG_ENABLE(CG_ENABLE),
    .PM_PGOOD(PM_PGOOD),
    .CG_VDD(CG_VDD),
    .PM_VDD_CLK(PM_VDD_CLK),
    .CPU_VDD(CPU_VDD),
    .PM_VDD_CPU(PM_VDD_CPU),
    .IO_VDD(IO_VDD),
    .PM_VDD_IO(PM_VDD_IO),
    .MEMORY_VDD(MEMORY_VDD),
    .PM_VDD_MEM(PM_VDD_MEM),
    .NPU_VDD(NPU_VDD),
    .PM_VDD_NPU(PM_VDD_NPU)
  );

endmodule
