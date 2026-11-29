module aluRV32I(
    output reg [31:0] extenderOut,
    input [2:0] extendType,
    input [31:0]  Rs1
    input [31:0]  Rs2
);
    always @(*) 
        begin
            case (extendType)
                `I_imm: extenderOut = {{21{inst[31]}}, inst[30:25], inst[24:21], inst[20]};
                `S_imm: extenderOut = {{21{inst[31]}}, inst[30:25], inst[11:8], inst[7]};
                `B_imm: extenderOut = {{20{inst[31]}}, inst[7], inst[30:25], inst[11:8], {1{1'b0}}};
                `U_imm: extenderOut = {inst[31], inst[30:20], inst[19:12], {12{1'b0}}};
                `J_imm: extenderOut = {{12{inst[31]}}, inst[19:12], inst[20], inst[24:21], {1{1'b0}}};
                default: extenderOut = 32'b0;
            endcase
        end
endmodule