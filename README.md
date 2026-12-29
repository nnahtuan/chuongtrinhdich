# KPL Compiler sinh mã RISC-V (RV32IM)

Trình biên dịch `kplc` dịch chương trình KPL (`.kpl`) sang **hợp ngữ RISC-V 32-bit** (`.s`), chạy trên trình giả lập RARS.
Bản gốc của bài sinh mã cho máy ảo ngăn xếp; project này thay phần sinh mã đó bằng RISC-V và thêm biểu thức `sum`.

```
chương trình .kpl  ──kplc──>  hợp ngữ .s  ──RARS──>  kết quả
```

- Báo cáo chi tiết: [`BAO_CAO.md`](BAO_CAO.md)
- Hướng dẫn cài đặt, chạy và kiểm thử: [`HUONG_DAN.md`](HUONG_DAN.md) (bản PDF: `HUONG_DAN.pdf`)

## Hai phiên bản sinh mã

| Phiên bản | Tùy chọn | Cách làm |
|---|---|---|
| Ver 1 | `-O0` (mặc định) | Dịch thẳng: mỗi thao tác của máy ngăn xếp thành một cụm lệnh RISC-V |
| Ver 2 | `-O1` | Lấy mã của ver 1 rồi chạy bộ tối ưu cửa sổ (peephole) 15 luật trong `optimize.c` |

Trên 10 chương trình test, tổng số lệnh trong file `.s` giảm từ 2696 xuống 1486 (khoảng 45%), kết quả in ra không đổi.

## Biên dịch

Linux / macOS / WSL (cần `gcc` và `make`):

```bash
make            # tạo kplc và kplrun
make clean      # xoá file .o, kplc, kplrun, file tạm của test
```

`kplrun` là máy ảo ngăn xếp gốc, giữ lại để đối chứng kết quả. Nó không chạy được file `.s`.

## Sử dụng

```bash
./kplc tests/sum.kpl sum.s              # ver 1
./kplc tests/sum.kpl sum_v2.s -O1       # ver 2
./kplc tests/sum.kpl sum.s -dump        # in thêm mã ra màn hình

java -jar tools/rars1_6.jar nc me sm ae1 se1 sum.s
```

Kết quả của `sum.kpl` ở cả hai phiên bản:

```text
30
32
38
```

## Biểu thức `sum`

`sum e1, e2, ..., en` (ít nhất hai biểu thức kiểu nguyên) trả về tổng các biểu thức. Có thể lồng nhau:

```pascal
a := sum 9, 8, 7, 6;            (* 30 *)
b := sum (4 * 5), (6 + 6);      (* 32 *)
c := sum 11, (sum 12, 2), 13;   (* 38 *)
```

Phần xử lý nằm trong `isSumStart()` và `compileSumExpression()` của `parser.c`.

## Cấu trúc mã nguồn

| File | Vai trò |
|---|---|
| `reader.c`, `charcode.c` | Đọc file nguồn, phân loại ký tự |
| `scanner.c`, `token.c` | Phân tích từ vựng |
| `parser.c` | Phân tích cú pháp đệ quy xuống, gọi kiểm tra ngữ nghĩa và sinh mã; xử lý `sum` |
| `symtab.c`, `semantics.c` | Bảng ký hiệu, kiểm tra ngữ nghĩa, cấp phát offset trong stack frame |
| `codegen.c` | Các hàm `gen...` sinh lệnh RISC-V |
| `instructions.c` | Tập lệnh RV32IM, quản lý nhãn, ghi file `.s` |
| `optimize.c` | Bộ tối ưu của ver 2 |
| `error.c`, `debug.c` | Báo lỗi, in bảng ký hiệu |
| `main.c` | Chương trình chính, xử lý `-O0`, `-O1`, `-dump` |
| `interpreter/` | Máy ảo ngăn xếp gốc `kplrun`, dùng để đối chứng |
| `tests/` | Chương trình test; `tests/expected/` là mã máy ngăn xếp gốc |
| `output/v1/`, `output/v2/` | Mã RISC-V sinh sẵn của hai phiên bản |
| `tools/rars1_6.jar` | Trình giả lập RARS |

## Tổ chức stack frame

```text
  0(s0)   giá trị trả về (hàm)
 -4(s0)   dynamic link  (s0 của bên gọi)
 -8(s0)   địa chỉ trả về
-12(s0)   static link   (s0 của phạm vi bao ngoài)
-16(s0)…  tham số, rồi biến cục bộ
```

## Các chương trình test

| File | Nội dung | Dữ liệu vào |
|---|---|---|
| example1 | Chương trình rỗng | – |
| example2 | Giai thừa (hàm đệ quy) | – |
| example3 | Tháp Hà Nội | 4 ký tự |
| example4 | Nhập/xuất mảng | `n`, `n` số, rồi một ký tự (`y` để lặp) |
| example5 | Khai báo hằng, kiểu, hàm rỗng | – |
| example6 | Phạm vi lồng nhau, tham số `VAR` | – |
| example7 | Vòng lặp FOR | – |
| example8 | Mảng 3 chiều | `m n p`, rồi `m*n*p` số |
| example9 | Hàm/thủ tục lồng nhau, static link | `t`, `n` |
| sum | Biểu thức `sum` | – |

Trong example4, hàm `SUM` của chương trình test không gán `SUM := S`, nên giá trị in ra không phải tổng. Đây là đặc điểm có sẵn của test gốc.
