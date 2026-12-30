# Task 02: Write Verilog

Swynex Technologies VLSI Design Internship - Task 02.

I wrote the Verilog code for the digital controller logic from Task 01 using `practice-data.csv`. All data is synthetic practice data.

## Files
* `practice-data (1).csv` - original input (16 rows)
* `data-dictionary (1).csv` - field details
* `validation-template (1).csv` - blank template
* `digital_controller.v` - Verilog module
* `tb_digital_controller.v` - testbench for all 16 rows and missing input
* `validation-results.csv` - test log
* `README.md` - task notes

## Logic Used
From Task 01, the output is 1 only when `reset=0`, `enable=1`, `input_a=1`, and `input_b=1`.

```text
out = (~reset) & enable & input_a & input_b