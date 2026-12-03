
`timescale 1ns/1ps


module alu_tb;

reg [3:0] A, B;
reg [2:0] opcode;

wire [3:0] result;
wire zero_flag, carry_flag, negative_flag;

integer errors;

alu_4bit DUT (
.A(A),
.B(B),
.opcode(opcode),
.result(result),
.zero_flag(zero_flag),
.carry_flag(carry_flag),
.negative_flag(negative_flag)
);

task check_result;
input [3:0] expected_result;
input expected_carry;
begin
#10;
if (result !== expected_result ||
carry_flag !== expected_carry ||
zero_flag !== (expected_result == 4'b0000) ||
negative_flag !== expected_result[3]) begin

$display("FAIL: opcode=%b A=%h B=%h result=%h carry=%b",
opcode, A, B, result, carry_flag);
errors = errors + 1;
end
else begin
$display("PASS: opcode=%b A=%h B=%h result=%h carry=%b zero=%b negative=%b",
opcode, A, B, result, carry_flag,
zero_flag, negative_flag);
end
end
endtask

initial begin
errors = 0;

$dumpfile("week6.vcd");
$dumpvars(0, alu_tb);

$display("WEEK 6: 4-BIT ALU TESTING");

// ADD: 5 + 3 = 8
A = 4'd5; B = 4'd3; opcode = 3'b000;
check_result(4'd8, 1'b0);

// SUB: 9 - 4 = 5
A = 4'd9; B = 4'd4; opcode = 3'b001;
check_result(4'd5, 1'b0);

// AND: 1100 & 1010 = 1000
A = 4'b1100; B = 4'b1010; opcode = 3'b010;
check_result(4'b1000, 1'b0);

// OR: 1100 | 1010 = 1110
A = 4'b1100; B = 4'b1010; opcode = 3'b011;
check_result(4'b1110, 1'b0);

// XOR: 1100 ^ 1010 = 0110
A = 4'b1100; B = 4'b1010; opcode = 3'b100;
check_result(4'b0110, 1'b0);

// NOT: ~1010 = 0101
A = 4'b1010; B = 4'b0000; opcode = 3'b101;
check_result(4'b0101, 1'b0);

// Shift Left: 1001 > 1 = 0100
A = 4'b1001; B = 0; opcode = 3'b111;
check_result(4'b0100, 1'b1);

// Boundary: 15 + 1 = 16 (overflow)
A = 4'd15; B = 4'd1; opcode = 3'b000;
check_result(4'b0000, 1'b1);

// Boundary: 0 - 1 (borrow)
A = 4'd0; B = 4'd1; opcode = 3'b001;
check_result(4'b1111, 1'b1);

// Zero result: 5 - 5 = 0
A = 4'd5; B = 4'd5; opcode = 3'b001;
check_result(4'b0000, 1'b0);

// Additional ADD: 7 + 2 = 9
A = 4'd7; B = 4'd2; opcode = 3'b000;
check_result(4'd9, 1'b0);

if (errors == 0)
$display("ALL 12 TESTS PASSED!");
else
$display("TESTS FAILED: %0d errors", errors);

$finish;
end

endmodule
