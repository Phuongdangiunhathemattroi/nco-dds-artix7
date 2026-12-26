`timescale 1ns/1ps
module tb_nco;
    reg clk = 0, btnC = 1;
    reg [3:0] sw = 0;
    wire [3:0] led;
    wire pdm_sin, pdm_cos;

    top dut (.clk(clk), .btnC(btnC), .sw(sw), .led(led),
             .pdm_sin(pdm_sin), .pdm_cos(pdm_cos));

    always #5 clk = ~clk;   // 100 MHz

    integer errors = 0;

    task test_freq(input [3:0] value);
        real t0, t1, f_meas, f_exp;
        integer i, r;
        begin
            sw = value;
            repeat (20) @(posedge clk);
            @(negedge dut.sin_w[11]); t0 = $realtime;   // sin qua 0 di len
            repeat (5) @(negedge dut.sin_w[11]);
            t1 = $realtime;
            f_meas = 5.0e9 / (t1 - t0);
            f_exp  = value * 100.0e6 / 1024.0;
            $display("sw=%0d  f_ly_thuyet=%0.1f Hz  f_do=%0.1f Hz", value, f_exp, f_meas);
            if (f_meas < f_exp*0.99 || f_meas > f_exp*1.01) errors = errors + 1;
            for (i = 0; i < 1000; i = i + 1) begin      // sin^2 + cos^2 = A^2
                @(negedge clk);
                r = $signed(dut.sin_w)*$signed(dut.sin_w) + $signed(dut.cos_w)*$signed(dut.cos_w);
                if (r < 2045*2045 || r > 2049*2049) errors = errors + 1;
            end
        end
    endtask

    initial begin
        repeat (10) @(posedge clk);
        btnC = 0;
        test_freq(4'd1);     // ~97.66 kHz
        test_freq(4'd10);    // ~976.6 kHz
        test_freq(4'd2);     // ~195.3 kHz
        if (errors == 0) $display("PASS");
        else             $display("FAIL: %0d loi", errors);
        $finish;
    end
endmodule