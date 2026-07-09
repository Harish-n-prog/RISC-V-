module pc #(parameter ADDR_WIDTH=32)(input logic clk,rst_n,stall,input logic [ADDR_WIDTH-1:0] pc_next,output logic [ADDR_WIDTH-1:0] pc_out);
always_ff @(posedge clk or negedge rst_n) begin if(!rst_n) pc_out<='0; else if(!stall) pc_out<=pc_next; end
endmodule
