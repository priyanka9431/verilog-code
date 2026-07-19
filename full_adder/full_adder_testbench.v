module tb_top;
  reg a, b, Ci;
  wire s, c_out;
  
  full_adder fa(a, b, Ci,s, c_out);
  
  initial begin
     $dumpfile("dump.vcd");
    $dumpvars(0, tb_top);
    $monitor("At time %0t: a=%b b=%b Ci=%b, sum=%b, carry=%b",$time,    a,b,Ci,s,c_out);
    a = 0; b = 0; Ci = 0;
    #1;
    a = 0; b = 0; Ci = 1;
    #1;
    a = 0; b = 1; Ci = 0;
    #1;
    a = 0; b = 1; Ci = 1;
    #1;
    a = 1; b = 0; Ci = 0;
    #1;
    a = 1; b = 0; Ci = 1;
    #1;
    a = 1; b = 1; Ci = 0;
    #1;
    a = 1; b = 1; Ci = 1;
  end
  
endmodule
