module tb;
  reg clk, rst;
  wire [2:0] light;
  
  traffic_light_controller uut(clk, rst, light);
  
  // Clock Generation - every 10ns toggle
  always #5 clk = ~clk;
  
  initial begin
    $monitor("Time=%0t | Light R-Y-G = %b", $time, light);
    clk = 0; rst = 1;
    #10 rst = 0;
    
    #500;
    $finish;
  end
endmodule
