#!/bin/bash
# Kho Anh Gia Dinh - launcher cho macOS
cd "$(dirname "$0")" || exit 1

echo "============================================"
echo "  KHO ANH GIA DINH (macOS)"
echo "============================================"
echo ""

# Tu nhan dien vi tri dat thu muc "_App" nay, chia se dung
# thu muc cha cua no - khong can sua gi bang tay.
PARENT_DIR="$(cd .. && pwd)"
APP_DIR="$(pwd)"

echo "Thu muc phan mem (_App) : $APP_DIR"
echo "Thu muc dang chia se     : $PARENT_DIR"
echo "(Tu dong nhan dien theo vi tri dat thu muc \"_App\" nay)"
echo ""
echo "Sau khi thay dong \"Running at\" ben duoi la da chay xong:"
echo "  - Tren chinh may nay: mo trinh duyet, vao http://localhost:8080"
echo "  - Tren dien thoai / may khac CUNG WIFI: vao http://IP-may-nay:8080"
echo "    (xem cach tim IP trong file HUONG_DAN_macOS.txt)"
echo ""
echo "Dong cua so Terminal nay (hoac bam Ctrl+C) de TAT HAN server."
echo "Server se TU KHOI DONG LAI neu bi dung bat thuong (vi du mat"
echo "ket noi HDD tam thoi) - khong can chay lai file nay."
echo "============================================"
echo ""

# Chon dung binary theo kien truc chip (Apple Silicon / Intel)
ARCH="$(uname -m)"
if [ "$ARCH" = "arm64" ]; then
    BIN="./filebrowser-arm64"
else
    BIN="./filebrowser-amd64"
fi
chmod +x "$BIN" 2>/dev/null

# Tu ky ad-hoc cho binary (bat buoc tren chip Apple Silicon de macOS
# cho phep chay). Lam moi lan cho chac, khong anh huong gi neu da ky.
xattr -c "$BIN" 2>/dev/null
codesign --sign - --force "$BIN" 2>/dev/null

if [ ! -x "$BIN" ]; then
    echo "LOI: khong tim thay hoac khong chay duoc $BIN"
    if [ "$ARCH" != "arm64" ]; then
        echo "Ban nay chi dong goi ban Apple Silicon (M1/M2/M3...)."
        echo "May ban dang la chip Intel (${ARCH}) - can ban filebrowser-amd64"
        echo "rieng. Bao lai de duoc gui bo sung."
    else
        echo "Kiem tra lai goi cai dat co day du file khong."
    fi
    read -r -p "Bam Enter de dong..." _
    exit 1
fi

while true; do
    if [ ! -d "$PARENT_DIR" ]; then
        echo "[Dang cho o dia] Khong tim thay \"$PARENT_DIR\"."
        echo "Kiem tra lai day cam HDD. Se tu thu lai sau 5 giay..."
        sleep 5
        continue
    fi

    # Tao lai config.yaml tu config.template.yaml, dien dung duong
    # dan o dia hien tai vao. KHONG sua config.yaml bang tay - moi
    # thay doi se mat sau lan chay ke tiep. Muon doi mat khau / cong
    # / v.v, sua file config.template.yaml.
    sed "s#__DRIVE_PATH__#${PARENT_DIR}#g" config.template.yaml > config.yaml

    "$BIN" -c config.yaml

    echo ""
    echo "[Server da dung] Co the do mat ket noi HDD tam thoi hoac loi khac."
    echo "Dang tu dong khoi dong lai sau 5 giay..."
    echo "(Dong cua so Terminal nay NGAY BAY GIO neu ban muon TAT HAN server)"
    sleep 5
done
