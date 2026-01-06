module branch_unit(
    input  [63:0] a,
    input  [63:0] b,
    input  [63:0] pc,
    input  [63:0] imm_ex,
    input         zero,
    input  [2:0]  funct3,
    input         branch_ex,

    output reg    branch_taken,
    output reg [63:0] branch_target
);
    wire signed_lt;
    wire unsigned_lt;

    assign signed_lt   = ($signed(a) < $signed(b));
    assign unsigned_lt = (a < b);

    always @(*) begin
        // defaults
        branch_taken  = 1'b0;
        branch_target = pc + imm_ex;

        if (branch_ex) begin
            case (funct3)
                3'b000: branch_taken = zero;           // BEQ
                3'b001: branch_taken = ~zero;          // BNE
                3'b100: branch_taken = signed_lt;      // BLT
                3'b101: branch_taken = ~signed_lt;     // BGE
                3'b110: branch_taken = unsigned_lt;    // BLTU
                3'b111: branch_taken = ~unsigned_lt;   // BGEU
                default: branch_taken = 1'b0;
            endcase
        end
    end
endmodule
