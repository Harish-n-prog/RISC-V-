module mem_wb(
input logic clk,rst_n,
input logic [31:0] mem_data_in,alu_result_in,
input logic [4:0] rd_in,
output logic [31:0] mem_data_out,alu_result_out,
output logic [4:0] rd_out);
always_ff @(posedge clk or negedge rst_n) begin
 if(!rst_n) begin mem_data_out<=0;alu_result_out<=0;rd_out<=0; end
 else begin mem_data_out<=mem_data_in;alu_result_out<=alu_result_in;rd_out<=rd_in; end
end
endmodule
