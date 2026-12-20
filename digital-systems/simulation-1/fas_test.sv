// Full Adder/Subtractor test bench
module fas_test;

  // Input wires
  logic a;
  logic b;
  logic cin;

  // Control wire
  logic a_ns;

  // Output wires
  logic s1;
  logic cout1;

  initial begin
    // Set initial values
    a = 1'b1;
    b = 1'b0;
    cin = 1'b0;
    a_ns = 1'b0;

    // Wait 50ps in order for everything to settle + padding to 50 for
    // convience when simulating
    #50;
    // Set the b input to 1
    b = 1'b1;
    #50;
    // Set the b input to 0
    b = 1'b0;
    #50;

  end

  fas back_and_forth (
      .a(a),
      .b(b),
      .cin(cin),
      .a_ns(a_ns),
      .cout(cout1),
      .s(s1)
  );

endmodule
