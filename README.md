# NCO/DDS tạo sin/cos chỉnh tần số động (Artix-7 A7-35)

Sinh viên: Ngô Thị Kim Phương

## Nguyên lý
Bộ tích lũy pha 32 bit, ROM 1/4 chu kỳ sin, ngõ ra sin/cos 12 bit.
f_out = FTW x f_clk / 2^32, clock 100 MHz, mỗi nấc switch ~97,66 kHz.

## Cấu trúc
- src/: nco.v, top.v, sin_rom.mem
- sim/: tb_nco.v
- constraints/: chan.xdc (Arty A7-35T)

## Cách chạy (Vivado 2022.2)
1. Tạo project với part xc7a35ticsg324-1L.
2. Thêm file trong src, sim, constraints.
3. Run Simulation, gõ `run all`, kết quả PASS.
4. Generate Bitstream.

## Kết quả mô phỏng
![Sóng sin/cos](mophong/sim.png)
![Timing](mophong/timing.png)
![Utilization](mophong/utilization.png)
