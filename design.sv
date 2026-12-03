
`timescale 1ns/1ps

module alu_4bit (
    input  wire [3:0] A,
    input  wire [3:0] B,
    input  wire [2:0] opcode,
    output reg  [3:0] result,
    output reg        zero_flag,
    output reg        carry_flag,
    output reg        negative_flag
);

    reg [4:0] temp;

    always @(*) begin
        result = 4'b0000;
        carry_flag = 1'b0;
        temp = 5'b00000;

        case (opcode)

            3'b000: begin
                temp = {1'b0, A} + {1'b0, B};
                result = temp[3:0];
                carry_flag = temp[4];
            end

            3'b001: begin
                result = A - B;
                carry_flag = (A < B);
            end

            3'b010: begin
                result = A & B;
            end

            3'b011: begin
                result = A | B;
            end

            3'b100: begin
                result = A ^ B;
            end

            3'b101: begin
                result = ~A;
            end

            3'b110: begin
                result = A << 1;
                carry_flag = A[3];
            end

            3'b111: begin
                result = A >> 1;
                carry_flag = A[0];
            end

            default: begin
                result = 4'b0000;
                carry_flag = 1'b0;
            end

        endcase

        zero_flag = (result == 4'b0000);
        negative_flag = result[3];
    end

endmodule
