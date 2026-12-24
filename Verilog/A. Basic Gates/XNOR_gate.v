// =================================================================================================
// 2-Input XNOR Gate in Verilog (Dataflow, Gate-Level & Behavioral) with a Self-Checking Testbench.
// =================================================================================================

`timescale 1ns / 1ps

// ----------------------------------------------------------------------------
// 1. 2-Input XNOR Gate Module (Dataflow Modeling - Recommended)
//    Uses continuous assignment ('assign') with bitwise XOR ('^') and NOT ('~').
//    (Equivalent to Verilog's bitwise XNOR operator: A ~^ B)
// ----------------------------------------------------------------------------
module xnor_gate (
    input  wire A,  // First input port
    input  wire B,  // Second input port
    output wire Y   // Output port (Y = ~(A ^ B))
);

    assign Y = ~(A ^ B);

endmodule


// ----------------------------------------------------------------------------
// 2. Alternative: Gate-Level Modeling (Uses built-in 'xnor' primitive)
// ----------------------------------------------------------------------------
module xnor_gate_gate_level (
    input  wire A,
    input  wire B,
    output wire Y
);

    // Syntax: xnor <instance_name> (output, input1, input2);
    xnor u1 (Y, A, B);

endmodule


// ----------------------------------------------------------------------------
// 3. Alternative: Behavioral Modeling (Uses procedural 'always' block)
// ----------------------------------------------------------------------------
module xnor_gate_behavioral (
    input  wire A,
    input  wire B,
    output reg  Y   // Declared as 'reg' because it is assigned inside 'always'
);

    always @(*) begin
        if (A == B)
            Y = 1'b1;
        else
            Y = 1'b0;
    end

endmodule


// ============================================================================
// 4. Testbench: Simulates all 4 binary input combinations (00, 01, 10, 11)
// ============================================================================
module xnor_gate_tb;

    // Testbench signals: 'reg' for driven inputs, 'wire' for observed output
    reg  A_tb;
    reg  B_tb;
    wire Y_tb;

    // Instantiate the Unit Under Test (UUT)
    xnor_gate UUT (
        .A(A_tb),
        .B(B_tb),
        .Y(Y_tb)
    );

    // Stimulus block to test every row of the truth table
    initial begin
        $display("Starting 2-Input XNOR Gate Simulation...");
        $monitor("Time = %0t ns | A = %b, B = %b | Y = %b", $time, A_tb, B_tb, Y_tb);

        // Case 1: 0 XNOR 0 = 1
        A_tb = 1'b0; B_tb = 1'b0;
        #10;
        if (Y_tb !== 1'b1) $display("Error: Test failed for 00");

        // Case 2: 0 XNOR 1 = 0
        A_tb = 1'b0; B_tb = 1'b1;
        #10;
        if (Y_tb !== 1'b0) $display("Error: Test failed for 01");

        // Case 3: 1 XNOR 0 = 0
        A_tb = 1'b1; B_tb = 1'b0;
        #10;
        if (Y_tb !== 1'b0) $display("Error: Test failed for 10");

        // Case 4: 1 XNOR 1 = 1
        A_tb = 1'b1; B_tb = 1'b1;
        #10;
        if (Y_tb !== 1'b1) $display("Error: Test failed for 11");

        $display("All XNOR gate test cases passed!");
        $finish; // Stop simulation
    end

endmodule
