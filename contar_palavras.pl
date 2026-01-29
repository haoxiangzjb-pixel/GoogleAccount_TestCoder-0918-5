#!/usr/bin/perl
use strict;
use warnings;
use Digest::MD5 'md5_hex';
use Time::HiRes 'gettimeofday';

# Função para gerar nome aleatório baseado em timestamp e hash MD5
sub gerar_nome_aleatorio {
    my ($prefix, $extensao) = @_;
    my $microsec = gettimeofday();
    my $hash = md5_hex($microsec . rand());
    return "${prefix}_${hash}.${extensao}";
}

# Texto de exemplo para contar palavras
my $texto = <<'EOF';
O Perl é uma linguagem de programação poderosa e flexível.
É amplamente usada para processamento de texto, administração de sistemas e desenvolvimento web.
Perl tem muitos recursos úteis, incluindo hashes poderosos para contagem de palavras.
EOF

# Imprimir o texto
print "Texto para contagem de palavras:\n";
print "$texto\n\n";

# Usar um hash para contar palavras
my %contagem_palavras;

# Processar o texto: converter para minúsculas, remover pontuação e contar
while ($texto =~ /(\w+)/g) {
    my $palavra = lc($1);
    $contagem_palavras{$palavra}++;
}

# Imprimir a contagem de palavras
print "Contagem de palavras:\n";
print "-" x 30 . "\n";
for my $palavra (sort keys %contagem_palavras) {
    print "$palavra: $contagem_palavras{$palavra}\n";
}

# Calcular total de palavras únicas e total geral
my $total_unicas = scalar keys %contagem_palavras;
my $total_geral = 0;
$total_geral += $contagem_palavras{$_} for keys %contagem_palavras;

print "-" x 30 . "\n";
print "Total de palavras únicas: $total_unicas\n";
print "Total geral de palavras: $total_geral\n\n";

# Gerar nome aleatório para o arquivo de saída
my $arquivo_saida = gerar_nome_aleatorio("contagem", "txt");
print "Salvando resultado em: $arquivo_saida\n";

# Escrever resultado em arquivo
open(my $fh, '>', $arquivo_saida) or die "Não foi possível criar o arquivo: $!";
print $fh "Contagem de Palavras em Perl\n";
print $fh "=" x 40 . "\n\n";
print $fh "Texto original:\n";
print $fh "$texto\n\n";
print $fh "=" x 40 . "\n";
print $fh "Contagem de palavras:\n";
print $fh "=" x 40 . "\n\n";

for my $palavra (sort keys %contagem_palavras) {
    print $fh "$palavra: $contagem_palavras{$palavra}\n";
}

print $fh "\n" . "=" x 40 . "\n";
print $fh "Total de palavras únicas: $total_unicas\n";
print $fh "Total geral de palavras: $total_geral\n";
close($fh);

print "Arquivo salvo com sucesso!\n";
