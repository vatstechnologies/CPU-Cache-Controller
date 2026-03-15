module cache_controller(
  input clk,
  input reset , 
  input [31:0] cpu_addr,
  input [31:0] mem_data,
  input mem_ready,
  
  output reg mem_read,
  output reg[31:0] data_out,
  output reg hit
);
  
  parameter IDLE = 0 , COMPARE = 1 , MISS = 2 , REFILL = 3; 
  reg [1:0] state ;
  
  wire[19:0] tag = cpu_addr[31:12];
  wire[7:0] index = cpu_addr[11:4] ;
  
  always @(posedge clk or posedge reset)
    begin
      if(reset)
        state <= IDLE;
      else begin
        case (state)
          
          IDLE :
            state <= COMPARE;
          COMPARE : 
            if(hit) 
              state <= IDLE ;
          else 
            state <= MISS;
          
          MISS : 
            state <= REFILL;
          REFILL : 
            if (mem_ready)
              state <= IDLE;
        endcase
      end
    end
endmodule
