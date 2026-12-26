# Parameterized Arithmetic Logic Unit (ALU)

## 1. Project Overview

This project implements a parameterized Arithmetic Logic Unit (ALU) using Verilog HDL.

The ALU performs arithmetic, logical, shift and comparison operations. The design is parameterized, allowing the data width to be modified without rewriting the RTL code.

The design was tested using a 4-bit configuration.

## 2. Features

- Parameterized data width.
- Eight arithmetic and logical operations.
- Carry, Zero, Negative and Overflow status flags.
- Combinational RTL design.
- Testbench-based functional verification.

## 3. Supported Operations

| Opcode | Operation |
|:---:|---|
| 000 | AND |
| 001 | OR |
| 010 | XOR |
| 011 | Addition |
| 100 | Subtraction |
| 101 | Left Shift |
| 110 | Right Shift |
| 111 | Less Than Comparison |

## 4. Status Flags

The ALU generates four status flags:

- **Carry:** Indicates carry-out from arithmetic operations.
- **Zero:** Indicates whether the result is zero.
- **Negative:** Indicates a negative result.
- **Overflow:** Indicates signed arithmetic overflow.

## 5. Tools and Technologies

- Verilog HDL
- Xilinx Vivado
- Vivado Simulator

## 6. Design and Verification

The ALU was implemented using parameterized Verilog modules.

A dedicated testbench was developed to verify the functionality of different operations using various input combinations.

The output values and status flags were checked through Vivado simulation waveforms.

## 7. Learning Outcomes

Through this project, I gained experience in:

- Parameterized RTL design.
- Combinational circuit implementation.
- Arithmetic and logical operations.
- Status flag generation.
- Verilog testbench development.
- Functional verification and waveform debugging.

## 8. Future Improvements

- Add multiplication and division operations.
- Implement rotate operations.
- Explore FPGA implementation.

## 9. Author

**Khushi**

Electronics and Communication Engineering  
Birla Institute of Technology, Mesra (Deoghar Campus)

