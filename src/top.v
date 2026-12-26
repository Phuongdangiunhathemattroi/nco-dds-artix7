`timescale 1ns/1ps
module top (
    input  wire        clk,        // 100 MHz
    input  wire        btnC,       // reset (BTN0)
    input  wire [3:0]  sw,         // chinh tan so
    output wire [3:0]  led,
    output wire        pdm_sin,
    output wire        pdm_cos
);
    reg [3:0]  sw1 = 0, sw2 = 0;
    reg        r1 = 0,  r2 = 0;
    always @(posedge clk) begin
        sw1 <= sw;   sw2 <= sw1;
        r1  <= btnC; r2  <= r1;
    end

    // Moi nac ~97.66 kHz, toi da ~1.46 MHz
    (* mark_debug = "true" *) wire        [31:0] ftw = {6'b0, sw2, 22'b0};
    (* mark_debug = "true" *) wire signed [11:0] sin_w;
    (* mark_debug = "true" *) wire signed [11:0] cos_w;

    nco u_nco (.clk(clk), .rst(r2), .ftw(ftw), .sin_o(sin_w), .cos_o(cos_w));

    // DAC sigma-delta bac 1
    reg [12:0] sd_s = 0, sd_c = 0;
    always @(posedge clk) begin
        sd_s <= sd_s[11:0] + {~sin_w[11], sin_w[10:0]};
        sd_c <= sd_c[11:0] + {~cos_w[11], cos_w[10:0]};
    end

    assign pdm_sin = sd_s[12];
    assign pdm_cos = sd_c[12];
    assign led     = sw2;
endmodule