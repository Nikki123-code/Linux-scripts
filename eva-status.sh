#!/bin/bash

# EVA Status Interface 🤍💙

BLUE="\e[1;34m"
WHITE="\e[1;97m"
RESET="\e[0m"

clear

echo -e "${BLUE}╔══════════════════════════════╗${RESET}"
echo -e "${BLUE}║${WHITE}        EVA SYSTEM            ${BLUE}║${RESET}"
echo -e "${BLUE}║${WHITE}      Status Interface        ${BLUE}║${RESET}"
echo -e "${BLUE}╚══════════════════════════════╝${RESET}"
echo

# Scanning simulation
for step in "Scanning environment..." "Checking services..." "Analyzing processes..." "Monitoring disk I/O..."; do
    echo -e "${WHITE}${step}${RESET}"
    sleep 0.7
done
echo

# 🌸 Services
echo -e "${BLUE}✧･ﾟ: *✧･ﾟ SERVICES ONLINE ✧･ﾟ: *✧･ﾟ${RESET}"
systemctl list-units --type=service --state=running
echo

# 🌸 Processes (resumo)
echo -e "${BLUE}✧･ﾟ: *✧･ﾟ PROCESS SUMMARY ✧･ﾟ: *✧･ﾟ${RESET}"
echo -e "${WHITE}Top 10 CPU-consuming processes:${RESET}"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 10
echo
echo -e "${WHITE}Top 10 Memory-consuming processes:${RESET}"
ps -eo pid,comm,%cpu,%mem --sort=-%mem | head -n 10
echo

# 🌸 Disk I/O (resumo com iostat)
echo -e "${BLUE}✧･ﾟ: *✧･ﾟ DISK I/O SUMMARY ✧･ﾟ: *✧･ﾟ${RESET}"
echo -e "${WHITE}CPU and Disk usage (iostat 1 2, summary):${RESET}"
iostat -dx 1 2 | tail -n 20
echo

# Final EVA message
echo -e "${BLUE}╭──────────────────────────────╮${RESET}"
echo -e "${WHITE}   EVA status report complete ✨${RESET}"
echo -e "${BLUE}╰──────────────────────────────╯${RESET}"
