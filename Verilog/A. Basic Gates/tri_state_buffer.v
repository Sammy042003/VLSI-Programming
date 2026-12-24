// ========================================================================================================
// Active-High Tri-State Buffer in Verilog (Dataflow, Gate-Level & Behavioral) with Self-Checking Testbench
// ========================================================================================================

`timescale 1ns / 1ps

// ----------------------------------------------------------------------------
// 1. Tri-State Buffer Module (Dataflow Modeling - Recommended)
//    Uses continuous assignment ('assign') with the ternary operator ('?:').
//    Passes A to Y when EN = 1; outputs high-impedance ('z') when EN = 0.
// ----------------------------------------------------------------------------
module tri_state_buffer (
    input  wire A,   // Data input port
    input  wire EN,  // Active-high enable port
    output wire Y    // Output port (Y = A when EN=1, else 1'bz)
);

    assign Y = EN ? A : 1'bz;

endmodule


// ----------------------------------------------------------------------------
// 2. Alternative: Gate-Level Modeling (Uses built-in 'bufif1' primitive)
//    'bufif1' buffers input A to output Y when control EN is 1; else Y = z.
// ----------------------------------------------------------------------------
module tri_state_buffer_gate_level (
    input  wire A,
    input  wire EN,
    output wire Y
);

    // Syntax: bufif1 <instance_name> (output, data_input, enable_control);
    bufif1 u1 (Y, A, EN);

endmodule


// ----------------------------------------------------------------------------
// 3. Alternative: Behavioral Modeling (Uses procedural 'always' block)
// ----------------------------------------------------------------------------
module tri_state_buffer_behavioral (
    input  wire A,
    input  wire EN,
    output reg  Y    // Declared as 'reg' because it is assigned inside 'always'
);

    always @(*) begin
        if (EN == 1'b1)
            Y = A;
        else
            Y = 1'bz;
    end

endmodule


// ============================================================================
// 4. Testbench: Simulates all 4 (EN, A) combinations (00, 01, 10, 11)
// ============================================================================
module tri_state_buffer_tb;

    // Testbench signals: 'reg' for driven inputs, 'wire' for observed output
    reg  A_tb;
    reg  EN_tb;
    wire Y_tb;

    // Instantiate the Unit Under Test (UUT)
    tri_state_buffer UUT (
        .A(A_tb),
        .EN(EN_tb),
        .Y(Y_tb)
    );

    // Stimulus block to test disabled (high-Z) and enabled states
    initial begin
        $display("Starting Active-High Tri-State Buffer Simulation...");
        $monitor("Time = %0t ns | EN = %b, A = %b | Y = %b", $time, EN_tb, A_tb, Y_tb);

        // Case 1: Disabled (EN = 0, A = 0) -> Y = z
        EN_tb = 1'b0; A_tb = 1'b0;
        #10;
        if (Y_tb !== 1'bz) $display("Error: Test failed for EN=0, A=0");

        // Case 2: Disabled (EN = 0, A = 1) -> Y = z
        EN_tb = 1'b0; A_tb = 1'b1;
        #10;
        if (Y_tb !== 1'bz) $display("Error: Test failed for EN=0, A=1");

        // Case 3: Enabled (EN = 1, A = 0) -> Y = 0
        EN_tb = 1'b1; A_tb = 1'b0;
        #10;
        if (Y_tb !== 1'b0) $display("Error: Test failed for EN=1, A=0");

        // Case 4: Enabled (EN = 1, A = 1) -> Y = 1
        EN_tb = 1'b1; A_tb = 1'b1;
        #10;
        if (Y_tb !== 1'b1) $display("Error: Test failed for EN=1, A=1");

        $display("All Tri-State Buffer test cases passed!");
        $finish; // Stop simulation
    end

endmodule
