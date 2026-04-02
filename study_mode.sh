#!/bin/bash
# Study Mode Mágico da Princesa ✨🐧

clear
pokemon-colorscripts -n meowstic --no-title

echo "Directive - Princess study"

study_mode() {
    local subject="$1"
    base_path="/mnt/EVA_STORAGE/faculdade"

    # Access the correct directory
    if [[ "$subject" == "AC" ]]; then
        cd "$base_path/AC" || return
    elif [[ "$subject" == "algebra II" ]]; then
        cd "$base_path/algebra_II" || return
    elif [[ "$subject" == "ED" ]]; then
        cd "$base_path/ED" || return
    elif [[ "$subject" == "PE I" ]]; then
        cd "$base_path/probabilidades_e_estatistica_I" || return
    elif [[ "$subject" == "OL" ]]; then
        cd "$base_path/OL" || return
    elif [[ "$subject" == "AON" ]]; then
        cd "$base_path/analise_e_otimizacao_numerica" || return
    else
        echo "💔 Disciplina não encontrada, princesa!"
        return 1
    fi

    echo "🌸 Diretório atual: $(pwd)"
    echo "Olá princesa estudiosa, vou preparar tudo para tu poderes brilhar nos teus estudos... 🐧"

    # Open browser tabs
    echo "Abrindo Brave 🐧..."
    brave "https://www.youtube.com/" \
          "https://drive.google.com/drive/u/2/home" \
          "https://gemini.google.com/app?hl=pt-PT" >/dev/null 2>&1 &

    # Study time
    echo "Por quanto tempo vais estudar, princesa? (em minutos)"
    read tempo_minutos
    total_seconds=$((tempo_minutos * 60))

    # Counter
    echo "⏱ Começando o estudo... Boa sorte princesa! 🌸"
    seconds=0
    while [ $seconds -lt $total_seconds ]; do
        mins=$((seconds / 60))
        secs=$((seconds % 60))
        printf "\rTempo de estudo: %02d:%02d" $mins $secs
        sleep 1
        ((seconds++))
    done
    echo -e "\n🎉 Parabéns princesa, terminaste o teu estudo! 🌸✨"
}

echo "Qual disciplina irá a princesa estudar hoje?"
read subjects
study_mode "$subjects"
