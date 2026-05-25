module riscv_top (
    input wire clk,
    input wire reset
);

    // -----------------------------------------------------------------
    // 1. INTERNAL DATAPATH WIRES
    // -----------------------------------------------------------------
    wire [31:0] pc_current, pc_next, pc_plus_4, pc_target;
    wire [31:0] instr;
    wire [31:0] imm_ext;
    wire [31:0] rd1, rd2;
    wire [31:0] alu_src_b;
    wire [31:0] alu_result;
    wire [31:0] read_data;
    wire [31:0] result_wd;

    // -----------------------------------------------------------------
    // 2. INTERNAL CONTROL WIRES
    // -----------------------------------------------------------------
    wire       regwrite, memwrite, pcsrc, alusrc, zero;
    wire [1:0] resultsrc;
    wire [2:0] alucontrol;
    wire [1:0] immsrc;

    // -----------------------------------------------------------------
    // 3. COMBINATIONAL LOGIC (Adders & Multiplexers)
    // -----------------------------------------------------------------
    
    // PC Adders
    assign pc_plus_4 = pc_current + 32'd4;
    assign pc_target = pc_current + imm_ext; // Branch/Jump target

    // PC Next Multiplexer
    assign pc_next = (pcsrc == 1'b1) ? pc_target : pc_plus_4;

    // ALU Source B Multiplexer
    assign alu_src_b = (alusrc == 1'b1) ? imm_ext : rd2;

    // 3-Way Result Writeback Multiplexer
    // 00 = ALU Result, 01 = Memory Data, 10 = PC + 4 (for JAL)
    assign result_wd = (resultsrc == 2'b00) ? alu_result :
                       (resultsrc == 2'b01) ? read_data :
                       (resultsrc == 2'b10) ? pc_plus_4 : 32'b0;

    // -----------------------------------------------------------------
    // 4. MODULE INSTANTIATIONS
    // -----------------------------------------------------------------

    program_counter my_pc (
        .clk(clk),
        .reset(reset),
        .pcnext(pc_next),
        .pc(pc_current)
    );

    instruction_memory my_imem (
        .pc(pc_current),
        .instr(instr)
    );

    controlunit my_control (
        .op(instr[6:0]),
        .funct3(instr[14:12]),
        .funct7(instr[30]),
        .zero(zero),
        .regwrite(regwrite),
        .memwrite(memwrite),
        .pcsrc(pcsrc),
        .alusrc(alusrc),
        .resultsrc(resultsrc),
        .alucontrol(alucontrol),
        .immsrc(immsrc)
    );

    RegisterFile my_regfile (
        .clk(clk),
        .we(regwrite),
        .rs1(instr[19:15]),
        .rs2(instr[24:20]),
        .rd(instr[11:7]),
        .wd(result_wd),
        .rd1(rd1),
        .rd2(rd2)
    );

    imm_gen my_immgen (
        .immsrc(immsrc),
        .instr(instr),
        .imm(imm_ext)
    );

    ALU my_alu (
        .srcA(rd1),
        .srcB(alu_src_b),
        .alu_control(alucontrol),
        .result(alu_result),
        .zero(zero)
    );

    data_memory my_dmem (
        .we(memwrite),
        .clk(clk),
        .addr(alu_result),
        .wd(rd2),
        .rd(read_data)
    );

endmodule