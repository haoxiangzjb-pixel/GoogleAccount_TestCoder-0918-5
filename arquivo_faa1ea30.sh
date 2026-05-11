#!/bin/bash

# Função para verificar se um número é par
is_even() {
    local number=$1
    
    if [ -z "$number" ]; then
        echo "Erro: Nenhum número fornecido."
        return 1
    fi
    
    if ! [[ "$number" =~ ^-?[0-9]+$ ]]; then
        echo "Erro: '$number' não é um número válido."
        return 1
    fi
    
    if [ $((number % 2)) -eq 0 ]; then
        echo "O número $number é PAR."
        return 0
    else
        echo "O número $number é ÍMPAR."
        return 1
    fi
}

# Chamar a função com o primeiro argumento passado para o script
is_even "$1"
