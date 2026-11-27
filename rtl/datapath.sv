`include "gpu_params.svh"

module datapath (
  input logic clk,
  input logic reset,

  input logic [1:0] res_src,
  input logic       ip_src,
  input logic       ip_en,
  input logic       ip_reset,
  input logic       reg_write,
  input logic       alu_src,
  input logic [3:0] alu_control,

  output logic zf,

  output logic [ 3:0] ip,
  input  logic [15:0] instr,

  output logic [11:0] mem_addr,
  output logic [ 7:0] write_data,
  input  logic [ 7:0] read_data,

  input logic [3:0] core_id
);

  // ip logic 
  logic ip_plus1, ip_target;

  always_ff @(posedge clk, posedge arst) begin
    if (arst) ip <= 0;
    else      ip <= ip_next;
  end

  assign ip_plus1 = ip + `IP_WIDTH'b1;

  assign ip_next = ip_src ? ip_target : ip_plus1;


  // reg_file logic
  logic [`REG_WIDTH - 1:0] src0_data, src1_data, src2_data;

  logic [`ALU_WIDTH - 1:0] alu_result;
  logic [`REG_WIDTH - 1:0] result;

  reg_file u_rf (
    .clk (clk),

    .ra0 (instr [11:8]),
    .ra1 (instr [ 7:4]),
    .ra2 (instr [ 3:0]),

    .rd0 (src0_data),
    .rd1 (src1_data),
    .rd2 (src2_data),

    .wa0 (dst   ),
    .wa1 (dst_hi),

    .wd0 (result           ),
    .wd1 (alu_result [15:8]),

    .we0 (reg_write),
    .we1 (reg_write_hi)
  );

endmodule
