module imm_gen (
    input wire[1:0]immsrc,
    input wire [31:0]instr,
    output reg[31:0]imm
);

always @(*) begin
    case (immsrc)
        2'b00:imm={{20{instr[31]}},instr[31:20]};
        2'b01:imm={{20{instr[31]}},instr[31:25],instr[11:7]} ;
        2'b10:imm={{19{instr[31]}},instr[31],instr[7],instr[30:25],instr[11:8],1'b0};
        2'b11:imm={{12{instr[31]}},instr[19:12],instr[20],instr[30:21],1'b0};
        default:imm=32'b0;
    endcase
    
end
    
endmodule