`timescale 1ns/1ps

module tb_RegisterFile;

    reg  [63:0] BusW;
    reg  [4:0]  RA, RB, RW;
    reg         RegWr, Clk;
    wire [63:0] BusA, BusB;


    RegisterFile dut (
        .BusA(BusA), .BusB(BusB), .BusW(BusW),
        .RA(RA), .RB(RB), .RW(RW),
        .RegWr(RegWr), .Clk(Clk)
    );

    // Clock: period 20, first posedge at t=10
    initial Clk = 0;
    always #10 Clk = ~Clk;

endmodule