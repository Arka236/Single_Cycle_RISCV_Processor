module instruction_memory (
    input wire [31:0] pc,
    output wire [31:0] instr
);
reg [31:0] memory [0:255];
initial begin
    $readmemh("C:/Users/karar/Downloads/explo_final2/project_1/program.hex",memory);
end
assign instr=memory[pc[31:2]];
    
endmodule