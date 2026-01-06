module data_mem (
    input         clk,
    input         mem_read,
    input         mem_write,
    input  [63:0] addr,
    input  [63:0] write_data,
    output reg [63:0] read_data
);
    reg [63:0] mem [0:1023]; // 8KB memory (example)

    always @(posedge clk) begin
        if (mem_write) begin
            mem[addr[63:3]] <= write_data;
        end
    end

    always @(*) begin
        if (mem_read)
            read_data = mem[addr[63:3]];
        else
            read_data = 64'd0;
    end
    initial begin
        $readmemh("data.hex", mem);
    end

    
endmodule
