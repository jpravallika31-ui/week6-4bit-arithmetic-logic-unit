# Week 6: Multi-Operation Arithmetic Logic Unit (4-Bit ALU)

## Project Overview
This project implements a 4-bit Arithmetic Logic Unit (ALU) using Verilog HDL. It supports eight arithmetic and logical operations selected through a 3-bit opcode.

## 1. Supported Operations

| Opcode | Operation | Description |
|---|---|---|
| 000 | ADD | Addition |
| 001 | SUB | Subtraction |
| 010 | AND | Bitwise AND |
| 011 | OR | Bitwise OR |
| 100 | XOR | Bitwise XOR |
| 101 | NOT | Bitwise NOT |
| 110 | Shift Left | Left shift |
| 111 | Shift Right | Right shift |

## 2. Status Flags

- **Zero Flag:** Set when the ALU result is zero.
- **Carry Flag:** Indicates arithmetic carry, subtraction borrow, or shifted-out bit.
- **Negative Flag:** Represents the most significant bit of the result.

## 3. Testbench Verification

The testbench verifies all eight operations and important boundary conditions:

- Addition: 5 + 3
- Subtraction: 9 - 4
- Bitwise AND, OR, XOR and NOT
- Shift Left and Shift Right
- Overflow: 15 + 1
- Underflow: 0 - 1
- Zero result: 5 - 5

## 4. Simulation Tools

- EDA Playground
- Icarus Verilog
- EPWave
- VCD waveform generation

## 5. Project Files

| File | Description |
|---|---|
| `design.sv` | 4-bit ALU design |
| `testbench.sv` | ALU verification testbench |
| `week6_waveform.png` | Simulation waveform |
| `README.md` | Project documentation |

## 6. Learning Outcomes

- Understanding ALU architecture
- Implementing arithmetic and logical operations
- Opcode decoding using case statements
- Generating and verifying status flags
- Testing overflow, underflow and zero conditions
- Simulation and waveform analysis# week6-4bit-arithmetic-logic-unit
Week 6 HDL project implementing a 4-bit Arithmetic Logic Unit (ALU) with eight arithmetic and logical operations, status flags, and testbench verification using Verilog HDL.
