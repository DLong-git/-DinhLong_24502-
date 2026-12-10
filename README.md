BÀI THỰC HÀNH LINUX – ĐỀ 4
I. THÔNG TIN SINH VIÊN
Họ và tên: Dinh Long
Mã sinh viên: 24502
Môn học: Linux và phần mềm mã nguồn mở
Hệ điều hành thực hành: Ubuntu Linux
Ngôn ngữ lập trình: Bash Shell và Python
Công cụ sử dụng: Terminal, Nano, Git và GitHub
II. MỤC TIÊU BÀI THỰC HÀNH

Thông qua bài thực hành này, em được củng cố và vận dụng các kiến thức cơ bản về hệ điều hành Linux, thao tác với hệ thống tệp tin và lập trình trên môi trường Ubuntu.

Các mục tiêu chính:

Biết cách tạo và quản lý cây thư mục bằng các lệnh Linux.
Biết tạo, chỉnh sửa và quản lý các tệp tin dữ liệu CSV.
Sử dụng các lệnh xử lý văn bản như cat, cut, tail để trích xuất và nối dữ liệu.
Biết sử dụng trình soạn thảo Nano để tạo và chỉnh sửa tệp tin.
Biết viết và thực thi chương trình Shell Script.
Biết sử dụng các cấu trúc điều kiện và vòng lặp trong Python.
Biết kiểm tra kết quả chương trình và quản lý mã nguồn bằng Git, GitHub.
III. CẤU TRÚC CÂY THƯ MỤC

Thư mục chính của bài thực hành được tổ chức như sau:

text
DinhLong_24502/
│
├── Linux/
│   │
│   ├── baiso1/
│   │   ├── baocao.csv
│   │   ├── tonghop.csv
│   │   ├── hang.csv
│   │   ├── baocao1.csv
│   │   └── baocao2.csv
│   │
│   └── baiso2/
│
└── laptrinh/
    │
    ├── shell/
    │   └── dem.sh
    │
    └── python/
        └── nguyento.py

IV. NỘI DUNG THỰC HIỆN
CÂU 1. TẠO CÂY THƯ MỤC

Yêu cầu: Tạo cây thư mục theo cấu trúc đề bài trong thư mục sinh viên.

Các lệnh sử dụng:

bash
mkdir -p ~/DinhLong_24502/Linux/baiso1
mkdir -p ~/DinhLong_24502/Linux/baiso2
mkdir -p ~/DinhLong_24502/laptrinh/shell
mkdir -p ~/DinhLong_24502/laptrinh/python


Kiểm tra cây thư mục:

bash
tree ~/DinhLong_24502

CÂU 2. TẠO VÀ XỬ LÝ FILE CSV

1. Tạo file baocao.csv

bash
cd ~/DinhLong_24502/Linux/baiso1
nano baocao.csv


Nội dung nhập:

csv
Tên hàng,Mã hàng,Tiền thuế,Thành Tiền
Laptop,HH001,500000,10500000
Điện thoại,HH002,300000,6300000
Chuột máy tính,HH003,20000,420000
Bàn phím,HH004,50000,1050000
Tai nghe,HH005,40000,840000


2. Trích xuất cột Tên hàng và Mã hàng

bash
cut -d',' -f1,2 baocao.csv > tonghop.csv


Giải thích:

cut: Lệnh cắt và trích xuất dữ liệu.
-d',': Xác định dấu phẩy là ký tự phân cách.
-f1,2: Lấy trường thứ nhất và thứ hai.
>: Ghi kết quả vào file tonghop.csv.

3. Lấy 4 dòng cuối

bash
tail -n 4 baocao.csv > hang.csv


Giải thích:

tail: Hiển thị các dòng cuối của file.
-n 4: Lấy 4 dòng cuối.
>: Lưu kết quả vào file hang.csv.
CÂU 3. NỐI NỘI DUNG HAI FILE CSV

