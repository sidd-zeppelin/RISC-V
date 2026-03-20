module pipeline_mem (
    input         clk,
    input         rst,
    input         mem_MemRead, mem_MemWrite,
    input  [63:0] mem_alu_result, mem_rs2_data,
    input  [2:0]  mem_funct3,
    output [63:0] mem_read_data
);
    data_mem u_dmem (
        .clk        (clk),
        .reset      (rst),
        .MemRead    (mem_MemRead),
        .MemWrite   (mem_MemWrite),
        .address    (mem_alu_result[9:0]),
        .write_data (mem_rs2_data),
        .read_data  (mem_read_data)
    );
endmodule
