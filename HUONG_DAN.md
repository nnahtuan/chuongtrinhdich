# Hướng dẫn biên dịch và kiểm thử kplc (bản sinh mã RISC-V)

Tài liệu này hướng dẫn build `kplc`, dịch chương trình KPL sang hợp ngữ RISC-V (RV32IM), chạy trên RARS và kiểm thử.
Phần giải thích kỹ thuật nằm trong `BAO_CAO.md`.

## 1. Quy trình làm việc

```text
example2.kpl  ──kplc──>  example2.s  ──RARS──>  1 2 6 24 ...
```

| Chương trình | Vai trò |
|---|---|
| `kplc` | Dịch `.kpl` sang hợp ngữ RISC-V `.s` |
| `tools/rars1_6.jar` | RARS: hợp dịch và chạy file `.s` |
| `kplrun` | Máy ảo ngăn xếp gốc, chỉ dùng để đối chứng. Không chạy được file `.s` |

## 2. Chuẩn bị môi trường

- `gcc` và `make`
- Java 8 trở lên, để chạy RARS

| Hệ điều hành | Cách cài gcc và make |
|---|---|
| Windows | Dùng WSL (Ubuntu) rồi làm như dòng dưới |
| Ubuntu/Debian | `sudo apt install build-essential` |
| macOS | `xcode-select --install` |

Kiểm tra: `gcc --version`, `make --version`, `java -version`.

## 3. Biên dịch kplc

```bash
make
```

| Lệnh | Tác dụng |
|---|---|
| `make` | Build `kplc` và `kplrun` |
| `make kplc` | Chỉ build trình biên dịch |
| `make clean` | Xoá file `.o`, `kplc`, `kplrun` và file tạm |

Sau khi sửa file `.h`, chạy `make clean` rồi `make`, vì `Makefile` không theo dõi phụ thuộc vào header.

Nếu không có `make`:

```bash
gcc -Wall -o kplc main.c parser.c scanner.c reader.c charcode.c token.c \
    error.c symtab.c semantics.c debug.c instructions.c codegen.c optimize.c
```

Chạy `./kplc` không tham số phải in ra:

```text
kplc: no input file.
Usage: kplc input output [-O0|-O1] [-dump]
   input: input kpl program
   output: executable
   -O0: no optimization (default)
   -O1: peephole optimization
   -dump: code dump
```

## 4. Dịch chương trình KPL

```bash
./kplc tests/sum.kpl sum_v1.s          # ver 1, mặc định là -O0
./kplc tests/sum.kpl sum_v2.s -O1      # ver 2, có tối ưu
./kplc tests/sum.kpl sum_v1.s -dump    # in thêm mã ra màn hình
```

| Tuỳ chọn | Tác dụng |
|---|---|
| `-O0` | Ver 1: dịch thẳng từng thao tác |
| `-O1` | Ver 2: chạy thêm bộ tối ưu trong `optimize.c` |
| `-dump` | In mã sinh ra lên màn hình |

Tên file ra phải đứng ngay sau tên file vào, các tuỳ chọn viết phía sau.

## 5. Chạy trên RARS

### Giao diện

1. Mở `tools/rars1_6.jar`.
2. Chọn **File → Open** rồi mở file `.s`.
3. Bấm **Assemble** (F3), sau đó **Run** (F5).
4. Chương trình cần nhập dữ liệu thì gõ vào khung **Run I/O**.

### Dòng lệnh

```bash
java -jar tools/rars1_6.jar nc me sm ae1 se1 sum_v1.s
```

`nc` ẩn dòng bản quyền, `me` đưa thông báo của RARS sang stderr, `sm` bắt đầu từ `main`, `ae1` và `se1` trả mã lỗi 1 khi lỗi hợp dịch hoặc lỗi lúc chạy.

Với chương trình cần dữ liệu, mỗi giá trị viết trên một dòng:

```bash
./kplc tests/example9.kpl ex9.s
printf '5\n3\n' | java -jar tools/rars1_6.jar nc me sm ae1 se1 ex9.s
```

## 6. Kiểm thử

Dịch từng test ở cả `-O0` và `-O1`, chạy trên RARS. Hai phiên bản phải in ra giống nhau và đúng bảng sau:

| Test | Nội dung | Dữ liệu vào | Kết quả |
|---|---|---|---|
| example1 | Chương trình rỗng | – | không in gì |
| example2 | Hàm đệ quy | – | 1 2 6 24 120 720 5040 |
| example3 | Thủ tục đệ quy, FOR | a, b, c, d | Tháp Hà Nội 2, 3, 4 đĩa (3, 7, 15 bước) |
| example4 | Mảng, WHILE | 3, 10, 20, 30, n | 10 20 30 1 |
| example5 | Khai báo hằng, kiểu | – | không in gì |
| example6 | Tham số `VAR`, phạm vi lồng nhau | – | không in gì |
| example7 | FOR | – | 1 2 3 4 5 6 7 |
| example8 | Mảng 3 chiều | 2, 2, 2, rồi 1 đến 8 | 36 |
| example9 | Static link | 5, 3 | 11 11 |
| sum | Biểu thức `sum` | – | 30 32 38 |

Số cuối của example4 không phải tổng, vì hàm `SUM` trong chương trình test không gán `SUM := S`.

### Đối chứng với máy ảo gốc

`tests/expected/` chứa mã máy ngăn xếp của 9 test gốc, chạy bằng `kplrun`:

```bash
./kplrun tests/expected/example2
```

Kết quả phải trùng với khi chạy file `.s` trên RARS (bỏ dòng `Press any key to exit...`).

**Lưu ý:** `make test` có từ bản gốc, so từng byte với mã máy ngăn xếp trong `tests/expected/`. Bản này sinh mã RISC-V nên lệnh đó luôn báo `DIFFERENT`, không có nghĩa là sai. Hãy so kết quả chạy như trên.

## 7. Báo lỗi của trình biên dịch

Khi chương trình nguồn có lỗi, `kplc` in `dòng-cột:thông báo` rồi dừng, không ghi file `.s`.

| Câu lệnh (với `X : INTEGER`) | Thông báo |
|---|---|
| `X := sum 'a', 1` | `Type inconsistency` |
| `X := sum 1, 'b'` | `Type inconsistency` |
| `X := sum 1` | `Missing ','` |

Nếu trước đó đã có file `.s` cùng tên thì file cũ vẫn còn nguyên, nên cần đọc thông báo trước khi chạy.

## 8. Lỗi thường gặp

| Hiện tượng | Cách xử lý |
|---|---|
| `file format not recognized` khi build | File `.o` cũ từ máy khác: `make clean` rồi `make` |
| `permission denied: ./kplc` | `chmod +x kplc` hoặc build lại |
| `Can't read input file!` | Sai đường dẫn file `.kpl` |
| Java báo không đủ bộ nhớ | Đóng bớt ứng dụng, hoặc thêm `-Xmx64m` ngay sau `java` |
| RARS đứng yên không in gì | Chương trình đang chờ nhập dữ liệu |
