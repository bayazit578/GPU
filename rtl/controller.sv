`include "ctrl_codes.svh"
`include "gpu_params.svh"

module controller (
  input logic [`OPCODE_WIDTH - 1:0] op,
  input logic                       src0_zero, // zero_flag

  output logic       alu_src, // second operand of alu (imm/reg)
  output logic       ip_src,  // ip+2 or target addr
  output logic [1:0] res_src, // result from alu/mem/ip+2 

  output logic mem_write,     // mem writing enable signal
  output logic reg_write,     // reg file writing enable signal
  output logic reg_write_hi,  // for mul instruction

  output logic [`ALU_CTRL_WIDTH - 1:0] alu_control
);

  logic branch;

  logic [`ALU_CTRL_WIDTH + 7 - 1:0] controls;

  assign {
    branch,
    alu_src,
    ip_src,
    res_src,
    mem_write,
    reg_write,
    reg_write_hi,
    alu_control
  } = controls;

  always_comb begin
    case (op)
      4'h0   : controls = `NOP_CTRL_CODE;
      4'h1   : controls = `ADD_CTRL_CODE;
      4'h2   : controls = `SUB_CTRL_CODE;
      4'h3   : controls = `MUL_CTRL_CODE;
      4'h4   : controls = `DIV_CTRL_CODE;
      4'h5   : controls = `CMPGE_CTRL_CODE;
      4'h6   : controls = `RSHFT_CTRL_CODE;
      4'h7   : controls = `LSHFT_CTRL_CODE;
      4'h8   : controls = `AND_CTRL_CODE;
      4'h9   : controls = `OR_CTRL_CODE;
      4'ha   : controls = `XOR_CTRL_CODE;
      4'hb   : controls = `LD_CTRL_CODE;
      4'hc   : controls = `SET_CNST_CTRL_CODE;
      4'hd   : controls = `ST_CTRL_CODE;
      4'he   : controls = `BNZ_CTRL_CODE;
      4'hf   : controls = `READY_CTRL_CODE;
      default: controls = `DEFAULT_CTRL_CODE;
    endcase
  end

  assign ip_src = branch & ~src0_zero;

endmodule
