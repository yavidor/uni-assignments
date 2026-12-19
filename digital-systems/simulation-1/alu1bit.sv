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
    .A(op[0]),
    .B(op[1]),
    .Z(g5_out)
  );

    fas fas1 (
        .a(a),
        .b(b),
        .cin(cin),
        .a_ns(g5_out),
        //.cout(cout),
        s.(add_s)
    );

    
  mux4 mux1 (
      .d0 (g2_out),
      .d1 (g4_out),
      .d2 (add_s),
      .d3 (add_s),
      .sel(op[0],op[1]),
      .z(s)
  );

  // End of your code

endmodule
