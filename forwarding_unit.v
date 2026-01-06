module forwarding_unit (
    input  [4:0] rs1_ex,
    input  [4:0] rs2_ex,

    input  [4:0] rd_mem,
    input        reg_write_mem,

    input  [4:0] rd_wb,
    input        reg_write_wb,

    output reg [1:0] forwardA,
    output reg [1:0] forwardB
);
    always @(*) begin
        // defaults: no forwarding
        forwardA = 2'b00;
        forwardB = 2'b00;

        // ---------- EX hazard (MEM stage) ----------
        if (reg_write_mem && (rd_mem != 5'd0) && (rd_mem == rs1_ex))
            forwardA = 2'b10;

        if (reg_write_mem && (rd_mem != 5'd0) && (rd_mem == rs2_ex))
            forwardB = 2'b10;

        // ---------- MEM hazard (WB stage) ----------
        if (reg_write_wb && (rd_wb != 5'd0) &&
            (rd_wb == rs1_ex))
            forwardA = 2'b01;

        if (reg_write_wb && (rd_wb != 5'd0) &&
            (rd_wb == rs2_ex))
            forwardB = 2'b01;
    end
endmodule

