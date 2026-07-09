module register_file(
input logic clk,rst_n,
input logic [4:0] rs1,rs2,rd,
input logic [31:0] write_data,
input logic reg_write,
output logic [31:0] rs1_data,rs2_data);
logic [31:0] reg_mem[0:31];
integer i;
always_ff @(posedge clk or negedge rst_n) begin
 if(!rst_n) for(i=0;i<32;i++) reg_mem[i]<=32'd0;
 else if(reg_write && rd!=0) reg_mem[rd]<=write_data;
end
assign rs1_data=(rs1==0)?32'd0:reg_mem[rs1];
assign rs2_data=(rs2==0)?32'd0:reg_mem[rs2];
endmodule
