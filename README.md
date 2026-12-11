# Assignment 1: Numeric Data Inspector

## A. Project Overview

The Numeric Data Inspector is an assembly programming project developed using NASM x86-64 assembly language.

The purpose of this project is to demonstrate how different data types are stored in computer memory and how a processor performs arithmetic operations using registers and memory locations.

The program demonstrates:
- Declaration of byte, word, doubleword, and quadword variables.
- Data transfer using MOV and MOVZX instructions.
- Addition, subtraction, multiplication, and division.
- Signed arithmetic operations.
- Storing calculation results in memory.

## B. Environment and Program Structure

### Development Environment

The project uses the following environment:

- IDE: SASM
- Assembler: NASM
- Architecture: x86-64
- Assembly syntax: Intel (NASM)

### Program Structure

The program contains three main sections:

**1. .data**

This section stores initialized variables and constants.

**2. .bss**

This section reserves memory for results that will be calculated during program execution.

**3. .text**

This section contains the executable instructions of the program.

### Program Entry Point

The program starts at the `main` label, declared using `global main`.

The processor executes instructions beginning at this entry point.

### Registers and Memory

Registers are small, fast storage locations inside the CPU. They temporarily hold values used during calculations.

Memory stores variables and calculation results. The program transfers values between memory and registers using assembly instructions.

## C. Data Representation

### Declared Data Types

| Directive | Size | Description |
|---|---:|---|
| DB | 1 byte | Defines a byte |
| DW | 2 bytes | Defines a word |
| DD | 4 bytes | Defines a doubleword |
| DQ | 8 bytes | Defines a quadword |

### Selected Values

| Variable | Decimal | Hexadecimal |
|---|---:|---|
| byte_value | 42 | 0x2A |
| word_value | 4660 | 0x1234 |
| dword_value | 305419896 | 0x12345678 |
| qword_value | — | 0x1122334455667788 |

### Signed Integer Representation

The program uses a negative number:

`signed_number dq -37`

Negative integers are represented using the two's complement system.

For a 64-bit representation, -37 is:

`0xFFFFFFFFFFFFFFDB`

After adding 8, the result is -29:

`0xFFFFFFFFFFFFFFE3`

### Little-Endian Representation

The x86-64 architecture uses little-endian byte ordering.

The value of `qword_value` is:

`0x1122334455667788`

Its bytes are stored in memory in the following order:

`88 77 66 55 44 33 22 11`

The least significant byte is stored at the lowest memory address.

## D. Implementation and Results

### Data Transfer Instructions

The program uses MOV to transfer data between registers and memory.

MOVZX transfers a smaller value into a larger register and fills the remaining upper bits with zeros.

The program loads byte_value, word_value, dword_value, qword_value, first_number, and second_number into registers.

The loaded values are also stored in separate memory locations.

### Arithmetic Instructions

The program implements the following operations:

- ADD: Performs addition.
- SUB: Performs subtraction.
- IMUL: Performs signed multiplication.
- DIV: Performs unsigned division.
- XOR: Clears the RDX register before division.

### Calculation Results

| Operation | Expected Result | Actual Result |
|---|---:|---:|
| Addition (125 + 8) | 133 | 133 |
| Subtraction (125 - 8) | 117 | 117 |
| Multiplication (125 × 8) | 1000 | 1000 |
| Division (125 / 8) | Quotient: 15 | 15 |
| Division remainder | 5 | 5 |
| Signed addition (-37 + 8) | -29 | -29 |

The program stores each calculation result in a separate memory variable.

### Program Verification

The program was assembled and executed using SASM.

Screenshots demonstrating program execution and register and memory inspection will be included in the `docs/screenshots/` directory.

## E. Instructions to Assemble and Run

1. Open SASM IDE.
2. Select NASM as the assembler.
3. Configure the architecture to x86-64.
4. Open `numeric_inspector.asm`.
5. Click Build to assemble the program.
6. Click Run to execute the program.
7. Use the debugger and memory inspection tools to examine registers and stored values.

Source file: `src/numeric_inspector.asm`

## F. Reflection

During this assignment, I learned the basics of x86-64 assembly programming and how data is represented in computer memory. I learned how to declare different data types using NASM directives, transfer values between memory and registers, and perform arithmetic operations using assembly instructions.

I also learned about the relationship between registers, memory, and processor instructions. One of the challenges was configuring SASM and understanding how to inspect register and memory values. Unlike high-level programming languages, assembly language requires more direct control over the processor, registers, and memory. This assignment helped me better understand how a computer performs basic operations at a low level.

## Data Representation Analysis: 10 Questions

### 1. What is the difference between binary, decimal, and hexadecimal number systems?

Binary is a base-2 number system that uses 0 and 1.

Decimal is a base-10 number system that uses digits from 0 to 9.

Hexadecimal is a base-16 number system that uses digits from 0 to 9 and letters from A to F.

### 2. Convert 42 from decimal to binary and hexadecimal.

Decimal: 42

Binary: 101010

Hexadecimal: 2A

### 3. How many bits are contained in a byte, word, doubleword, and quadword?

- Byte: 8 bits.
- Word: 16 bits.
- Doubleword: 32 bits.
- Quadword: 64 bits.

### 4. What is the difference between signed and unsigned integers?

Unsigned integers represent only non-negative values.

Signed integers represent both positive and negative values.

### 5. How is a negative integer represented using two's complement?

A negative integer is represented by inverting all bits of its positive binary representation and adding 1.

This method allows the processor to perform arithmetic operations with negative numbers.

### 6. Why does x86-64 use little-endian byte ordering?

Little-endian stores the least significant byte at the lowest memory address.

For example, qword_value is stored as:

`88 77 66 55 44 33 22 11`

### 7. Explain the difference between a CPU register and a memory location.

A CPU register is a small and fast storage location inside the processor.

A memory location stores data in main memory. Registers are used for processing, while memory stores variables and results.

### 8. What happens when a value is loaded into a 64-bit register using MOVZX?

MOVZX copies a smaller value into a larger register and fills the remaining upper bits with zeros.

### 9. What is the difference between MOV and MOVZX?

MOV copies data from one location to another without performing zero extension.

MOVZX copies data from a smaller operand into a larger register and fills the upper bits with zeros.

### 10. What is the role of the instruction pointer and general-purpose registers in program execution?

The instruction pointer keeps track of the address of the next instruction to execute.

General-purpose registers temporarily store data and intermediate results used by the processor during program execution.
