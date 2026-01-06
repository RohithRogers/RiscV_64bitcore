module if_stage (
    input        clk,
    input        reset,
    input        pc_write,
    input [63:0] pc_next,

    output [63:0] pc_out,
    output [31:0] instr_out
);
    pc u_pc (
        .clk(clk),
        .rst(reset),
        .pc_write_en(pc_write),
        .pc_next(pc_next),
        .pc(pc_out)
    );

    instruction_mem u_instr_mem (
        .pc(pc_out),
        .instr(instr_out)
    );
endmodule
