SWYNEX VLSI Design Internship – Task 1

Digital Controller (Simulated) – Logic Specification

Project Overview

This project is part of the SWYNEX Technologies VLSI Design Internship, Task 1 – Specify Logic.

The objective is to define and implement the logic of a simulated Digital Controller using Verilog HDL, prepare a truth table, and validate the expected output behavior.

Objective

- Specify the digital controller logic.
- Develop the Boolean expression and truth table.
- Implement the logic using Verilog HDL.
- Create a testbench for functional verification.
- Document clock and reset assumptions.

Tools Used

- AMD Xilinx Vivado 2026.1
- Verilog HDL
- Behavioral Simulation

Input and Output Signals

Signal| Description
clk| Clock input
reset| Active-high synchronous reset
enable| Controller enable signal
input_a| First binary input
input_b| Second binary input
output_y| Registered output

Boolean Expression

The output logic is defined as:

Y_next = NOT(reset) AND enable AND input_a AND input_b

The output becomes HIGH only when reset is LOW and all three control/data inputs are HIGH.

Truth Table Summary

Reset| Enable| A| B| Output Y
0| 0| X| X| 0
0| 1| 0| X| 0
0| 1| 1| 0| 0
0| 1| 1| 1| 1
1| X| X| X| 0

X represents either 0 or 1.

Clock and Reset Assumptions

- The controller uses a single clock signal.
- Output updates on the positive edge of the clock.
- Reset is active-high and synchronous.
- When reset is asserted, output_y is cleared to 0 at the next rising clock edge.
- During normal operation, output_y captures the AND condition of enable, input_a, and input_b.
- Inputs are assumed to be stable around the active clock edge.

Project Files

File| Description
digital_controller.v| Main Verilog design
digital_controller_tb.v| Testbench for functional simulation
SWYNEX_Task1_Logic_Specification.docx| Logic specification report
SWYNEX_Task1_Truth_Table.csv| Truth table data
SWYNEX_Task1_Boxed_Truth_Table.pdf| Formatted truth table
practice-data.csv| Supplied practice dataset
data-dictionary.csv| Dataset field descriptions
validation-template.csv| Validation record template

Verification

The design is verified using a Verilog testbench.

The testbench:

- Generates a periodic clock.
- Applies reset.
- Tests all 16 combinations of the four binary inputs.
- Compares actual and expected output values.
- Tracks mismatches using an error counter.

The supplied practice dataset was checked against the specified Boolean rule, with 16 out of 16 records matching the expected output.

Limitations

- This is a fictional simulated practice project.
- No physical hardware implementation is included.
- Reset and clock behavior are documented design assumptions.
- The project does not represent a real client system.

Learning Outcomes

- Understanding digital logic specification.
- Writing Boolean expressions and truth tables.
- Implementing synchronous logic in Verilog HDL.
- Developing testbenches.
- Performing behavioral simulation using Vivado.
- Understanding basic functional verification.

Internship

SWYNEX Technologies
VLSI Design Internship – Task 1: Specify Logic
