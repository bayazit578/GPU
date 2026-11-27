module mux_8 #(
  parameter WIDTH = 32
)(
  input  logic [WIDTH - 1:0] d0, d1, d2, d3, 
                             d4, d5, d6, d7,
  input  logic [        1:0] select,
  output logic [WIDTH - 1:0] y
);

  always_comb begin
    case (select)
      3'b000 : y = d0;
      3'b001 : y = d1;
      3'b010 : y = d2;
      3'b011 : y = d3;
      3'b100 : y = d4;
      3'b101 : y = d5;
      3'b110 : y = d6;
      3'b111 : y = d7;
      default: y = '0;
    endcase
  end

endmodule
