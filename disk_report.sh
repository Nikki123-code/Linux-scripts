#!/bin/bash

DISK_REPORT="$HOME/Documents/disk_report.txt"
FILE_LOG="$HOME/Documents/file_changes.log"
WATCHED_DIRS=("$HOME/Documents" "$HOME/Downloads")


cleanup() {
    echo "Terminating EVA's monitoring probes..."
    pkill -P $$
    exit
}
trap cleanup SIGINT SIGTERM

# --- INICIALIZAÇÃO DE LOGS (CABEÇALHOS DIRECTIVE) ---
if [ ! -s "$DISK_REPORT" ]; then
    echo "===========================================" > "$DISK_REPORT"
    echo "DIRECTIVE - STORAGE ANALYSIS" >> "$DISK_REPORT"
    echo "Status: Monitoring active | Frequency: 60s" >> "$DISK_REPORT"
    echo "===========================================" >> "$DISK_REPORT"
fi

if [ ! -s "$FILE_LOG" ]; then
    echo "===========================================" > "$FILE_LOG"
    echo "DIRECTIVE - FILE TRACKING" >> "$FILE_LOG"
    echo "Tracking..." >> "$FILE_LOG"
    echo "===========================================" >> "$FILE_LOG"
fi

# --- MONITORIZAÇÃO EM TEMPO REAL ---
for DIR in "${WATCHED_DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        inotifywait -m -r -e create -e delete -e moved_to -e moved_from "$DIR" \
            --format '%T %w%f %e' --timefmt '%Y-%m-%d %H:%M:%S' >> "$FILE_LOG" &
    fi
done

# --- LOOP DE RELATÓRIO DE DISCO ---
while true; do
    echo -e "\n🖥 DIRECTIVE - DISK REPORT $(date '+%Y-%m-%d %H:%M:%S')" >> "$DISK_REPORT"
    iostat -x 1 2 >> "$DISK_REPORT"  # -x = extended stats, 1 2 = 1s de intervalo, 2 amostras
    echo "-------------------------------------------" >> "$DISK_REPORT"
    # Pausa de 60 segundos até à próxima análise
    sleep 60
done
