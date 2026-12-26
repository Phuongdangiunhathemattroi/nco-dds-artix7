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
<img width="1451" height="702" alt="sim" src="https://github.com/user-attachments/assets/220492b1-9a04-4a03-903b-3f7eea2800a9" />
<img width="1172" height="392" alt="timing" src="https://github.com/user-attachments/assets/245bc834-14c6-4eaa-8e7c-abaeaafd5b81" />
<img width="1072" height="401" alt="utilization" src="https://github.com/user-attachments/assets/e8379b78-0e12-45b2-b09a-36522123fe3d" />
<img width="1920" height="2560" alt="on4sw" src="https://github.com/user-attachments/assets/a965ce33-529b-49e3-ae8e-a07f79cd1f26" />
<img width="1920" height="2560" alt="onsw1" src="https://github.com/user-attachments/assets/acfc45d0-93c9-43aa-8d5b-cffbf9e6c222" />


