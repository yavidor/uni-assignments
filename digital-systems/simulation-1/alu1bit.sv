// 1-bit ALU template
module alu1bit (
    input  logic       a,    // Input bit a
    input  logic       b,    // Input bit b
    input  logic       cin,  // Carry in
    input  logic [1:0] op,   // Operation
    output logic       s,    // Output S
    output logic       cout  // Carry out
);

  // Put your code here
  // ------------------
  mux4 mymux (
      .d0 (a),
      .d1 (b),
      .d3 (0'b1),
      .sel(a),
      .z  (s)
  );

  // End of your code

endmodule
