`include "gpu_params.svh"

module core (
    input  logic clk,
    input  logic rst,

    input  logic start,
    output logic ready,

    input  logic [`CORE_ID_WIDTH-1:0] core_id,

    // Instruction memory interface
    output logic [`IP_WIDTH    - 1:0] ip,
    input  logic [`INSTR_WIDTH - 1:0] instr,

    // Data memory interface
    output logic [`MEM_ADDR_WIDTH - 1:0] mem_addr,
    output logic [`REG_WIDTH      - 1:0] write_data,
    input  logic [`REG_WIDTH      - 1:0] read_data,

    output logic mem_write
);

    logic src0_zero;
    logic branch;

    logic ip_src;
    logic ip_en;
    logic ip_reset;

    logic alu_src;
    logic [`ALU_CTRL_WIDTH-1:0] alu_control;

    logic reg_write;
    logic reg_write_hi;
    logic [1:0] res_src;

    controller u_controller (
      .op        (instr [15:12]),
      .src0_zero (src0_zero    ),
      
      .alu_src (alu_src    ),
      .ip_src  (alu_control),
      .res_src (res_src    ),

      .mem_write    (mem_write   ),
      .reg_write    (reg_write   ),
      .reg_write_hi (reg_write_hi),

      .alu_control (alu_control)
    );

    datapath u_datapath (
      .clk (clk),
      .rst (rst),

      .res_src     (res_src    ),
      .ip_src      (ip_src     ),
      .reg_write   (reg_write  ),
      .alu_src     (alu_src    ),
      .alu_control (alu_control),

      .src0_zero (src0_zero),
      
      .ip    (ip   ),
      .instr (instr),

      .mem_addr   (mem_addr  ),
      .write_data (write_data),
      .read_data  (read_data ),

      .core_id ()
    );

endmodule
