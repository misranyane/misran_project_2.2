#!/bin/bash

# ini hanya untuk hiasan dari misran agar lebih estetik
GREEN="\033[0;32m"
NC="\033[0m"

echo -e "${GREEN} HALLO MISRAN, KALI INI BACKUP DIMULAI DENGAN KEKUATAN MATCHA ${NC}"

# folder yang ingin di backup
declare -a FOLDER=(
"$HOME/engineering"
"$HOME/hr"
"$HOME/marketing"
)

# folder penyimpanan untuk backup misran
BACKUP_DIR="$HOME/backup_misran"
mkdir -p "$BACKUP_DIR"

# timestamp itu waktu kita
TIMESTAMP="$(date '+%d-%b-%Y_%Hh%Mm%Ss')"
BACKUP_FILE="$BACKUP_DIR/backup_multi_$TIMESTAMP.tar.gz"

# pesan untuk memberi tahu proses backup
echo -e "${GREEN} SEKARANG SEMUA FOLDER AKAN DI BACKUP SEPERTI MATCHA YANG ENAK ITU MISRAN ${NC}"

# proses backup (ini yang benar)
tar -czvf "$BACKUP_FILE" "${FOLDER[@]}"
TAR_EXIT_CODE=$?

# memberi tahu apakah backup berhasil atau gagal
if [ "$TAR_EXIT_CODE" -eq 0 ]; then
    echo -e "${GREEN} BACKUP BERHASIL! SAATNYA MINUM MATCHA, BAPAK ZIDAN PASTI BANGGA. ${NC}"
else
    echo -e "DI CEK LAGI YAAA, ADA YANG ERROR TUH, JANGAN LUPA MINUM MATCHA"
    echo -e "BACKUP GAGAL"
fi
