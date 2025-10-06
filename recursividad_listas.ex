defmodule RecursividadListas do
  @moduledoc """
  Ejercicios de recursividad con listas en Elixir

  CONCEPTOS CLAVE:
  - Pattern matching con listas: [head | tail]
  - Caso base: lista vacía []
  - Procesamiento recursivo elemento por elemento
  - Construcción de nuevas listas
  """

  # EJERCICIO 1: LONGITUD DE LISTA
  @doc """
  Ejercicio 1: Calcular la longitud de una lista

  Enunciado:
  Implementar una función que calcule el número de elementos en una lista
  sin usar la función length/1 incorporada.

  Ejemplos:
  - longitud([]) = 0
  - longitud([1, 2, 3]) = 3
  - longitud([:a, :b]) = 2
  """
  def longitud([]), do: 0

  def longitud([_head | tail]) do
    1 + longitud(tail)
  end

  # EJERCICIO 2: SUMA DE ELEMENTOS
  @doc """
  Ejercicio 2: Sumar todos los elementos de una lista de números

  Enunciado:
  Calcular la suma de todos los números en una lista.

  Ejemplos:
  - suma_lista([]) = 0
  - suma_lista([1, 2, 3]) = 6
  - suma_lista([10, 20, 30]) = 60
  """
  def suma_lista([]), do: 0

  def suma_lista([head | tail]) do
    head + suma_lista(tail)
  end

  # EJERCICIO 3: ELEMENTO MÁXIMO
  @doc """
  Ejercicio 3: Encontrar el elemento máximo en una lista

  Enunciado:
  Encontrar el número más grande en una lista de números.
  Usar recursión con acumulador.

  Ejemplos:
  - maximo([5, 2, 8, 1]) = 8
  - maximo([10, 10, 10]) = 10
  """
  def maximo([]), do: nil
  def maximo([head | tail]), do: maximo_helper(tail, head)

  defp maximo_helper([], acc), do: acc

  defp maximo_helper([head | tail], acc) when head > acc do
    maximo_helper(tail, head)
  end

  defp maximo_helper([_head | tail], acc) do
    maximo_helper(tail, acc)
  end

  # EJERCICIO 4: REVERSAR LISTA
  @doc """
  Ejercicio 4: Reversar una lista

  Enunciado:
  Invertir el orden de los elementos de una lista usando recursión.

  Ejemplos:
  - reversar([]) = []
  - reversar([1, 2, 3]) = [3, 2, 1]
  - reversar([:a, :b, :c]) = [:c, :b, :a]
  """
  def reversar(lista), do: reversar_helper(lista, [])

  defp reversar_helper([], acc), do: acc

  defp reversar_helper([head | tail], acc) do
    reversar_helper(tail, [head | acc])
  end

  # EJERCICIO 5: FILTRAR ELEMENTOS
  @doc """
  Ejercicio 5: Filtrar elementos pares de una lista

  Enunciado:
  Crear una nueva lista que contenga solo los números pares
  de la lista original.

  Ejemplos:
  - filtrar_pares([]) = []
  - filtrar_pares([1, 2, 3, 4, 5, 6]) = [2, 4, 6]
  - filtrar_pares([1, 3, 5]) = []
  """
  def filtrar_pares([]), do: []

  def filtrar_pares([head | tail]) when rem(head, 2) == 0 do
    [head | filtrar_pares(tail)]
  end

  def filtrar_pares([_head | tail]) do
    filtrar_pares(tail)
  end

  # EJERCICIO 6: MAPEAR FUNCIÓN
  @doc """
  Ejercicio 6: Aplicar una función a cada elemento (mapear)

  Enunciado:
  Crear una nueva lista aplicando una función a cada elemento.
  Implementar mapear/2 que tome una lista y una función.

  Ejemplos:
  - mapear([], fn x -> x * 2 end) = []
  - mapear([1, 2, 3], fn x -> x * 2 end) = [2, 4, 6]
  """
  def mapear([], _func), do: []

  def mapear([head | tail], func) do
    [func.(head) | mapear(tail, func)]
  end

  # EJERCICIO 7: APLANAR LISTA ANIDADA
  @doc """
  Ejercicio 7: Aplanar una lista de listas

  Enunciado:
  Convertir una lista que contiene otras listas en una sola lista plana.

  Ejemplos:
  - aplanar([]) = []
  - aplanar([[1, 2], [3, 4], [5]]) = [1, 2, 3, 4, 5]
  - aplanar([[], [1], [2, 3]]) = [1, 2, 3]
  """
  def aplanar([]), do: []

  def aplanar([head | tail]) when is_list(head) do
    aplanar(head) ++ aplanar(tail)
  end

  def aplanar([head | tail]) do
    [head | aplanar(tail)]
  end

  # EJERCICIO 8: BUSCAR ELEMENTO
  @doc """
  Ejercicio 8: Buscar un elemento en la lista

  Enunciado:
  Determinar si un elemento está presente en la lista.

  Ejemplos:
  - contiene?([], 5) = false
  - contiene?([1, 2, 3], 2) = true
  - contiene?([1, 2, 3], 5) = false
  """
  def contiene?([], _elemento), do: false
  def contiene?([elemento | _tail], elemento), do: true

  def contiene?([_head | tail], elemento) do
    contiene?(tail, elemento)
  end

  # FUNCIÓN PARA PROBAR TODOS LOS EJERCICIOS
  def ejecutar_ejemplos do
    IO.puts("=== EJERCICIOS DE RECURSIVIDAD CON LISTAS ===\n")

    IO.puts("1. LONGITUD DE LISTA:")
    IO.puts("longitud([]) = #{longitud([])}")
    IO.puts("longitud([1, 2, 3]) = #{longitud([1, 2, 3])}")
    IO.puts("longitud([:a, :b, :c, :d]) = #{longitud([:a, :b, :c, :d])}")

    IO.puts("\n2. SUMA DE ELEMENTOS:")
    IO.puts("suma_lista([]) = #{suma_lista([])}")
    IO.puts("suma_lista([1, 2, 3]) = #{suma_lista([1, 2, 3])}")
    IO.puts("suma_lista([10, 20, 30]) = #{suma_lista([10, 20, 30])}")

    IO.puts("\n3. ELEMENTO MÁXIMO:")
    IO.puts("maximo([5, 2, 8, 1]) = #{inspect(maximo([5, 2, 8, 1]))}")
    IO.puts("maximo([10, 10, 10]) = #{inspect(maximo([10, 10, 10]))}")
    IO.puts("maximo([]) = #{inspect(maximo([]))}")

    IO.puts("\n4. REVERSAR LISTA:")
    IO.puts("reversar([]) = #{inspect(reversar([]))}")
    IO.puts("reversar([1, 2, 3]) = #{inspect(reversar([1, 2, 3]))}")
    IO.puts("reversar([:a, :b, :c]) = #{inspect(reversar([:a, :b, :c]))}")

    IO.puts("\n5. FILTRAR PARES:")
    IO.puts("filtrar_pares([1, 2, 3, 4, 5, 6]) = #{inspect(filtrar_pares([1, 2, 3, 4, 5, 6]))}")
    IO.puts("filtrar_pares([1, 3, 5]) = #{inspect(filtrar_pares([1, 3, 5]))}")

    IO.puts("\n6. MAPEAR FUNCIÓN:")
    duplicar = fn x -> x * 2 end
    IO.puts("mapear([1, 2, 3], fn x -> x * 2 end) = #{inspect(mapear([1, 2, 3], duplicar))}")

    IO.puts("\n7. APLANAR LISTA:")
    IO.puts("aplanar([[1, 2], [3, 4], [5]]) = #{inspect(aplanar([[1, 2], [3, 4], [5]]))}")

    IO.puts("\n8. BUSCAR ELEMENTO:")
    IO.puts("contiene?([1, 2, 3], 2) = #{contiene?([1, 2, 3], 2)}")
    IO.puts("contiene?([1, 2, 3], 5) = #{contiene?([1, 2, 3], 5)}")
  end
end

# Para ejecutar los ejemplos, usa:
# RecursividadListas.ejecutar_ejemplos()
