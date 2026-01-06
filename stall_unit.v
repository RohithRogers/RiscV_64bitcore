module hazard_detection_unit (
    input  [4:0] rs1_id,
    input  [4:0] rs2_id,
    input  [4:0] rd_ex,
    input        mem_read_ex,

    output reg   pc_write,
    output reg   if_id_write,
    output reg   id_ex_flush
);
    always @(*) begin
        // Default: no hazard
        pc_write    = 1'b1;
        if_id_write = 1'b1;
        id_ex_flush = 1'b0;

        // Load-use hazard
        if (mem_read_ex &&
           ((rd_ex == rs1_id) || (rd_ex == rs2_id)) &&
           (rd_ex != 5'd0)) begin

            pc_write    = 1'b0; // stall PC
            if_id_write = 1'b0; // stall IF/ID
            id_ex_flush = 1'b1; // insert bubble
        end
    end
endmodule
