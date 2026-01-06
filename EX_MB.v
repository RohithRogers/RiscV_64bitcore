module ex_mem (
    input        clk,
    input        reset,
    input        flush,

    input [63:0] alu_result_in,
    input [63:0] store_data_in,

    input        branch_taken_in,
    input [63:0] branch_target_in,
    input [63:0] jal_target_in,
    input [63:0] jalr_target_in,
    input [63:0] pc_plus4_in,
    
    input [4:0]  rd_in,

    input        reg_write_in,
    input        mem_read_in,
    input        mem_write_in,
    input        mem_to_reg_in,
    input 	 jal_in,jalr_in,

    output reg [63:0] alu_result_out,
    output reg [63:0] store_data_out,

    output reg        branch_taken_out,
    output reg [63:0] branch_target_out,
    output reg [63:0] jal_target_out,
    output reg [63:0] jalr_target_out,
    output reg [63:0] pc_plus4_out,

    output reg [4:0]  rd_out,

    output reg        reg_write_out,
    output reg        mem_read_out,
    output reg        mem_write_out,
    output reg        mem_to_reg_out,
    output reg 	      jal_out,
    output reg        jalr_out
);
    always @(posedge clk) begin
        if(reset) begin
            alu_result_out     <= 64'b0;
            pc_plus4_out       <= 64'd0;
            store_data_out     <= 64'b0;
            branch_taken_out   <= 1'b0;
            branch_target_out  <= 64'b0;
            jal_target_out     <= 64'b0;
            jalr_target_out    <= 64'b0;
            jal_out            <= 1'b0;
            jalr_out           <= 1'b0;
            rd_out             <= 5'b0;
            reg_write_out      <= 1'b0;
            mem_read_out       <= 1'b0;
            mem_write_out      <= 1'b0;
            mem_to_reg_out     <= 1'b0;	
        end
        else if (flush) begin
            alu_result_out     <= 64'b0;
            pc_plus4_out       <= 64'd0;	
            store_data_out     <= 64'b0;
            branch_taken_out   <= 1'b0;
            branch_target_out  <= 64'b0;
            jal_target_out     <= 64'b0;
            jalr_target_out    <= 64'b0;
            jal_out            <= 1'b0;
            jalr_out           <= 1'b0;
            rd_out             <= 5'b0;
            reg_write_out      <= 1'b0;
            mem_read_out       <= 1'b0;
            mem_write_out      <= 1'b0;
            mem_to_reg_out     <= 1'b0;  
        end
        else begin
            alu_result_out     <= alu_result_in;
            pc_plus4_out       <= pc_plus4_in;
            store_data_out     <= store_data_in;
            branch_taken_out   <= branch_taken_in;
            branch_target_out  <= branch_target_in;
            jal_target_out     <= jal_target_in;
            jalr_target_out    <= jalr_target_in;
            jal_out            <= jal_in;
            jalr_out           <= jalr_in;
            rd_out             <= rd_in;
            reg_write_out      <= reg_write_in;
            mem_read_out       <= mem_read_in;
            mem_write_out      <= mem_write_in;
            mem_to_reg_out     <= mem_to_reg_in;  
        end
    end

endmodule
