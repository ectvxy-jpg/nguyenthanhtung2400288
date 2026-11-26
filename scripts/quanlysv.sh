#!/bin/bash

DATA_FILE="$HOME/2400288_NguyenThanhTung_Linux/data/sinhvien.txt"

if [ ! -f "$DATA_FILE" ]; then
    echo "Loi: Khong tim thay file du lieu tai $DATA_FILE"
    exit 1
fi

hien_thi_danh_sach() {
    echo ""
    echo "----- DANH SACH SINH VIEN -----"
    awk -F',' '{printf "Ma SV: %-6s | Ho ten: %-18s | Diem: %s\n", $1, $2, $3}' "$DATA_FILE"
}

tim_kiem_sv() {
    read -r -p "Nhap ma sinh vien can tim (VD: SV001): " ma_sv
    ket_qua=$(awk -F',' -v ma="$ma_sv" 'toupper($1) == toupper(ma) {print $0}' "$DATA_FILE")
    if [ -z "$ket_qua" ]; then
        echo "Khong tim thay sinh vien co ma: $ma_sv"
    else
        echo "$ket_qua" | awk -F',' '{printf "Tim thay -> Ma SV: %s | Ho ten: %s | Diem: %s\n", $1, $2, $3}'
    fi
}

thong_ke_dat_khong_dat() {
    dat=$(awk -F',' '$3 >= 5 {count++} END {print count+0}' "$DATA_FILE")
    khong_dat=$(awk -F',' '$3 < 5 {count++} END {print count+0}' "$DATA_FILE")
    echo ""
    echo "So sinh vien dat (diem >= 5)     : $dat"
    echo "So sinh vien khong dat (diem < 5): $khong_dat"
}

tinh_diem_trung_binh() {
    dtb=$(awk -F',' '{sum += $3; n++} END {if (n > 0) printf "%.2f", sum/n; else print "0.00"}' "$DATA_FILE")
    echo ""
    echo "Diem trung binh cua lop: $dtb"
}

sinh_vien_diem_cao_nhat() {
    max_diem=$(awk -F',' 'BEGIN {max=-1} {if ($3+0 > max) max=$3+0} END {print max}' "$DATA_FILE")
    echo ""
    echo "Sinh vien co diem cao nhat ($max_diem):"
    awk -F',' -v max="$max_diem" '($3+0) == max {printf "  Ma SV: %s | Ho ten: %s | Diem: %s\n", $1, $2, $3}' "$DATA_FILE"
}

sap_xep_giam_dan() {
    echo ""
    echo "----- DANH SACH THEO DIEM GIAM DAN -----"
    sort -t',' -k3,3nr "$DATA_FILE" | awk -F',' '{printf "Ma SV: %-6s | Ho ten: %-18s | Diem: %s\n", $1, $2, $3}'
}

while true; do
    echo ""
    echo "===== CHUONG TRINH QUAN LY SINH VIEN ====="
    echo "1. Hien thi danh sach sinh vien"
    echo "2. Tim kiem sinh vien theo ma"
    echo "3. Thong ke sinh vien dat va khong dat"
    echo "4. Tinh diem trung binh"
    echo "5. Hien thi sinh vien co diem cao nhat"
    echo "6. Sap xep sinh vien theo diem giam dan"
    echo "0. Thoat chuong trinh"
    read -r -p "Nhap lua chon: " choice

    case "$choice" in
        1) hien_thi_danh_sach ;;
        2) tim_kiem_sv ;;
        3) thong_ke_dat_khong_dat ;;
        4) tinh_diem_trung_binh ;;
        5) sinh_vien_diem_cao_nhat ;;
        6) sap_xep_giam_dan ;;
        0)
            echo "Thoat chuong trinh. Tam biet!"
            break
            ;;
        *)
            echo "Lua chon khong hop le! Vui long chon tu 0 den 6."
            ;;
    esac
done
