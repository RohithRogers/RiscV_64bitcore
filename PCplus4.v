module PCgen (
    input  [63:0] pc,
    input  [63:0] jalr_target,
    input  [63:0] jal_target,
    input  [63:0] branch_target,
    input         jalr,
    input         jal,
    input         branch_taken,
    output reg [63:0] pc_next
);

always @(*) begin
    if (jalr)
        pc_next = jalr_target;
    else if (jal)
        pc_next = jal_target;
    else if (branch_taken)
        pc_next = branch_target;
    else
        pc_next = pc + 64'd4;
end

endmodule
