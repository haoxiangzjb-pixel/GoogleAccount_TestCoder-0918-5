# Makefile com dependências entre alvos

# Alvo principal
all: programa

# O programa depende do arquivo objeto
programa: main.o utils.o
	gcc -o programa main.o utils.o
	echo "Programa compilado com sucesso!"

# Arquivo objeto main depende do arquivo fonte
main.o: main.c
	gcc -c main.c
	echo "main.o gerado!"

# Arquivo objeto utils depende do arquivo fonte
utils.o: utils.c
	gcc -c utils.c
	echo "utils.o gerado!"

# Alvo para limpar arquivos gerados
clean:
	rm -f *.o programa
	echo "Arquivos limpos!"

# Alvo para testar o programa (depende do programa estar compilado)
test: programa
	./programa
	echo "Teste concluído!"

.PHONY: all clean test