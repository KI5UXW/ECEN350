`timescale 1ns/1ps
// X0 is XZR.
// Standard convention uses X1 as LR w/X5 being a backup.
// It also says X2 is SP.

module RegisterFile(
    output wire [31:0] BusA, 
    output wire [31:0] BusB,
    input  wire [31:0] BusW,
    input  wire [4:0]  RA, 
    input  wire [4:0]  RB, 
    input  wire [4:0]  RW,
    input  wire        RegWr,
    input  wire        Clk
);

    reg [31:0] regs [31:0]; //32x 32-bit Registers.

    assign #3 BusA = (RA == 5'd0) ? 32'b0 : regs[RA];
    assign #3 BusB = (RB == 5'd0) ? 32'b0 : regs[RB];
    // #3 Delay for simulation to prevent shoot-through.

    always @(posedge Clk) begin
        if (RegWr && (RW != 5'd0))
            regs[RW] <= #3 BusW;
    end


endmodule