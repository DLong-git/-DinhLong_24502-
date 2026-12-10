
#!/bin/bash

echo "Nhap tu can tim:"
read tu

FILE="$HOME/DinhLong_24502/Linux/tonghop.csv"

dem=$(grep -oF "$tu" "$FILE" | wc -l)

if [ "$dem" -eq 0 ]; then
    echo "file tonghop.csv khong chua tu do"
else
    echo "Tu '$tu' xuat hien $dem lan trong file tonghop.csv"
fi

