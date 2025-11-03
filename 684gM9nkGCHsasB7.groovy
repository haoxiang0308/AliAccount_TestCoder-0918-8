// Exemplo de closure em Groovy para manipular coleções

// Definindo uma coleção de exemplo
def numeros = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

// Exemplo 1: Closure para filtrar números pares
def filtroPares = { it % 2 == 0 }
def pares = numeros.findAll(filtroPares)
println "Números pares: ${pares}"

// Exemplo 2: Closure para elevar números ao quadrado
def aoQuadrado = { it * it }
def quadrados = numeros.collect(aoQuadrado)
println "Números ao quadrado: ${quadrados}"

// Exemplo 3: Closure para somar dois elementos
def soma = { a, b -> a + b }
def somaTotal = numeros.inject(soma)
println "Soma total: ${somaTotal}"

// Exemplo 4: Closure para transformar e filtrar simultaneamente
def transformaEFiltra = { 
    def valor = it * 3
    return valor > 10 ? valor : null 
}.curry()

def resultado = numeros.collect(transformaEFiltra).findAll { it != null }
println "Transformados (x3) e filtrados (>10): ${resultado}"

// Exemplo 5: Uso de closure com each para imprimir formatado
println "Números com seus quadrados:"
numeros.each { numero ->
    def quadrado = numero * numero
    println "${numero} -> ${quadrado}"
}

// Exemplo 6: Closure com condição para encontrar elementos
def maioresQueCinco = numeros.findAll { it > 5 }
println "Números maiores que 5: ${maioresQueCinco}"

// Exemplo 7: Closure como função de alta ordem
def aplicarOperacao = { lista, operacao ->
    return lista.collect(operacao)
}

def triplos = aplicarOperacao(numeros, { it * 3 })
println "Triplos: ${triplos}"