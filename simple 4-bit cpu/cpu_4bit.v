module cpu_4bit (
    input clk,
    input reset,
    output reg [3:0] accumulator,
    output reg [3:0] pc,
    output reg [3:0] ir,
    output reg halted
);

    reg [3:0] memory [0:15];

    reg [1:0] state;

    localparam FETCH  = 2'b00;
    localparam EXECUTE = 2'b01;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            accumulator <= 4'b0000;
            pc <= 4'b0000;
            ir <= 4'b0000;
            halted <= 1'b0;
            state <= FETCH;
        end
        else if (!halted) begin

            case (state)

                FETCH: begin
                    ir <= memory[pc];
                    pc <= pc + 1'b1;
                    state <= EXECUTE;
                end

                EXECUTE: begin
                    case (ir)

                        4'b0000: begin
                            // NOP
                        end

                        4'b0001: begin
                            // LOAD immediate value
                            accumulator <= memory[pc];
                            pc <= pc + 1'b1;
                        end

                        4'b0010: begin
                            // ADD immediate value
                            accumulator <= accumulator + memory[pc];
                            pc <= pc + 1'b1;
                        end

                        4'b0011: begin
                            // SUB immediate value
                            accumulator <= accumulator - memory[pc];
                            pc <= pc + 1'b1;
                        end

                        4'b0100: begin
                            // STORE
                            memory[memory[pc]] <= accumulator;
                            pc <= pc + 1'b1;
                        end

                        4'b1111: begin
                            // HALT
                            halted <= 1'b1;
                        end

                        default: begin
                            // Unknown instruction
                        end

                    endcase

                    state <= FETCH;
                end

            endcase
        end
    end

endmodule