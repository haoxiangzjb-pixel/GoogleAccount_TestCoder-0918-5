#!/bin/bash

# Função para verificar se um número é par
is_even() {
    local num=$1

    # Verifica se o argumento foi fornecido
    if [ -z "$num" ]; then
        echo "Erro: Nenhum número fornecido."
        return 1
    fi

    # Verifica se o argumento é um número inteiro válido
    if ! [[ "$num" =~ ^-?[0-9]+$ ]]; then
        echo "Erro: '$num' não é um número inteiro válido."
        return 1
    fi

    # Verifica se o número é par
    if [ $((num % 2)) -eq 0 ]; then
        echo "O número $num é par."
        return 0
    else
        echo "O número $num é ímpar."
        return 1
    fi
}

# Exemplo de uso (descomente para testar):
# is_even "$1"
