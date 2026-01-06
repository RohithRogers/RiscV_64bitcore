module mem_wb (
    input        clk,
    input        reset,

    input [63:0] mem_data_in,
    input [63:0] alu_result_in,
    input [63:0] pc_plus4_in,
    input [4:0]  rd_in,
    input        reg_write_in,
    input        mem_to_reg_in,
    input        jal_in,jalr_in,

    output reg [63:0] mem_data_out,
    output reg [63:0] alu_result_out,
    output reg [63:0] pc_plus4_out,
    output reg [4:0]  rd_out,
    output reg        reg_write_out,
    output reg        mem_to_reg_out,
    output reg        jal_out,jalr_out
);
    always @(posedge clk) begin
        if(reset) begin
            mem_data_out   <= 64'd0;
            alu_result_out <= 64'd0;
            pc_plus4_out   <= 64'd0;
            rd_out         <= 5'd0;
            reg_write_out  <= 1'b0;
            mem_to_reg_out <= 1'b0;
            jalr_out       <= 1'b0;
            jal_out        <= 1'b0;
        end
        else begin
            mem_data_out   <= mem_data_in;
            alu_result_out <= alu_result_in;
            pc_plus4_out   <= pc_plus4_in;
            rd_out         <= rd_in;
            reg_write_out  <= reg_write_in;
            mem_to_reg_out <= mem_to_reg_in;
            jalr_out       <= jalr_out;
            jal_out        <= jal_out;
        end
    end
endmodule
