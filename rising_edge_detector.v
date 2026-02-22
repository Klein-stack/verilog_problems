//Moore model implementation of falling edge detector

//module declaration
module falling_edge_det (
	input x,
	input clk, rst,
	output reg y
	);
	
//symbolic fsm declaration
localparam [1:0] 
	zero = 2'b00,
	edg = 2'b01,
	one = 2'b11;
	
//signal declaration (?)
reg [1:0] present_state, next_state;

always @(posedge clk or posedge rst) begin
	if (rst) 
		present_state <= zero;
	else
		present_state <= next_state;
end

//next state logic
always @(*) begin
	next_state = present_state;
	y = 1'b0;
	case (present_state)
		one : begin
	
			if (x)
				next_state = present_state;
		        else
		       		next_state = edg;
		       		
		       	end
		 edg : begin
		 	y = 1'b1;
		 	if (!x)
		 		next_state = zero;
		 	end
		 zero : begin
		 	if (x)
		 		next_state = one;
		 	else
		 		next_state = present_state;
		 	end
		 default : next_state = zero;
  	endcase
end

endmodule



