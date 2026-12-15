`timescale 1ns / 1ps

module vending_machine (
    input  logic clk,
    input  logic rst,
    input  logic coin5,
    input  logic coin10,
    output logic dispense
);

    typedef enum logic [2:0] {
        IDLE,
        S5,
        S10,
        S15,
        DISPENSE
    } state_t;

    state_t current_state, next_state;

    // State transition logic
    always_comb begin
        next_state = current_state;

        case (current_state)
            IDLE:
                if (coin5)
                    next_state = S5;
                else if (coin10)
                    next_state = S10;

            S5:
                if (coin5)
                    next_state = S10;
                else if (coin10)
                    next_state = S15;

            S10:
                if (coin5 || coin10)
                    next_state = DISPENSE;

            S15:
                next_state = DISPENSE;

            DISPENSE:
                next_state = IDLE;

            default:
                next_state = IDLE;
        endcase
    end

    // State register
    always_ff @(posedge clk or posedge rst) begin
        if (rst)
            current_state <= IDLE;
        else
            current_state <= next_state;
    end

    // Moore output logic
    always_comb begin
        dispense = (current_state == DISPENSE);
    end

endmodule
