module ex_mem(
input logic clk,rst_n,
input logic [31:0] alu_result_in,rs2_in,
input logic [4:0] rd_in,
output logic [31:0] alu_result_out,rs2_out,
output logic [4:0] rd_out);
always_ff @(posedge clk or negedge rst_n) begin
 if(!rst_n) begin alu_result_out<=0;rs2_out<=0;rd_out<=0; end
 else begin alu_result_out<=alu_result_in;rs2_out<=rs2_in;rd_out<=rd_in; end
end
endmodule
