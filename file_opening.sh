#!/bin/bash

clear
pokemon-colorscripts -n goodra --no-title

echo "Directive - File opening"

cd /mnt/EVA_STORAGE/faculdade || { echo "Diretório não existe"; exit 1; }

# Pedir parte do nome
read -p "> " parte

echo "Procurando ficheiros…"

# Procurar ficheiros em todas as pastas e subpastas
matches=($(find . -type f -iname "*$parte*"))

if [[ ${#matches[@]} -eq 0 ]]; then
    echo "Ops… não encontrei nenhum ficheiro :("
elif [[ ${#matches[@]} -eq 1 ]]; then
    echo "Ficheiro localizado com sucesso :)"
    xdg-open "${matches[0]}"
else
    echo "Encontrei vários ficheiros que combinam:"
    select file in "${matches[@]}"; do
        if [[ -n "$file" ]]; then
            echo "Abrindo: $file..."
            xdg-open "$file"
            break
        fi
    done
fi
