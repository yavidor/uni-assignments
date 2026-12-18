import libcells::*;
module shtut_tb;

  logic nand_a;
  logic nand_b;

  logic z;
  logic ha_carry;

  NAND2 uut (
      .A(nand_a),
      .B(nand_b),
      .Z(z)
  );

  initial begin
    nand_a = 1'b0;
    nand_b = 1'b0;

    #20 nand_a = 1'b1;
    nand_b = 1'b0;

    #20 nand_a = 1'b0;
    nand_b = 1'b1;

    #20 nand_a = 1'b1;
    nand_b = 1'b1;

    #20;
  end

endmodule
