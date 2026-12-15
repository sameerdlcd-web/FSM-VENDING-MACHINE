`timescale 1ns/1ps

module tb;

    reg clk, rst, coin5, coin10;
    wire dispense;

    vending_machine uut (
        .clk(clk),
        .rst(rst),
        .coin5(coin5),
        .coin10(coin10),
        .dispense(dispense)
    );

    always #5 clk = ~clk;

    task insert_coin5;
        begin
            @(negedge clk); coin5 = 1;
            @(negedge clk); coin5 = 0;
        end
    endtask

    task insert_coin10;
        begin
            @(negedge clk); coin10 = 1;
            @(negedge clk); coin10 = 0;
        end
    endtask

    initial begin
        clk = 0;
        rst = 1;
        coin5 = 0;
        coin10 = 0;

        repeat (2) @(negedge clk);
        rst = 0;

        // Test 1: Rs.5 + Rs.5 + Rs.5
        insert_coin5();
        insert_coin5();
        insert_coin5();
        @(posedge clk); #1;
        if (dispense !== 1'b1)
            $error("Test 1 failed: expected dispense");

        @(posedge clk); #1;

        // Test 2: Rs.10 + Rs.5
        insert_coin10();
        insert_coin5();
        @(posedge clk); #1;
        if (dispense !== 1'b1)
            $error("Test 2 failed: expected dispense");

        @(posedge clk); #1;

        // Test 3: Rs.10 + Rs.10
        // Simplified design dispenses but does not return change.
        insert_coin10();
        insert_coin10();
        @(posedge clk); #1;
        if (dispense !== 1'b1)
            $error("Test 3 failed: expected dispense");

        @(posedge clk); #1;

        $display("All vending machine test sequences completed.");
        $finish;
    end

    initial begin
        $monitor("t=%0t rst=%b coin5=%b coin10=%b dispense=%b",
                 $time, rst, coin5, coin10, dispense);
    end

endmodule
