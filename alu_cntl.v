module alu_control (
    input  [1:0] alu_op,     // from main control
    input  [2:0] funct3,
    input  [6:0] funct7,

    output reg [3:0] alu_sel  // goes to ALU
);
    localparam [3:0]
    ALU_ADD  = 4'b0000,
    ALU_SUB  = 4'b0001,
    ALU_AND  = 4'b0010,
    ALU_OR   = 4'b0011,
    ALU_XOR  = 4'b0100,
    ALU_SLT  = 4'b0101,
    ALU_SLTU = 4'b0110,
    ALU_SLL  = 4'b0111,
    ALU_SRL  = 4'b1000,
    ALU_SRA  = 4'b1001;

    
    always @(*) begin
        alu_sel = 4'b0000; // default to ADD
        case(alu_op)
            2'b00: begin
                // Load/Store instructions
                alu_sel = ALU_ADD;
            end
            2'b01: begin
                // Branch instructions
                alu_sel = ALU_SUB;
            end
            2'b10: begin
                // R-type instructions
                case(funct3)
                    3'b000: begin
                        if (funct7 == 7'b0100000)
                            alu_sel = ALU_SUB; // SUB
                        else
                            alu_sel = ALU_ADD; // ADD
                    end
                    3'b111: alu_sel = ALU_AND; // AND
                    3'b110: alu_sel = ALU_OR;  // OR
                    3'b100: alu_sel = ALU_XOR; // XOR       
                    3'b010: alu_sel = ALU_SLT; // SLT
                    3'b011: alu_sel = ALU_SLTU; // SLTU
                    3'b001: alu_sel = ALU_SLL; // SLL
                    3'b101: begin
                        if (funct7 == 7'b0100000)
                            alu_sel = ALU_SRA; // SRA
                        else
                            alu_sel = ALU_SRL; // SRL
                    end
                    default: alu_sel = ALU_ADD; // default to ADD
                endcase
            end
            2'b11: begin
                // Immediate instructions
                case(funct3)
                    3'b000: alu_sel = ALU_ADD; // ADDI
                    3'b111: alu_sel = ALU_AND; // ANDI
                    3'b110: alu_sel = ALU_OR;  // ORI
                    3'b100: alu_sel = ALU_XOR; // XORI       
                    3'b010: alu_sel = ALU_SLT; // SLTI
                    3'b011: alu_sel = ALU_SLTU; // SLTIU
                    3'b001: alu_sel = ALU_SLL; // SLLI
                    3'b101: begin
                        if (funct7 == 7'b0100000)
                            alu_sel = ALU_SRA; // SRAI
                        else
                            alu_sel = ALU_SRL; // SRLI
                    end
                    default: alu_sel = ALU_ADD; // default to ADD
                endcase
            end
            default: alu_sel = ALU_ADD; // default to ADD
        
        endcase
    end

endmodule