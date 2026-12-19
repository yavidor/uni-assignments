// 4->1 multiplexer test bench
module mux4_test;

  // Data wires
  logic d0;
  logic d1;
  logic d2;
  logic d3;

  // Select wire
  logic [1:0] sel;

  // Output wires
  logic z1;


  initial begin
    d0  = 1'b0;
    d1  = 1'b0;
    d2  = 1'b0;
    d3  = 1'b0;
    sel = 2'b00;

    #50;
    d0 = 1'b1;
    #50;
    d0 = 1'b0;
    #50;
  end

  mux4 back_and_forth (
      .d0 (d0),
      .d1 (d1),
      .d2 (d2),
      .d3 (d3),
      .sel(sel),
      .z  (z1)
  );
  // End of your code

endmodule
