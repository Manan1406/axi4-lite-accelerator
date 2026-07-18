module dot_prod(
    input logic [7:0] a0,
    input logic [7:0] a1,
    input logic [7:0] a2,
    input logic [7:0] a3,
    input logic [7:0] b0,
    input logic [7:0] b1,
    input logic [7:0] b2,
    input logic [7:0] b3,
    input logic rst,
    input logic clk,
    output logic [17:0] result
);

always @(posedge clk) begin
    if(rst) begin
        result <= 0;
    end else begin
        result <= (a0 * b0) + (a1 * b1) + (a2 * b2) + (a3 * b3);
    end
end

endmodule