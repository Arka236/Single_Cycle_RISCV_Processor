module ALU (
    input wire [31:0] srcA,
    input wire [31:0] srcB,
    input wire [2:0] alu_control,
    output reg [31:0] result,
    output wire zero
);
always @(*) begin
    case(alu_control) 
        3'b000:result=srcA+srcB;
        3'b001:result=srcA-srcB;
        3'b010:result=srcA&srcB;
        3'b011:result=srcA|srcB;
        3'b100:result=srcA^srcB;
        3'b101:result=(srcA<srcB)?32'b1:32'b0;
        default:result=32'b0;
    
    endcase

    
    
end
assign zero=(result==32'b0)? 1'b1 : 1'b0;
    
endmodule