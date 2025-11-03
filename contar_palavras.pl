#!/usr/bin/perl
use strict;
use warnings;
use autodie;

# Texto de exemplo
my $texto = "Este é um exemplo de texto para contar palavras. 
Este texto contém várias palavras repetidas e únicas.
Vamos usar um hash para contar cada palavra no texto.";

# Declara o hash para armazenar contagens
my %contagem_palavras;

# Remove pontuação e converte para minúsculas
$texto =~ s/[[:punct:]]//g;
$texto = lc($texto);

# Divide o texto em palavras e conta cada uma
my @palavras = split(/\s+/, $texto);
foreach my $palavra (@palavras) {
    # Ignora palavras vazias
    next if $palavra eq '';
    $contagem_palavras{$palavra}++;
}

# Gera um nome de arquivo aleatório
my $nome_arquivo = "contagem_palavras_" . int(rand(10000)) . ".txt";

# Abre o arquivo para escrita
open(my $fh, '>', $nome_arquivo);

# Escreve as contagens no arquivo
print $fh "Contagem de palavras:\n";
print $fh "=" x 20 . "\n";
for my $palavra (sort keys %contagem_palavras) {
    print $fh "$palavra: $contagem_palavras{$palavra}\n";
}

close($fh);

print "Contagem de palavras salva em: $nome_arquivo\n";

# Mostra também no terminal
print "\nContagem de palavras no terminal:\n";
print "=" x 30 . "\n";
for my $palavra (sort keys %contagem_palavras) {
    print "$palavra: $contagem_palavras{$palavra}\n";
}