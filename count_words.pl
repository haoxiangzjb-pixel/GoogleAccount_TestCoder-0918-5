#!/usr/bin/perl
use strict;
use warnings;

# Texto de exemplo para contagem de palavras
my $texto = "Perl é uma linguagem de programação poderosa. Perl é versátil e Perl é divertido. Programação em Perl é interessante.";

# Hash para armazenar a contagem de palavras
my %contagem_palavras;

# Dividir o texto em palavras (convertendo para minúsculas e removendo pontuação)
my @palavras = split(/\s+/, lc($texto));

# Contar cada palavra
foreach my $palavra (@palavras) {
    # Remover pontuação das extremidades da palavra
    $palavra =~ s/[^\w]//g;
    next if $palavra eq '';  # Ignorar strings vazias
    $contagem_palavras{$palavra}++;
}

# Gerar nome de arquivo aleatório
my @chars = ('a'..'z', '0'..'9');
my $nome_aleatorio = '';
for (1..8) {
    $nome_aleatorio .= $chars[rand @chars];
}
my $nome_arquivo = "contagem_${nome_aleatorio}.txt";

# Salvar resultados no arquivo
open(my $fh, '>', $nome_arquivo) or die "Não foi possível abrir o arquivo $nome_arquivo: $!";

print $fh "Contagem de Palavras\n";
print $fh "=" x 30 . "\n\n";

foreach my $palavra (sort keys %contagem_palavras) {
    printf $fh "%-20s %d\n", $palavra, $contagem_palavras{$palavra};
}

close($fh);

print "Arquivo salvo como: $nome_arquivo\n";
print "\nConteúdo do arquivo:\n";
system("cat $nome_arquivo");
