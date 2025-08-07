#!/bin/bash

# Script para instalar GitHub CLI
set -e

echo "Instalando GitHub CLI..."

# Adicionar chave GPG
curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg \
  | sudo dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg

# Adicionar repositório
echo "deb [arch=$(dpkg --print-architecture) \
  signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] \
  https://cli.github.com/packages stable main" \
  | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null

# Atualizar e instalar
sudo apt update
sudo apt install -y gh

echo "GitHub CLI instalado com sucesso!"
echo "Execute 'gh --version' para verificar a instalação."