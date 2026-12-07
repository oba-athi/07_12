FILE="$HOME/De2_Bao_2400589/khoahoc/khoahoc.csv"

if [ ! -f "$FILE" ]; then
    echo "Khong tim thay file $FILE"
    exit 1
fi

count=$(awk -F',' 'NR > 1 && ($4 + 0) > 1000000 { c++ } END { print c + 0 }' "$FILE")

echo "So khoa hoc co hoc phi > 1.000.000 VND la: $count"
