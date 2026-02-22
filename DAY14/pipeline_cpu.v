module pipeline_cpu (
    input clk,
    input reset,
    output reg [7:0] ACC
);

    // Program Counter
    reg [3:0] PC;

    // Instruction Memory
    reg [7:0] program [0:15];

    // Pipeline Registers
    reg [7:0] IF_IR;   // Fetch stage register
    reg [7:0] EX_IR;   // Execute stage register

    // Decode fields
    wire [3:0] opcode = EX_IR[7:4];
    wire [3:0] operand = EX_IR[3:0];

    // Opcodes
    parameter ADD  = 4'b0001;
    parameter SUB  = 4'b0010;

    initial begin
        program[0] = 8'b0001_0011; // ADD 3
        program[1] = 8'b0010_0001; // SUB 1
        program[2] = 8'b0001_0010; // ADD 2
    end

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            PC <= 0;
            ACC <= 0;
            IF_IR <= 0;
            EX_IR <= 0;
        end else begin

            // -------- STAGE 1 : FETCH --------
            IF_IR <= program[PC];
            PC <= PC + 1;

            // -------- PIPELINE SHIFT --------
            EX_IR <= IF_IR;

            // -------- STAGE 2 : EXECUTE --------
            case(opcode)
                ADD: ACC <= ACC + operand;
                SUB: ACC <= ACC - operand;
            endcase

        end
    end

endmodule