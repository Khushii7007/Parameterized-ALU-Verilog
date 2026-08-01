# Parameterized Arithmetic Logic Unit (ALU)

* About:-

I built this project to learn how an Arithmetic Logic Unit (ALU) works and to get more comfortable with Verilog HDL. The ALU is parameterized, which means the bit width can be changed without rewriting the whole design. For this project, I tested it with a 4-bit configuration.

The ALU performs basic arithmetic, logical, shift, and comparison operations. I also added status flags to check the result of each operation during simulation.

* Operations:-

 000  AND 
 001  OR 
 010  XOR 
 011  Addition 
 100  Subtraction 
 101  Left Shift 
 110  Right Shift 
 111  Less Than Comparison 

* Status Flags:-

The ALU generates these flags:

-> Carry
-> Zero
-> Negative
-> Overflow

* Tools Used:-

-> Verilog HDL
-> Xilinx Vivado
-> Vivado Simulator

* Files:-

-> 'parameterized_alu.v' – ALU design
-> 'parameterized_alu_tb.v' – Testbench used for simulation

* Simulation:-

I verified the design by writing a testbench and checking the outputs in the Vivado waveform. Different input combinations were tested to make sure each operation produced the expected result.


* What I Learned:-

Working on this project helped me understand:

-> Parameterized modules in Verilog
-> Combinational circuit design
-> Arithmetic and logical operations
-> Status flags like Carry, Zero, Negative, and Overflow
-> Writing testbenches
-> Debugging with Vivado waveforms

One part that took some time to understand was the difference between the Carry flag and the Overflow flag. Going through different test cases and checking the waveforms made the behavior much clearer.

* Future Improvements:-

I would like to add a few more operations in the future, such as multiplication, division, and rotate operations. I also plan to implement this design on an FPGA board.

~ Author

Khushi
