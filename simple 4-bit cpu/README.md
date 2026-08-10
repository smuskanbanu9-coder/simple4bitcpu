# Simple 4-bit CPU using Verilog

## Overview

This project implements a simple 4-bit CPU using Verilog HDL.

The CPU demonstrates the basic operation of a processor:

- Fetch instruction
- Decode instruction
- Execute instruction
- Update Program Counter
- Store results in the accumulator

## Features

- 4-bit data width
- 4-bit instruction
- 4-bit accumulator
- 4-bit Program Counter
- 16 x 4-bit memory
- Basic arithmetic operations
- HALT instruction
- Verilog testbench
- VCD waveform simulation

## Instruction Set

| Opcode | Instruction | Description |
|-------|-------------|-------------|
| 0000 | NOP | No operation |
| 0001 | LOAD | Load immediate value |
| 0010 | ADD | Add immediate value |
| 0011 | SUB | Subtract immediate value |
| 0100 | STORE | Store accumulator |
| 1111 | HALT | Stop CPU |

## Example Program

LOAD 5
ADD 3
SUB 2
HALT

Expected result:

5 + 3 - 2 = 6

## Simulation

Compile:

iverilog -o cpu_sim cpu_4bit.v cpu_4bit_tb.v

Run:

vvp cpu_sim

View waveform:

gtkwave waveform.vcd

## Expected Output

Accumulator = 6
PC = 7
HALTED = 1

## Tools

- Verilog HDL
- Icarus Verilog
- GTKWave
- GitHub