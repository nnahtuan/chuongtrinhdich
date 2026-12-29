# Báo cáo Bài tập lớn: Trình biên dịch KPL sinh mã RISC-V (RV32IM) và mở rộng biểu thức `sum`

## 1. Tổng quan dự án

Dự án này chuyển đổi trình biên dịch **KPL (`kplc`)** từ việc sinh mã nhị phân cho máy ảo ngăn xếp sang sinh **hợp ngữ RISC-V 32-bit (RV32IM)** chạy trực tiếp trên trình giả lập **RARS (`tools/rars1_6.jar`)**, đồng thời cài đặt thêm cấu trúc biểu thức **`sum`** (Bài 2 của đề thi mẫu cuối kỳ Thực hành Chương trình Dịch).

### 1.1. Phạm vi thay đổi so với mã nguồn gốc

| Tệp | Trạng thái | Vai trò trong project |
|---|---|---|
| `instructions.h`, `instructions.c` | Viết lại | Định nghĩa tập lệnh/thanh ghi RV32IM, quản lý nhãn `L<addr>:` và xuất hợp ngữ `.text` |
| `codegen.h`, `codegen.c` | Viết lại | Sinh các dãy lệnh RV32IM tương ứng cho biểu thức, gán, điều kiện, vòng lặp, mảng, gọi hàm/thủ tục, static link và `ecall` RARS |
| `semantics.h` | Bổ sung 1 dòng | Khai báo `lookupObject(char *name)` để `parser.c` tra cứu định danh `SUM` |
| `parser.c` | Bổ sung cho Bài 2 | Thêm `isSumStart()`, `compileSumExpression()` và nhánh gọi trong `compileFactor()` |
| `optimize.h`, `optimize.c` | Thêm mới (ver 2) | Bộ tối ưu cửa sổ (peephole) 15 luật, xem mục 2.4 |
| `main.c`, `Makefile` | Bổ sung (ver 2) | Thêm tùy chọn `-O0`/`-O1` và gọi `optimizeCode()`; build thêm `optimize.o` |
| `tests/sum.kpl` | Thêm mới | Chương trình kiểm thử biểu thức `sum` |
| Các tệp còn lại (`scanner.c`, `symtab.c`, `semantics.c`, `error.c`, `interpreter/`, `tests/example1..9.kpl`) | Giữ nguyên | Phân tích từ vựng, bảng ký hiệu, kiểm tra ngữ nghĩa, điều phối biên dịch và bộ test gốc |

---

## 2. Kiến trúc sinh mã RISC-V và giải thích kỹ thuật

### 2.1. Quy ước sử dụng thanh ghi (theo RISC-V psABI)

