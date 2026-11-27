`include "gpu_params.svh"

module core_single (
  input logic clk,
  input logic rst,

  output logic [   `IP_WIDTH - 1:0] ip,
  input  logic [`INSTR_WIDTH - 1:0] instr,

  output logic                        mem_write,
  output logic [2 * `ALU_WIDTH - 1:0] alu_result,
  output logic [  `INSTR_WIDTH - 1:0] write_data,
  input  logic [  `INSTR_WIDTH - 1:0] read_data
);

  typedef enum logic [2:0] {
    S_FETCH,
    S_DECODE,
    S_EXECUTE,
    S_MEM,
    S_WRITEBACK
  } state_t;

  

endmodule