Yêu cầu: Tạo file baocao1.csv có định dạng giống file baocao.csv, sau đó nối nội dung hai file thành baocao2.csv.

1. Sao chép file baocao.csv

bash
cp baocao.csv baocao1.csv


2. Nối nội dung hai file

bash
cat baocao.csv baocao1.csv > baocao2.csv


Giải thích:

cp: Sao chép tệp tin.
cat: Đọc và nối nội dung các tệp tin.
>: Ghi nội dung kết quả vào file mới.
baocao2.csv: File chứa nội dung sau khi nối.

3. Kiểm tra kết quả

bash
cat baocao2.csv

CÂU 4. LẬP TRÌNH SHELL SCRIPT ĐẾM SỐ LẦN XUẤT HIỆN CỦA MỘT TỪ

1. Tạo file dem.sh

bash
cd ~/DinhLong_24502/laptrinh/shell
nano dem.sh


2. Nội dung code

bash
read -p "Nhap mot tu: " tu

FILE="$HOME/DinhLong_24502/Linux/baiso1/tonghop.csv"

if [ ! -f "$FILE" ]; then
    echo "Khong tim thay file tonghop.csv"
    exit 1
fi

so_lan=$(grep -oF -- "$tu" "$FILE" | wc -l)

if [ "$so_lan" -eq 0 ]; then
    echo "file tonghop.scv khong chua tu do"
else
    echo "Tu '$tu' xuat hien $so_lan lan trong file tonghop.csv"
fi


3. Cấp quyền thực thi

bash
chmod +x dem.sh


4. Chạy chương trình

bash
./dem.sh


5. Kết quả kiểm tra

Trường hợp 1: Từ cần tìm có trong file.

text
Nhap mot tu: HH001
Tu 'HH001' xuat hien 1 lan trong file tonghop.csv


Trường hợp 2: Từ cần tìm không có trong file.

text
Nhap mot tu: ABCXYZ
file tonghop.scv khong chua tu do


Giải thích các lệnh chính:

read: Nhận dữ liệu nhập từ bàn phím.
grep: Tìm kiếm chuỗi ký tự trong file.
-o: Chỉ xuất phần khớp tìm kiếm.
-F: Tìm chuỗi cố định.
wc -l: Đếm số dòng kết quả.
if: Kiểm tra điều kiện.
chmod +x: Cấp quyền thực thi cho chương trình.
CÂU 5. LẬP TRÌNH PYTHON KIỂM TRA SỐ NGUYÊN TỐ

1. Tạo file nguyento.py

bash
cd ~/DinhLong_24502/laptrinh/python
nano nguyento.py


2. Nội dung chương trình

python
n = int(input("Nhap so nguyen N: "))

if n < 2:
    print(n, "khong phai la so nguyen to")
else:
    la_nguyen_to = True

    for i in range(2, int(n ** 0.5) + 1):
        if n % i == 0:
            la_nguyen_to = False
            break

    if la_nguyen_to:
        print(n, "la so nguyen to")
    else:
        print(n, "khong phai la so nguyen to")


3. Chạy chương trình

bash
python3 nguyento.py


4. Kiểm tra kết quả

Trường hợp 1: Nhập số nguyên tố.

text
Nhap so nguyen N: 7
7 la so nguyen to


Trường hợp 2: Nhập hợp số.

text
Nhap so nguyen N: 10
10 khong phai la so nguyen to


Trường hợp 3: Nhập số nhỏ hơn 2.

text
Nhap so nguyen N: 1
1 khong phai la so nguyen to


Giải thích:

input(): Nhập dữ liệu từ bàn phím.
int(): Chuyển dữ liệu sang kiểu số nguyên.
if/else: Kiểm tra điều kiện.
for: Vòng lặp kiểm tra các ước của N.
%: Phép chia lấy phần dư.
break: Kết thúc vòng lặp khi tìm thấy ước.
n ** 0.5: Tính căn bậc hai của N.
