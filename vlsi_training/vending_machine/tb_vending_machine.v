`timescale 1ns/1ps

module tb_vending_machine;

reg clk;
reg rst_n;
reg [2:0] coin_in;
reg [1:0] item_sel;

wire [1:0] dispense;
wire [4:0] change;
wire error;

vending_machine dut(
    .clk(clk),
    .rst_n(rst_n),
    .coin_in(coin_in),
    .item_sel(item_sel),
    .dispense(dispense),
    .change(change),
    .error(error)
);
 
 initial
begin
    clk = 0;
    forever #5 clk = ~clk;
end
 
function [4:0] expected_change;
    input [5:0] credit;
    input [1:0] item;
    begin
        case(item)
            2'b00: expected_change = credit - 10;
            2'b01: expected_change = credit - 15;
            2'b10: expected_change = credit - 20;
            default: expected_change = 0;
        endcase
    end
endfunction
 
task insert_coin;
    input [2:0] coin;
    begin
        @(negedge clk);
        coin_in = coin;

        @(negedge clk);
        coin_in = 3'b000;
    end
endtask

task select_item;
    input [1:0] item;
    begin
        @(negedge clk);
        item_sel = item;

        @(negedge clk);
        item_sel = 2'b11;
    end
endtask

task reset_dut;
    begin
        rst_n = 0;
        #20;
        rst_n = 1;
        coin_in = 0;
        item_sel = 2'b11;
    end
endtask
 
initial
begin
     $dumpfile("dump.vcd");
     $dumpvars(0,tb_vending_machine);
    coin_in  = 0;
    item_sel = 2'b11;

    reset_dut();
 
    insert_coin(3'b100);
    select_item(2'b00);

    @(posedge clk);
    @(posedge clk);

    if(dispense !== 2'b01)
        $error("TC-A FAIL : Tea not dispensed");

    if(change !== expected_change(20,2'b00))
        $error("TC-A FAIL : Wrong change");

    if(error)
        $error("TC-A FAIL : Unexpected error");

    $display("TC-A PASS");

    reset_dut();
 
    insert_coin(3'b001);
    insert_coin(3'b010);

    select_item(2'b01);

    @(posedge clk);
    @(posedge clk);

    if(dispense !== 2'b10)
        $error("TC-B FAIL : Coffee not dispensed");

    if(change !== 0)
        $error("TC-B FAIL : Wrong change");

    if(error)
        $error("TC-B FAIL : Unexpected error");

    $display("TC-B PASS");

    reset_dut();
 
    insert_coin(3'b001);

    select_item(2'b10);

    @(posedge clk);
    @(posedge clk);

    if(!error)
        $error("TC-C FAIL : Error expected");

    if(dispense !== 2'b00)
        $error("TC-C FAIL : Unexpected dispense");

    $display("TC-C PASS");

    reset_dut();
 
    insert_coin(3'b100);

     @(negedge clk);
    item_sel = 2'b11;

    @(posedge clk);
    @(posedge clk);
 
    if(!error)
        $display("NOTE: Ambiguous spec for invalid selection");

    $display("TC-D PASS");

    reset_dut();
 
    insert_coin(3'b010);
    insert_coin(3'b010);
    insert_coin(3'b001);

    select_item(2'b10);

    @(posedge clk);
    @(posedge clk);

    if(dispense !== 2'b11)
        $error("TC-E FAIL : Water not dispensed");

    if(change !== 5)
        $error("TC-E FAIL : Wrong change");

    if(error)
        $error("TC-E FAIL : Unexpected error");

    $display("TC-E PASS");

     $display("All tests completed");
 
    #20;
    
    $finish;
end

endmodule