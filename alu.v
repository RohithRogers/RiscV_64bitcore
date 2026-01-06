module alu(
    input [63:0] a,
    input [63:0] b,
    input [3:0]  alu_sel,
    output reg [63:0] alu_result,
    output wire        zero
);
    always @(*) begin
        case (alu_sel)
            4'b0000: alu_result = a + b; // ADD
            4'b0001: alu_result = a - b; // SUB
            4'b0010: alu_result = a & b; // AND
            4'b0011: alu_result = a | b; // OR
            4'b0100: alu_result = a ^ b; // XOR
            4'b0101: alu_result = ($signed(a) < $signed(b)) ? 64'd1 : 64'd0; // SLT
            4'b0110: alu_result = (a < b) ? 64'd1 : 64'd0; // SLTU
            4'b0111: alu_result = a << b[5:0]; // SLL
            4'b1000: alu_result = a >> b[5:0]; // SRL
            4'b1001: alu_result = $signed(a) >>> b[5:0]; // SRA
            default: alu_result = 64'd0;
        endcase
    end
    assign zero = (alu_result == 64'd0);

endmodule