Được định nghĩa tại `RiscvReg` ([instructions.h](instructions.h#L22-L33)) và ánh xạ tên thanh ghi trong `regName()` ([instructions.c](instructions.c#L12-L25)):

| Thanh ghi | Vai trò |
|---|---|
| `sp` | Con trỏ đỉnh ngăn xếp phần cứng (mở rộng về địa chỉ thấp: đẩy dữ liệu thì `sp -= 4`, lấy dữ liệu thì `sp += 4`). |
| `s0` (`fp`) | Con trỏ nền (frame pointer) của stack frame hiện tại. |
| `t0`, `t1` | Thanh ghi tạm tính toán biểu thức, địa chỉ, và lưu tạm giá trị khi pop/push. |
| `t2` | Thanh ghi phụ xử lý các hằng số/offset vượt giới hạn 12-bit có dấu `[-2048, 2047]` của RV32I. |
| `a0`, `a7` | Tham số / giá trị trả về và mã dịch vụ cho lệnh gọi hệ thống `ecall` của RARS. |

### 2.2. Tổ chức Stack Frame trên RISC-V

Khi chương trình bắt đầu, `initCodeBuffer()` ([codegen.c](codegen.c#L415-L419)) phát lệnh `addi s0, sp, -4` để đặt nền frame của chương trình chính tại `sp - 4`. Mỗi stack frame giữ nguyên quy ước 4 từ dành riêng (`RESERVED_WORDS = 4` trong [codegen.h](codegen.h#L14)):

```text
Địa chỉ cao
  0(s0)    : Giá trị trả về của hàm (RETURN_VALUE_OFFSET = 0)
 -4(s0)    : Dynamic Link – s0 cũ của bên gọi (DYNAMIC_LINK_OFFSET = 1)
 -8(s0)    : Return Address – địa chỉ lệnh sau lời gọi (RETURN_ADDRESS_OFFSET = 2)
-12(s0)    : Static Link – s0 của phạm vi bao ngoài theo cú pháp (STATIC_LINK_OFFSET = 3)
-16(s0)... : Tham số và biến cục bộ (offset k >= 4 nằm tại -4 * k(s0))
  ...      : Ngăn xếp đánh giá biểu thức (phát triển từ sp xuống thấp hơn)
Địa chỉ thấp (sp)
```

### 2.3. Tại sao chương trình chạy đúng trên RISC-V cho mọi cấu trúc KPL?

1. **Biểu thức, hằng số, toán tử hai ngôi và so sánh**:
   - Đẩy hằng (`genLC`, [codegen.c](codegen.c#L198-L201)): `li t0, <constant>` rồi đẩy lên ngăn xếp (`emitPush`, [codegen.c](codegen.c#L29-L32)).
   - Toán tử số học (`genAD`, `genSB`, `genML`, `genDV` gọi `emitBinaryArith`, [codegen.c](codegen.c#L90-L96)): lấy toán hạng phải vào `t1` (`0(sp)`), toán hạng trái vào `t0` (`4(sp)`), dùng `add`/`sub`/`mul`/`div` của RV32IM, tăng `sp` lên 4 byte và ghi kết quả lại `0(sp)`.
   - Đổi dấu (`genNEG`, [codegen.c](codegen.c#L342-L346)): dùng `neg t0, t0` trực tiếp trên đỉnh ngăn xếp.
   - 6 phép so sánh (`genEQ`, `genNE`, `genGT`, `genGE`, `genLT`, `genLE`, [codegen.c](codegen.c#L353-L391)): sử dụng `sub` + `seqz`/`snez` và `slt` + `xori ..., 1` để trả kết quả `1` (đúng) hoặc `0` (sai) mà không cần lệnh rẽ nhánh phụ.

2. **Câu lệnh điều kiện (`IF ... THEN ... ELSE`) và vòng lặp (`WHILE`, `FOR`)**:
   - `parser.c` gọi `genJ(DC_VALUE)` / `genFJ(DC_VALUE)` để đặt lệnh nhảy chờ, sau đó gọi `updateJ()` / `updateFJ()` ([codegen.c](codegen.c#L393-L401)) để vá `target` và đánh dấu `markLabel()` ([instructions.c](instructions.c#L159-L163)).
   - Trong `genFJ()` ([codegen.c](codegen.c#L230-L244)), thay vì nhảy thẳng bằng `beqz t0, L_target` (bị giới hạn khoảng cách $\pm 4\text{ KiB}$ của RV32I), bộ sinh mã phát `bnez t0, L_skip` kèm `j L_target` để hỗ trợ tầm nhảy $\pm 1\text{ MiB}$, tránh lỗi vượt tầm nhánh ở các thân hàm/vòng lặp dài.

3. **Truy cập biến, mảng nhiều chiều và tham số `VAR` (`genLA`, `genLV`, `genLI`, `genST`)**:
   - Trong `symtab.c`, kích thước kiểu dữ liệu được tính theo **đơn vị từ** (`INT_SIZE = 1`, `CHAR_SIZE = 1`), và `compileIndexes()` ([parser.c](parser.c#L940-L959)) cộng chỉ số mảng theo công thức `địa_chỉ + chỉ_số * kích_thước_phần_tử` (theo word, chiều tăng dương).
   - Trong khi đó ngăn xếp RISC-V đi xuống theo byte (`offset` tăng $\Rightarrow$ địa chỉ byte giảm `4 * offset`). Vì vậy:
     - `genLA()` ([codegen.c](codegen.c#L183-L188)) chuyển địa chỉ byte $B$ (chia hết cho 4) sang chỉ số từ $W = -(B \gg 2)$ bằng `emitByteToWordAddr()` ([codegen.c](codegen.c#L78-L81)). Khi `compileIndexes()` cộng thêm $k$ word (`genAD`), ta được $W' = -(B \gg 2) + k = -((B - 4k) \gg 2)$.
     - `genLI()` ([codegen.c](codegen.c#L204-L209)) và `genST()` ([codegen.c](codegen.c#L253-L259)) gọi `emitWordToByteAddr()` ([codegen.c](codegen.c#L84-L87)) để khôi phục chính xác địa chỉ byte $B' = (-W') \ll 2 = B - 4k$.
     - Nhờ đẳng thức modulo $2^{32}$ này, mảng 1 chiều, mảng 3 chiều (`example8`), tham số `VAR` (`example6`, `example9`) và cả lỗi tràn chỉ số `A(.10.)` sang biến `N` trong `example4` đều cho hành vi giống hệt máy ngăn xếp gốc.

4. **Xử lý offset/frame lớn vượt ngưỡng 12-bit (`example8`)**:
   - `example8.kpl` khai báo mảng `10 x 10 x 10` (`frameSize = 1011`, tức `4044` byte), vượt ngoài dải `[-2048, 2047]` của `addi` và `lw`.
   - Hai hàm `emitAddImm()` ([codegen.c](codegen.c#L41-L54)) và `emitLoadOffset()` ([codegen.c](codegen.c#L57-L65)) tự động kiểm tra ngưỡng `[-2048, 2047]`; nếu vượt ngưỡng sẽ nạp hằng vào `t2` bằng `li` rồi mới cộng bằng `add`.

5. **Lời gọi thủ tục/hàm và Static Link (`example2`, `example3`, `example6`, `example9`)**:
   - Ở phía gọi, `parser.c` phát `genINT(4)` (chừa 4 từ cho frame mới), đẩy các đối số, rồi `genDCT(4 + paramCount)` đưa `sp` về ngay phía trên vùng đối số đã đặt sẵn ở `-16(fp_mới)`, `-20(fp_mới)`, ...
   - `genCALL(level, label)` ([codegen.c](codegen.c#L262-L282)) đặt `t1 = sp - 4` làm `s0` mới, gọi `emitBase(level, REG_T0)` ([codegen.c](codegen.c#L68-L75)) đi qua `level` lần liên kết tĩnh `-12(t0)`, lưu `DL` (`s0`), `SL` (`t0`) và `RA` (`la t0, L_ret`) vào frame mới, gán `s0 = t1` rồi nhảy tới `label`.
   - Khi kết thúc: `genEP()` ([codegen.c](codegen.c#L285-L290)) khôi phục `sp = s0 + 4`, `s0 = -4(s0)` và `jr t0`; `genEF()` ([codegen.c](codegen.c#L293-L300)) làm tương tự nhưng đọc giá trị trả về ở `0(s0)` và đẩy lên đỉnh ngăn xếp bên gọi trước khi `jr t0`.

6. **Các thủ tục/hàm nhập xuất chuẩn (`ecall` của RARS)**:
   - `genWRI` (`a7 = 1`), `genRI` (`a7 = 5`), `genHL` (`a7 = 10`), `genWRC` (`a7 = 11`), `genWLN` (`a0 = 10`, `a7 = 11`), `genRC` (`a7 = 12`) được cài đặt tại [codegen.c](codegen.c#L247-L335).

7. **Mở rộng cú pháp và ngữ nghĩa cho biểu thức `sum` (Bài 2)**:
   - `isSumStart()` ([parser.c](parser.c#L822-L840)) kiểm tra định danh vừa đọc có phải `"SUM"` không và nhìn trước `lookAhead`: nếu theo sau là số, ký tự, định danh, hoặc `(`, `+`, `-` khi `SUM` chưa được khai báo là hàm (`lookupObject("SUM")`), thì rẽ nhánh vào `compileSumExpression()`. Nhờ vậy `CALL WRITEI(SUM)` trong `example4.kpl` vẫn gọi đúng hàm `SUM` như cũ.
   - `compileSumExpression()` ([parser.c](parser.c#L843-L855)) đọc biểu thức đầu tiên, kiểm tra kiểu nguyên bằng `checkIntType(type)` ([semantics.c](semantics.c#L120-L124)), sau đó lặp qua từng dấu `,` (`eat(SB_COMMA)`), đọc biểu thức kế tiếp, kiểm tra `checkIntType(type)` và gọi `genAD()` để cộng dồn lên đỉnh ngăn xếp, trả về `intType`.

### 2.4. Ver 2: tối ưu cửa sổ (peephole)

Ver 1 (`-O0`, mặc định) dịch thẳng từng thao tác của máy ngăn xếp nên có nhiều cặp đẩy/lấy thừa. Ver 2 (`-O1`) giữ nguyên `parser.c` và `codegen.c`, chỉ gọi thêm `optimizeCode()` ([optimize.c](optimize.c)) sau `compile()` và trước `serialize()`. Bộ tối ưu nhìn từng cụm lệnh liền nhau, sửa hoặc bỏ lệnh thừa, lặp lại tới khi không luật nào áp dụng được nữa.

| Nhóm | Luật | Tác dụng |
|---|---|---|
| 1. Bỏ `mv` | `ruleBaseRegister` | Dùng thẳng `s0` thay vì chép sang `t0` |
| | `ruleRetarget` | Tính thẳng vào `t1` thay vì tính ở `t0` rồi `mv` |
| 2. Ngăn xếp | `ruleSinkPush` | Dời `addi sp, sp, -4` về sát lệnh `sw` của nó |
| | `ruleForwardLoad` | Giá trị vừa ghi còn trong thanh ghi thì không đọc lại |
| | `ruleDeadStore` | Bỏ lệnh ghi bị ghi đè trước khi được đọc |
| | `ruleDeadPush` | Bỏ lần đẩy mà không ai đọc |
| | `ruleCancelSp` | Bỏ hai lệnh chỉnh `sp` triệt tiêu nhau |
| | `ruleCommute` | Phép toán giao hoán: đổi vai hai toán hạng để bớt `mv` |
| 3. Địa chỉ | `ruleAddressRoundTrip` | Bỏ cặp đổi địa chỉ byte sang word rồi đổi lại |
| | `ruleDirectAccess` | Truy cập thẳng `X(s0)` |
| 4. Hằng số | `ruleImmediate` | Đưa hằng vào lệnh, ví dụ `addi t0, t0, c` |
| | `ruleNoEffect` | Bỏ lệnh cộng 0, dịch 0 bit |
| | `ruleFoldConstant` | Tính sẵn phép toán giữa các hằng lúc dịch |
| 5. Lệnh nhảy | `ruleBranch` | `bnez` + `j` thành một `beqz` khi đích đủ gần |
| | `ruleJumpToNext` | Bỏ lệnh nhảy tới ngay lệnh kế tiếp |

Để không làm sai chương trình, các luật không áp dụng vắt qua nhãn, không bỏ đối số của lời gọi hàm, và lệnh bị bỏ chỉ được đánh dấu `deleted` để chỉ số nhãn không bị lệch.

Số lệnh trong tệp `.s` (tính cả lệnh giả, không tính nhãn):

| Test | Ver 1 | Ver 2 | Giảm |
|---|---|---|---|
| `example1` | 5 | 4 | 20% |
| `example2` | 184 | 116 | 37% |
| `example3` | 509 | 265 | 48% |
| `example4` | 472 | 250 | 47% |
| `example5` | 14 | 13 | 7% |
| `example6` | 94 | 64 | 32% |
| `example7` | 90 | 52 | 42% |
| `example8` | 749 | 400 | 47% |
| `example9` | 424 | 274 | 35% |
| `sum` | 155 | 48 | 69% |
| **Tổng** | **2696** | **1486** | **45%** |

Đây là số lệnh trong tệp sinh ra, không phải thời gian chạy. Cả 10 test cho kết quả giống nhau ở hai phiên bản khi chạy trên RARS.

---

## 3. Hướng dẫn chạy, kiểm thử và phân tích từng bước

### Bước 1: Biên dịch trình biên dịch `kplc` (và máy ảo đối chứng `kplrun`)

- **Lệnh thực hiện** (trong PowerShell / cmd tại thư mục gốc `kplc-riscv`, hoặc dùng `make` trên Linux/macOS/WSL):
  ```powershell
  gcc -Wall -o kplc.exe main.c parser.c scanner.c reader.c charcode.c token.c error.c symtab.c semantics.c debug.c instructions.c codegen.c optimize.c
  gcc -Wall -o kplrun.exe interpreter/main.c interpreter/VM_duongnn.c interpreter/instructions.c
  ```
- **Hoạt động bên trong**:
  - `gcc` biên dịch 13 tệp `.c` ở thư mục gốc liên kết thành `kplc.exe`.
  - `kplrun.exe` được biên dịch từ `interpreter/` (dùng bản `instructions.c` riêng trong `interpreter/`).
- **Output đúng cần thấy**:
  - Với `kplc.exe`: không có bất kỳ warning hay error nào; tạo ra tệp `kplc.exe`.
  - Chạy `.\kplc.exe` không tham số phải in ra hướng dẫn sử dụng:
    ```text
    kplc: no input file.
    Usage: kplc input output [-O0|-O1] [-dump]
       input: input kpl program
       output: executable
       -O0: no optimization (default)
       -O1: peephole optimization
       -dump: code dump
    ```
- **Ý nghĩa & đoạn code tác động**: Đảm bảo toàn bộ thay đổi ở `instructions.h/.c`, `codegen.h/.c`, `semantics.h`, `parser.c` khớp kiểu hàm và không vi phạm cảnh báo `-Wall`; `printUsage()` ở [main.c](main.c#L22-L29) kiểm tra tham số dòng lệnh.

---

### Bước 2: Dịch chương trình KPL sang hợp ngữ RISC-V (`.s`)

- **Lệnh thực hiện** (ví dụ với Bài 2 `tests/sum.kpl`):
  ```powershell
  .\kplc.exe tests\sum.kpl sum.s -dump
  ```
  Lệnh trên dùng ver 1 (`-O0`, mặc định). Thêm `-O1` để sinh mã ver 2:
  ```powershell
  .\kplc.exe tests\sum.kpl sum_v2.s -O1
  ```
  (Với các test gốc khác, thay bằng `tests\example1.kpl` ... `tests\example9.kpl`.)
- **Hoạt động bên trong**:
  1. `main()` ([main.c](main.c#L68-L82)) gọi `initCodeBuffer()` để cấp phát `CodeBlock` và phát lệnh đầu tiên `addi s0, sp, -4`.
  2. `compile()` ([parser.c](parser.c#L961-L978)) khởi tạo bảng ký hiệu (`initSymTab`), phân tích chương trình `SumDemo`, cấp phát offset cho `a` (`4` $\rightarrow$ `-16(s0)`), `b` (`5` $\rightarrow$ `-20(s0)`), `c` (`6` $\rightarrow$ `-24(s0)`), tổng `frameSize = 7` (`28` byte).
  3. Tại mỗi câu lệnh gán `a := sum 9, 8, 7, 6;`, `compileFactor()` nhận diện `isSumStart() == 1` và gọi `compileSumExpression()` để sinh dãy đẩy hằng và cộng dồn `genAD()`.
  4. `serialize("sum.s")` gọi `saveCode()` ([instructions.c](instructions.c#L173-L175)) ghi toàn bộ mã RISC-V ra tệp `sum.s`; cờ `-dump` gọi `printCodeBuffer()` in cùng nội dung đó ra màn hình.
- **Output đúng cần thấy**:
  - Không có dòng báo lỗi nào (ví dụ không có `Type inconsistency` hay `Missing ...`).
  - Tệp `sum.s` (ver 1) được tạo ra, mở đầu bằng:
    ```asm
    .text
    .globl main
    main:
        addi s0, sp, -4
        j L2
    L2:
        addi sp, sp, -28
        ...
    ```
  - Cuối tệp kết thúc bằng lời gọi thoát `ecall`:
    ```asm
        li a7, 10
        ecall
    ```
- **Ý nghĩa**: Xác nhận mã nguồn KPL hợp lệ cả về từ vựng, cú pháp, kiểu dữ liệu, và đã được chuyển thành văn bản hợp ngữ RV32IM có nhãn nhảy hoàn chỉnh.

---

### Bước 3: Chạy kiểm thử hợp ngữ RISC-V trên trình giả lập RARS

- **Cách chạy trên giao diện RARS (GUI)**:
  1. Mở `tools\rars1_6.jar` (bằng Java 8 trở lên).
  2. Chọn **File → Open...** mở tệp `sum.s` (hoặc `ex1.s`..`ex9.s`).
  3. Bấm **Assemble** (`F3`) rồi **Run** (`F5`). Nếu chương trình có nhập dữ liệu (`example3`, `example4`, `example8`, `example9`), nhập vào khung **Run I/O**.
- **Cách chạy tự động bằng dòng lệnh CLI**:
  ```powershell
  java -jar tools\rars1_6.jar nc me sm ae1 se1 sum.s
  ```
  Trong đó: `nc` ẩn thông báo bản quyền, `me` tách thông báo của RARS sang `stderr`, `sm` bắt đầu chạy tại nhãn toàn cục `main`, `ae1`/`se1` trả mã lỗi `1` nếu có lỗi hợp dịch hoặc lỗi khi chạy.
- **Hoạt động bên trong**:
  - RARS hợp dịch từng lệnh RV32IM và pseudo-instruction (`li`, `la`, `mv`, `neg`, `seqz`, `snez`, `j`, `bnez`, `jr`), khởi tạo thanh ghi `sp` và bắt đầu thực thi tại `main:`.
  - Khi gặp `ecall`, RARS đọc `a7` để in số (`1`), in ký tự (`11`), đọc số (`5`), đọc ký tự (`12`), hoặc kết thúc chương trình (`10`).
- **Output đúng cần thấy**:
  - Với `tests/sum.kpl`:
    ```text
    30
    32
    38
    ```
    (Giải thích: `a = 9+8+7+6 = 30`, `b = (4*5)+(6+6) = 32`, `c = 11+(12+2)+13 = 38`.)
    Ver 1 và ver 2 in ra kết quả giống nhau.
  - Với toàn bộ 9 test gốc khi chạy trên RARS (`rars1_6.jar`), kết quả phải trùng khớp với `kplrun.exe`:

| Test | Đầu vào (CLI mỗi giá trị một dòng) | Output đúng trên RARS | Đoạn code/cấu trúc kiểm chứng chính |
|---|---|---|---|
| `example1` | – | *(không in gì, thoát mã `0`)* | `compileProgram`, `genHL` |
| `example2` | – | `1`, `2`, `6`, `24`, `120`, `720`, `5040` (mỗi số 1 dòng) | Đệ quy `F(n)`, `FOR`, `genCALL`/`genEF` |
| `example3` | `a`, `b`, `c`, `d` | `    a    b    c    d` + 3 lượt Tháp Hà Nội (3, 7, 15 bước) | Thủ tục đệ quy, `READC`/`WRITEC`, `FOR` lồng nhau |
| `example4` | `3`, `10`, `20`, `30`, `n` | `10`, `20`, `30`, `1` | Mảng 1D, `WHILE`, gọi hàm `SUM` cũ vẫn hoạt động nhờ `isSumStart()` |
| `example5` | – | *(không in gì, thoát mã `0`)* | Khai báo hằng, kiểu, hàm rỗng |
| `example6` | – | *(không in gì, thoát mã `0`)* | Tham số `VAR`, hàm/thủ tục lồng nhau |
| `example7` | – | `1`..`7` (mỗi số 1 dòng) | Vòng lặp `FOR` |
| `example8` | `2`, `2`, `2`, `1`..`8` | `36` | Mảng 3D `10x10x10`, `emitAddImm`/`emitLoadOffset` xử lý offset `> 2047` |
| `example9` | `5`, `3` | `11`, `11` | `emitBase` đi 2 mức Static Link, gán `fsum := s + t` từ thủ tục con |

---

### Bước 4: Kiểm thử bắt lỗi cú pháp và ngữ nghĩa cho `sum`

- **Lệnh thực hiện** (tạo tệp test tạm có lỗi và dịch bằng `kplc.exe`):
  - `x := sum 'a', 1` (sai kiểu phần tử đầu)
  - `x := sum 1, 'b'` (sai kiểu phần tử sau)
  - `x := sum 1` (thiếu toán hạng thứ hai / dấu `,`)
  ```powershell
  .\kplc.exe bad_sum1.kpl bad_sum1.s
  ```
- **Hoạt động bên trong & đoạn code tác động**:
  - Trong `compileSumExpression()` ([parser.c](parser.c#L843-L855)), sau mỗi lần gọi `compileExpression()`, hàm `checkIntType(type)` ([semantics.c](semantics.c#L120-L124)) kiểm tra `type->typeClass == TP_INT`. Nếu gặp kiểu `TP_CHAR`, nó gọi `error(ERR_TYPE_INCONSISTENCY, ...)` ([error.c](error.c#L50-L57)), in thông báo và `exit(0)` trước khi `main()` chạy tới `serialize()`.
  - Nếu thiếu dấu phẩy `,`, vòng `do { eat(SB_COMMA); ... }` gọi `missingToken(SB_COMMA, ...)` ([error.c](error.c#L59-L62)) và dừng ngay.
- **Output đúng cần thấy**:
  - `sum 'a', 1` $\rightarrow$ in `<dòng>-<cột>:Type inconsistency`, **không** sinh tệp `.s`.
  - `sum 1, 'b'` $\rightarrow$ in `<dòng>-<cột>:Type inconsistency`, **không** sinh tệp `.s`.
  - `sum 1` $\rightarrow$ in `<dòng>-<cột>:Missing ','`, **không** sinh tệp `.s`.
- **Ý nghĩa**: Chứng minh bộ kiểm tra ngữ nghĩa yêu cầu mọi biểu thức sau `sum` phải trả về giá trị nguyên hoạt động chính xác và an toàn (không tạo tệp mã đích khi chương trình nguồn lỗi).

---

## 4. Tổng kết luồng hoạt động của project từ đầu tới cuối

```mermaid
flowchart TD
    A["Tệp nguồn KPL (.kpl)"] --> B["reader.c & charcode.c: Đọc ký tự và phân loại"]
    B --> C["scanner.c & token.c: Tách từ tố (TK_IDENT, TK_NUMBER, SB_COMMA, ...)"]
    C --> D["parser.c: Phân tích cú pháp đệ quy xuống<br/>(bao gồm isSumStart & compileSumExpression)"]
    D <--> E["symtab.c & semantics.c: Quản lý phạm vi, cấp phát offset,<br/>kiểm tra kiểu (checkIntType, checkTypeEquality)"]
    D -->|Gặp lỗi| F["error.c: In dòng-cột + thông báo lỗi và dừng (không tạo .s)"]
    D -->|Hợp lệ, gọi các hàm gen*| G["codegen.c: Chuyển từng thao tác KPL sang dãy lệnh RV32IM<br/>(xử lý frame s0/sp, Static Link, word-addr, offset > 12-bit, ecall)"]
    G --> H["instructions.c: Lưu lệnh vào CodeBlock, vá nhãn updateJ/updateFJ<br/>và xuất văn bản hợp ngữ (.s)"]
    H -.->|"-O1 (ver 2)"| O["optimize.c: Tối ưu peephole trên CodeBlock"]
    O -.-> H
    H --> I["RARS (tools/rars1_6.jar): Hợp dịch RV32IM và thực thi<br/>tại main: cho tới khi gặp ecall 10 (Exit)"]
```

Tóm lại, toàn bộ quy trình khép kín gồm hai pha rõ rệt:
1. **Pha biên dịch (`kplc.exe`)**: Đọc mã nguồn `.kpl` $\rightarrow$ phân tích từ vựng, cú pháp (có mở rộng `sum`) và ngữ nghĩa trên bảng ký hiệu $\rightarrow$ gọi các hàm sinh mã trong `codegen.c` để ghi các lệnh RV32IM và nhãn vào `CodeBlock` (`instructions.c`) $\rightarrow$ nếu có `-O1` thì chạy `optimizeCode()` $\rightarrow$ xuất tệp hợp ngữ `.s` (và in ra màn hình nếu có `-dump`).
2. **Pha thực thi (`RARS`)**: Trình giả lập RARS nạp tệp `.s`, hợp dịch các lệnh RV32IM và thực thi trên ngăn xếp phần cứng (`sp`, `s0`), thực hiện nhập/xuất chuẩn qua `ecall` (`1`, `5`, `10`, `11`, `12`) để cho ra kết quả giống hệt máy ngăn xếp KPL gốc.
