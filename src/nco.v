`timescale 1ns/1ps
// NCO/DDS: f_out = ftw * f_clk / 2^32
module nco (
    input  wire               clk,
    input  wire               rst,     // reset dong bo
    input  wire        [31:0] ftw,     // tu dieu chinh tan so
    output reg  signed [11:0] sin_o,
    output reg  signed [11:0] cos_o
);
    // Bang 1/4 chu ky sin (1024 x 11 bit) -> tuong duong 4096 diem/chu ky
    (* rom_style = "block" *) reg [10:0] rom [0:1023];
    initial $readmemh("sin_rom.mem", rom);

    // Tang 1: bo tich luy pha
    reg [31:0] phase = 0;
    always @(posedge clk)
        if (rst) phase <= 0;
        else     phase <= phase + ftw;

    wire [1:0] quad = phase[31:30];
    wire [9:0] idx  = phase[29:20];

    // Tang 2: giai ma goc phan tu -> dia chi va dau
    reg [9:0] addr_s = 0, addr_c = 0;
    reg       neg_s = 0,  neg_c = 0;
    always @(posedge clk) begin
        addr_s <= quad[0] ? ~idx : idx;
        addr_c <= quad[0] ? idx  : ~idx;
        neg_s  <= quad[1];
        neg_c  <= quad[1] ^ quad[0];
    end

    // Tang 3: doc ROM 2 cong
    reg [10:0] mag_s = 0, mag_c = 0;
    reg        neg_s_d = 0, neg_c_d = 0;
    always @(posedge clk) begin
        mag_s   <= rom[addr_s];
        neg_s_d <= neg_s;
    end
    always @(posedge clk) begin
        mag_c   <= rom[addr_c];
        neg_c_d <= neg_c;
    end

    // Tang 4: gan dau
    always @(posedge clk) begin
        sin_o <= neg_s_d ? -$signed({1'b0, mag_s}) : $signed({1'b0, mag_s});
        cos_o <= neg_c_d ? -$signed({1'b0, mag_c}) : $signed({1'b0, mag_c});
    end
    initial begin sin_o = 0; cos_o = 0; end
endmodule