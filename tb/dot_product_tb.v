module dot_prod_tb;

    reg clk;
    reg rst;
    reg [7:0] a0;
    reg [7:0] a1;
    reg [7:0] a2;
    reg [7:0] a3;
    reg [7:0] b0;
    reg [7:0] b1;
    reg [7:0] b2;
    reg [7:0] b3; 
    wire [17:0] result;

    always #5 clk = ~clk;

    dot_prod dut (
        .clk(clk),
        .rst(rst),
        .a0(a0),
        .a1(a1),
        .a2(a2),
        .a3(a3),
        .b0(b0),
        .b1(b1),
        .b2(b2),
        .b3(b3),
        .result(result)
    );

    initial begin
        $dumpfile("sim/dot_product.vcd");
        $dumpvars(0, dot_prod_tb);
        clk = 0; 
        rst = 1;
        #10;
        rst = 0;
        a0 <= 1;
        a1 <= 2;
        a2 <= 3;
        a3 <= 4;
        b0 <= 1;
        b1 <= 2;
        b2 <= 3;
        b3 <= 4;
        #10;
        $display("Result: %0d (expected 30)", result);
        a0 <= 1;
        a1 <= 1;
        a2 <= 2;
        a3 <= 2;
        b0 <= 1;
        b1 <= 1;
        b2 <= 2;
        b3 <= 2;
        #10;
        $display("Result: %0d (expected 10)", result);
        $finish;
    end

endmodule

