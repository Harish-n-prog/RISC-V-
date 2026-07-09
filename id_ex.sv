module id_ex(
input logic clk,rst_n,flush,
input logic [31:0] pc_in,rs1_in,rs2_in,imm_in,
input logic [4:0] rd_in,
output logic [31:0] pc_out,rs1_out,rs2_out,imm_out,
output logic [4:0] rd_out);
always_ff @(posedge clk or negedge rst_n) begin
 if(!rst_n||flush) begin pc_out<=0;rs1_out<=0;rs2_out<=0;imm_out<=0;rd_out<=0; end
 else begin pc_out<=pc_in;rs1_out<=rs1_in;rs2_out<=rs2_in;imm_out<=imm_in;rd_out<=rd_in; end
end
endmodule
