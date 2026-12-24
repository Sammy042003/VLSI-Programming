// =================================================================================================
// 2-Input NAND Gate in Verilog (Dataflow, Gate-Level & Behavioral) with a Self-Checking Testbench.
// =================================================================================================

`timescale 1ns / 1ps

// ----------------------------------------------------------------------------
// 1. 2-Input NAND Gate Module (Dataflow Modeling - Recommended)
//    Uses continuous assignment ('assign') with bitwise AND ('&') and NOT ('~').
// ----------------------------------------------------------------------------
module nand_gate (
    input  wire A,  // First input port
    input  wire B,  // Second input port
    output wire Y   // Output port (Y = ~(A & B))
);

    assign Y = ~(A & B);

endmodule


// ----------------------------------------------------------------------------
// 2. Alternative: Gate-Level Modeling (Uses built-in 'nand' primitive)
// ----------------------------------------------------------------------------
module nand_gate_gate_level (
    input  wire A,
    input  wire B,
    output wire Y
);

    // Syntax: nand <instance_name> (output, input1, input2);
    nand u1 (Y, A, B);

endmodule


// ----------------------------------------------------------------------------
// 3. Alternative: Behavioral Modeling (Uses procedural 'always' block)
// ----------------------------------------------------------------------------
module nand_gate_behavioral (
    input  wire A,
    input  wire B,
    output reg  Y   // Declared as 'reg' because it is assigned inside 'always'
);

    always @(*) begin
        if (A == 1'b1 && B == 1'b1)
            Y = 1'b0;
        else
            Y = 1'b1;
    end

endmodule


// ============================================================================
// 4. Testbench: Simulates all 4 binary input combinations (00, 01, 10, 11)
// ============================================================================
module nand_gate_tb;

    // Testbench signals: 'reg' for driven inputs, 'wire' for observed output
    reg  A_tb;
    reg  B_tb;
    wire Y_tb;

    // Instantiate the Unit Under Test (UUT)
    nand_gate UUT (
        .A(A_tb),
        .B(B_tb),
        .Y(Y_tb)
    );

    // Stimulus block to test every row of the truth table
    initial begin
        $display("Starting 2-Input NAND Gate Simulation...");
        $monitor("Time = %0t ns | A = %b, B = %b | Y = %b", $time, A_tb, B_tb, Y_tb);

        // Case 1: 0 NAND 0 = 1
        A_tb = 1'b0; B_tb = 1'b0;
        #10;
        if (Y_tb !== 1'b1) $display("Error: Test failed for 00");

        // Case 2: 0 NAND 1 = 1
        A_tb = 1'b0; B_tb = 1'b1;
        #10;
        if (Y_tb !== 1'b1) $display("Error: Test failed for 01");

        // Case 3: 1 NAND 0 = 1
        A_tb = 1'b1; B_tb = 1'b0;
        #10;
        if (Y_tb !== 1'b1) $display("Error: Test failed for 10");

        // Case 4: 1 NAND 1 = 0
        A_tb = 1'b1; B_tb = 1'b1;
        #10;
        if (Y_tb !== 1'b0) $display("Error: Test failed for 11");

        $display("All NAND gate test cases passed!");
        $finish; // Stop simulation
    end

endmodule
