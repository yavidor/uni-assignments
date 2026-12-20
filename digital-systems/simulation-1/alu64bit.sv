// 64-bit ALU
module alu64bit (
    input  logic [63:0] a,    // Input bit a
    input  logic [63:0] b,    // Input bit b
    input  logic        cin,  // Carry in
    input  logic [ 1:0] op,   // Operation
    output logic [63:0] s,    // Output S
    output logic        cout  // Carry out
);

  logic [63:0] inner_wires;
  genvar i;
  generate
    for (i = 0; i < 64; i++) begin
      alu1bit onebit (
          .a(a[i]),
          .b(b[i]),
          .cin(i == 0 ? cin : inner_wires[i-1]),
          .op(op),
          .s(s[i]),
          .cout(inner_wires[i])
      );
    end
  endgenerate
  assign cout = inner_wires[63];
endmodule
