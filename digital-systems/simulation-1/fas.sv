// Full Adder/Subtractor template
module fas (
    input  logic a,     // Input bit a
    input  logic b,     // Input bit b
    input  logic cin,   // Carry in
    input  logic a_ns,  // A_nS (add/not subtract) control
    output logic s,     // Output S output logic cout
    output logic cout   // Carry out
);

  logic g1_out, g3_out, g4_out, g5_out, g6_out, g7_out, g8_out, g9_out;

  XNOR2 #(
      .Tpdlh(6),
      .Tpdhl(6)
  ) g1 (
      .A(a),
      .B(b),
      .Z(g1_out)
  );

  XNOR2 #(
      .Tpdlh(6),
      .Tpdhl(6)
  ) g2 (
      .A(g1_out),
      .B(cin),
      .Z(s)
  );

  XNOR2 #(
      .Tpdlh(6),
      .Tpdhl(6)
  ) g3 (
      .A(a),
      .B(a_ns),
      .Z(g3_out)
  );

  NAND2 #(
      .Tpdlh(7),
      .Tpdhl(7)
  ) g4 (
      .A(b),
      .B(g3_out),
      .Z(g4_out)
  );

  NAND2 #(
      .Tpdlh(7),
      .Tpdhl(7)
  ) g5 (
      .A(g4_out),
      .B(g4_out),
      .Z(g5_out)
  );

  XNOR2 #(
      .Tpdlh(6),
      .Tpdhl(6)
  ) g6 (
      .A(b),
      .B(g3_out),
      .Z(g6_out)
  );

  NAND2 #(
      .Tpdlh(7),
      .Tpdhl(7)
  ) g7 (
      .A(g6_out),
      .B(g6_out),
      .Z(g7_out)
  );

  NAND2 #(
      .Tpdlh(7),
      .Tpdhl(7)
  ) g8 (
      .A(cin),
      .B(g7_out),
      .Z(g8_out)
  );

  NAND2 #(
      .Tpdlh(7),
      .Tpdhl(7)
  ) g9 (
      .A(g8_out),
      .B(g8_out),
      .Z(g9_out)
  );

  OR2 #(
      .Tpdlh(4),
      .Tpdhl(4)
  ) g10 (
      .A(g5_out),
      .B(g9_out),
      .Z(cout)
  );

endmodule
