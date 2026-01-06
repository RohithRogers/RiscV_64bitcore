module IFid(
            input clk,
            input rst,
            input flush,
            input if_id_write_en,
            input [63:0] if_pc,
            input [31:0] if_instr,
            output reg [63:0] id_pc,
            output reg [31:0] id_instr
);
    
    always @(posedge clk) begin
        if(rst) begin
            id_pc <= 64'd0;
            id_instr <= 32'd0;
        end
        else if (flush) begin
            id_pc <= 64'd0;
            id_instr <= 32'd0;
        end
        else begin
            if(if_id_write_en) begin
                id_pc <= if_pc;
                id_instr <= if_instr;
            end
        end
    end
endmodule