`timescale 1ns/1ps

`include "src/top_pipeline.v"

module pipe_tb;

    reg clk;
    reg rst;
    integer cycles;
    integer zero_instr_count;
    integer f;
    integer i;

    // Instantiate Top Module
    top_pipeline dut (
        .clk(clk),
        .rst(rst)
    );

    // Clock Generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // 10ns period
    end

    // Reset and Initial Block
    initial begin
        // Initialize
        rst = 1;
        cycles = 0;
        zero_instr_count = 0;

        // Apply Reset
        #20;
        rst = 0;

        // Safety timeout
        #50000;
        $display("ERROR: Timeout reached.");
        write_registers_and_exit();
    end

    // Cycle counting and end detection
    always @(posedge clk) begin
        if (!rst) begin
            cycles = cycles + 1;

            if (dut.if_instruction == 32'h00000000) begin
                zero_instr_count = zero_instr_count + 1;
            end else begin
                zero_instr_count = 0;
            end

            // We wait until 1 zero instruction is fetched 
            // since the TA provided 4 dummy NOPs to perfectly drain the pipeline.
            if (zero_instr_count == 1) begin
                $display("Simulation complete.");
                write_registers_and_exit();
            end
        end
    end

    task write_registers_and_exit;
        begin
            f = $fopen("register_file.txt", "w");
            if (f) begin
                for (i = 0; i < 32; i = i + 1) begin
                    $fdisplay(f, "%016x", dut.u_id.u_regfile.registers[i]);
                end
                // The python script wants cycle count on line 33
                $fdisplay(f, "%0d", cycles);
                $fclose(f);
            end else begin
                $display("ERROR: Could not open register_file.txt");
            end
            $display("Cycle count: %0d", cycles);
            $finish;
        end
    endtask

endmodule
