module encoder4_2_tb();
  reg [3:0] i;
  wire [1:0] y;
  
  encoder4_2 dut(.i(i), .y(y) );
  
  initial begin 
        $dumpfile("dump.vcd");
    $dumpvars(0, encoder4_2_tb);
    
    $monitor("time=%0t, input=%b, output=%b",$time,i,y);
    
    
    i = 4'b0001; #10;
    i = 4'b0010; #10;
    i = 4'b0100; #10;
    i = 4'b1000; #10;
    
    i = 4'b1101; #10;
    i = 4'b1111; #10;
    i = 4'b1011; #10;
    
 
  $finish;
    
  
    
  end
endmodule
    


