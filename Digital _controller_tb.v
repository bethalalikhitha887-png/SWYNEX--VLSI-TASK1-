`timescale 1ns/1ps

module digital_controller_tb;

reg clk;
reg reset;
reg enable;
reg input_a;
reg input_b;

wire output_y;

integer i;
integer errors;

digital_controller dut (
    .clk(clk),
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .output_y(output_y)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Test procedure
initial begin
    errors = 0;

    $display("Time R E A B | Y");
    $monitor("%0t   %b %b %b %b | %b",
             $time, reset, enable, input_a,
             input_b, output_y);

    // Reset test
    reset = 1;
    enable = 0;
    input_a = 0;
    input_b = 0;

    @(posedge clk);
    #1;
    if (output_y !== 0)
        errors = errors + 1;

    // Test all 16 combinations
    for (i = 0; i < 16; i = i + 1) begin
        @(negedge clk);
        {reset, enable, input_a, input_b} = i;

        @(posedge clk);
        #1;

        if (output_y !==
            ((!reset) & enable & input_a & input_b)) begin
            errors = errors + 1;
            $display("FAIL at test %0d", i);
        end
    end

    if (errors == 0)
        $display("ALL 16 TESTS PASSED");
    else
        $display("FAILED TESTS = %0d", errors);

    $finish;
end

endmodule
