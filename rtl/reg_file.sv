`include "gpu_params.svh"

module reg_file (
  input logic clk,

  input logic [`REG_ADDR_WIDTH - 1:0] ra0,
  input logic [`REG_ADDR_WIDTH - 1:0] ra1,
  input logic [`REG_ADDR_WIDTH - 1:0] ra2,

  input logic [`REG_WIDTH - 1:0] rd0,
  input logic [`REG_WIDTH - 1:0] rd1,
  input logic [`REG_WIDTH - 1:0] rd2,

  input logic [`REG_ADDR_WIDTH - 1:0] wa0,
  input logic [`REG_ADDR_WIDTH - 1:0] wa1,

  input logic [`REG_WIDTH - 1:0] wd0,
  input logic [`REG_WIDTH - 1:0] wd1,

  input logic we0,
  input logic we1
);

  logic [`REG_WIDTH - 1:0] rf [0:`REG_COUNT - 1];

  always_comb begin
    rd0 = rf [ra0];
    rd1 = rf [ra1];
    rd2 = rf [ra2];
  end

  always_ff @(posedge clk) begin
    if (we0) rf [wa0] <= wd0;
    if (we1) rf [wa1] <= wd1;
  end

endmodule
