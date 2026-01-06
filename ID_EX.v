module ID_EX(
    input         clk,
    input         reset,
    input         flush,
    input  [63:0] pc_id,
    input  [4:0]  rs1_id,
    input  [4:0]  rs2_id,
    input  [63:0] reg_data1_id,
    input  [63:0] reg_data2_id,
    input  [63:0] imm_id,
    input  [4:0]  rd_id,
    input  [1:0]  alu_op_id,
    input  [2:0]  funct3_id,
    input  [6:0]  funct7_id,
    input         reg_write_id,
    input         mem_read_id,
    input         mem_write_id,
    input         alu_src_id,
    input         mem_to_reg_id,
    input         branch_id,
    input         jal_id,
    input         jalr_id,

    output reg [63:0] pc_ex,
    output reg [4:0]  rs1_ex,
    output reg [4:0]  rs2_ex,
    output reg [63:0] reg_data1_ex,
    output reg [63:0] reg_data2_ex,
    output reg [63:0] imm_ex,
    output reg [4:0]  rd_ex,
    output reg [1:0]  alu_op_ex,
    output reg [2:0]  funct3_ex,
    output reg [6:0]  funct7_ex,
    output reg        reg_write_ex,
    output reg        mem_read_ex,
    output reg        mem_write_ex,
    output reg        alu_src_ex,
    output reg        mem_to_reg_ex,
    output reg        branch_ex,
    output reg        jal_ex,
    output reg        jalr_ex
);

    always @(posedge clk) begin
    if (reset) begin
        pc_ex         <= 64'd0;
        rs1_ex        <= 5'd0;
        rs2_ex        <= 5'd0;
        reg_data1_ex  <= 64'd0;
        reg_data2_ex  <= 64'd0;
        imm_ex        <= 64'd0;
        rd_ex         <= 5'd0;

        // control
        alu_op_ex     <= 2'b00;
        funct3_ex     <= 3'b0;
        funct7_ex     <= 7'b0;
        alu_src_ex    <= 1'b0;
        reg_write_ex  <= 1'b0;
        mem_read_ex   <= 1'b0;
        mem_write_ex  <= 1'b0;
        mem_to_reg_ex <= 1'b0;
        branch_ex     <= 1'b0;
        jal_ex        <= 1'b0;
        jalr_ex       <= 1'b0;
    end
    else if (flush) begin
        // 🚨 INSERT BUBBLE (NOP)
        alu_op_ex     <= 2'b00;
        funct3_ex     <= 3'b0;
        funct7_ex     <= 7'b0;
        alu_src_ex    <= 1'b0;
        reg_write_ex  <= 1'b0;
        mem_read_ex   <= 1'b0;
        mem_write_ex  <= 1'b0;
        mem_to_reg_ex <= 1'b0;
        branch_ex     <= 1'b0;
        jal_ex        <= 1'b0;
        jalr_ex       <= 1'b0;

        // data don't-care
        pc_ex         <= 64'd0;
        rs1_ex        <= 5'd0;
        rs2_ex        <= 5'd0;
        reg_data1_ex  <= 64'd0;
        reg_data2_ex  <= 64'd0;
        imm_ex        <= 64'd0;
        rd_ex         <= 5'd0;
    end
    else begin
        // normal latch
        pc_ex         <= pc_id;
        rs1_ex        <= rs1_id;
        rs2_ex        <= rs2_id;
        reg_data1_ex  <= reg_data1_id;
        reg_data2_ex  <= reg_data2_id;
        imm_ex        <= imm_id;
        rd_ex         <= rd_id;

        alu_op_ex     <= alu_op_id;
        funct3_ex     <= funct3_id;
        funct7_ex     <= funct7_id;
        alu_src_ex    <= alu_src_id;
        reg_write_ex  <= reg_write_id;
        mem_read_ex   <= mem_read_id;
        mem_write_ex  <= mem_write_id;
        mem_to_reg_ex <= mem_to_reg_id;
        branch_ex     <= branch_id;
        jal_ex        <= jal_id;
        jalr_ex       <= jalr_id;
    end
end


endmodule
