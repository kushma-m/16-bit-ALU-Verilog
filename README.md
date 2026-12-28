# 16-Bit ALU Design Using Verilog HDL

## Overview

This project implements a **16-bit Arithmetic Logic Unit (ALU)** using Verilog HDL. The ALU is designed using a modular architecture, where individual functional units perform arithmetic, logical, comparison, and shift operations.

The design uses a decoder to identify the selected operation and enable the corresponding functional unit. The outputs are registered using clock-triggered logic, with an active-low asynchronous reset.

The project was developed and simulated using **Xilinx Vivado 2023.2**.

## Features

- 16-bit input operands (A and B).
- 16 ALU operations.
- Signed arithmetic operations.
- 32-bit arithmetic output to accommodate multiplication results.
- Separate modules for arithmetic, logic, comparison, and shift operations.
- Decoder-based functional unit selection.
- Clock-synchronized registered outputs.
- Active-low asynchronous reset.
- Dedicated Verilog testbench with 28 test cases.

## ALU Operations

The ALU supports the following 16 operations, selected using the 4-bit `ALU_FUNC` control signal.

| ALU_FUNC | Operation | Description |
|:---:|---|---|
| 0000 | ADD | A + B |
| 0001 | SUB | A - B |
| 0010 | MUL | A × B |
| 0011 | DIV | A / B |
| 0100 | AND | A AND B |
| 0101 | OR | A OR B |
| 0110 | NAND | NOT (A AND B) |
| 0111 | NOR | NOT (A OR B) |
| 1000 | NOP | No operation |
| 1001 | EQUAL | A = B |
| 1010 | GREATER | A > B |
| 1011 | LESS | A < B |
| 1100 | A RIGHT SHIFT | A >> 1 |
| 1101 | A LEFT SHIFT | A << 1 |
| 1110 | B RIGHT SHIFT | B >> 1 |
| 1111 | B LEFT SHIFT | B << 1 |

## Architecture

The design follows a modular architecture consisting of a top-level module, a decoder, and four functional units.

### 1. ALU_TOP

The top-level module integrates all the functional units and manages the internal connections.

It receives the operands, operation code, clock, and reset signals. Based on the decoder output, it enables the appropriate functional unit and provides the corresponding output and status flag.

### 2. Decoder

The decoder uses the upper two bits of `ALU_FUNC` to select the functional unit.

| ALU_FUNC[3:2] | Selected Unit |
|:---:|---|
| 00 | Arithmetic Unit |
| 01 | Logic Unit |
| 10 | Comparison Unit |
| 11 | Shift Unit |

The lower two bits select the specific operation within the selected unit.

### 3. Arithmetic Unit

Performs four arithmetic operations:

- Addition
- Subtraction
- Multiplication
- Division

The inputs are 16-bit signed values, and the output is 32 bits wide.

### 4. Logic Unit

Performs four bitwise logical operations:

- AND
- OR
- NAND
- NOR

The output width is 16 bits.

### 5. Comparison Unit

Performs the following comparisons:

- Equality (A = B)
- Greater than (A > B)
- Less than (A < B)

The comparison result is represented using a 2-bit output.

### 6. Shift Unit

Performs four shift operations:

- Right shift A
- Left shift A
- Right shift B
- Left shift B

The shift output is 17 bits wide.

## Status Flags

Each functional unit generates an individual status flag to indicate whether it is enabled.

The 4-bit `Flags` output is arranged as:

`Flags = {Arith_Flag, Logic_Flag, CMP_Flag, Shift_Flag}`

| Flags | Selected Functional Unit |
|:---:|---|
| 1000 | Arithmetic |
| 0100 | Logic |
| 0010 | Comparison |
| 0001 | Shift |

Only the flag corresponding to the selected functional unit is asserted during a valid operation.

## Project File Structure

16-bit-ALU-Verilog/
│
└── ALU Design/
    │
    ├── sim_flow/
    │   └── ALU_TOP_TB.v
    │
    ├── sources_1/
    │   └── new/
    │       ├── ALU_TOP.v
    │       ├── ARITHMETIC_UNIT.v
    │       ├── CMP_UNIT.v
    │       ├── Decoder.v
    │       ├── LOGIC_UNIT.v
    │       └── SHIFT_UNIT.v
    │
    ├── README.md
    └── waveform.png

## Simulation and Verification

The design was simulated using **Xilinx Vivado 2023.2**.

A dedicated testbench (`ALU_TOP_TB.v`) was developed to verify all 16 ALU operations.

A total of **28 test cases** were used to verify the functionality of the design, including arithmetic calculations, logical operations, comparison conditions, and shift operations.

The testbench checks the output values and corresponding status flags to determine whether each operation passes or fails.

### Simulation Waveform

The following waveform shows the simulated ALU signals, including input operands, operation selection, clock, reset, functional outputs, and status flags.

![16-bit ALU Simulation Waveform](waveform.png)

## Tools and Technologies

- **Hardware Description Language:** Verilog HDL
- **Simulation and Design Tool:** Xilinx Vivado 2023.2
- **Verification:** Verilog Testbench
- **Version Control:** Git and GitHub

## Learning Outcomes

Through this project, the following concepts were explored:

- Modular RTL design using Verilog.
- Arithmetic and logical operations in digital systems.
- Decoder-based control and functional unit selection.
- Clocked sequential logic and asynchronous reset.
- Testbench development and functional verification.
- Simulation waveform analysis using Vivado.

## Future Improvements

- Add overflow and carry detection.
- Improve division-by-zero handling.
- Extend the testbench with additional boundary and signed-number test cases.
- Explore FPGA implementation and hardware validation.

## Author

**Kushma M**

Electronics and Communication Engineering

GitHub: [@kushma-m](https://github.com/kushma-m)
