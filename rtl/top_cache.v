
module top_cache(
  input clk,
  input reset , 
  input [31:0] cpu_addr,
  input [31:0] mem_data,
  input mem_ready,
  
  output [31:0] cpu_data
);
  wire [31:0] cache_data;
  wire[19:0] tag_out;
  wire valid;
  
  wire [19:0] tag = cpu_addr[31:12];
  wire [7:0] index = cpu_addr[11:4];
  
  cache_memory data_mem(
    .clk(clk),
    .we (mem_ready),
    .index(index),
    .data_in(mem_data),
    .data_out(cache_data)
  );
  
  tag_memory tag_mem(
    .clk(clk),
    .we(mem_ready),
    .index(index) , 
    .tag_in(tag),
    .tag_out(tag_out),
    .valid(valid)
  );
  
  assign cpu_data = cache_data;
endmodule
