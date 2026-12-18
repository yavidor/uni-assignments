// 2->1 multiplexer template
module mux2 (
    input  logic d0,   // Data input 0
    input  logic d1,   // Data input 1
    input  logic sel,  // Select input
    output logic z     // Output
);

  logic g1_out, g2_out, g3_out, g4_out, g5_out;

  NAND2 #(
      .Tpdlh(7),
      .Tpdhl(7)
  ) g1 (
      .A(sel),
      .B(sel),
      .Z(g1_out)
  );

  NAND2 #(
      .Tpdlh(7),
      .Tpdhl(7)
  ) g2 (
      .A(g1_out),
      .B(d0),
      .Z(g2_out)
  );

  NAND2 #(
      .Tpdlh(7),
      .Tpdhl(7)
  ) g3 (
      .A(g2_out),
      .B(g2_out),
      .Z(g3_out)
  );

  NAND2 #(
      .Tpdlh(7),
      .Tpdhl(7)
  ) g4 (
      .A(sel),
      .B(d1),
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

  OR2 #(
      .Tpdlh(4),
      .Tpdhl(4)
  ) g_6 (
      .A(g3_out),
      .B(g5_out),
      .Z(Z)
  );
endmodule
