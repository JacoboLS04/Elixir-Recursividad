defmodule EjemplosInteractivos do
  @moduledoc """
  Módulo con ejemplos interactivos para aprender recursividad paso a paso.

  Este módulo contiene versiones educativas de funciones recursivas que muestran
  el proceso de ejecución paso a paso para ayudar a entender cómo funciona la recursión.
  """

  # EJEMPLO EDUCATIVO 1: FACTORIAL CON TRAZAS
  @doc """
  Factorial que muestra cada paso de la recursión
  """
  def factorial_con_trazas(n) do
    IO.puts("Calculando factorial(#{n})")
    resultado = factorial_helper(n, 0)
    IO.puts("Resultado final: #{resultado}\n")
    resultado
  end

  defp factorial_helper(0, nivel) do
    indentacion = String.duplicate("  ", nivel)
    IO.puts("#{indentacion}factorial(0) = 1 [CASO BASE]")
    1
  end

  defp factorial_helper(n, nivel) when n > 0 do
    indentacion = String.duplicate("  ", nivel)
    IO.puts("#{indentacion}factorial(#{n}) = #{n} * factorial(#{n - 1})")

    resultado_recursivo = factorial_helper(n - 1, nivel + 1)
    resultado = n * resultado_recursivo

    IO.puts("#{indentacion}factorial(#{n}) = #{n} * #{resultado_recursivo} = #{resultado}")
    resultado
  end

  # EJEMPLO EDUCATIVO 2: SUMA DE LISTA CON TRAZAS
  @doc """
  Suma de lista que muestra cada paso de la recursión
  """
  def suma_lista_con_trazas(lista) do
    IO.puts("Sumando lista #{inspect(lista)}")
    resultado = suma_helper(lista, 0)
    IO.puts("Resultado final: #{resultado}\n")
    resultado
  end

  defp suma_helper([], nivel) do
    indentacion = String.duplicate("  ", nivel)
    IO.puts("#{indentacion}suma([]) = 0 [CASO BASE]")
    0
  end

  defp suma_helper([head | tail], nivel) do
    indentacion = String.duplicate("  ", nivel)
    IO.puts("#{indentacion}suma([#{head} | #{inspect(tail)}]) = #{head} + suma(#{inspect(tail)})")

    resultado_recursivo = suma_helper(tail, nivel + 1)
    resultado = head + resultado_recursivo

    IO.puts(
      "#{indentacion}suma([#{head} | #{inspect(tail)}]) = #{head} + #{resultado_recursivo} = #{resultado}"
    )

    resultado
  end

  # EJEMPLO EDUCATIVO 3: FIBONACCI CON TRAZAS
  @doc """
  Fibonacci que muestra cada paso (¡cuidado con números grandes!)
  """
  def fibonacci_con_trazas(n) do
    IO.puts("Calculando fibonacci(#{n})")
    resultado = fibonacci_helper(n, 0)
    IO.puts("Resultado final: #{resultado}\n")
    resultado
  end

  defp fibonacci_helper(0, nivel) do
    indentacion = String.duplicate("  ", nivel)
    IO.puts("#{indentacion}fibonacci(0) = 0 [CASO BASE]")
    0
  end

  defp fibonacci_helper(1, nivel) do
    indentacion = String.duplicate("  ", nivel)
    IO.puts("#{indentacion}fibonacci(1) = 1 [CASO BASE]")
    1
  end

  defp fibonacci_helper(n, nivel) when n > 1 do
    indentacion = String.duplicate("  ", nivel)
    IO.puts("#{indentacion}fibonacci(#{n}) = fibonacci(#{n - 1}) + fibonacci(#{n - 2})")

    resultado1 = fibonacci_helper(n - 1, nivel + 1)
    resultado2 = fibonacci_helper(n - 2, nivel + 1)
    resultado = resultado1 + resultado2

    IO.puts("#{indentacion}fibonacci(#{n}) = #{resultado1} + #{resultado2} = #{resultado}")
    resultado
  end

  # EJEMPLO EDUCATIVO 4: BÚSQUEDA EN LISTA CON TRAZAS
  @doc """
  Búsqueda en lista que muestra cada paso
  """
  def buscar_con_trazas(lista, elemento) do
    IO.puts("Buscando #{elemento} en #{inspect(lista)}")
    resultado = buscar_helper(lista, elemento, 0)
    IO.puts("Resultado final: #{resultado}\n")
    resultado
  end

  defp buscar_helper([], elemento, nivel) do
    indentacion = String.duplicate("  ", nivel)
    IO.puts("#{indentacion}buscar([], #{elemento}) = false [CASO BASE - no encontrado]")
    false
  end

  defp buscar_helper([elemento | _tail], elemento, nivel) do
    indentacion = String.duplicate("  ", nivel)
    IO.puts("#{indentacion}buscar([#{elemento} | ...], #{elemento}) = true [ENCONTRADO!]")
    true
  end

  defp buscar_helper([head | tail], elemento, nivel) do
    indentacion = String.duplicate("  ", nivel)
    IO.puts("#{indentacion}buscar([#{head} | #{inspect(tail)}], #{elemento})")
    IO.puts("#{indentacion}  #{head} ≠ #{elemento}, continúo buscando...")

    resultado = buscar_helper(tail, elemento, nivel + 1)

    IO.puts("#{indentacion}buscar([#{head} | #{inspect(tail)}], #{elemento}) = #{resultado}")
    resultado
  end

  # EJEMPLO EDUCATIVO 5: QUICKSORT SIMPLIFICADO CON TRAZAS
  @doc """
  Quicksort simplificado que muestra cada paso de la división
  """
  def quicksort_con_trazas(lista) do
    IO.puts("Ordenando #{inspect(lista)}")
    resultado = quicksort_helper(lista, 0)
    IO.puts("Resultado final: #{inspect(resultado)}\n")
    resultado
  end

  defp quicksort_helper([], nivel) do
    indentacion = String.duplicate("  ", nivel)
    IO.puts("#{indentacion}quicksort([]) = [] [CASO BASE]")
    []
  end

  defp quicksort_helper([pivot], nivel) do
    indentacion = String.duplicate("  ", nivel)
    IO.puts("#{indentacion}quicksort([#{pivot}]) = [#{pivot}] [CASO BASE]")
    [pivot]
  end

  defp quicksort_helper([pivot | tail], nivel) do
    indentacion = String.duplicate("  ", nivel)

    menores = Enum.filter(tail, fn x -> x <= pivot end)
    mayores = Enum.filter(tail, fn x -> x > pivot end)

    IO.puts("#{indentacion}quicksort([#{pivot} | #{inspect(tail)}])")
    IO.puts("#{indentacion}  Pivot: #{pivot}")
    IO.puts("#{indentacion}  Menores o iguales: #{inspect(menores)}")
    IO.puts("#{indentacion}  Mayores: #{inspect(mayores)}")

    menores_ordenados = quicksort_helper(menores, nivel + 1)
    mayores_ordenados = quicksort_helper(mayores, nivel + 1)

    resultado = menores_ordenados ++ [pivot] ++ mayores_ordenados
    IO.puts("#{indentacion}quicksort([#{pivot} | #{inspect(tail)}]) = #{inspect(resultado)}")

    resultado
  end

  # FUNCIÓN INTERACTIVA PARA DEMOSTRAR CONCEPTOS
  def demostrar_conceptos do
    IO.puts("=== DEMOSTRACIONES INTERACTIVAS DE RECURSIVIDAD ===\n")

    IO.puts("1. FACTORIAL CON TRAZAS:")
    factorial_con_trazas(4)

    IO.puts("2. SUMA DE LISTA CON TRAZAS:")
    suma_lista_con_trazas([1, 2, 3])

    IO.puts("3. BÚSQUEDA CON TRAZAS:")
    buscar_con_trazas([1, 2, 3, 4], 3)

    IO.puts("4. FIBONACCI CON TRAZAS (¡número pequeño!):")
    fibonacci_con_trazas(4)

    IO.puts("5. QUICKSORT CON TRAZAS:")
    quicksort_con_trazas([3, 1, 4, 2])
  end

  # EJERCICIOS GUIADOS
  def ejercicio_guiado_factorial do
    IO.puts("""
    === EJERCICIO GUIADO: ENTENDIENDO FACTORIAL ===

    El factorial de un número n (n!) es:
    n! = n × (n-1) × (n-2) × ... × 2 × 1

    Por definición:
    - 0! = 1 (caso base)
    - n! = n × (n-1)! para n > 0

    Veamos cómo se ejecuta factorial(4):
    """)

    factorial_con_trazas(4)

    IO.puts("""
    ¿Observas el patrón?
    1. La función se llama a sí misma con un valor menor
    2. Cuando llega al caso base (0), empieza a "desenrollarse"
    3. Cada llamada espera el resultado de la siguiente
    4. Los resultados se combinan desde adentro hacia afuera
    """)
  end

  def ejercicio_guiado_listas do
    IO.puts("""
    === EJERCICIO GUIADO: RECURSIÓN CON LISTAS ===

    En Elixir, las listas se procesan usando pattern matching:
    - [] representa una lista vacía (caso base)
    - [head | tail] separa el primer elemento del resto

    Para sumar una lista:
    - suma([]) = 0 (caso base)
    - suma([h|t]) = h + suma(t) (caso recursivo)

    Veamos cómo se ejecuta suma([1, 2, 3]):
    """)

    suma_lista_con_trazas([1, 2, 3])

    IO.puts("""
    ¿Observas el patrón?
    1. Se toma el primer elemento (head)
    2. Se hace recursión con el resto (tail)
    3. Se combina el head con el resultado de la recursión
    """)
  end

  def ejercicio_comparativo do
    IO.puts("""
    === EJERCICIO COMPARATIVO: ITERATIVO vs RECURSIVO ===

    Veamos la diferencia conceptual entre pensar iterativamente y recursivamente.

    ENFOQUE ITERATIVO (imperativo):
    - "¿Cómo hago esto paso a paso?"
    - Usar ciclos (for, while)
    - Modificar variables

    ENFOQUE RECURSIVO (funcional):
    - "¿Cuál es el caso más simple?" (caso base)
    - "¿Cómo reduzco el problema?" (caso recursivo)
    - "¿Cómo combino los resultados?"

    Ejemplo - Factorial iterativo (pseudocódigo):
    resultado = 1
    for i from 1 to n:
      resultado = resultado * i

    Ejemplo - Factorial recursivo:
    factorial(0) = 1
    factorial(n) = n * factorial(n-1)

    El enfoque recursivo es más natural para problemas que tienen
    estructura recursiva (árboles, listas anidadas, etc.)
    """)
  end

  # MENÚ INTERACTIVO
  def menu_interactivo do
    IO.puts("""
    === MENÚ DE APRENDIZAJE INTERACTIVO ===

    Elige una opción:
    1. Demostrar factorial paso a paso
    2. Demostrar suma de lista paso a paso
    3. Demostrar búsqueda paso a paso
    4. Demostrar quicksort paso a paso
    5. Ejercicio guiado: Factorial
    6. Ejercicio guiado: Listas
    7. Comparación iterativo vs recursivo
    8. Ver todas las demostraciones
    9. Salir

    Ingresa el número de tu elección:
    """)

    # Nota: En un entorno real podrías usar IO.gets para entrada del usuario
    IO.puts("Para usar este menú en IEx, puedes llamar las funciones directamente:")
    IO.puts("EjemplosInteractivos.factorial_con_trazas(4)")
    IO.puts("EjemplosInteractivos.ejercicio_guiado_factorial()")
    IO.puts("etc.")
  end
end

# Para usar este módulo:
# EjemplosInteractivos.demostrar_conceptos()
# EjemplosInteractivos.ejercicio_guiado_factorial()
# EjemplosInteractivos.menu_interactivo()
