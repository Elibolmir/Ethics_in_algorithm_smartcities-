#!/bin/bash
cd "$(dirname "$0")"
if ! command -v claude >/dev/null 2>&1; then
  echo "Claude Code no está instalado. Instrucciones en LEEME.txt"
  read -p "Pulsa Enter para cerrar"
  exit 1
fi
claude "Hola. Audita los documentos nuevos con /auditar"
