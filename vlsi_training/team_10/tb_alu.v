`timescale 1ns/1ps

module tb_alu;

    reg  [3:0] a;
    reg  [3:0] b;
    reg  [3:0] op_code;

    wire [3:0] out;
    wire carry_flag;

     alu dut (
        .a(a),
        .b(b),
        .op_code(op_code),
        .out(out),
        .carry_flag(carry_flag)
    );

    localparam ADD = 4'b0001;
    localparam AND = 4'b0010;
    localparam SUB = 4'b0011;
    localparam OR  = 4'b0100;
    localparam XOR = 4'b0101;
    localparam INC = 4'b1011;
    localparam DEC = 4'b1100;
    localparam SHL = 4'b1110;

    initial begin

         $display("Time\tOpcode\tA\tB\tOUT\tCarry");
 
        a = 4'd7;
        b = 4'd5;
        op_code = ADD;
        #10;
        $display("%0t\tADD\t%d\t%d\t%d\t%b",$time,a,b,out,carry_flag);

 
        a = 4'd15;
        b = 4'd1;
        op_code = ADD;
        #10;
        $display("%0t\tADD\t%d\t%d\t%d\t%b",$time,a,b,out,carry_flag);

        a = 4'd9;
        b = 4'd3;
        op_code = SUB;
        #10;
        $display("%0t\tSUB\t%d\t%d\t%d\t%b",$time,a,b,out,carry_flag);

        a = 4'b1010;
        b = 4'b1100;
        op_code = AND;
        #10;
        $display("%0t\tAND\t%b\t%b\t%b\t%b",$time,a,b,out,carry_flag);

        a = 4'b1010;
        b = 4'b1100;
        op_code = OR;
        #10;
        $display("%0t\tOR\t%b\t%b\t%b\t%b",$time,a,b,out,carry_flag);

        a = 4'b1010;
        b = 4'b1100;
        op_code = XOR;
        #10;
        $display("%0t\tXOR\t%b\t%b\t%b\t%b",$time,a,b,out,carry_flag);

        a = 4'd14;
        b = 4'd0;
        op_code = INC;
        #10;
        $display("%0t\tINC\t%d\t-\t%d\t%b",$time,a,out,carry_flag);

        a = 4'd15;
        op_code = INC;
        #10;
        $display("%0t\tINC\t%d\t-\t%d\t%b",$time,a,out,carry_flag);

        a = 4'd8;
        op_code = DEC;
        #10;
        $display("%0t\tDEC\t%d\t-\t%d\t%b",$time,a,out,carry_flag);

        a = 4'd0;
        op_code = DEC;
        #10;
        $display("%0t\tDEC\t%d\t-\t%d\t%b",$time,a,out,carry_flag);

        a = 4'b0011;
        b = 4'd2;
        op_code = SHL;
        #10;
        $display("%0t\tSHL\t%b\t%d\t%b\t%b",$time,a,b,out,carry_flag);

        a = 4'd0;
        b = 4'd0;
        op_code = 4'b1111;
        #10;
        
        $display("%0t\tDEF\t%d\t%d\t%d\t%b",$time,a,b,out,carry_flag);

        $finish;

    end

endmodule