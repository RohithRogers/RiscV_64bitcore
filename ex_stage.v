module ex_stage(
    input [63:0] pc_ex,
    input [1:0]  forwardA,
    input [1:0]  forwardB,
    input [63:0] alu_result_mem,
    input [63:0] wb_data_wb,
    input [63:0] reg_data1_ex,
    input [63:0] reg_data2_ex,
    input [63:0] imm_ex,
    input [2:0]  funct3_ex,
    input [6:0]  funct7_ex,
    input [4:0]  rd_ex,
    input [1:0]  alu_op_ex,
    input [4:0]  rs1_ex,
    input [4:0]  rs2_ex,
    input        reg_write_ex,
    input        mem_read_ex,
    input        mem_write_ex,
    input        alu_src_ex,
    input        mem_to_reg_ex,
    input        branch_ex,
    input        jal_ex,
    input        jalr_ex,

    output [63:0] alu_result_out,
    output [63:0] store_data_out,

    output        branch_taken_out,
    output [63:0] branch_target_out,
    output [63:0] jal_target_out,
    output [63:0] jalr_target_out,
    output [63:0] wb_value_ex,
    output [63:0] pc_plus4_out,

    output [4:0]  rd_out,

    output        reg_write_out,
    output        mem_read_out,
    output        mem_write_out,
    output        mem_to_reg_out 
);

    wire [63:0] forwardA_data;
    wire [63:0] forwardB_data;
    wire [63:0] alu_input2;
    wire [63:0] alu_result;
    wire        zero_flag;
    wire [63:0] pc_plus4_ex;
    assign pc_plus4_ex = pc_ex + 64'd4;
    assign pc_plus4_out = pc_plus4_ex;


    assign forwardA_data =
        (forwardA == 2'b10) ? alu_result_mem :
        (forwardA == 2'b01) ? wb_data_wb :
                              reg_data1_ex;

    assign forwardB_data =
        (forwardB == 2'b10) ? alu_result_mem :
        (forwardB == 2'b01) ? wb_data_wb :
                              reg_data2_ex;

    assign alu_input2 = alu_src_ex ? imm_ex : forwardB_data;

    wire [3:0] alu_sel;
    alu_control alu_ctrl (
        .alu_op  (alu_op_ex),
        .funct3  (funct3_ex),
        .funct7  (funct7_ex),
        .alu_sel (alu_sel)
    );

    alu u_alu (
        .a         (forwardA_data),
        .b         (alu_input2),
        .alu_sel   (alu_sel),
        .alu_result(alu_result),
        .zero      (zero_flag)
    );

    assign alu_result_out = alu_result;

    // ✅ FIX #1: forwarded store data
    assign store_data_out = forwardB_data;

    branch_unit u_branch_unit (
        // ✅ FIX #2: forwarded operands
        .a             (forwardA_data),
        .b             (forwardB_data),
        .pc            (pc_ex),
        .imm_ex        (imm_ex),
        .zero          (zero_flag),
        .funct3        (funct3_ex),
        .branch_ex     (branch_ex),
        .branch_taken  (branch_taken_out),
        .branch_target (branch_target_out)
    );

    assign jal_target_out  = pc_ex + imm_ex;
    assign jalr_target_out = (forwardA_data + imm_ex) & ~64'd1;

    assign wb_value_ex = (jal_ex || jalr_ex) ? (pc_ex + 64'd4) : alu_result;

    assign rd_out         = rd_ex;
    assign reg_write_out  = reg_write_ex;
    assign mem_read_out   = mem_read_ex;
    assign mem_write_out  = mem_write_ex;
    assign mem_to_reg_out = mem_to_reg_ex;

endmodule

