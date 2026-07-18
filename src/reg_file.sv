module reg_file(
    input logic clk,
    input logic rst,
    input logic [31:0] write_data,
    input logic [31:0] write_addr,
    input logic [31:0] read_addr,
    output logic [31:0] read_data,
    input logic write_en,
    output logic [7:0] a0,
    output logic [7:0] a1,
    output logic [7:0] a2,
    output logic [7:0] a3,
    output logic [7:0] b0,
    output logic [7:0] b1,
    output logic [7:0] b2,
    output logic [7:0] b3,
    output logic start,
    input logic done,
    input logic [17:0] result
);

    reg ctrl;
    reg [17:0] result_reg;
    reg status;

    always @(posedge clk) begin
        if(rst) begin
            a0 <= 0; a1 <= 0; a2 <= 0; a3 <= 0;
            b0 <= 0; b1 <= 0; b2 <= 0; b3 <= 0;
            ctrl <= 0; status <= 0;
            result_reg <= 0; start <= 0;
        end else if(ctrl) begin
            start <= 1;
            ctrl <= 0;
        end else begin
            start <= 0;
            if(write_en) begin
                case(write_addr)
                    32'h00: ctrl <= write_data[0];
                    32'h08: a0 <= write_data[7:0];
                    32'h0C: a1 <= write_data[7:0];
                    32'h10: a2 <= write_data[7:0];
                    32'h14: a3 <= write_data[7:0];
                    32'h18: b0 <= write_data[7:0];
                    32'h1C: b1 <= write_data[7:0];
                    32'h20: b2 <= write_data[7:0];
                    32'h24: b3 <= write_data[7:0];
                endcase
            end
        end

        if(done) begin
            result_reg <= result;
            status <= 1;
        end
    end

    always @(*) begin
        case(read_addr)
            32'h00: read_data = {31'b0, ctrl};        
            32'h04: read_data = {31'b0, status};
            32'h08: read_data = a0;
            32'h0C: read_data = a1;
            32'h10: read_data = a2;
            32'h14: read_data = a3;
            32'h18: read_data = b0;
            32'h1C: read_data = b1;
            32'h20: read_data = b2;
            32'h24: read_data = b3;
            32'h28: read_data = result_reg;
            default: read_data = 32'h00000000;
        endcase
    end
endmodule