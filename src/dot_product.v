module dot_prod(
    input wire [7:0] a0,
    input wire [7:0] a1,
    input wire [7:0] a2,
    input wire [7:0] a3,
    input wire [7:0] b0,
    input wire [7:0] b1,
    input wire [7:0] b2,
    input wire [7:0] b3,
    input wire rst,
    input wire clk,
    output reg [17:0] result
);

always @(posedge clk) begin
    if(rst) begin
        result <= 0;
    end else begin
        result <= (a0 * b0) + (a1 * b1) + (a2 * b2) + (a3 * b3);
    end
end

endmodule