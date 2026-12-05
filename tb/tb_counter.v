`timescale 1ns/1ps

module counter_tb;
    reg        clk   = 0;
    reg        reset = 1;
    wire [3:0] count;

    // Device under test
    counter uut (
        .clk   (clk),
        .reset (reset),
        .count (count)
    );

    // 10 ns clock period
    always #5 clk = ~clk;

    initial begin
        $monitor("time=%0t ns  reset=%b  count=%d", $time, reset, count);

        #12  reset = 0;   // release reset and start counting
        #200 reset = 1;   // apply reset during counting
        #20  reset = 0;   // resume from 0
        #40  $finish;     // ends at 272 ns
    end
endmodule
