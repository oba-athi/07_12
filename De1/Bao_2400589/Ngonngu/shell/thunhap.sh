FILE="$HOME/Bao_2400589/dulieu/nhanvien.csv"

if [ ! -f "$FILE" ]; then
    echo "Khong tim thay file $FILE"
    exit 1
fi

awk -F',' 'NR > 1 {
    tong = $3 + $4;
    printf "%s: Luong (%s) + Thuong (%s) = %d\n", $1, $3, $4, tong;
}' "$FILE"
