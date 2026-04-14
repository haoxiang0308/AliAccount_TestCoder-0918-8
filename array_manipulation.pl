#!/usr/bin/perl
use strict;
use warnings;

# Crear un array inicial
my @array = (1, 2, 3, 4, 5);

print "Array original: @array\n";

# Manipular el array
push @array, 6;           # Añadir elemento al final
unshift @array, 0;        # Añadir elemento al principio
my $elemento = pop @array; # Eliminar último elemento
splice @array, 2, 1;      # Eliminar elemento en posición 2

print "Array manipulado: @array\n";
print "Elemento eliminado: $elemento\n";

# Generar nombre de archivo aleatorio
my @chars = ('a'..'z', 'A'..'Z', 0..9);
my $nombre_archivo = '';
for (1..10) {
    $nombre_archivo .= $chars[rand @chars];
}
$nombre_archivo = "array_${nombre_archivo}.txt";

# Guardar array en archivo
open(my $fh, '>', $nombre_archivo) or die "No se pudo abrir el archivo: $!";
print $fh "Contenido del array manipulado:\n";
print $fh join(", ", @array) . "\n";
close($fh);

print "Array guardado en: $nombre_archivo\n";
