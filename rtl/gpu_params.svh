`ifndef GPU_PARAMS_SVH
`define GPU_PARAMS_SVH

// instructions
`define INSTR_WIDTH    16
`define OPCODE_WIDTH   4

// gp registers
`define REG_WIDTH      8
`define REG_ADDR_WIDTH 4
`define REG_COUNT      16

// ip
`define IP_WIDTH       4

// alu
`define ALU_CTRL_WIDTH 4
`define ALU_WIDTH      `REG_WIDTH

// cores
`define CORE_COUNT     16
`define CORE_ID_WIDTH  4

// shared memory
`define MEM_ADDR_WIDTH 12
`define MEM_DATA_WIDTH 8
`define MEM_BANK_COUNT 16
`define MEM_BANK_SIZE  256

`endif
