module reg_file_tb;
    logic clk;
    logic rst;
    logic write_en;
    logic [31:0] write_data; 
    logic [31:0] write_addr ;
    logic [31:0] read_addr;
    logic done;
    logic [17:0] result;
    logic [31:0] read_data;
    logic [7:0] a0, a1, a2, a3, b0, b1, b2, b3;
    logic start;

    always #5 clk = ~ clk;

    reg_file dut (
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
        .write_en(write_en),
        .write_data(write_data),
        .write_addr(write_addr),
        .read_addr(read_addr),
        .done(done),
        .start(start),
        .read_data(read_data),
        .result(result)
    );

    initial begin

        $dumpfile("sim/reg_file.vcd");
        $dumpvars(0, reg_file_tb);

        clk = 0;
        rst = 1;
        write_en = 0;
        write_addr = 0;
        write_data = 0;
        read_addr = 0;
        done = 0;
        result = 0;
        #10;
        rst = 0;
        write_en = 1;
        write_addr = 32'h08;
        write_data = 32'd4;
        #10;
        write_addr = 32'h0C;
        write_data = 32'd5;
        #10;
        write_addr = 32'h10;
        write_data = 32'd6;
        #10;
        write_addr = 32'h14;
        write_data = 32'd7;
        #10;
        write_addr = 32'h18;
        write_data = 32'd7;
        #10;
        write_addr = 32'h1C;
        write_data = 32'd8;
        #10;
        write_addr = 32'h20;
        write_data = 32'd9;
        #10;
        write_addr = 32'h24;
        write_data = 32'd10;
        #10;
        write_addr = 32'h00;
        write_data = 32'd1;
        #10;
        #10;
        done = 1;
        result = 18'd192;
        #10;
        done = 0;
        #10;
        read_addr = 32'h04;
        #10;
        $display("STATUS: %0d (expected 1)", read_data);
        read_addr = 32'h28;
        #10;
        $display("RESULT: %0d (expected 192)", read_data);
        $finish;
    end    

endmodule