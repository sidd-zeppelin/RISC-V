// Test 105: bonus_complex_program - Complex program mixing all new and old instruction types.
`timescale 1ns / 1ps
`include "src/top_pipeline.v"

module testbench_105;
    reg clk, rst;
    integer cycle_count, zero_instr_streak, errors;
    reg sim_done;
    integer i;
    reg [63:0] expected [0:31];
    localparam integer MAX_CYCLES = 600;

    top_pipeline u_dut (.clk(clk), .rst(rst));

    wire [63:0] if_pc          = u_dut.if_pc;
    wire [31:0] if_instruction = u_dut.if_instruction;
    wire [31:0] id_instruction = u_dut.id_instruction;
    wire pipeline_busy = u_dut.ex_RegWrite  | u_dut.ex_MemRead  | u_dut.ex_MemWrite |
                         u_dut.mem_RegWrite | u_dut.mem_MemRead | u_dut.mem_MemWrite |
                         u_dut.wb_RegWrite;

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        rst        = 1;
        sim_done   = 0;
        cycle_count       = 0;
        zero_instr_streak = 0;
        errors     = 0;

        // Expected register values
        expected[0] = 64'h0000000000000000;
        expected[1] = 64'h000000000000002a;
        expected[2] = 64'h000000000000000f;
        expected[3] = 64'h0000000000000025;
        expected[4] = 64'h000000000000000a;
        expected[5] = 64'h000000000000002f;
        expected[6] = 64'h0000000000000001;
        expected[7] = 64'h0000000000000008;
        expected[8] = 64'h0000000000000037;
        expected[9] = 64'h0000000000000000;
        expected[10] = 64'h0000000000000037;
        expected[11] = 64'h000000000000000d;
        expected[12] = 64'h000000000000000d;
        expected[13] = 64'h000000000000004d;
        expected[14] = 64'h000000000000004d;
        expected[15] = 64'h0000000000000000;
        expected[16] = 64'h0000000000000000;
        expected[17] = 64'h0000000000000063;
        expected[18] = 64'h0000000000000001;
        expected[19] = 64'h000000000000009c;
        expected[20] = 64'h0000000000000000;
        expected[21] = 64'h0000000000000000;
        expected[22] = 64'h0000000000000000;
        expected[23] = 64'h0000000000000000;
        expected[24] = 64'h0000000000000000;
        expected[25] = 64'h0000000000000000;
        expected[26] = 64'h0000000000000000;
        expected[27] = 64'h0000000000000000;
        expected[28] = 64'h0000000000000000;
        expected[29] = 64'h0000000000000000;
        expected[30] = 64'h0000000000000000;
        expected[31] = 64'h0000000000000000;

        #1;
        // Clear instruction memory and load program
        for (i = 0; i < 4096; i = i + 1)
            u_dut.u_if.u_imem.mem[i] = 8'h00;
        u_dut.u_if.u_imem.use_little_endian = 1;

        // Program: 32 instructions (128 bytes)
        u_dut.u_if.u_imem.mem[0] = 8'h93;
        u_dut.u_if.u_imem.mem[1] = 8'h00;
        u_dut.u_if.u_imem.mem[2] = 8'ha0;
        u_dut.u_if.u_imem.mem[3] = 8'h02;
        u_dut.u_if.u_imem.mem[4] = 8'h13;
        u_dut.u_if.u_imem.mem[5] = 8'h01;
        u_dut.u_if.u_imem.mem[6] = 8'hf0;
        u_dut.u_if.u_imem.mem[7] = 8'h00;
        u_dut.u_if.u_imem.mem[8] = 8'hb3;
        u_dut.u_if.u_imem.mem[9] = 8'hc1;
        u_dut.u_if.u_imem.mem[10] = 8'h20;
        u_dut.u_if.u_imem.mem[11] = 8'h00;
        u_dut.u_if.u_imem.mem[12] = 8'h33;
        u_dut.u_if.u_imem.mem[13] = 8'hf2;
        u_dut.u_if.u_imem.mem[14] = 8'h20;
        u_dut.u_if.u_imem.mem[15] = 8'h00;
        u_dut.u_if.u_imem.mem[16] = 8'hb3;
        u_dut.u_if.u_imem.mem[17] = 8'he2;
        u_dut.u_if.u_imem.mem[18] = 8'h41;
        u_dut.u_if.u_imem.mem[19] = 8'h00;
        u_dut.u_if.u_imem.mem[20] = 8'h33;
        u_dut.u_if.u_imem.mem[21] = 8'h23;
        u_dut.u_if.u_imem.mem[22] = 8'h32;
        u_dut.u_if.u_imem.mem[23] = 8'h00;
        u_dut.u_if.u_imem.mem[24] = 8'h93;
        u_dut.u_if.u_imem.mem[25] = 8'h13;
        u_dut.u_if.u_imem.mem[26] = 8'h33;
        u_dut.u_if.u_imem.mem[27] = 8'h00;
        u_dut.u_if.u_imem.mem[28] = 8'h33;
        u_dut.u_if.u_imem.mem[29] = 8'h84;
        u_dut.u_if.u_imem.mem[30] = 8'h72;
        u_dut.u_if.u_imem.mem[31] = 8'h00;
        u_dut.u_if.u_imem.mem[32] = 8'h93;
        u_dut.u_if.u_imem.mem[33] = 8'h04;
        u_dut.u_if.u_imem.mem[34] = 8'h00;
        u_dut.u_if.u_imem.mem[35] = 8'h00;
        u_dut.u_if.u_imem.mem[36] = 8'h23;
        u_dut.u_if.u_imem.mem[37] = 8'hb0;
        u_dut.u_if.u_imem.mem[38] = 8'h84;
        u_dut.u_if.u_imem.mem[39] = 8'h00;
        u_dut.u_if.u_imem.mem[40] = 8'h13;
        u_dut.u_if.u_imem.mem[41] = 8'h00;
        u_dut.u_if.u_imem.mem[42] = 8'h00;
        u_dut.u_if.u_imem.mem[43] = 8'h00;
        u_dut.u_if.u_imem.mem[44] = 8'h13;
        u_dut.u_if.u_imem.mem[45] = 8'h00;
        u_dut.u_if.u_imem.mem[46] = 8'h00;
        u_dut.u_if.u_imem.mem[47] = 8'h00;
        u_dut.u_if.u_imem.mem[48] = 8'h13;
        u_dut.u_if.u_imem.mem[49] = 8'h00;
        u_dut.u_if.u_imem.mem[50] = 8'h00;
        u_dut.u_if.u_imem.mem[51] = 8'h00;
        u_dut.u_if.u_imem.mem[52] = 8'h03;
        u_dut.u_if.u_imem.mem[53] = 8'hb5;
        u_dut.u_if.u_imem.mem[54] = 8'h04;
        u_dut.u_if.u_imem.mem[55] = 8'h00;
        u_dut.u_if.u_imem.mem[56] = 8'hb3;
        u_dut.u_if.u_imem.mem[57] = 8'h05;
        u_dut.u_if.u_imem.mem[58] = 8'h15;
        u_dut.u_if.u_imem.mem[59] = 8'h40;
        u_dut.u_if.u_imem.mem[60] = 8'h13;
        u_dut.u_if.u_imem.mem[61] = 8'hf6;
        u_dut.u_if.u_imem.mem[62] = 8'hf5;
        u_dut.u_if.u_imem.mem[63] = 8'h00;
        u_dut.u_if.u_imem.mem[64] = 8'h93;
        u_dut.u_if.u_imem.mem[65] = 8'h66;
        u_dut.u_if.u_imem.mem[66] = 8'h06;
        u_dut.u_if.u_imem.mem[67] = 8'h04;
        u_dut.u_if.u_imem.mem[68] = 8'h13;
        u_dut.u_if.u_imem.mem[69] = 8'h00;
        u_dut.u_if.u_imem.mem[70] = 8'h00;
        u_dut.u_if.u_imem.mem[71] = 8'h00;
        u_dut.u_if.u_imem.mem[72] = 8'h13;
        u_dut.u_if.u_imem.mem[73] = 8'h00;
        u_dut.u_if.u_imem.mem[74] = 8'h00;
        u_dut.u_if.u_imem.mem[75] = 8'h00;
        u_dut.u_if.u_imem.mem[76] = 8'h13;
        u_dut.u_if.u_imem.mem[77] = 8'h07;
        u_dut.u_if.u_imem.mem[78] = 8'hd0;
        u_dut.u_if.u_imem.mem[79] = 8'h04;
        u_dut.u_if.u_imem.mem[80] = 8'h13;
        u_dut.u_if.u_imem.mem[81] = 8'h00;
        u_dut.u_if.u_imem.mem[82] = 8'h00;
        u_dut.u_if.u_imem.mem[83] = 8'h00;
        u_dut.u_if.u_imem.mem[84] = 8'h13;
        u_dut.u_if.u_imem.mem[85] = 8'h00;
        u_dut.u_if.u_imem.mem[86] = 8'h00;
        u_dut.u_if.u_imem.mem[87] = 8'h00;
        u_dut.u_if.u_imem.mem[88] = 8'h63;
        u_dut.u_if.u_imem.mem[89] = 8'h86;
        u_dut.u_if.u_imem.mem[90] = 8'he6;
        u_dut.u_if.u_imem.mem[91] = 8'h00;
        u_dut.u_if.u_imem.mem[92] = 8'h93;
        u_dut.u_if.u_imem.mem[93] = 8'h07;
        u_dut.u_if.u_imem.mem[94] = 8'hf0;
        u_dut.u_if.u_imem.mem[95] = 8'h06;
        u_dut.u_if.u_imem.mem[96] = 8'h13;
        u_dut.u_if.u_imem.mem[97] = 8'h08;
        u_dut.u_if.u_imem.mem[98] = 8'he0;
        u_dut.u_if.u_imem.mem[99] = 8'h0d;
        u_dut.u_if.u_imem.mem[100] = 8'h93;
        u_dut.u_if.u_imem.mem[101] = 8'h08;
        u_dut.u_if.u_imem.mem[102] = 8'h30;
        u_dut.u_if.u_imem.mem[103] = 8'h06;
        u_dut.u_if.u_imem.mem[104] = 8'h13;
        u_dut.u_if.u_imem.mem[105] = 8'ha9;
        u_dut.u_if.u_imem.mem[106] = 8'h48;
        u_dut.u_if.u_imem.mem[107] = 8'h06;
        u_dut.u_if.u_imem.mem[108] = 8'h93;
        u_dut.u_if.u_imem.mem[109] = 8'hc9;
        u_dut.u_if.u_imem.mem[110] = 8'hf8;
        u_dut.u_if.u_imem.mem[111] = 8'h0f;
        u_dut.u_if.u_imem.mem[112] = 8'h13;
        u_dut.u_if.u_imem.mem[113] = 8'h00;
        u_dut.u_if.u_imem.mem[114] = 8'h00;
        u_dut.u_if.u_imem.mem[115] = 8'h00;
        u_dut.u_if.u_imem.mem[116] = 8'h13;
        u_dut.u_if.u_imem.mem[117] = 8'h00;
        u_dut.u_if.u_imem.mem[118] = 8'h00;
        u_dut.u_if.u_imem.mem[119] = 8'h00;
        u_dut.u_if.u_imem.mem[120] = 8'h13;
        u_dut.u_if.u_imem.mem[121] = 8'h00;
        u_dut.u_if.u_imem.mem[122] = 8'h00;
        u_dut.u_if.u_imem.mem[123] = 8'h00;
        u_dut.u_if.u_imem.mem[124] = 8'h13;
        u_dut.u_if.u_imem.mem[125] = 8'h00;
        u_dut.u_if.u_imem.mem[126] = 8'h00;
        u_dut.u_if.u_imem.mem[127] = 8'h00;

        repeat (3) @(posedge clk);
        rst = 0;
    end

    always @(posedge clk) begin
        if (!rst && !sim_done) begin
            cycle_count = cycle_count + 1;

            if (if_instruction == 32'b0)
                zero_instr_streak = zero_instr_streak + 1;
            else
                zero_instr_streak = 0;

            if ((zero_instr_streak >= 5) && !pipeline_busy &&
                ((id_instruction == 32'b0) || (id_instruction == 32'h0000_0013))) begin
                sim_done = 1;
                check_results;
            end else if (cycle_count >= MAX_CYCLES) begin
                sim_done = 1;
                $display("WARNING: Reached max cycle limit (%0d)", MAX_CYCLES);
                check_results;
            end
        end
    end

    task check_results;
        begin
            for (i = 0; i < 32; i = i + 1) begin
                if (u_dut.u_id.u_regfile.registers[i] !== expected[i]) begin
                    $display("  MISMATCH x%0d: got %h, expected %h", i,
                             u_dut.u_id.u_regfile.registers[i], expected[i]);
                    errors = errors + 1;
                end
            end

            if (errors == 0)
                $display("PASS [Test 105] bonus_complex_program");
            else
                $display("FAIL [Test 105] bonus_complex_program (%0d register mismatches)", errors);
            $finish;
        end
    endtask
endmodule
