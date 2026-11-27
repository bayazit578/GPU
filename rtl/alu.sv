`include "gpu_params.svh"

module alu (
  input  logic [`ALU_WIDTH - 1:0] a,
  input  logic [`ALU_WIDTH - 1:0] b,
  input  logic [             3:0] func,

  output logic [2 * `ALU_WIDTH - 1:0] res,

  output logic nf,
  output logic zf,
  output logic cf,
  output logic vf
);

  localparam logic [3:0]
    ALU_AND   = 4'b0000,
    ALU_OR    = 4'b0001,
    ALU_ADD   = 4'b0010,
    ALU_CMPGE = 4'b0011,
    ALU_RSHFT = 4'b0100,
    ALU_LSHFT = 4'b0101,
    ALU_SUB   = 4'b0110,
    ALU_XOR   = 4'b1000,
    ALU_MUL   = 4'b1001,
    ALU_DIV   = 4'b1010;

  logic [`ALU_WIDTH - 1:0] sum_op;
  logic [`ALU_WIDTH - 1:0] b_muxed;
  logic [`ALU_WIDTH - 1:0] result_low;

  logic [2 * `ALU_WIDTH - 1:0] mul_op;

  logic sub_mode;
  logic c_out;

  assign sub_mode = (func == ALU_SUB) || (func == ALU_CMPGE);
  assign b_muxed  = sub_mode ? ~b : b;

  prefix_adder u_adder (
    .a     (a        ),
    .b     (b_muxed  ),
    .c_in  (sub_mode ),
    .sum   (sum_op   ),
    .c_out (c_out    )
  );

  logic  cmpge_op;
  assign cmpge_op = c_out;

  always_comb begin
    result_low = '0;

    case (func)
      ALU_AND  : result_low = a & b;
      ALU_OR   : result_low = a | b;
      ALU_ADD  : result_low = sum_op;
      ALU_SUB  : result_low = sum_op;
      ALU_CMPGE: result_low = {{(`ALU_WIDTH - 1){1'b0}}, cmpge_op};
      ALU_RSHFT: result_low = a >> b[2:0];
      ALU_LSHFT: result_low = a << b[2:0];
      ALU_XOR  : result_low = a ^ b;
      ALU_DIV  : result_low = (b != '0) ? a / b : '0;
      default  : result_low = '0;
    endcase
  end

  assign mul_op = a * b;

  always_comb begin
    res = {{`ALU_WIDTH{1'b0}}, result_low};

    if (func == ALU_MUL) begin
      res = mul_op;
    end
  end

  always_comb begin
    nf = res[`ALU_WIDTH - 1];
    zf = (res == '0);
    cf = c_out;
    vf = (~(a [`ALU_WIDTH - 1] ^ b_muxed [`ALU_WIDTH - 1]))
         & (a [`ALU_WIDTH - 1] ^ sum_op  [`ALU_WIDTH - 1]);
  end

endmodule
