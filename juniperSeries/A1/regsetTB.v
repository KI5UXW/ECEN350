`timescale 1ns/1ps

module tb_RegisterFile;

    reg  [31:0] BusW;
    reg  [4:0]  RA, RB, RW;
    reg         RegWr, Clk;
    wire [31:0] BusA, BusB;


    RegisterFile dut (
        .BusA(BusA), .BusB(BusB), .BusW(BusW),
        .RA(RA), .RB(RB), .RW(RW),
        .RegWr(RegWr), .Clk(Clk)
    );

    initial begin
        $dumpfile("signext.vcd");
        $dumpvars(0, tb_RegisterFile);
        RegWr = 0; RW = 0; BusW = 0; Clk = 0;

        #10 Clk = 0;
        RA = 5'b0;
        RB = 5'b1;
        #10 Clk = 1;
        $display("Checking that XZR reads properly.");
        $display("RA = %b", BusA);
        $display("RB = %b", BusB);

        #10 Clk = 0;
        RA = 5'd0;
        RW = 5'd0;
        BusW = 32'b1010111;
        RegWr = 1;
        #10 Clk = 1;
        $display("Checking that XZR doesn't get written to.");
        $display("RA = %b", BusA);

        #10 Clk = 0;
        RA = 5'd1;
        RW = 5'd1;
        BusW = 32'b1010111;
        RegWr = 1;
        #10 Clk = 1;
        #10;
        $display("Checking that X1 can be written to.");
        $display("RA = %b", BusA);
        RegWr = 0;

    end

endmodule