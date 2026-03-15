module cache_tb;

reg clk;
reg reset;
reg [31:0] cpu_addr;
reg [31:0] mem_data;
reg mem_ready;

wire [31:0] cpu_data;

top_cache uut(
    .clk(clk),
    .reset(reset),
    .cpu_addr(cpu_addr),
    .mem_data(mem_data),
    .mem_ready(mem_ready),
    .cpu_data(cpu_data)
);

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin

    $dumpfile("cache.vcd");
    $dumpvars(0, cache_tb);

    reset = 1;
    #10 reset = 0;

    cpu_addr = 32'h0000A010;
    mem_data = 32'hDEADBEEF;
    mem_ready = 1;

    #20;

    cpu_addr = 32'h0000A010;
    mem_ready = 0;

    #50;

    $finish;

end

endmodule
