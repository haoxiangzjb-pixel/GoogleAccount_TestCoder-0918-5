#!/usr/bin/perl
use strict;
use warnings;

# Texto de exemplo
my $texto = "Perl é uma linguagem de programação. Perl é muito útil para processamento de texto. A linguagem Perl é poderosa.";

# Converter para minúsculas e remover pontuação
$texto =~ s/[^\w\s]/ /g;
$texto = lc($texto);

# Hash para contar palavras
my %contagem;

# Dividir o texto em palavras e contar
foreach my $palavra (split /\s+/, $texto) {
    next if $palavra eq '';  # Ignorar strings vazias
    $contagem{$palavra}++;
}

# Gerar nome de arquivo aleatório
my @chars = ('a'..'z', '0'..'9');
my $nome_aleatorio = '';
for (1..8) {
    $nome_aleatorio .= $chars[rand @chars];
}
my $arquivo = "contagem_$nome_aleatorio.txt";

# Salvar no arquivo
open(my $fh, '>', $arquivo) or die "Não foi possível abrir o arquivo: $!";

foreach my $palavra (sort keys %contagem) {
    print $fh "$palavra: $contagem{$palavra}\n";
}

close($fh);

print "Contagem de palavras salva em: $arquivo\n";
print "\nConteúdo do arquivo:\n";
open($fh, '<', $arquivo) or die "Não foi possível ler o arquivo: $!";
while (<$fh>) {
    print $_;
}
close($fh);
