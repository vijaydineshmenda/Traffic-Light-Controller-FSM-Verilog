// Traffic Light Controller - FSM
module traffic_light_controller(
  input clk, rst,
  output reg [2:0] light
);
  // 100 = RED, 010 = YELLOW, 001 = GREEN
  parameter RED = 2'b00,
            GREEN = 2'b01,
            YELLOW = 2'b10;
            
  reg [1:0] state, next_state;
  reg [3:0] count;
  
  // State Memory
  always @(posedge clk or posedge rst) begin
    if(rst) begin
      state <= RED;
      count <= 0;
    end else begin
      state <= next_state;
      count <= count + 1;
    end
  end
  
  // Next State Logic
  always @(*) begin
    case(state)
      RED: begin
        light = 3'b100; // RED ON
        if(count == 9) next_state = GREEN;
        else next_state = RED;
      end
      GREEN: begin
        light = 3'b001; // GREEN ON
        if(count == 9) next_state = YELLOW;
        else next_state = GREEN;
      end
      YELLOW: begin
        light = 3'b010; // YELLOW ON
        if(count == 4) next_state = RED;
        else next_state = YELLOW;
      end
      default: begin
        light = 3'b100;
        next_state = RED;
      end
    endcase
  end
  
  // Counter Reset on state change
  always @(posedge clk) begin
    if(state != next_state)
      count <= 0;
  end
  
endmodule
