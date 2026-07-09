module branch_unit(
input logic branch,
input logic zero,
input logic [31:0] pc,
input logic [31:0] imm,
output logic take_branch,
output logic [31:0] branch_target);
assign take_branch=branch & zero;
assign branch_target=pc+imm;
endmodule
