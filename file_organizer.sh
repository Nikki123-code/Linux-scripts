#!/bin/bash

# File sorter (for my main disk)

echo "Directive - File sorter"

base="$HOME"

shopt -s nullglob

# Mapping extensions to file types
declare -A mapping
mapping=(
    ["jar"]="Code"
    ["java"]="Code"
    ["py"]="Code"
    ["cpp"]="Code"
    ["png"]="Pictures"
    ["jpeg"]="Pictures"
    ["jpg"]="Pictures"
    ["pdf"]="Documents"
    ["m"]="Code"
    ["docs"]="Documents"
    ["sh"]="Documents"
    ["log"]="Documents"
)

# Array with all directories on Home
directories=("$base"/*)

# Maps file extensions to the respective directories
function categorize_files() {
    file=$1
    extension="${file##*.}"
    destined_directory="${mapping[$extension]}"
    echo "$destined_directory"
}

# Iterates through all directories to organize files
for directory in "${directories[@]}"; do
    # Skip if it's not a directory
    [[ -d "$directory" ]] || continue
    files=("$directory"/*)
    # Iterates through files inside the directory
    for file in "${files[@]}"; do
	# Some security checks
        [[ -f "$file" ]] || continue
        [[ "$file" == "$HOME/Desktop"* ]] && continue
        [[ "$file" == "$HOME/yay"* ]] && continue
        # Checks for file category
        file_category=$(categorize_files "$file")
        # Fallback if the extension is not mapped out
        if [[ -z "$file_category" ]]; then
            echo "Oops, a categoria do ficheiro não está mapeada :("
            file_category="Others"
            echo "Ficheiro será movido para o diretório Others 🐧"
        fi
        target_dir="$base/$file_category"
	# Checks if directory exists
        if [[ -d "$target_dir" ]]; then
            echo "Foi encontrado um diretório correspondente! 🐧"
            echo "A mover ficheiros... 🐧"
            mv "$file" "$target_dir/"
            echo "Operação concluida com sucesso."
        else
            echo "Oops, a categoria do ficheiro ainda não tem diretório correspondente :("
            echo "Criando diretório... 🐧"
            mkdir "$target_dir"
            mv "$file" "$target_dir/"
            echo "Operação concluida com sucesso."
        fi
    done
done
