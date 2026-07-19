module full_adder(input a, b, Ci , output S, Cout);
  assign S = a ^ b ^ Ci;
  assign Cout = {(a&b) || Ci&(a||b)} ;
endmodule
