// 1-bit ALU test bench
module alu1bit_test;

  // Input wires
  logic a;
  logic b;
  logic cin;
  logic [1:0] op;

  // Output wires
  logic s1;
  logic cout1;


  initial begin
    // Set initial values, a = max, rest are 0
    // a   = 0;
    // b   = {64{1'b1}};
    // cin = 0;
    // op  = 2'b10;
    // Wait 50ps in order for everything to settle + padding to 50 for
    // convience when simulating
    // #1171;
    // Set the a input to 0
    // a = 1;
    // #1171;
    // a   = 0;
    // b   = 0;
    // op  = 2'b10;
    // cin = 0;
    // #1171;
    //
    a   = 0;
    b   = {1'b0, {63{1'b1}}};
    op  = 2'b10;
    cin = 0;
    #2000;
    a = 1;
    #2000;
  end

  alu64bit longest_tpd (
      .a(a),
      .b(b),
      .cin(cin),
      .op(op),
      .s(s1),
      .cout(cout1)
  );
endmodule
