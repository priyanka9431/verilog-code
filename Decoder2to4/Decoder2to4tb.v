// Code your testbench here
// or browse Examples
module decoder2_4_tb();
  reg [1:0] i;
  wire [3:0] y;
  
  decoder2_4 dut(.i(i), .y(y) );
  
  initial begin 
        $dumpfile("dump.vcd");
    $dumpvars(0, decoder2_4_tb);
    
    $monitor("time=%0t, input=%b, output=%b",$time,i,y);
    
    
    i = 2'b00; #10;
    i = 2'b10; #10;
    i = 2'b01; #10;
    i = 2'b11; #10;
    
   
    
 
  $finish;
    
  
    
  end
endmodule
