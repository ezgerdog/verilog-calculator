# Calculator Using Verilog

A finite state machine-based calculator designed in Verilog HDL.

The calculator receives 8-bit input values through `dataIn` and processes arithmetic operations when the `validIn` signal is active. The result is displayed through the 8-bit `ledOut` output.

## Features

- 8-bit input and output
- Finite State Machine control
- Addition
- Subtraction
- Multiplication
- Increment
- Decrement
- Square operation
- Verilog testbench for simulation
- Clock-based sequential operation

## Supported Operations

The calculator uses operation codes entered through `dataIn`.

| Operation Code | Operation | Description |
|---:|---|---|
| `0` | Addition | Adds two input values |
| `1` | Subtraction | Subtracts the second value from the first |
| `2` | Multiplication | Multiplies two input values |
| `3` | Increment | Adds 1 to the first value |
| `4` | Decrement | Subtracts 1 from the first value |
| `5` | Square | Multiplies the first value by itself |

## Inputs and Outputs

### Inputs

- `clk`: Clock signal
- `rst`: Reset input
- `validIn`: Indicates that the value on `dataIn` is valid
- `dataIn[7:0]`: Carries numbers and operation codes

### Output

- `ledOut[7:0]`: Displays the result of the selected operation

## Finite State Machine

The calculator operates using three states.

### State 0 — First Number Input

The calculator waits for `validIn` to become active.

When a valid input is received, the value on `dataIn` is stored as the first number.

### State 1 — Operation Selection

The next valid input is interpreted as an operation code.

For binary operations such as addition, subtraction, and multiplication, the calculator moves to State 2.

For single-value operations such as increment, decrement, and square, the result is calculated immediately.

### State 2 — Second Number Input

The calculator receives the second number and performs the previously selected binary operation.

After calculating the result, the system returns to State 0.

## Example Operation Sequence

To calculate:

```text
15 × 3
```

The inputs are provided in this order:

```text
First input: 15
Operation code: 2
Second input: 3
```

The result is:

```text
ledOut = 45
```

## Project Files

```text
Calculator-Using-Verilog/
├── calculator.v
├── testbench_calculator.v
├── .gitattributes
└── README.md
```

### `calculator.v`

Contains the main calculator module, arithmetic logic, registers, and finite state machine.

### `testbench_calculator.v`

Contains the simulation testbench. It generates the clock signal, provides sample input values (15 × 3), checks that the output is 45, prints PASS or FAIL and ends the simulation.

## Running the Simulation

The project can be simulated using tools such as:

- Icarus Verilog
- ModelSim
- QuestaSim
- Vivado Simulator

### Using Icarus Verilog

Compile the source and testbench files:

```bash
iverilog -o calculator_sim calculator.v testbench_calculator.v
```

Run the simulation:

```bash
vvp calculator_sim
```

Expected output:

```text
PASS: 15 * 3 = 45
```

## Technologies

- Verilog HDL
- Digital Logic Design
- Finite State Machines
- Register Transfer Logic
- Hardware Simulation

## Current Limitations

- The output is limited to 8 bits.
- Arithmetic overflow is not detected.
- Signed numbers are not supported.
- Division is not implemented.
- The reset input is currently not used inside the calculator logic.
- The testbench does not automatically report pass or fail results.

## Possible Improvements

- Add division support
- Add signed number operations
- Add overflow and underflow detection
- Implement reset behavior
- Add automated testbench checks
- Generate waveform output
- Add FPGA button and switch controls
- Display results using seven-segment displays
- Support additional mathematical operations

## Author

Developed by **Ezgi Erdoğan**

GitHub: [ezgerdog](https://github.com/ezgerdog)
