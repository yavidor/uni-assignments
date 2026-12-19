// 1-bit ALU template
module alu1bit (
    input  logic       a,    // Input bit a
    input  logic       b,    // Input bit b
    input  logic       cin,  // Carry in
    input  logic [1:0] op,   // Operation
    output logic       s,    // Output S
    output logic       cout  // Carry out
);

    logic g1_out, g2_out, g3_out, g4_out, g5_out, add_s
  // Put your code here
  // ------------------
    OR2 #(
      .Tpdlh(4),
      .Tpdlh(4)
    ) g1 (
        .A(a),
        .B(b),
        .Z(g1_out)
  );

    NAND2 #(
      .Tpdlh(7),
      .Tpdlh(7)
    ) g2 (
        .A(g1_out),
        .B(g1_out),
        .Z(g2_out)
  );

  XNOR2 #(
      .Tpdlh(6),
      .Tpdhl(6)
  ) g3 (
      .A(a),
      .B(b),
      .Z(g3_out)
  );

NAND2 #(
      .Tpdlh(7),
      .Tpdlh(7)
) g4 (
    .A(g3_out),
    .B(g3_out),
    .Z(g4_out)
  );

NAND2 #(
      .Tpdlh(7),
      .Tpdlh(7)
    ) g5 (
      .A(g6_out),
      .B(g6_out),
      .Z(g7_out)
  );

    
  mux4 mymux (
      .d0 (op[0]),
      .d1 (b),
      .d3 (0'b1),
      .sel(a),
      .z  (s)
  );

  // End of your code

endmodule
