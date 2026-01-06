module wb_stage(
    input [63:0] mem_data_in,
    input [63:0] alu_result_in,
    input [63:0] pc_plus4_in,
    input [4:0]  rd_in,
    input        reg_write_in,
    input        mem_to_reg_in,
    input        jal_in,
    input        jalr_in,

    output reg         rf_we,
    output reg  [4:0]  rd_out,
    output reg  [63:0] rf_wd
);
    always @(*) begin
        rf_we  = reg_write_in;
        rd_out = rd_in;

        if (jal_in || jalr_in)
            rf_wd = pc_plus4_in;
        else if (mem_to_reg_in)
            rf_wd = mem_data_in;
        else
            rf_wd = alu_result_in;
    end
endmodule

