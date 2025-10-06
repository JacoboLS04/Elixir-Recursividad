# Ejercicios de Recursividad en Elixir

Este directorio contiene una serie completa de ejercicios de recursividad en Elixir, organizados por nivel de dificultad y tipo de problema.

## Archivos incluidos

### 1. `recursividad_basica.ex`
**Conceptos cubiertos:** Recursión simple con números
- Factorial
- Suma de números naturales  
- Potenciación
- Fibonacci
- Contar dígitos

### 2. `recursividad_listas.ex`
**Conceptos cubiertos:** Recursión con listas y pattern matching
- Longitud de lista
- Suma de elementos
- Elemento máximo
- Reversar lista
- Filtrar elementos
- Mapear función
- Aplanar lista anidada
- Buscar elemento

### 3. `recursividad_arboles.ex`
**Conceptos cubiertos:** Estructuras de datos recursivas (árboles binarios)
- Altura del árbol
- Contar nodos
- Suma de valores
- Buscar valor
- Recorridos (preorden, inorden, postorden)
- Árbol espejo
- Nivel de un nodo

### 4. `recursividad_avanzada.ex`
**Conceptos cubiertos:** Algoritmos complejos y técnicas avanzadas
- Torres de Hanoi
- Quicksort y Merge Sort
- Generar permutaciones
- Generar subconjuntos  
- Búsqueda binaria
- Algoritmo de Euclides (MCD)
- Caminos en grilla
- Problema del cambio de monedas
- Recursión mutua

## Cómo usar estos ejercicios

### Opción 1: Usar IEx (Interactive Elixir)

1. Abrir una terminal en este directorio (Por defecto puede ser el terminal de visual)
2. Iniciar IEx:
```cmd
iex
```

3. Compila y carga un módulo:
```elixir
# Para recursividad básica
c("recursividad_basica.ex")
RecursividadBasica.ejecutar_ejemplos()

# Para recursividad con listas
c("recursividad_listas.ex")  
RecursividadListas.ejecutar_ejemplos()

# Para recursividad con árboles
c("recursividad_arboles.ex")
RecursividadArboles.ejecutar_ejemplos()

# Para recursividad avanzada
c("recursividad_avanzada.ex")
RecursividadAvanzada.ejecutar_ejemplos()
```

4. También puedes probar funciones individuales:
```elixir
# Ejemplos individuales
RecursividadBasica.factorial(5)
RecursividadListas.suma_lista([1, 2, 3, 4, 5])
RecursividadArboles.altura(RecursividadArboles.crear_arbol_ejemplo1())
RecursividadAvanzada.quicksort([5, 2, 8, 1, 9])
```

### Opción 2: Ejecutar desde línea de comandos

```cmd
# Compilar y ejecutar ejemplos directamente
.\ejecutar_ejercicios.bat
```

