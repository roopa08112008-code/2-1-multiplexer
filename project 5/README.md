# 2:1 Multiplexer using Verilog HDL

## 📌 Project Title

**Design and Simulation of a 2:1 Multiplexer using Verilog HDL**

## 📖 Introduction

A **Multiplexer (MUX)** is a combinational digital circuit that selects one input from multiple inputs and sends the selected input to a single output.

A **2:1 Multiplexer** has:

* 2 data inputs
* 1 select input
* 1 output

The select input determines which data input appears at the output.

## 🔹 Inputs and Output

| Signal | Description  |
| ------ | ------------ |
| `I0`   | Input 0      |
| `I1`   | Input 1      |
| `S`    | Select input |
| `Y`    | Output       |

## 🔹 Block Diagram

```text
                 ┌───────────────┐
       I0 ──────►│               │
                 │               │
       I1 ──────►│    2:1 MUX    ├──────► Y
                 │               │
        S ──────►│ Select Input  │
                 │               │
                 └───────────────┘
```

## 🔹 Working Principle

The select line `S` controls the output.

### When S = 0

Input `I0` is selected.

```text
Y = I0
```

### When S = 1

Input `I1` is selected.

```text
Y = I1
```

## 🔹 Boolean Expression

The Boolean expression of a 2:1 Multiplexer is:

```text
Y = S'I0 + SI1
```

In Verilog:

```verilog
assign Y = (~S & I0) | (S & I1);
```

## 🔹 Truth Table

| I0 | I1 |  S |  Y |
| -: | -: | -: | -: |
|  0 |  0 |  0 |  0 |
|  0 |  1 |  0 |  0 |
|  1 |  0 |  0 |  1 |
|  1 |  1 |  0 |  1 |
|  0 |  0 |  1 |  0 |
|  0 |  1 |  1 |  1 |
|  1 |  0 |  1 |  0 |
|  1 |  1 |  1 |  1 |

## 💻 Verilog Code

The design is implemented in `mux_2to1.v`.

```verilog
module mux_2to1 (
    input I0,
    input I1,
    input S,
    output Y
);

assign Y = (~S & I0) | (S & I1);

endmodule
```

## 🧪 Testbench

The testbench is implemented in `mux_2to1_tb.v`.

It tests all **8 possible combinations** of the two inputs and select line.

The output is displayed using the `$display` statement.

## 📊 Expected Simulation Output

```text
==================================
       2:1 MULTIPLEXER TEST
==================================
I0  I1  S  |  Y
----------------
0   0   0  |  0
0   1   0  |  0
1   0   0  |  1
1   1   0  |  1
0   0   1  |  0
0   1   1  |  1
1   0   1  |  0
1   1   1  |  1
----------------
Simulation completed successfully.
```

## 🛠️ Tools Used

* Verilog HDL
* Icarus Verilog
* GTKWave
* GitHub

## ▶️ How to Run the Simulation

### Step 1: Compile the Verilog files

```bash
iverilog -o mux_sim mux_2to1.v mux_2to1_tb.v
```

### Step 2: Run the simulation

```bash
vvp mux_sim
```

The expected output will be displayed in the terminal.

## 📁 Project Structure

```text
2-to-1-Multiplexer/
│
├── README.md
├── mux_2to1.v
├── mux_2to1_tb.v
└── simulation_output.txt
```

## 🎯 Objectives

1. Understand the working principle of a 2:1 Multiplexer.
2. Design a 2:1 Multiplexer using Verilog HDL.
3. Develop a Verilog testbench.
4. Test all possible input combinations.
5. Verify the simulation output with the truth table.
6. Learn how to organize and document a Verilog project on GitHub.

## ✅ Result

The **2:1 Multiplexer** was successfully designed using Verilog HDL.

All possible input combinations were tested using the testbench. The simulation output matches the expected truth table.

## 📚 Applications

Multiplexers are commonly used in:

* Data selection
* Digital communication systems
* CPU and microprocessor systems
* Data routing
* Control systems
* Digital logic circuits

## 👨‍💻 Author

**Your Name**

## 📜 License

This project is created for educational and academic purposes.
