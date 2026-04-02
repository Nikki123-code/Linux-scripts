#!/bin/bash
# RUN SERVER AUTOMATICALLY

clear
pokemon-colorscripts -n dragapult --no-title

echo "Directive - Minecraft server"

# Vai para a pasta do servidor
cd /mnt/EVA_STORAGE/minecraft_servers/"Minecraft Server 2.0" || { echo "Erro: pasta não existe!"; exit 1; }

echo "💖 A arrancar servidor..."

# Corre o server
java -Xms2G -Xmx2G -jar server.jar nogui



