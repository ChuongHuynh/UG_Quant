# Dữ liệu và mã phân tích dành cho sinh viên

Các CSV trong `data/` đã được chuẩn bị sẵn. Không cần tạo hoặc mô phỏng dữ liệu. Dữ liệu là ví dụ giả lập để thực hành phương pháp, không phải bằng chứng về đơn vị kinh tế thực.

Mở RStudio với thư mục làm việc là thư mục `Student`. Trong sách và slide, chạy mã theo thứ tự đọc CSV → kiểm tra biến → phân tích → diễn giải. Mã chỉ đọc dữ liệu đầu vào và ghi kết quả phân tích vào `results/`.

Để chạy toàn bộ bằng dòng lệnh trong thư mục này:

```sh
Rscript --vanilla run_all.R
```

Để chạy riêng một phần:

```sh
Rscript --vanilla analysis/ch04_analysis.R
```

Trong RStudio, có thể đặt thư mục làm việc tại đây rồi chạy:

```r
Sys.setenv(QUANT_STUDENT_ROOT = normalizePath("."))
source("analysis/ch04_analysis.R")
```

Các gói cần có: MASS, VGAM, nnet, plm, lmtest. Mã không tự cài gói. Các hình dùng thiết bị PDF có sẵn trong R.

| Phần | CSV | Mã phân tích |
|---|---|---|
| 2A | data/ch02a.csv | analysis/ch02a_analysis.R |
| 2B | data/ch02b.csv | analysis/ch02b_analysis.R |
| 2C | data/ch02c.csv | analysis/ch02c_analysis.R |
| 3 | data/ch03.csv | analysis/ch03_analysis.R |
| 4 | data/ch04.csv | analysis/ch04_analysis.R |
| 5 | data/ch05.csv | analysis/ch05_analysis.R |
| 6 | data/ch06.csv | analysis/ch06_analysis.R |
| 7 | data/ch07.csv | analysis/ch07_analysis.R |
| 8 | data/ch08.csv | analysis/ch08_analysis.R |
| Bổ trợ A | data/supp_a.csv | analysis/supp_a_analysis.R |
| Bổ trợ B | data/supp_b.csv | analysis/supp_b_analysis.R |

Các phần 2A–2C dùng cùng dữ liệu hộ; các phần 7–8 dùng cùng dữ liệu bảng để đối chiếu phương pháp. Biến phân nhóm của MNL và thứ tự của Ordered Logit được khai báo khi đọc CSV.

Kết quả mẫu nằm trong `results/`; `student_manifest.json` mô tả biến và mã phân tích, không có mã tạo dữ liệu.
