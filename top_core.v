module core (
    input clk,
    input reset
);

    /* ================= IF stage ================= */
    wire [63:0] pc_if;
    wire [31:0] instr_if;

    /* ================ IF/ID ===================== */
    wire [63:0] pc_id;
    wire [31:0] instr_id;

    /* ================= ID stage ================= */
    wire [63:0] pc_id_out;
    wire [4:0]  rs1_id, rs2_id, rd_id;
    wire [63:0] reg_data1_id, reg_data2_id;
    wire [63:0] imm_id;
    wire [2:0]  funct3_id;
    wire [6:0]  funct7_id;

    wire        reg_write_id;
    wire        mem_read_id;
    wire        mem_write_id;
    wire        alu_src_id;
    wire        mem_to_reg_id;
    wire        branch_id;
    wire        jal_id;
    wire        jalr_id;
    wire [1:0]  alu_op_id;

    /* ================= ID/EX ==================== */
    wire [63:0] pc_ex;
    wire [4:0]  rs1_ex, rs2_ex, rd_ex;
    wire [63:0] reg_data1_ex, reg_data2_ex;
    wire [63:0] imm_ex;
    wire [2:0]  funct3_ex;
    wire [6:0]  funct7_ex;

    wire        reg_write_ex;
    wire        mem_read_ex;
    wire        mem_write_ex;
    wire        alu_src_ex;
    wire        mem_to_reg_ex;
    wire        branch_ex;
    wire        jal_ex;
    wire        jalr_ex;
    wire [1:0]  alu_op_ex;

    /* ================= EX ======================= */
    wire [63:0] alu_result_ex;
    wire [63:0] store_data_ex;
    wire        branch_taken_ex;
    wire [63:0] branch_target_ex;
    wire [63:0] jal_target_ex;
    wire [63:0] jalr_target_ex;
    wire [63:0] wb_value_ex;
    wire [1:0]  forwardA, forwardB;

    /* ================= EX/MEM =================== */
    wire [63:0] alu_result_mem;
    wire [63:0] store_data_mem;
    wire        branch_taken_mem;
    wire [63:0] branch_target_mem;
    wire [63:0] jal_target_mem;
    wire [63:0] jalr_target_mem;

    wire [4:0]  rd_ex_mem;
    wire        reg_write_ex_mem;
    wire        mem_read_mem;
    wire        mem_write_mem;
    wire        mem_to_reg_mem;

    /* ================= MEM ====================== */
    wire [63:0] mem_data_mem;
    

    /* ================= MEM/WB ================== */
    wire [63:0] mem_data_wb;
    wire [63:0] alu_result_wb;
    wire [4:0]  rd_mem_wb;
    wire        reg_write_mem_wb;
    wire        mem_to_reg_wb;

    /* ================= WB ======================= */
    wire        rf_we;
    wire [4:0]  rf_rd;
    wire [63:0] rf_wd;
    wire [63:0] wb_forward_data;


    /* ================= Control ================== */
    wire pc_write;
    wire if_id_write;
    wire id_ex_flush;
    wire [63:0] pc_next;
    wire [63:0] pc_plus4_ex;
    wire [63:0] pc_plus4_mem;
    wire [63:0] pc_plus4_wb;

    wire        jal_mem;
    wire        jalr_mem;
    wire        jal_wb;
    wire        jalr_wb;


    /* ================= PC ======================= */
    PCgen u_pcgen (
        .pc            (pc_if),
        .branch_taken  (branch_taken_mem),
        .branch_target (branch_target_mem),
        .jal           (jal_ex),
        .jal_target    (jal_target_mem),
        .jalr          (jalr_ex),
        .jalr_target   (jalr_target_mem),
        .pc_next       (pc_next)
    );

    if_stage u_if (
        .clk       (clk),
        .reset     (reset),
        .pc_write  (pc_write),
        .pc_next   (pc_next),
        .pc_out    (pc_if),
        .instr_out (instr_if)
    );

    IFid u_if_id (
        .clk            (clk),
        .rst            (reset),
        .flush          (branch_taken_mem | jal_ex | jalr_ex),
        .if_id_write_en (if_id_write),
        .if_pc          (pc_if),
        .if_instr       (instr_if),
        .id_pc          (pc_id),
        .id_instr       (instr_id)
    );

    id_stage u_id (
        .clk        (clk),
        .rst        (reset),
        .instr_id   (instr_id),
        .pc_id      (pc_id),
        .rf_we      (rf_we),
        .rf_rd      (rf_rd),
        .rf_wd      (rf_wd),
        .pc_out     (pc_id_out),
        .rs1_out    (rs1_id),
        .rs2_out    (rs2_id),
        .rd_out     (rd_id),
        .reg_data1_out (reg_data1_id),
        .reg_data2_out (reg_data2_id),
        .imm_out    (imm_id),
        .funct3_out (funct3_id),
        .funct7_out (funct7_id),
        .reg_write_out (reg_write_id),
        .mem_read_out  (mem_read_id),
        .mem_write_out (mem_write_id),
        .alu_src_out   (alu_src_id),
        .mem_to_reg_out(mem_to_reg_id),
        .branch_out    (branch_id),
        .jal_out       (jal_id),
        .jalr_out      (jalr_id),
        .alu_op_out    (alu_op_id)
    );

    hazard_detection_unit u_hazard (
        .rs1_id      (rs1_id),
        .rs2_id      (rs2_id),
        .rd_ex       (rd_ex),
        .mem_read_ex (mem_read_ex),
        .pc_write    (pc_write),
        .if_id_write (if_id_write),
        .id_ex_flush (id_ex_flush)
    );

    ID_EX u_id_ex (
        .clk            (clk),
        .reset          (reset),
        .flush          (id_ex_flush),
        .pc_id          (pc_id_out),
        .rs1_id         (rs1_id),
        .rs2_id         (rs2_id),
        .reg_data1_id   (reg_data1_id),
        .reg_data2_id   (reg_data2_id),
        .imm_id         (imm_id),
        .rd_id          (rd_id),
        .alu_op_id      (alu_op_id),
        .funct3_id      (funct3_id),
        .funct7_id      (funct7_id),
        .reg_write_id   (reg_write_id),
        .mem_read_id    (mem_read_id),
        .mem_write_id   (mem_write_id),
        .alu_src_id     (alu_src_id),
        .mem_to_reg_id  (mem_to_reg_id),
        .branch_id      (branch_id),
        .jal_id         (jal_id),
        .jalr_id        (jalr_id),
        .pc_ex          (pc_ex),
        .rs1_ex         (rs1_ex),
        .rs2_ex         (rs2_ex),
        .reg_data1_ex   (reg_data1_ex),
        .reg_data2_ex   (reg_data2_ex),
        .imm_ex         (imm_ex),
        .rd_ex          (rd_ex),
        .alu_op_ex      (alu_op_ex),
        .funct3_ex      (funct3_ex),
        .funct7_ex      (funct7_ex),
        .reg_write_ex   (reg_write_ex),
        .mem_read_ex    (mem_read_ex),
        .mem_write_ex   (mem_write_ex),
        .alu_src_ex     (alu_src_ex),
        .mem_to_reg_ex  (mem_to_reg_ex),
        .branch_ex      (branch_ex),
        .jal_ex         (jal_ex),
        .jalr_ex        (jalr_ex)
    );
    assign wb_forward_data =
	    mem_to_reg_wb ? mem_data_wb : alu_result_wb;

    forwarding_unit u_fwd (
        .rs1_ex (rs1_ex),
        .rs2_ex (rs2_ex),
        .rd_mem (rd_ex_mem),
        .reg_write_mem (reg_write_ex_mem),
        .rd_wb (rd_mem_wb),
        .reg_write_wb (reg_write_mem_wb),
        .forwardA (forwardA),
        .forwardB (forwardB)
    );

    ex_stage u_ex (
        .pc_ex           (pc_ex),
        .forwardA        (forwardA),
        .forwardB        (forwardB),
        .alu_result_mem  (alu_result_mem),
        .wb_data_wb      (wb_forward_data),
        .reg_data1_ex    (reg_data1_ex),
        .reg_data2_ex    (reg_data2_ex),
        .imm_ex          (imm_ex),
        .funct3_ex       (funct3_ex),
        .funct7_ex       (funct7_ex),
        .rd_ex           (rd_ex),
        .alu_op_ex       (alu_op_ex),
        .rs1_ex          (rs1_ex),
        .rs2_ex          (rs2_ex),
        .reg_write_ex    (reg_write_ex),
        .mem_read_ex     (mem_read_ex),
        .mem_write_ex    (mem_write_ex),
        .alu_src_ex      (alu_src_ex),
        .mem_to_reg_ex   (mem_to_reg_ex),
        .pc_plus4_out    (pc_plus4_ex),
        .branch_ex       (branch_ex),
        .jal_ex          (jal_ex),
        .jalr_ex         (jalr_ex),
        .alu_result_out  (alu_result_ex),
        .store_data_out  (store_data_ex),
        .branch_taken_out(branch_taken_ex),
        .branch_target_out(branch_target_ex),
        .jal_target_out  (jal_target_ex),
        .jalr_target_out (jalr_target_ex),
        .wb_value_ex     (wb_value_ex)
    );

    ex_mem u_ex_mem (
        .clk             (clk),
        .reset           (reset),
        .flush           (branch_ex && branch_taken_ex),
        .alu_result_in   (alu_result_ex),
        .store_data_in   (store_data_ex),
        .branch_taken_in (branch_taken_ex),
        .branch_target_in(branch_target_ex),
        .jal_target_in   (jal_target_ex),
        .jalr_target_in  (jalr_target_ex),
        .pc_plus4_in     (pc_plus4_ex),
        .rd_in           (rd_ex),
        .reg_write_in    (reg_write_ex),
        .mem_read_in     (mem_read_ex),
        .mem_write_in    (mem_write_ex),
        .mem_to_reg_in   (mem_to_reg_ex),
        .jal_in          (jal_ex),
        .jalr_in         (jalr_ex),
        .alu_result_out  (alu_result_mem),
        .store_data_out  (store_data_mem),
        .branch_taken_out(branch_taken_mem),
        .branch_target_out(branch_target_mem),
        .jal_target_out  (jal_target_mem),
        .jalr_target_out (jalr_target_mem),
        .pc_plus4_out    (pc_plus4_mem),
        .rd_out          (rd_ex_mem),
        .reg_write_out   (reg_write_ex_mem),
        .mem_read_out    (mem_read_mem),
        .mem_write_out   (mem_write_mem),
        .mem_to_reg_out  (mem_to_reg_mem),
        .jal_out         (jal_mem),
        .jalr_out        (jalr_mem)
    );

    mem_stage u_mem (
        .clk        (clk),
        .mem_read   (mem_read_mem),
        .mem_write  (mem_write_mem),
        .addr       (alu_result_mem),
        .store_data (store_data_mem),
        .load_data  (mem_data_mem)
    );

    mem_wb u_mem_wb (
        .clk            (clk),
        .reset          (reset),
        .mem_data_in    (mem_data_mem),
        .alu_result_in  (alu_result_mem),
        .pc_plus4_in    (pc_plus4_mem),
        .rd_in          (rd_ex_mem),
        .reg_write_in   (reg_write_ex_mem),
        .mem_to_reg_in  (mem_to_reg_mem),
        .jal_in         (jal_mem),
        .jalr_in        (jalr_mem),
        .mem_data_out   (mem_data_wb),
        .alu_result_out (alu_result_wb),
        .pc_plus4_out   (pc_plus4_wb),
        .rd_out         (rd_mem_wb),
        .reg_write_out  (reg_write_mem_wb),
        .mem_to_reg_out (mem_to_reg_wb),
        .jal_out        (jal_wb),
        .jalr_out       (jalr_wb)
    );
	

    wb_stage u_wb (
    .mem_data_in   (mem_data_wb),
    .alu_result_in (alu_result_wb),
    .pc_plus4_in   (pc_plus4_wb),
    .rd_in         (rd_mem_wb),
    .reg_write_in  (reg_write_mem_wb),
    .mem_to_reg_in (mem_to_reg_wb),
    .jal_in        (jal_wb),
    .jalr_in       (jalr_wb),
    .rf_we         (rf_we),
    .rd_out        (rf_rd),
    .rf_wd         (rf_wd)
    );


endmodule

