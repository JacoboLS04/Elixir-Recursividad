@echo off
echo ===============================================
echo     EJECUTOR DE EJERCICIOS DE RECURSIVIDAD
echo ===============================================
echo.

:menu
echo Selecciona que ejercicios ejecutar:
echo.
echo 1. Recursividad Básica (factorial, fibonacci, etc.)
echo 2. Recursividad con Listas (suma, filtros, etc.)  
echo 3. Recursividad con Árboles (altura, recorridos, etc.)
echo 4. Recursividad Avanzada (algoritmos complejos)
echo 5. Ejemplos Interactivos (con trazas paso a paso)
echo 6. Ejecutar TODOS los ejercicios
echo 7. Abrir IEx para explorar manualmente
echo 8. Salir
echo.
set /p opcion="Ingresa tu opcion (1-8): "

if "%opcion%"=="1" goto basica
if "%opcion%"=="2" goto listas  
if "%opcion%"=="3" goto arboles
if "%opcion%"=="4" goto avanzada
if "%opcion%"=="5" goto interactivos
if "%opcion%"=="6" goto todos
if "%opcion%"=="7" goto iex
if "%opcion%"=="8" goto salir
echo Opcion invalida. Intenta de nuevo.
goto menu

:basica
echo.
echo Ejecutando Recursividad Básica...
elixir -e "Code.compile_file(\"recursividad_basica.ex\"); RecursividadBasica.ejecutar_ejemplos()"
goto volver

:listas
echo.
echo Ejecutando Recursividad con Listas...
elixir -e "Code.compile_file(\"recursividad_listas.ex\"); RecursividadListas.ejecutar_ejemplos()"
goto volver

:arboles
echo.
echo Ejecutando Recursividad con Árboles...
elixir -e "Code.compile_file(\"recursividad_arboles.ex\"); RecursividadArboles.ejecutar_ejemplos()"
goto volver

:avanzada
echo.
echo Ejecutando Recursividad Avanzada...
elixir -e "Code.compile_file(\"recursividad_avanzada.ex\"); RecursividadAvanzada.ejecutar_ejemplos()"
goto volver

:interactivos
echo.
echo Ejecutando Ejemplos Interactivos...
elixir -e "Code.compile_file(\"ejemplos_interactivos.ex\"); EjemplosInteractivos.demostrar_conceptos()"
goto volver

:todos
echo.
echo Ejecutando TODOS los ejercicios...
echo.
echo === RECURSIVIDAD BÁSICA ===
elixir -e "Code.compile_file(\"recursividad_basica.ex\"); RecursividadBasica.ejecutar_ejemplos()"
echo.
echo === RECURSIVIDAD CON LISTAS ===
elixir -e "Code.compile_file(\"recursividad_listas.ex\"); RecursividadListas.ejecutar_ejemplos()"
echo.
echo === RECURSIVIDAD CON ÁRBOLES ===
elixir -e "Code.compile_file(\"recursividad_arboles.ex\"); RecursividadArboles.ejecutar_ejemplos()"
echo.
echo === RECURSIVIDAD AVANZADA ===
elixir -e "Code.compile_file(\"recursividad_avanzada.ex\"); RecursividadAvanzada.ejecutar_ejemplos()"
echo.
echo === EJEMPLOS INTERACTIVOS ===
elixir -e "Code.compile_file(\"ejemplos_interactivos.ex\"); EjemplosInteractivos.demostrar_conceptos()"
goto volver

:iex
echo.
echo Abriendo IEx para exploración manual...
echo Tip: Usa 'c("archivo.ex")' para compilar un módulo
echo Ejemplo: c("recursividad_basica.ex")
echo Luego: RecursividadBasica.factorial(5)
echo.
iex
goto volver

:volver
echo.
echo Presiona cualquier tecla para volver al menú...
pause > nul
goto menu

:salir
echo.
echo ¡Gracias por aprender recursividad con Elixir!
pause