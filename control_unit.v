module controlunit (
    input wire [6:0]op,
    input wire [2:0]funct3,
    input wire funct7,
    input wire zero,
    output reg regwrite,
    output reg memwrite,
    output wire pcsrc,
    output reg alusrc,
    output reg [1:0]resultsrc,
    output reg [2:0]alucontrol,
    output reg [1:0]immsrc

);
reg [1:0]aluop;
reg branch;
reg jump;
assign pcsrc=((zero&branch)|jump);
always @(*) begin
        //main decoder
    
        regwrite=1'b0;
        memwrite=1'b0;
        jump=1'b0;
        branch=1'b0;
        aluop=2'b00;
        alusrc=1'b0;
        resultsrc=2'b00;
        
        immsrc=2'b0;
        case (op)

        //lw
        7'b0000011:begin
            regwrite=1'b1;
            memwrite=1'b0;
            jump=1'b0;
            branch=1'b0;
            alusrc=1'b1;
            resultsrc=2'b01;
            aluop=2'b00;
            immsrc=2'b00;
        end
        //sw
        7'b0100011:begin
            regwrite=1'b0;
            memwrite=1'b1;
            jump=1'b0;
            branch=1'b0;
            alusrc=1'b1;
            aluop=2'b00;
            immsrc=2'b01;
        end
        //r-type
        7'b0110011:begin
            regwrite=1'b1;
            memwrite=1'b0;
            jump=1'b0;
            branch=1'b0;
            alusrc=1'b0;
            resultsrc=2'b00;
            aluop=2'b10;
            //immsrc=2'b00;
            
        end
        //beq
        7'b1100011:begin
            regwrite=1'b0;
            memwrite=1'b0;
            jump=1'b0;
            branch=1'b1;
            alusrc=1'b0;
            //resultsrc=1'b0;
            aluop=2'b01;
            immsrc=2'b10;
        end
        //i-type alu
        7'b0010011:begin
            regwrite=1'b1;
            memwrite=1'b0;
            jump=1'b0;
            branch=1'b0;
            alusrc=1'b1;
            resultsrc=2'b00;
            aluop=2'b10;
            immsrc=2'b00;
        end
        //jal
        7'b1101111:begin
            regwrite=1'b0;
            memwrite=1'b0;
            jump=1'b1;
            branch=1'b0;
            //alusrc=1'b0;
            resultsrc=2'b10;
            //aluop=2'b00;
            immsrc=2'b11;
        end

          
        default: begin
            ;
        end
    endcase
    
    
end
//alu decoder
always @(*) begin
    case (aluop)
        2'b00: begin
            alucontrol=3'b000;

        end
        2'b01: begin
            alucontrol=3'b001;        

        end
        2'b10: begin
            case (funct3)
                3'b000:begin
                    if(op[5]==1 & funct7==1) begin
                        alucontrol=3'b001;
                    end
                    else begin
                        alucontrol=3'b000;
                    end
                end 
                3'b010:alucontrol=3'b101;
                3'b110:alucontrol=3'b011;
                3'b111:alucontrol=3'b010;
                3'b100:alucontrol=3'b100;
                default: alucontrol=3'b000;
            endcase
            

        end
        default: alucontrol=3'b000;
    endcase
    
end

    
endmodule