defmodule RecursividadAvanzada do
  @moduledoc """
  Ejercicios avanzados de recursividad en Elixir

  CONCEPTOS CLAVE:
  - Recursión con múltiples parámetros
  - Recursión mutua (funciones que se llaman entre sí)
  - Optimización con tail recursion
  - Divide y vencerás (divide and conquer)
  - Backtracking
  """

  # EJERCICIO 1: TORRE DE HANOI
  @doc """
  Ejercicio 1: Torres de Hanoi

  Enunciado:
  Resolver el problema clásico de las Torres de Hanoi.
  Mover n discos del poste 'origen' al poste 'destino' usando el poste 'auxiliar'.
  Reglas: Solo se puede mover un disco a la vez, y nunca poner un disco grande sobre uno pequeño.

  Ejemplos:
  - hanoi(1, :a, :c, :b) muestra los pasos para mover 1 disco
  - hanoi(3, :a, :c, :b) muestra los pasos para mover 3 discos
  """
  def hanoi(0, _origen, _destino, _auxiliar), do: []

  def hanoi(n, origen, destino, auxiliar) when n > 0 do
    [
      hanoi(n - 1, origen, auxiliar, destino),
      [{origen, destino}],
      hanoi(n - 1, auxiliar, destino, origen)
    ]
    |> List.flatten()
  end

  # EJERCICIO 2: QUICKSORT
  @doc """
  Ejercicio 2: Algoritmo de ordenamiento Quicksort

  Enunciado:
  Implementar el algoritmo de ordenamiento quicksort usando recursión.
  Dividir la lista en elementos menores, iguales y mayores al pivote.

  Ejemplos:
  - quicksort([]) = []
  - quicksort([5, 2, 8, 1, 9]) = [1, 2, 5, 8, 9]
  """
  def quicksort([]), do: []

  def quicksort([pivot | tail]) do
    menores = for x <- tail, x <= pivot, do: x
    mayores = for x <- tail, x > pivot, do: x

    quicksort(menores) ++ [pivot] ++ quicksort(mayores)
  end

  # EJERCICIO 3: MERGE SORT
  @doc """
  Ejercicio 3: Algoritmo de ordenamiento Merge Sort

  Enunciado:
  Implementar merge sort: dividir la lista por la mitad recursivamente
  y luego combinar las listas ordenadas.

  Ejemplos:
  - mergesort([]) = []
  - mergesort([5, 2, 8, 1, 9]) = [1, 2, 5, 8, 9]
  """
  def mergesort([]), do: []
  def mergesort([elemento]), do: [elemento]

  def mergesort(lista) do
    {izquierda, derecha} = dividir_lista(lista)
    merge(mergesort(izquierda), mergesort(derecha))
  end

  defp dividir_lista(lista) do
    mitad = div(length(lista), 2)
    Enum.split(lista, mitad)
  end

  defp merge([], derecha), do: derecha
  defp merge(izquierda, []), do: izquierda

  defp merge([h1 | t1] = izquierda, [h2 | t2] = derecha) do
    if h1 <= h2 do
      [h1 | merge(t1, derecha)]
    else
      [h2 | merge(izquierda, t2)]
    end
  end

  # EJERCICIO 4: GENERAR PERMUTACIONES
  @doc """
  Ejercicio 4: Generar todas las permutaciones de una lista

  Enunciado:
  Generar todas las posibles ordenaciones de los elementos de una lista.

  Ejemplos:
  - permutaciones([]) = [[]]
  - permutaciones([1, 2]) = [[1, 2], [2, 1]]
  - permutaciones([1, 2, 3]) = 6 permutaciones diferentes
  """
  def permutaciones([]), do: [[]]

  def permutaciones(lista) do
    for elemento <- lista,
        permutacion <- permutaciones(lista -- [elemento]) do
      [elemento | permutacion]
    end
  end

  # EJERCICIO 5: GENERAR SUBCONJUNTOS
  @doc """
  Ejercicio 5: Generar todos los subconjuntos (conjunto potencia)

  Enunciado:
  Generar todos los posibles subconjuntos de una lista dada.

  Ejemplos:
  - subconjuntos([]) = [[]]
  - subconjuntos([1]) = [[], [1]]
  - subconjuntos([1, 2]) = [[], [1], [2], [1, 2]]
  """
  def subconjuntos([]), do: [[]]

  def subconjuntos([head | tail]) do
    subconjuntos_tail = subconjuntos(tail)
    subconjuntos_tail ++ Enum.map(subconjuntos_tail, fn subset -> [head | subset] end)
  end

  # EJERCICIO 6: BÚSQUEDA BINARIA
  @doc """
  Ejercicio 6: Búsqueda binaria en lista ordenada

  Enunciado:
  Implementar búsqueda binaria para encontrar un elemento en una lista ordenada.
  Devolver la posición del elemento o -1 si no se encuentra.

  Ejemplos:
  - busqueda_binaria([1, 3, 5, 7, 9], 5) = 2
  - busqueda_binaria([1, 3, 5, 7, 9], 6) = -1
  """
  def busqueda_binaria(lista, elemento) do
    busqueda_binaria_helper(lista, elemento, 0, length(lista) - 1)
  end

  defp busqueda_binaria_helper(_lista, _elemento, inicio, fin) when inicio > fin, do: -1

  defp busqueda_binaria_helper(lista, elemento, inicio, fin) do
    medio = div(inicio + fin, 2)
    valor_medio = Enum.at(lista, medio)

    cond do
      valor_medio == elemento -> medio
      valor_medio > elemento -> busqueda_binaria_helper(lista, elemento, inicio, medio - 1)
      valor_medio < elemento -> busqueda_binaria_helper(lista, elemento, medio + 1, fin)
    end
  end

  # EJERCICIO 7: ALGORITMO DE EUCLIDES (MCD)
  @doc """
  Ejercicio 7: Máximo Común Divisor usando algoritmo de Euclides

  Enunciado:
  Calcular el MCD de dos números usando el algoritmo de Euclides recursivo.
  mcd(a, b) = mcd(b, a mod b) hasta que b = 0

  Ejemplos:
  - mcd(48, 18) = 6
  - mcd(15, 10) = 5
  """
  def mcd(a, 0), do: a
  def mcd(a, b), do: mcd(b, rem(a, b))

  # EJERCICIO 8: NÚMERO DE CAMINOS EN GRILLA
  @doc """
  Ejercicio 8: Contar caminos en una grilla

  Enunciado:
  Contar cuántas formas hay de ir desde la esquina superior izquierda (0,0)
  hasta la esquina inferior derecha (m,n) moviéndose solo hacia abajo o hacia la derecha.

  Ejemplos:
  - caminos(0, 0) = 1
  - caminos(1, 1) = 2
  - caminos(2, 2) = 6
  """
  def caminos(0, _n), do: 1
  def caminos(_m, 0), do: 1

  def caminos(m, n) when m > 0 and n > 0 do
    caminos(m - 1, n) + caminos(m, n - 1)
  end

  # EJERCICIO 9: PROBLEM DEL CAMBIO DE MONEDAS
  @doc """
  Ejercicio 9: Contar formas de hacer cambio

  Enunciado:
  Dado un monto y una lista de denominaciones de monedas,
  contar de cuántas formas se puede hacer el cambio.

  Ejemplos:
  - cambio_monedas(0, _monedas) = 1
  - cambio_monedas(4, [1, 2, 3]) = 4 formas
  """
  def cambio_monedas(0, _monedas), do: 1
  def cambio_monedas(monto, []) when monto > 0, do: 0
  def cambio_monedas(monto, _monedas) when monto < 0, do: 0

  def cambio_monedas(monto, [moneda | resto_monedas]) do
    cambio_monedas(monto - moneda, [moneda | resto_monedas]) +
      cambio_monedas(monto, resto_monedas)
  end

  # EJERCICIO 10: RECURSIÓN MUTUA - PAR/IMPAR
  @doc """
  Ejercicio 10: Recursión mutua para determinar par/impar

  Enunciado:
  Implementar funciones mutuamente recursivas para determinar si un número es par o impar.
  - par?(0) = true
  - par?(n) = impar?(n-1)
  - impar?(0) = false
  - impar?(n) = par?(n-1)

  Ejemplos:
  - par?(4) = true
  - impar?(3) = true
  """
  def par?(0), do: true
  def par?(n) when n > 0, do: impar?(n - 1)

  def impar?(0), do: false
  def impar?(n) when n > 0, do: par?(n - 1)

  # FUNCIÓN PARA PROBAR TODOS LOS EJERCICIOS
  def ejecutar_ejemplos do
    IO.puts("=== EJERCICIOS AVANZADOS DE RECURSIVIDAD ===\n")

    IO.puts("1. TORRES DE HANOI:")
    IO.puts("hanoi(2, :a, :c, :b) =")
    movimientos = hanoi(2, :a, :c, :b)

    Enum.each(movimientos, fn {origen, destino} ->
      IO.puts("  Mover disco de #{origen} a #{destino}")
    end)

    IO.puts("\n2. QUICKSORT:")
    IO.puts("quicksort([5, 2, 8, 1, 9]) = #{inspect(quicksort([5, 2, 8, 1, 9]))}")
    IO.puts("quicksort([3, 1, 4, 1, 5]) = #{inspect(quicksort([3, 1, 4, 1, 5]))}")

    IO.puts("\n3. MERGE SORT:")
    IO.puts("mergesort([5, 2, 8, 1, 9]) = #{inspect(mergesort([5, 2, 8, 1, 9]))}")
    IO.puts("mergesort([3, 1, 4, 1, 5]) = #{inspect(mergesort([3, 1, 4, 1, 5]))}")

    IO.puts("\n4. PERMUTACIONES:")
    IO.puts("permutaciones([1, 2]) = #{inspect(permutaciones([1, 2]))}")
    IO.puts("Número de permutaciones de [1,2,3]: #{length(permutaciones([1, 2, 3]))}")

    IO.puts("\n5. SUBCONJUNTOS:")
    IO.puts("subconjuntos([1, 2]) = #{inspect(subconjuntos([1, 2]))}")
    IO.puts("Número de subconjuntos de [1,2,3]: #{length(subconjuntos([1, 2, 3]))}")

    IO.puts("\n6. BÚSQUEDA BINARIA:")
    lista_ordenada = [1, 3, 5, 7, 9, 11, 13]

    IO.puts(
      "busqueda_binaria(#{inspect(lista_ordenada)}, 7) = #{busqueda_binaria(lista_ordenada, 7)}"
    )

    IO.puts(
      "busqueda_binaria(#{inspect(lista_ordenada)}, 6) = #{busqueda_binaria(lista_ordenada, 6)}"
    )

    IO.puts("\n7. MÁXIMO COMÚN DIVISOR:")
    IO.puts("mcd(48, 18) = #{mcd(48, 18)}")
    IO.puts("mcd(15, 10) = #{mcd(15, 10)}")

    IO.puts("\n8. CAMINOS EN GRILLA:")
    IO.puts("caminos(1, 1) = #{caminos(1, 1)}")
    IO.puts("caminos(2, 2) = #{caminos(2, 2)}")
    IO.puts("caminos(3, 2) = #{caminos(3, 2)}")

    IO.puts("\n9. CAMBIO DE MONEDAS:")
    IO.puts("cambio_monedas(4, [1, 2, 3]) = #{cambio_monedas(4, [1, 2, 3])}")
    IO.puts("cambio_monedas(5, [1, 2, 5]) = #{cambio_monedas(5, [1, 2, 5])}")

    IO.puts("\n10. RECURSIÓN MUTUA PAR/IMPAR:")
    IO.puts("par?(4) = #{par?(4)}")
    IO.puts("par?(3) = #{par?(3)}")
    IO.puts("impar?(3) = #{impar?(3)}")
    IO.puts("impar?(4) = #{impar?(4)}")
  end
end

# Para ejecutar los ejemplos, usa:
# RecursividadAvanzada.ejecutar_ejemplos()
