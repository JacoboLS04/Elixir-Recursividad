defmodule RecursividadBasica do
  @moduledoc """
  Ejercicios básicos de recursividad en Elixir

  CONCEPTOS CLAVE:
  - Caso base: condición que detiene la recursión
  - Caso recursivo: función que se llama a sí misma con parámetros modificados
  - Pattern matching para diferentes casos
  """

  # EJERCICIO 1: FACTORIAL
  @doc """
  Ejercicio 1: Calcular el factorial de un número

  Enunciado:
  El factorial de un número n (escrito como n!) es el producto de todos
  los números enteros positivos menores o iguales a n.

  Ejemplos:
  - 0! = 1
  - 1! = 1
  - 5! = 5 × 4 × 3 × 2 × 1 = 120

  Implementar función factorial/1 usando recursión.
  """
  def factorial(0), do: 1
  def factorial(1), do: 1

  def factorial(n) when n > 1 do
    n * factorial(n - 1)
  end

  # EJERCICIO 2: SUMA DE NÚMEROS NATURALES
  @doc """
  Ejercicio 2: Suma de los primeros n números naturales

  Enunciado:
  Calcular la suma 1 + 2 + 3 + ... + n

  Ejemplos:
  - suma_naturales(1) = 1
  - suma_naturales(5) = 1 + 2 + 3 + 4 + 5 = 15
  """
  def suma_naturales(0), do: 0
  def suma_naturales(1), do: 1

  def suma_naturales(n) when n > 1 do
    n + suma_naturales(n - 1)
  end

  # EJERCICIO 3: POTENCIA
  @doc """
  Ejercicio 3: Calcular base^exponente

  Enunciado:
  Implementar la potenciación usando recursión
  base^0 = 1
  base^n = base * base^(n-1)

  Ejemplos:
  - potencia(2, 0) = 1
  - potencia(2, 3) = 2^3 = 8
  - potencia(5, 2) = 5^2 = 25
  """
  def potencia(_base, 0), do: 1
  def potencia(base, 1), do: base

  def potencia(base, exponente) when exponente > 1 do
    base * potencia(base, exponente - 1)
  end

  # EJERCICIO 4: FIBONACCI
  @doc """
  Ejercicio 4: Secuencia de Fibonacci

  Enunciado:
  La secuencia de Fibonacci se define como:
  - fib(0) = 0
  - fib(1) = 1
  - fib(n) = fib(n-1) + fib(n-2) para n > 1

  Ejemplos:
  - fibonacci(0) = 0
  - fibonacci(1) = 1
  - fibonacci(5) = 5 (secuencia: 0,1,1,2,3,5)
  """
  def fibonacci(0), do: 0
  def fibonacci(1), do: 1

  def fibonacci(n) when n > 1 do
    fibonacci(n - 1) + fibonacci(n - 2)
  end

  # EJERCICIO 5: CONTAR DÍGITOS
  @doc """
  Ejercicio 5: Contar dígitos de un número

  Enunciado:
  Contar cuántos dígitos tiene un número entero positivo

  Ejemplos:
  - contar_digitos(5) = 1
  - contar_digitos(123) = 3
  - contar_digitos(1000) = 4
  """
  def contar_digitos(n) when n < 10, do: 1

  def contar_digitos(n) when n >= 10 do
    1 + contar_digitos(div(n, 10))
  end

  # FUNCIÓN PARA PROBAR TODOS LOS EJERCICIOS
  def ejecutar_ejemplos do
    IO.puts("=== EJERCICIOS DE RECURSIVIDAD BÁSICA ===\n")

    IO.puts("1. FACTORIAL:")
    IO.puts("factorial(0) = #{factorial(0)}")
    IO.puts("factorial(5) = #{factorial(5)}")
    IO.puts("factorial(7) = #{factorial(7)}")

    IO.puts("\n2. SUMA DE NATURALES:")
    IO.puts("suma_naturales(1) = #{suma_naturales(1)}")
    IO.puts("suma_naturales(5) = #{suma_naturales(5)}")
    IO.puts("suma_naturales(10) = #{suma_naturales(10)}")

    IO.puts("\n3. POTENCIA:")
    IO.puts("potencia(2, 0) = #{potencia(2, 0)}")
    IO.puts("potencia(2, 3) = #{potencia(2, 3)}")
    IO.puts("potencia(5, 2) = #{potencia(5, 2)}")

    IO.puts("\n4. FIBONACCI:")
    IO.puts("fibonacci(0) = #{fibonacci(0)}")
    IO.puts("fibonacci(1) = #{fibonacci(1)}")
    IO.puts("fibonacci(5) = #{fibonacci(5)}")
    IO.puts("fibonacci(8) = #{fibonacci(8)}")

    IO.puts("\n5. CONTAR DÍGITOS:")
    IO.puts("contar_digitos(5) = #{contar_digitos(5)}")
    IO.puts("contar_digitos(123) = #{contar_digitos(123)}")
    IO.puts("contar_digitos(1000) = #{contar_digitos(1000)}")
  end
end

# Para ejecutar los ejemplos, usa:
# RecursividadBasica.ejecutar_ejemplos()
