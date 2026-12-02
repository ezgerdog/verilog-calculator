`timescale 1ns / 1ps
 
module tb_calculator();

    reg clk = 0;
    always #5 clk = !clk;

    reg validIn;
    reg [7:0] dataIn;
    wire [7:0] ledOut;
    
    initial begin
        validIn = 0;
        dataIn = 0;
        #100;
        validIn = 1;
        dataIn = 15;
        @(posedge clk);
        #100;
        validIn = 1;
        dataIn = 15;
        @(posedge clk);
         validIn = 1;
        dataIn = 2;
        @(posedge clk);
       validIn = 1;
        dataIn = 3;
        @(posedge clk);
        validIn = 0;
        dataIn = 0;
        @(posedge clk);

        // Sequence above: num1 = 15, op = 2 (multiply), operand = 3 -> expect 45
        repeat (3) @(posedge clk);
        if (ledOut == 8'd45)
            $display("PASS: 15 * 3 = %0d", ledOut);
        else
            $display("FAIL: expected 45, got %0d", ledOut);
        $finish;
    end
    
    
    calculator calculatorInst(
        .clk(clk),
        .rst(1'b0),
        .validIn(validIn),
        .dataIn(dataIn),
        .ledOut(ledOut)
    );

endmodule
