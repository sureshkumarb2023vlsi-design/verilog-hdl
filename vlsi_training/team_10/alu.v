module alu(a,b,op_code,out,carry_flag);
input [3:0] a;
input [3:0] b;
input [3:0] op_code;
output reg [3:0] out;
output reg carry_flag;

parameter ADD = 4'b0001;
parameter AND = 4'b0010;
parameter SUB = 4'b0011;
parameter OR  = 4'b0100;
parameter XOR = 4'B0101;
parameter INC = 4'b1011;
parameter DEC = 4'b1100;
parameter SHL = 4'b1110;


always @(*) begin
      carry_flag = 1'b0;


     case (op_code)
           ADD: begin
                {carry_flag,out} = a+b;
            end
           
           AND: begin
		         out = a&b;
	        end

	       SUB: begin
		        {carry_flag,out} = a-b;
	        end

	       OR: begin
	        	out = a|b;
	        end

	       XOR: begin
		        out = a^b;
	        end

	       INC: begin
		        {carry_flag,out} = a + 1'b1;
     	    end
 
	       DEC: begin
	        	{carry_flag,out} = a - 1'b1;
	        end

	       SHL: begin
		        out = a << b;
	        end


          default: begin
            out = 4'b0000;
            carry_flag = 1'b0;
        end
     endcase
end
endmodule
