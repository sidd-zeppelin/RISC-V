module control_unit (
    input  [6:0]     opcode,
    output reg       Branch,
    output reg       MemRead,
    output reg [1:0] MemtoReg,  // 00=alu, 01=mem, 10=pc+4
    output reg [1:0] ALUOp,
    output reg       MemWrite,
    output reg       ALUSrc,
    output reg       RegWrite
);
    always @(*) begin
        Branch   = 1'b0;
        MemRead  = 1'b0;
        MemtoReg = 2'b00;
        ALUOp    = 2'b00;
        MemWrite = 1'b0;
        ALUSrc   = 1'b0;
        RegWrite = 1'b0;

        case (opcode)
            7'b0110011: begin // r-type
                ALUOp    = 2'b10;
                RegWrite = 1'b1;
            end
            7'b0010011: begin // I-type arithmetic (addi, andi, ori, xori, slti, sltiu, slli, srli, srai)
                ALUOp    = 2'b11;
                RegWrite = 1'b1;
                ALUSrc   = 1'b1;
            end
            7'b0000011: begin // ld
                ALUOp    = 2'b00;
                MemRead  = 1'b1;
                MemtoReg = 2'b01;
                RegWrite = 1'b1;
                ALUSrc   = 1'b1;
            end
            7'b0100011: begin // sd
                ALUOp    = 2'b00;
                MemWrite = 1'b1;
                ALUSrc   = 1'b1;
            end
            7'b1100011: begin // beq
                Branch   = 1'b1;
                ALUOp    = 2'b01;
            end
        endcase
    end
endmodule
