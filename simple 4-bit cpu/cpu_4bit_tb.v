`timescale 1ns/1ps

module cpu_4bit_tb;

    reg clk;
    reg reset;

    wire [3:0] accumulator;
    wire [3:0] pc;
    wire [3:0] ir;
    wire halted;

    cpu_4bit uut (
        .clk(clk),
        .reset(reset),
        .accumulator(accumulator),
        .pc(pc),
        .ir(ir),
        .halted(halted)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin

        clk = 0;
        reset = 1;

        #10;
        reset = 0;

        // Program memory
        // LOAD 5
        uut.memory[0] = 4'b0001;
        uut.memory[1] = 4'b0101;

        // ADD 3
        uut.memory[2] = 4'b0010;
        uut.memory[3] = 4'b0011;

        // SUB 2
        uut.memory[4] = 4'b0011;
        uut.memory[5] = 4'b0010;

        // HALT
        uut.memory[6] = 4'b1111;

        #150;

        $display("================================");
        $display("      4-BIT CPU SIMULATION");
        $display("================================");
        $display("Accumulator = %d", accumulator);
        $display("PC          = %d", pc);
        $display("IR          = %b", ir);
        $display("HALTED      = %b", halted);
        $display("================================");

        $finish;
    end

    initial begin
        $dumpfile("waveform.vcd");
        $dumpvars(0, cpu_4bit_tb);
    end

endmodule