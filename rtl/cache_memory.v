module cache_memory(
      input clk, 
      input we, 
  input [7:0] index , 
  input [31:0] data_in,
  output reg [31:0] data_out
);
  
  reg [31:0] cache_data [0:255];
  always @(posedge clk) begin 
    if (we)
      cache_data[index] <= data_in;
    data_out <= cache_data[index];
  end
  
endmodule

module tag_memory(
  input clk,
  input we,
  input [7:0] index , 
  input [19:0] tag_in,
  output reg [19:0] tag_out,
  output reg valid
);
  reg [19:0] tag_array [0:255];
  reg valid_array [0:255];
  
  always @(posedge clk) begin
    if (we) begin 
      tag_array[index] <= tag_in;
      valid_array[index] <= 1'b1;
    end
    
    tag_out<= tag_array[index];
    valid <= valid_array[index];
  end
endmodule
