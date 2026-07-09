module hazard_detection(
input logic id_ex_mem_read,
input logic [4:0] id_ex_rd,
input logic [4:0] if_id_rs1,if_id_rs2,
output logic stall);
always_comb begin
 stall=1'b0;
 if(id_ex_mem_read && (id_ex_rd!=0) &&
   ((id_ex_rd==if_id_rs1)||(id_ex_rd==if_id_rs2)))
   stall=1'b1;
end
endmodule
