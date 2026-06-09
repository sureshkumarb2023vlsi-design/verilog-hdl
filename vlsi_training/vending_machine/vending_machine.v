module vending_machine(
    input clk,
    input rst_n,
    input [2:0] coin_in,
    input [1:0] item_sel,

    output reg [1:0] dispense,
    output reg [4:0] change,
    output reg error
);

     parameter IDLE    = 1'b0;
    parameter PROCESS = 1'b1;

     parameter TEA_PRICE    = 6'd10;
    parameter COFFEE_PRICE = 6'd15;
    parameter WATER_PRICE  = 6'd20;

    reg state;
    reg [5:0] credit;
    reg [1:0] sel_reg;

    always @(posedge clk or negedge rst_n)
    begin
        if(!rst_n)
        begin
            state    <= IDLE;
            credit   <= 6'd0;
            sel_reg  <= 2'b11;

            dispense <= 2'b00;
            change   <= 5'd0;
            error    <= 1'b0;
        end
        else
        begin
             dispense <= 2'b00;
            change   <= 5'd0;
            error    <= 1'b0;

            case(state)

           
            IDLE:
            begin
                 case(coin_in)
                    3'b001: credit <= credit + 6'd5;
                    3'b010: credit <= credit + 6'd10;
                    3'b100: credit <= credit + 6'd20;
                    default: credit <= credit;
                endcase

                 if(item_sel != 2'b11)
                begin
                    sel_reg <= item_sel;
                    state   <= PROCESS;
                end
            end
 
            PROCESS:
            begin
                case(sel_reg)

                 2'b00:
                begin
                    if(credit >= TEA_PRICE)
                    begin
                        dispense <= 2'b01;
                        change   <= credit - TEA_PRICE;
                        credit   <= 6'd0;
                    end
                    else
                        error <= 1'b1;

                    state <= IDLE;
                end

                 2'b01:
                begin
                    if(credit >= COFFEE_PRICE)
                    begin
                        dispense <= 2'b10;
                        change   <= credit - COFFEE_PRICE;
                        credit   <= 6'd0;
                    end
                    else
                        error <= 1'b1;

                    state <= IDLE;
                end

                 2'b10:
                begin
                    if(credit >= WATER_PRICE)
                    begin
                        dispense <= 2'b11;
                        change   <= credit - WATER_PRICE;
                        credit   <= 6'd0;
                    end
                    else
                        error <= 1'b1;

                    state <= IDLE;
                end

                default:
                begin
                    error <= 1'b1;
                    state <= IDLE;
                end

                endcase
            end

            endcase
        end
    end

endmodule