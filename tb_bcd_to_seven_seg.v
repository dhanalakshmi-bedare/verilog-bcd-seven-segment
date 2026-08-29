`timescale 1ns / 1ps

module tb_bcd_to_seven_seg;
    reg  [3:0] bcd;
    wire [6:0] seg;
    integer    errors;

    bcd_to_seven_seg uut (.bcd(bcd), .seg(seg));

    initial begin
        errors = 0;
        $display("=== BCD to 7-segment ===");
        bcd = 4'd0; #1; if (seg !== 7'b1111110) errors = errors + 1;
        bcd = 4'd1; #1; if (seg !== 7'b0110000) errors = errors + 1;
        bcd = 4'd8; #1; if (seg !== 7'b1111111) errors = errors + 1;
        bcd = 4'd9; #1; if (seg !== 7'b1111011) errors = errors + 1;
        bcd = 4'd10; #1; if (seg !== 7'b0000000) errors = errors + 1;
        if (errors == 0) $display("ALL TESTS PASSED");
        else $display("%0d TEST(S) FAILED", errors);
        $finish;
    end
endmodule
