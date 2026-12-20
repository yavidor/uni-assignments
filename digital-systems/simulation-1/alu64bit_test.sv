// 64-bit ALU test bench
module alu64bit_test;

  // Input wires
  logic [63:0] a;
  logic [63:0] b;
  logic cin;
  logic [1:0] op;

  // Output wires
  logic [63:0] s1;
  logic cout1;


  initial begin
    // Set initial values, a = max, rest are 0
    a   = 0;
    b   = {{63{1'b1}}, 1'b0};
    cin = 1;
    op  = 2'b10;
    // Wait 50ps in order for everything to settle + padding to 50 for
    // convience when simulating
    #2000;
    // Set the a input to 0
    a = 1;
    #2000;

    // a   = 0;
    // b   = {{63{1'b1}}, 1'b0};
    // op  = 2'b10;
    // cin = 1;
    // #2000;
    // a = 1;
    // #2000;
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
