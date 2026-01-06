module id_stage (
    input        clk,
    input        rst,
    input [31:0] instr_id,
    input [63:0] pc_id,

    // WB feedback
    input        rf_we,
    input [4:0]  rf_rd,
    input [63:0] rf_wd,

    // Outputs to ID/EX
    output [63:0] pc_out,
    output [4:0]  rs1_out,
    output [4:0]  rs2_out,
    output [4:0]  rd_out,
    output [63:0] reg_data1_out,
    output [63:0] reg_data2_out,
    output [63:0] imm_out,
    output [2:0]  funct3_out,
    output [6:0]  funct7_out,

    // Control
    output        reg_write_out,
    output        mem_read_out,
    output        mem_write_out,
    output        alu_src_out,
    output        mem_to_reg_out,
    output        branch_out,
    output        jal_out,
    output        jalr_out,
    output [1:0]  alu_op_out
);
    assign pc_out = pc_id;
    wire [6:0]  opcode;
    id_decode decode(
        .instr    (instr_id),
        .opcode   (opcode),
        .funct3   (funct3_out),
        .funct7   (funct7_out),
        .rs1      (rs1_out),
        .rs2      (rs2_out),
        .rd       (rd_out)
    );

    registers regfile(
        .clk       (clk),
        .rst       (rst),
        .we        (rf_we),
        .rs1       (rs1_out),
        .rs2       (rs2_out),
        .rd        (rf_rd),
        .rd_data   (rf_wd),
        .rs1_data (reg_data1_out),
        .rs2_data (reg_data2_out)
    );

    control_unit ctrl_unit(
        .opcode        (opcode),
        .reg_write     (reg_write_out),
        .mem_read      (mem_read_out),
        .mem_write     (mem_write_out),
        .alu_src       (alu_src_out),
        .mem_to_reg    (mem_to_reg_out),
        .branch        (branch_out),
        .jump          (jal_out),
        .jalr          (jalr_out),
        .alu_op        (alu_op_out)
    );

    immgen imm_generator(
        .instr    (instr_id),
        .imm  (imm_out)
    );

endmodule