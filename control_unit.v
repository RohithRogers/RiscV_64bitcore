module control_unit (
    input  [6:0] opcode,

    output reg       reg_write,
    output reg       mem_read,
    output reg       mem_write,
    output reg       alu_src,
    output reg       branch,
    output reg       jump,
    output reg       jalr,
    output reg       mem_to_reg,
    output reg [1:0] alu_op
);
    always @(*) begin
        // Defaults 
        reg_write  = 0;
        mem_read   = 0;
        mem_write  = 0;
        alu_src    = 0;
        branch     = 0;
        jump       = 0;
        jalr       = 0;
        mem_to_reg = 0;
        alu_op     = 2'b00;
        
        case(opcode)
            7'b0110011: begin               // R-type
                            reg_write = 1;
                            alu_src = 0;
                            alu_op = 2'b10;
                        end
            7'b0010011: begin               // I-type
                            reg_write = 1;
                            alu_src = 1;
                            alu_op = 2'b11;
                        end
            7'b0000011: begin               // Load type
                            reg_write = 1;
                            mem_read  = 1;
                            alu_src   = 1;
                            mem_to_reg= 1;
                            alu_op    = 2'b00;
                        end
            7'b0100011: begin               // Store type
                            mem_write = 1;
                            alu_src   = 1;
                            alu_op    = 2'b00;
                        end
            7'b1100011: begin               // Branch type
                            branch = 1;
                            alu_op = 2'b01;
                        end
            7'b1101111: begin               // JAL
                            jump = 1;
                            reg_write = 1;
                        end
            7'b1100111: begin               // JALR
                            jalr = 1;
                            reg_write = 1;
                            alu_src = 1;
                        end
            7'b0110111: begin               //  LUI
                            reg_write = 1;
                            alu_src = 1;
                            alu_op = 2'b00;
                        end
            7'b0010111: begin               // AUIPC
                            reg_write = 1;
                            alu_src = 1;
                            alu_op = 2'b00;
                        end     
        endcase
    end
endmodule 