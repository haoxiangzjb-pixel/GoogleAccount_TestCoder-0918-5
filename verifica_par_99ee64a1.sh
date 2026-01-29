#!/bin/bash

# Função para verificar se um número é par
# Retorna 0 (true) se for par, 1 (false) se for ímpar
verificar_par() {
    local numero="$1"
    
    # Verificar se o argumento foi fornecido
    if [ -z "$numero" ]; then
        echo "Erro: Número não fornecido."
        return 2
    fi
    
    # Verificar se é um número inteiro válido
    if ! [[ "$numero" =~ ^-?[0-9]+$ ]]; then
        echo "Erro: '$numero' não é um número inteiro válido."
        return 2
    fi
    
    # Verificar se é par usando o operador módulo
    if [ $((numero % 2)) -eq 0 ]; then
        echo "$numero é par"
        return 0
    else
        echo "$numero é ímpar"
        return 1
    fi
}

# Se o script for executado diretamente (não sourced), testar com o argumento
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    if [ $# -eq 1 ]; then
        verificar_par "$1"
    else
        echo "Uso: $0 <número>"
        echo "Ou source o script e use a função verificar_par <número>"
    fi
fi
