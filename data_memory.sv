module data_memory #(parameter DEPTH=256)(
input logic clk,
input logic mem_read,mem_write,
input logic [31:0] addr,
input logic [31:0] write_data,
output logic [31:0] read_data);
logic [31:0] mem[0:DEPTH-1];
always_ff @(posedge clk)
  if(mem_write) mem[addr[31:2]]<=write_data;
always_comb begin
  if(mem_read) read_data=mem[addr[31:2]];
  else read_data=32'd0;
end
endmodule
