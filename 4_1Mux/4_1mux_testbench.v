module tb_mux_4to1;
    reg i0;
    reg i1;
    reg i2;
    reg i3;
    reg [1:0] sel;
    wire y;

    
    mux_4to1 uut (
        .i0(i0), 
        .i1(i1), 
        .i2(i2), 
        .i3(i3), 
        .sel(sel), 
        .y(y)
    );

    initial begin
      
       $dumpfile("dump.vcd");
       $dumpvars(0, tb_mux_4to1);

      
        $monitor("Time = %0t | Inputs: i3=%b i2=%b i1=%b i0=%b | Sel = %b | Output: y = %b", 
                 $time, i3, i2, i1, i0, sel, y);
        
        i0 = 1'b1;
        i1 = 1'b0;
        i2 = 1'b1;
        i3 = 1'b0;
        sel = 2'b00;
        
        
        #10; sel = 2'b00; 
        #10; sel = 2'b01; 
        #10; sel = 2'b10; 
        #10; sel = 2'b11; 
       
        #10;
        $finish;
    end
      
endmodule

