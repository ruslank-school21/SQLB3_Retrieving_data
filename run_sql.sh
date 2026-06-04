#!/bin/bash

# ── Project settings ───────────────────────────────────────────────
DB_NAME="pizza_db"      # имя базы данных
PREFIX="day02"          # меняй на day01, day02, etc. для других проектов
SRC_DIR="./src"         # путь до папки src относительно места запуска скрипта

# ──────────────────────────────────────────────────────────────────

usage() {
    echo "Usage: $0 <ex_number> [ex_number ...] | all"
    echo "  Examples:"
    echo "    $0 0          # запустить ex00"
    echo "    $0 0 1 2      # запустить ex00, ex01, ex02"
    echo "    $0 all        # запустить все по порядку"
    exit 1
}

run_exercise() {
    local num=$1
    local padded
    padded=$(printf "%02d" "$num")
    local file="${SRC_DIR}/ex${padded}/${PREFIX}_ex${padded}.sql"

    if [ ! -f "$file" ]; then
        echo "❌ Файл не найден: $file"
        return 1
    fi

    echo "▶ Запуск: $file"
    sudo -u postgres psql -d "$DB_NAME" -f "$file"

    if [ $? -eq 0 ]; then
        echo "✓ ex${padded} — OK"
    else
        echo "✗ ex${padded} — ОШИБКА"
        exit 1
    fi
}

[ $# -eq 0 ] && usage

if [ "$1" = "all" ]; then
    mapfile -t dirs < <(find "$SRC_DIR" -maxdepth 1 -type d -name "ex*" | sort)
    for dir in "${dirs[@]}"; do
        num=$(basename "$dir" | sed 's/ex0*//')
        run_exercise "$num"
    done
else
    for arg in "$@"; do
        run_exercise "$arg"
    done
fi
