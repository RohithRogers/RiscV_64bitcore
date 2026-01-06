module mem_stage (
    input        clk,
    input        mem_read,
    input        mem_write,
    input [63:0] addr,
    input [63:0] store_data,

    output [63:0] load_data
);
    data_mem u_data_mem (
        .clk        (clk),
        .mem_read  (mem_read),
        .mem_write (mem_write),
        .addr      (addr),
        .write_data(store_data),
        .read_data (load_data)
    );
endmodule
