module and_gate (
    input  logic a,
    input  logic b,
    output logic c
);
  assign out = a & b;
endmodule


module nand_gate (
    input  logic a,
    input  logic b,
    output logic c
);
  logic a_and_b;
  assign c = ~a_and_b;
  and_gate foo (
      .a(a),
      .b(b),
      .c(a_and_b)
  );
endmodule

module scratch (
    input  logic in,
    output logic out
);
  nand_gate oops (
      .a(in),
      .b(in),
      .c(out)
  );
endmodule
