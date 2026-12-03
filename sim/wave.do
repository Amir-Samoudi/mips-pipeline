onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/clk
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/rst
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/stall
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/IFIDWrite
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/PCWrite
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/Flush_EXE
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/br_adr
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ret_adr
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/j_adr
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/PC_out_IF
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/instruction_out_IF
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/PC_IF_Reg
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/Instruction_IF_Reg
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/alu_src1
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/alu_src2
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/rd2_ID
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/imm_extended
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/WB_adr_out_ID
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/PCSrc_ID
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/branch_eq_ID
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/branch_ne_ID
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/MemRead_ID
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/MemWrite_ID
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/RegWrite_ID
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/WBSrc_ID
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/AluCtrl_ID
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/IRSrc_D_ID
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/IRSrc_E_ID
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/PC_ID_Reg
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/alu_src1_Reg
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/alu_src2_Reg
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/rd2_ID_Reg
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/imm_extended_Reg
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/WB_adr_out_ID_Reg
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/branch_eq_ID_Reg
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/branch_ne_ID_Reg
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/MemRead_ID_Reg
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/MemWrite_ID_Reg
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/RegWrite_ID_Reg
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/WBSrc_ID_Reg
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/AluCtrl_ID_Reg
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ASrc
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/BSrc
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/rs_D
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/rt_D
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/re1_D
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/re2_D
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/zero_flag
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/alu_result_exe
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/PC_EXE_Reg
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/rd2_EXE_Reg
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/alu_result_EXE_Reg
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/WB_adr_out_EXE_Reg
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/MemRead_EXE_Reg
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/MemWrite_EXE_Reg
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/RegWrite_EXE_Reg
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/WBSrc_EXE_Reg
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/wb_data_MEM
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/wb_data
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/wb_adr
add wave -noupdate -group MIPS /TB_MIPS_Pipeline/MIPS_Pipeline_inst/wb_en
add wave -noupdate -group IF /TB_MIPS_Pipeline/MIPS_Pipeline_inst/IF_inst/br_adr
add wave -noupdate -group IF /TB_MIPS_Pipeline/MIPS_Pipeline_inst/IF_inst/clk
add wave -noupdate -group IF /TB_MIPS_Pipeline/MIPS_Pipeline_inst/IF_inst/instruction
add wave -noupdate -group IF /TB_MIPS_Pipeline/MIPS_Pipeline_inst/IF_inst/instruction_out
add wave -noupdate -group IF /TB_MIPS_Pipeline/MIPS_Pipeline_inst/IF_inst/IRSrc_D
add wave -noupdate -group IF /TB_MIPS_Pipeline/MIPS_Pipeline_inst/IF_inst/j_adr
add wave -noupdate -group IF /TB_MIPS_Pipeline/MIPS_Pipeline_inst/IF_inst/next_PC
add wave -noupdate -group IF /TB_MIPS_Pipeline/MIPS_Pipeline_inst/IF_inst/PC_in
add wave -noupdate -group IF /TB_MIPS_Pipeline/MIPS_Pipeline_inst/IF_inst/PC_out
add wave -noupdate -group IF /TB_MIPS_Pipeline/MIPS_Pipeline_inst/IF_inst/PC_reg
add wave -noupdate -group IF /TB_MIPS_Pipeline/MIPS_Pipeline_inst/IF_inst/PCSrc
add wave -noupdate -group IF /TB_MIPS_Pipeline/MIPS_Pipeline_inst/IF_inst/PCWrite
add wave -noupdate -group IF /TB_MIPS_Pipeline/MIPS_Pipeline_inst/IF_inst/ret_adr
add wave -noupdate -group IF /TB_MIPS_Pipeline/MIPS_Pipeline_inst/IF_inst/rst
add wave -noupdate -group IF_Reg /TB_MIPS_Pipeline/MIPS_Pipeline_inst/IF_Reg_inst/clear
add wave -noupdate -group IF_Reg /TB_MIPS_Pipeline/MIPS_Pipeline_inst/IF_Reg_inst/clk
add wave -noupdate -group IF_Reg /TB_MIPS_Pipeline/MIPS_Pipeline_inst/IF_Reg_inst/d
add wave -noupdate -group IF_Reg /TB_MIPS_Pipeline/MIPS_Pipeline_inst/IF_Reg_inst/enable
add wave -noupdate -group IF_Reg /TB_MIPS_Pipeline/MIPS_Pipeline_inst/IF_Reg_inst/q
add wave -noupdate -group IF_Reg /TB_MIPS_Pipeline/MIPS_Pipeline_inst/IF_Reg_inst/rst
add wave -noupdate -group IF_Reg /TB_MIPS_Pipeline/MIPS_Pipeline_inst/IF_Reg_inst/WIDTH
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/ALU_result
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/alu_src1
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/alu_src2
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/AluCtrl
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/ALUSrcA
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/ALUSrcB
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/ASrc
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/BEQ_exe
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/BNE_exe
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/branch_eq
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/branch_ne
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/BSrc
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/clk
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/ExtSel
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/func
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/imm
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/imm_extended
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/inst_index
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/instruction
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/IRSrc_D
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/IRSrc_E
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/j_adr
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/MemRead
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/MemWrite
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/opcode
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/PC
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/PCSrc
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/rd
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/rd1
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/rd1_RF
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/rd2
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/rd2_out
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/rd2_RF
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/re1_D
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/re2_D
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RegDst
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RegWrite
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/ret_adr
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/rs
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/rs_D
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/rst
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/rt
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/rt_D
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/sa
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/shift_amount
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/wb_adr_in
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/WB_adr_out
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/wb_data_in
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/wb_data_MEM
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/wb_data_WB
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/wb_en_in
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/WBSrc
add wave -noupdate -group ID /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/zero_flag
add wave -noupdate -group ID_Reg /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_Reg_inst/clear
add wave -noupdate -group ID_Reg /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_Reg_inst/clk
add wave -noupdate -group ID_Reg /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_Reg_inst/d
add wave -noupdate -group ID_Reg /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_Reg_inst/q
add wave -noupdate -group ID_Reg /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_Reg_inst/rst
add wave -noupdate -group ID_Reg /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_Reg_inst/WIDTH
add wave -noupdate -group EXE -radix decimal /TB_MIPS_Pipeline/MIPS_Pipeline_inst/EXE_inst/alu_result
add wave -noupdate -group EXE -radix decimal /TB_MIPS_Pipeline/MIPS_Pipeline_inst/EXE_inst/alu_src1
add wave -noupdate -group EXE -radix decimal /TB_MIPS_Pipeline/MIPS_Pipeline_inst/EXE_inst/alu_src2
add wave -noupdate -group EXE /TB_MIPS_Pipeline/MIPS_Pipeline_inst/EXE_inst/AluCtrl
add wave -noupdate -group EXE /TB_MIPS_Pipeline/MIPS_Pipeline_inst/EXE_inst/br_adr
add wave -noupdate -group EXE -radix decimal /TB_MIPS_Pipeline/MIPS_Pipeline_inst/EXE_inst/imm_extended
add wave -noupdate -group EXE /TB_MIPS_Pipeline/MIPS_Pipeline_inst/EXE_inst/PC
add wave -noupdate -group EXE /TB_MIPS_Pipeline/MIPS_Pipeline_inst/EXE_inst/zero_flag
add wave -noupdate -group EXE_Reg /TB_MIPS_Pipeline/MIPS_Pipeline_inst/EXE_Reg_inst/clk
add wave -noupdate -group EXE_Reg /TB_MIPS_Pipeline/MIPS_Pipeline_inst/EXE_Reg_inst/d
add wave -noupdate -group EXE_Reg /TB_MIPS_Pipeline/MIPS_Pipeline_inst/EXE_Reg_inst/q
add wave -noupdate -group EXE_Reg /TB_MIPS_Pipeline/MIPS_Pipeline_inst/EXE_Reg_inst/rst
add wave -noupdate -group EXE_Reg /TB_MIPS_Pipeline/MIPS_Pipeline_inst/EXE_Reg_inst/WIDTH
add wave -noupdate -group MEM /TB_MIPS_Pipeline/MIPS_Pipeline_inst/MEM_inst/clk
add wave -noupdate -group MEM /TB_MIPS_Pipeline/MIPS_Pipeline_inst/MEM_inst/mem_read_data
add wave -noupdate -group MEM /TB_MIPS_Pipeline/MIPS_Pipeline_inst/MEM_inst/MemRead
add wave -noupdate -group MEM /TB_MIPS_Pipeline/MIPS_Pipeline_inst/MEM_inst/MemWrite
add wave -noupdate -group MEM /TB_MIPS_Pipeline/MIPS_Pipeline_inst/MEM_inst/PC
add wave -noupdate -group MEM /TB_MIPS_Pipeline/MIPS_Pipeline_inst/MEM_inst/rst
add wave -noupdate -group MEM /TB_MIPS_Pipeline/MIPS_Pipeline_inst/MEM_inst/WBSrc
add wave -noupdate -group MEM /TB_MIPS_Pipeline/MIPS_Pipeline_inst/MEM_inst/write_adr
add wave -noupdate -group MEM /TB_MIPS_Pipeline/MIPS_Pipeline_inst/MEM_inst/write_data
add wave -noupdate -group MEM /TB_MIPS_Pipeline/MIPS_Pipeline_inst/MEM_inst/writeBack_data
add wave -noupdate -group MEM_Reg /TB_MIPS_Pipeline/MIPS_Pipeline_inst/MEM_Reg_inst/clk
add wave -noupdate -group MEM_Reg /TB_MIPS_Pipeline/MIPS_Pipeline_inst/MEM_Reg_inst/d
add wave -noupdate -group MEM_Reg /TB_MIPS_Pipeline/MIPS_Pipeline_inst/MEM_Reg_inst/q
add wave -noupdate -group MEM_Reg /TB_MIPS_Pipeline/MIPS_Pipeline_inst/MEM_Reg_inst/rst
add wave -noupdate -group MEM_Reg /TB_MIPS_Pipeline/MIPS_Pipeline_inst/MEM_Reg_inst/WIDTH
add wave -noupdate -group Forward /TB_MIPS_Pipeline/MIPS_Pipeline_inst/forward_unit/ASrc
add wave -noupdate -group Forward /TB_MIPS_Pipeline/MIPS_Pipeline_inst/forward_unit/BSrc
add wave -noupdate -group Forward /TB_MIPS_Pipeline/MIPS_Pipeline_inst/forward_unit/matchE_rs
add wave -noupdate -group Forward /TB_MIPS_Pipeline/MIPS_Pipeline_inst/forward_unit/matchE_rt
add wave -noupdate -group Forward /TB_MIPS_Pipeline/MIPS_Pipeline_inst/forward_unit/matchM_rs
add wave -noupdate -group Forward /TB_MIPS_Pipeline/MIPS_Pipeline_inst/forward_unit/matchM_rt
add wave -noupdate -group Forward /TB_MIPS_Pipeline/MIPS_Pipeline_inst/forward_unit/matchW_rs
add wave -noupdate -group Forward /TB_MIPS_Pipeline/MIPS_Pipeline_inst/forward_unit/matchW_rt
add wave -noupdate -group Forward /TB_MIPS_Pipeline/MIPS_Pipeline_inst/forward_unit/re1_D
add wave -noupdate -group Forward /TB_MIPS_Pipeline/MIPS_Pipeline_inst/forward_unit/re2_D
add wave -noupdate -group Forward /TB_MIPS_Pipeline/MIPS_Pipeline_inst/forward_unit/rs_D
add wave -noupdate -group Forward /TB_MIPS_Pipeline/MIPS_Pipeline_inst/forward_unit/rt_D
add wave -noupdate -group Forward /TB_MIPS_Pipeline/MIPS_Pipeline_inst/forward_unit/wDest_E
add wave -noupdate -group Forward /TB_MIPS_Pipeline/MIPS_Pipeline_inst/forward_unit/wDest_M
add wave -noupdate -group Forward /TB_MIPS_Pipeline/MIPS_Pipeline_inst/forward_unit/wDest_W
add wave -noupdate -group Forward /TB_MIPS_Pipeline/MIPS_Pipeline_inst/forward_unit/we_E
add wave -noupdate -group Forward /TB_MIPS_Pipeline/MIPS_Pipeline_inst/forward_unit/we_M
add wave -noupdate -group Forward /TB_MIPS_Pipeline/MIPS_Pipeline_inst/forward_unit/we_W
add wave -noupdate -expand -group Hazard /TB_MIPS_Pipeline/MIPS_Pipeline_inst/Hazard_Unit/MemRead_EXE
add wave -noupdate -expand -group Hazard /TB_MIPS_Pipeline/MIPS_Pipeline_inst/Hazard_Unit/re1_D
add wave -noupdate -expand -group Hazard /TB_MIPS_Pipeline/MIPS_Pipeline_inst/Hazard_Unit/re2_D
add wave -noupdate -expand -group Hazard /TB_MIPS_Pipeline/MIPS_Pipeline_inst/Hazard_Unit/rs_D
add wave -noupdate -expand -group Hazard /TB_MIPS_Pipeline/MIPS_Pipeline_inst/Hazard_Unit/rt_D
add wave -noupdate -expand -group Hazard /TB_MIPS_Pipeline/MIPS_Pipeline_inst/Hazard_Unit/stall
add wave -noupdate -expand -group Hazard /TB_MIPS_Pipeline/MIPS_Pipeline_inst/Hazard_Unit/wDest_EXE
add wave -noupdate -expand -group RF /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/clk
add wave -noupdate -expand -group RF /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/i
add wave -noupdate -expand -group RF /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/read_adr1
add wave -noupdate -expand -group RF /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/read_adr2
add wave -noupdate -expand -group RF /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/read_data1
add wave -noupdate -expand -group RF /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/read_data2
add wave -noupdate -expand -group RF -radix decimal -childformat {{{/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[0]} -radix decimal} {{/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[1]} -radix decimal} {{/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[2]} -radix decimal} {{/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[3]} -radix decimal} {{/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[4]} -radix decimal} {{/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[5]} -radix decimal} {{/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[6]} -radix decimal} {{/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[7]} -radix decimal} {{/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[8]} -radix decimal} {{/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[9]} -radix decimal} {{/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[10]} -radix decimal} {{/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[11]} -radix decimal} {{/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[12]} -radix decimal} {{/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[13]} -radix decimal} {{/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[14]} -radix decimal} {{/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[15]} -radix decimal} {{/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[16]} -radix decimal} {{/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[17]} -radix decimal} {{/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[18]} -radix decimal} {{/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[19]} -radix decimal} {{/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[20]} -radix decimal} {{/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[21]} -radix decimal} {{/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[22]} -radix decimal} {{/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[23]} -radix decimal} {{/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[24]} -radix decimal} {{/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[25]} -radix decimal} {{/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[26]} -radix decimal} {{/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[27]} -radix decimal} {{/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[28]} -radix decimal} {{/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[29]} -radix decimal} {{/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[30]} -radix decimal} {{/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[31]} -radix decimal}} -expand -subitemconfig {{/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[0]} {-height 15 -radix decimal} {/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[1]} {-height 15 -radix decimal} {/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[2]} {-height 15 -radix decimal} {/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[3]} {-height 15 -radix decimal} {/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[4]} {-height 15 -radix decimal} {/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[5]} {-height 15 -radix decimal} {/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[6]} {-height 15 -radix decimal} {/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[7]} {-height 15 -radix decimal} {/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[8]} {-height 15 -radix decimal} {/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[9]} {-height 15 -radix decimal} {/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[10]} {-height 15 -radix decimal} {/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[11]} {-height 15 -radix decimal} {/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[12]} {-height 15 -radix decimal} {/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[13]} {-height 15 -radix decimal} {/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[14]} {-height 15 -radix decimal} {/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[15]} {-height 15 -radix decimal} {/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[16]} {-height 15 -radix decimal} {/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[17]} {-height 15 -radix decimal} {/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[18]} {-height 15 -radix decimal} {/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[19]} {-height 15 -radix decimal} {/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[20]} {-height 15 -radix decimal} {/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[21]} {-height 15 -radix decimal} {/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[22]} {-height 15 -radix decimal} {/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[23]} {-height 15 -radix decimal} {/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[24]} {-height 15 -radix decimal} {/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[25]} {-height 15 -radix decimal} {/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[26]} {-height 15 -radix decimal} {/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[27]} {-height 15 -radix decimal} {/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[28]} {-height 15 -radix decimal} {/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[29]} {-height 15 -radix decimal} {/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[30]} {-height 15 -radix decimal} {/TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register[31]} {-height 15 -radix decimal}} /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/register
add wave -noupdate -expand -group RF /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/rst
add wave -noupdate -expand -group RF /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/write_adr
add wave -noupdate -expand -group RF /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/write_data
add wave -noupdate -expand -group RF /TB_MIPS_Pipeline/MIPS_Pipeline_inst/ID_inst/RF_inst/write_en
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {447 ns} 1} {{Cursor 2} {518 ns} 1} {{Cursor 3} {49889 ns} 0}
quietly wave cursor active 3
configure wave -namecolwidth 150
configure wave -valuecolwidth 117
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ps
update
WaveRestoreZoom {0 ns} {420032 ns}
