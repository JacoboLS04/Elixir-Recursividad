defmodule RecursividadArboles do
  @moduledoc """
  Ejercicios de recursividad con estructuras de árbol en Elixir

  CONCEPTOS CLAVE:
  - Estructuras de datos recursivas (árboles binarios)
  - Caso base: nodo hoja o árbol vacío
  - Recursión en múltiples ramas
  - Recorridos de árboles (preorden, inorden, postorden)
  """

  # Definición de estructura para nodo de árbol binario
  defmodule Nodo do
    @moduledoc """
    Estructura para representar un nodo de árbol binario
    - valor: el valor almacenado en el nodo
    - izquierdo: subárbol izquierdo (puede ser nil)
    - derecho: subárbol derecho (puede ser nil)
    """
    defstruct [:valor, :izquierdo, :derecho]

    @type t :: %__MODULE__{
            valor: any(),
            izquierdo: t() | nil,
            derecho: t() | nil
          }
  end

  # EJERCICIO 1: ALTURA DEL ÁRBOL
  @doc """
  Ejercicio 1: Calcular la altura de un árbol binario

  Enunciado:
  La altura de un árbol es la longitud del camino más largo desde la raíz
  hasta cualquier hoja. Un árbol vacío tiene altura 0, un nodo solo tiene altura 1.

  Ejemplos:
  - altura(nil) = 0
  - altura(%Nodo{valor: 1}) = 1
  - Para árbol con varios niveles, calcular la altura máxima
  """
  def altura(nil), do: 0
  def altura(%Nodo{izquierdo: nil, derecho: nil}), do: 1

  def altura(%Nodo{izquierdo: izq, derecho: der}) do
    1 + max(altura(izq), altura(der))
  end

  # EJERCICIO 2: CONTAR NODOS
  @doc """
  Ejercicio 2: Contar el total de nodos en un árbol

  Enunciado:
  Contar cuántos nodos tiene un árbol binario en total.

  Ejemplos:
  - contar_nodos(nil) = 0
  - contar_nodos(nodo_simple) = 1
  - Para árboles complejos, sumar todos los nodos
  """
  def contar_nodos(nil), do: 0

  def contar_nodos(%Nodo{izquierdo: izq, derecho: der}) do
    1 + contar_nodos(izq) + contar_nodos(der)
  end

  # EJERCICIO 3: SUMA DE VALORES
  @doc """
  Ejercicio 3: Sumar todos los valores de los nodos

  Enunciado:
  Calcular la suma de todos los valores numéricos almacenados en el árbol.

  Ejemplos:
  - suma_valores(nil) = 0
  - suma_valores(árbol_con_números) = suma_total
  """
  def suma_valores(nil), do: 0

  def suma_valores(%Nodo{valor: valor, izquierdo: izq, derecho: der}) do
    valor + suma_valores(izq) + suma_valores(der)
  end

  # EJERCICIO 4: BUSCAR VALOR
  @doc """
  Ejercicio 4: Buscar un valor específico en el árbol

  Enunciado:
  Determinar si un valor específico existe en algún nodo del árbol.

  Ejemplos:
  - buscar(nil, 5) = false
  - buscar(árbol, valor_existente) = true
  - buscar(árbol, valor_inexistente) = false
  """
  def buscar(nil, _valor), do: false
  def buscar(%Nodo{valor: valor}, valor), do: true

  def buscar(%Nodo{valor: _otro_valor, izquierdo: izq, derecho: der}, valor) do
    buscar(izq, valor) || buscar(derecho, valor)
  end

  # EJERCICIO 5: RECORRIDO PREORDEN
  @doc """
  Ejercicio 5: Recorrido preorden del árbol

  Enunciado:
  Recorrer el árbol en preorden: raíz -> izquierdo -> derecho
  Devolver una lista con los valores en ese orden.

  Ejemplos:
  - preorden(nil) = []
  - preorden(árbol) = [raíz, valores_izq..., valores_der...]
  """
  def preorden(nil), do: []

  def preorden(%Nodo{valor: valor, izquierdo: izq, derecho: der}) do
    [valor] ++ preorden(izq) ++ preorden(der)
  end

  # EJERCICIO 6: RECORRIDO INORDEN
  @doc """
  Ejercicio 6: Recorrido inorden del árbol

  Enunciado:
  Recorrer el árbol en inorden: izquierdo -> raíz -> derecho
  En un árbol binario de búsqueda, esto produce valores ordenados.

  Ejemplos:
  - inorden(nil) = []
  - inorden(árbol) = [valores_izq..., raíz, valores_der...]
  """
  def inorden(nil), do: []

  def inorden(%Nodo{valor: valor, izquierdo: izq, derecho: der}) do
    inorden(izq) ++ [valor] ++ inorden(der)
  end

  # EJERCICIO 7: RECORRIDO POSTORDEN
  @doc """
  Ejercicio 7: Recorrido postorden del árbol

  Enunciado:
  Recorrer el árbol en postorden: izquierdo -> derecho -> raíz
  Útil para operaciones que requieren procesar hijos antes que padres.

  Ejemplos:
  - postorden(nil) = []
  - postorden(árbol) = [valores_izq..., valores_der..., raíz]
  """
  def postorden(nil), do: []

  def postorden(%Nodo{valor: valor, izquierdo: izq, derecho: der}) do
    postorden(izq) ++ postorden(der) ++ [valor]
  end

  # EJERCICIO 8: ÁRBOL ESPEJO
  @doc """
  Ejercicio 8: Crear el espejo de un árbol

  Enunciado:
  Crear un nuevo árbol que sea el espejo del original
  (intercambiar subárboles izquierdo y derecho recursivamente).

  Ejemplos:
  - espejo(nil) = nil
  - espejo(árbol) = árbol_con_lados_intercambiados
  """
  def espejo(nil), do: nil

  def espejo(%Nodo{valor: valor, izquierdo: izq, derecho: der}) do
    %Nodo{valor: valor, izquierdo: espejo(der), derecho: espejo(izq)}
  end

  # EJERCICIO 9: NIVEL DE UN NODO
  @doc """
  Ejercicio 9: Encontrar el nivel de un nodo con valor específico

  Enunciado:
  Encontrar en qué nivel está un nodo con un valor específico.
  La raíz está en el nivel 1.

  Ejemplos:
  - nivel(nil, 5) = -1 (no encontrado)
  - nivel(árbol, valor_raíz) = 1
  - nivel(árbol, valor_en_hoja) = nivel_correspondiente
  """
  def nivel(arbol, valor), do: nivel_helper(arbol, valor, 1)

  defp nivel_helper(nil, _valor, _nivel_actual), do: -1
  defp nivel_helper(%Nodo{valor: valor}, valor, nivel_actual), do: nivel_actual

  defp nivel_helper(%Nodo{izquierdo: izq, derecho: der}, valor, nivel_actual) do
    nivel_izq = nivel_helper(izq, valor, nivel_actual + 1)

    if nivel_izq != -1 do
      nivel_izq
    else
      nivel_helper(der, valor, nivel_actual + 1)
    end
  end

  # FUNCIONES AUXILIARES PARA CREAR ÁRBOLES DE EJEMPLO
  def crear_arbol_ejemplo1 do
    %Nodo{
      valor: 1,
      izquierdo: %Nodo{
        valor: 2,
        izquierdo: %Nodo{valor: 4},
        derecho: %Nodo{valor: 5}
      },
      derecho: %Nodo{
        valor: 3,
        izquierdo: %Nodo{valor: 6},
        derecho: %Nodo{valor: 7}
      }
    }
  end

  def crear_arbol_ejemplo2 do
    %Nodo{
      valor: 10,
      izquierdo: %Nodo{
        valor: 5,
        izquierdo: %Nodo{valor: 3},
        derecho: %Nodo{valor: 7}
      },
      derecho: %Nodo{
        valor: 15,
        derecho: %Nodo{valor: 20}
      }
    }
  end

  # FUNCIÓN PARA PROBAR TODOS LOS EJERCICIOS
  def ejecutar_ejemplos do
    IO.puts("=== EJERCICIOS DE RECURSIVIDAD CON ÁRBOLES ===\n")

    arbol1 = crear_arbol_ejemplo1()
    arbol2 = crear_arbol_ejemplo2()

    IO.puts("Árboles de ejemplo creados:")
    IO.puts("Árbol 1: estructura con valores 1,2,3,4,5,6,7")
    IO.puts("Árbol 2: estructura con valores 10,5,15,3,7,20")

    IO.puts("\n1. ALTURA DEL ÁRBOL:")
    IO.puts("altura(nil) = #{altura(nil)}")
    IO.puts("altura(árbol1) = #{altura(arbol1)}")
    IO.puts("altura(árbol2) = #{altura(arbol2)}")

    IO.puts("\n2. CONTAR NODOS:")
    IO.puts("contar_nodos(nil) = #{contar_nodos(nil)}")
    IO.puts("contar_nodos(árbol1) = #{contar_nodos(arbol1)}")
    IO.puts("contar_nodos(árbol2) = #{contar_nodos(arbol2)}")

    IO.puts("\n3. SUMA DE VALORES:")
    IO.puts("suma_valores(nil) = #{suma_valores(nil)}")
    IO.puts("suma_valores(árbol1) = #{suma_valores(arbol1)}")
    IO.puts("suma_valores(árbol2) = #{suma_valores(arbol2)}")

    IO.puts("\n4. BUSCAR VALOR:")
    IO.puts("buscar(árbol1, 5) = #{buscar(arbol1, 5)}")
    IO.puts("buscar(árbol1, 10) = #{buscar(arbol1, 10)}")
    IO.puts("buscar(árbol2, 15) = #{buscar(arbol2, 15)}")

    IO.puts("\n5. RECORRIDO PREORDEN:")
    IO.puts("preorden(árbol1) = #{inspect(preorden(arbol1))}")
    IO.puts("preorden(árbol2) = #{inspect(preorden(arbol2))}")

    IO.puts("\n6. RECORRIDO INORDEN:")
    IO.puts("inorden(árbol1) = #{inspect(inorden(arbol1))}")
    IO.puts("inorden(árbol2) = #{inspect(inorden(arbol2))}")

    IO.puts("\n7. RECORRIDO POSTORDEN:")
    IO.puts("postorden(árbol1) = #{inspect(postorden(arbol1))}")
    IO.puts("postorden(árbol2) = #{inspect(postorden(arbol2))}")

    IO.puts("\n8. ÁRBOL ESPEJO:")
    espejo1 = espejo(arbol1)
    IO.puts("preorden(espejo(árbol1)) = #{inspect(preorden(espejo1))}")

    IO.puts("\n9. NIVEL DE NODO:")
    IO.puts("nivel(árbol1, 1) = #{nivel(arbol1, 1)}")
    IO.puts("nivel(árbol1, 4) = #{nivel(arbol1, 4)}")
    IO.puts("nivel(árbol2, 20) = #{nivel(arbol2, 20)}")
    IO.puts("nivel(árbol1, 99) = #{nivel(arbol1, 99)}")
  end
end

# Para ejecutar los ejemplos, usa:
# RecursividadArboles.ejecutar_ejemplos()
