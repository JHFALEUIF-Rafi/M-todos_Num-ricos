# Lógica de los ejercicios de Métodos Numéricos

**Última actualización:** 2026-12-07
**Probado con:** MATLAB R2026b. Los archivos de `Taller` no se pudieron ejecutar en MATLAB porque la licencia caducó; su lógica se comprobó repitiendo los cálculos en Python. Falta ejecutarlos en MATLAB (ver **Pendientes**).

Este documento registra qué lógica usa cada ejercicio, cómo comprobar que funciona y qué queda pendiente. Se actualiza cada semana y debe entenderse por sí solo, sin el historial de ningún chat.

## Alcance

- **Incluye:** los archivos `.m` de la raíz del proyecto y de la carpeta `Taller`.
- **No incluye:** la carpeta `Ejercicios mios`, que es para pruebas personales. No se documenta ni se modifica aquí.

## Resumen de archivos

| Archivo | Tipo de lógica | ¿Se ejecuta solo? | Estado |
|---|---|---|---|
| `Binario_a_Decimal.m` | Suma posicional de enteros | Sí | Funciona |
| `Binario_a_Decimal_con_Signo.m` | Signo-magnitud | Sí | Funciona |
| `Transformar_de_Binario_a_Decimal.m` | Parte entera y parte fraccionaria | Sí | Funciona |
| `Convertir_2.m` | Parte fraccionaria y unión con signo | No, es un fragmento | Funciona si existen sus variables |
| `Graficas.m` | Evaluación vectorizada, 2 rectas en los mismos ejes | Sí | Funciona |
| `Graficas_Subplot.m` | Evaluación vectorizada, 4 funciones en una cuadrícula | Sí | Funciona |
| `Graficas_Subplot_2x3.m` | Evaluación vectorizada, 6 pares de funciones con dominios propios | Sí | Funciona |
| `Metodo_Jaccobi.m` | Método iterativo de Jacobi para un sistema lineal 4 x 4 | Sí | **No funciona todavía:** corre sin error, pero se detiene antes de tiempo con un resultado incorrecto (ver sección 3) |
| `Taller/Pregunta_1.m` | Gráficas en grados: `tan(x+2) + e^(2x)` y sus partes en 3 subplots | Sí | Lógica comprobada en Python; falta ejecutarlo en MATLAB |
| `Taller/Pregunta_2.m` | Palabra de 32 bits IEEE 754: signo, exponente en exceso 127 y mantisa | Sí | Lógica comprobada en Python; falta ejecutarlo en MATLAB |
| `Taller/Pregunta_3.m` | 2 dígitos hexadecimales a 8 bits con una función local, y signo-magnitud | Sí | Lógica comprobada en Python; falta ejecutarlo en MATLAB |

## Convenciones del proyecto

- **Entrada de binarios:** se lee como texto con `input(..., "s")`, de modo que `bin(i)` es un solo carácter.
- **Separador decimal:** se usa la coma (`101,11`), no el punto.
- **Nombres de variables:**

| Variable | Significado |
|---|---|
| `bin` | Número binario completo, como texto |
| `binE`, `binD` | Texto de la parte entera y de la parte fraccionaria |
| `nE`, `nD` | Cantidad de dígitos de cada parte |
| `decE`, `decD` | Valor decimal de cada parte |
| `dec` | Resultado decimal |
| `sig` | Signo como texto: `"+"` o `"-"` |
| `binExp`, `mant` | Texto del exponente y de la mantisa de una palabra de 32 bits (no se usa `binE`, que ya es la parte entera) |
| `expExceso`, `expSin` | Exponente en exceso 127 y exponente real (no se usa `exp`, porque taparía la función `exp()`) |
| `hex` | Número hexadecimal como texto |

- **Formato de salida:** `%d` para enteros y `%f` para valores con decimales. `%d` muestra `5.75` como `5.750000e+00`.
- **Operaciones con vectores:** las potencias elemento a elemento usan `.^`. Por ejemplo, `2.71^x` da error cuando `x` es un vector.
- **Estilos de `plot`:** son una letra de color en inglés y un marcador, como `"ro"` (círculos rojos) o `"g--"` (línea verde discontinua).
- **Dominio de las gráficas:** se elige según la función. `-100:0.5:100` sirve para rectas, pero no para logaritmos, que solo existen con `x > 0`, ni para trigonométricas, que necesitan un paso más fino.
- **Funciones con asíntotas:** se dibujan con puntos (`"r."`) y `ylim`, porque una línea uniría las ramas con trazos verticales falsos.
- **Trabajar en grados:** las trigonométricas usan las versiones en grados (`tand`, `sind`, `cosd`), que reciben el ángulo en grados. Si una expresión mezcla trigonométricas y exponenciales, el dominio se define en grados y se pasa a radianes con `deg2rad` para la exponencial (ver `Pregunta_1.m`).
- **Validar la longitud de la entrada:** si el ejercicio pide un número fijo de dígitos, un `if length(...) ~= n` muestra un error con `fprintf` y sale del script con `return`.
- **Quitar espacios de un texto:** `strrep(bin, ' ', '')` con **comillas simples**. Con comillas dobles, MATLAB devuelve un `string` y `bin(i)` ya no sería un carácter.
- **Funciones dentro de un script:** van **al final del archivo**, después de todo el código del script, y cada una termina con `end`. Sus variables son independientes de las del script.
- **Métodos iterativos (estilo del profesor):** las iteraciones se guardan en una matriz con **una fila por iteración y una columna por variable**: `x(k,i)` es la variable `i` en la iteración `k`. El vector inicial es una fila (`x = [0 0 0 0]`) y la iteración anterior se lee con `x(k-1,j)`. Al corregir, se mantiene este orden; no se cambia a columnas.

## 1. Conversión de binario a decimal

### Idea base: notación posicional

Cada dígito vale según su posición. Para un número de `n` dígitos, leído de izquierda a derecha con `i = 1, ..., n`:

```text
decimal = suma de  digito(i) * 2^(n - i)
```

Ejemplo con `1011`:

```text
1*2^3 + 0*2^2 + 1*2^1 + 1*2^0 = 8 + 0 + 2 + 1 = 11
```

Los scripts usan el mismo patrón: `str2double(bin(i))` convierte cada carácter en número, y un ciclo `for` suma cada contribución a un acumulador que empieza en `0`.

### `Binario_a_Decimal.m`: enteros sin signo

Aplica la fórmula a todos los dígitos con `for i = 1:length(bin)`.

### `Binario_a_Decimal_con_Signo.m`: signo-magnitud

El primer bit solo indica el signo: `1` es negativo y `0` es positivo.

1. Un `if` guarda el signo en `sig` como texto.
2. El ciclo empieza en `i = 2`, así que los bits restantes forman la magnitud.
3. El signo se añade al imprimir con `%s%d`. La variable `dec` siempre queda positiva.

Ejemplo con `11011`: el signo es `-` y la magnitud `1011` vale 11, por lo que el resultado es `-11`.

Esta representación no es complemento a 2. Por eso hay dos ceros: `0000` da `+0` y `1000` da `-0`.

### `Transformar_de_Binario_a_Decimal.m`: parte entera y fraccionaria

1. **Buscar la coma:** `while i<=n && bin(i)~=","` avanza hasta la coma o hasta el final del texto.
2. **Dividir:** `binE = bin(1:i-1)` y `binD = bin(i+1:n)`. Sin coma, `binD` queda vacío y el número se trata como entero.
3. **Parte entera:** usa potencias positivas, `2^(nE - i)`.
4. **Parte fraccionaria:** usa potencias negativas, `2^(-i)`.
5. **Unir:** `dec = decE + decD`.

La condición `i<=n` debe ir antes de `bin(i)`. El operador `&&` deja de evaluar si la primera parte es falsa, y así se evita leer fuera del texto.

Ejemplo con `101,11`:

```text
Parte entera:       1*2^2 + 0*2^1 + 1*2^0 = 5
Parte fraccionaria: 1*2^-1 + 1*2^-2       = 0.75
Total:              5.75
```

### `Convertir_2.m`: fragmento con signo

Calcula `decD`, lo suma a `decE` e imprime el resultado con `sig`. No es un programa independiente: `binD`, `decE` y `sig` deben existir antes de ejecutarlo.

- `Transformar_de_Binario_a_Decimal.m` define `binD` y `decE`.
- `sig` hay que definirlo aparte, porque ese script no lo crea.

Para probarlo, ejecuta `Transformar_de_Binario_a_Decimal`, escribe `101,11`, define `sig = "-"` y ejecuta `Convertir_2`.

## 2. Graficación de funciones

Todos los scripts de gráficas definen el dominio como un vector, así que cada expresión calcula todos los valores sin un ciclo. `Graficas.m` y `Graficas_Subplot.m` usan `x = -100:0.5:100`, que tiene 401 puntos.

### `Graficas.m`: dos rectas en los mismos ejes

| Función | Código | Estilo |
|---|---|---|
| `5x - 3` | `y = 5*x-3` | `"ro"` |
| `3x + 2` | `y1 = 3*x+2` | `"g--"` |

Un solo `plot` dibuja las dos rectas. Después, `title`, `xlabel`, `ylabel` y `legend` añaden los textos.

### `Graficas_Subplot.m`: cuatro funciones en una cuadrícula

`subplot(2,2,k)` divide la figura en 2 filas y 2 columnas y selecciona la posición `k`. Cada función tiene sus propios ejes y título.

| Posición | Función | Código | Estilo |
|---|---|---|---|
| 1 | Lineal | `y = 3*x-2` | `"ro"` |
| 2 | Cuadrática | `y1 = x.^2 + 2*x-3` | `"g*"` |
| 3 | Exponencial | `y2 = 2.71.^x` | `"b-"` |
| 4 | Seno | `y3 = sin(x)` | `"r+"` |

La exponencial va de unos `5e-44` a unos `2e43`, por lo que casi toda la curva se ve plana y solo sube al final. Es normal con este dominio.

### `Graficas_Subplot_2x3.m`: seis pares de funciones

`subplot(2,3,k)` divide la figura en 2 filas y 3 columnas. Cada posición dibuja dos funciones con un solo `plot`, y tiene su título y su leyenda.

| Posición | Funciones | Código | Dominio | Estilos |
|---|---|---|---|---|
| 1 | `sen x`, `cos x` | `sin(xt)`, `cos(xt)` | `xt = -2*pi:0.05:2*pi` | `"r-"`, `"b--"` |
| 2 | `csc x`, `sec x` | `csc(xt)`, `sec(xt)` | `xt` | `"r."`, `"b."` |
| 3 | `tan x`, `ctg x` | `tan(xt)`, `cot(xt)` | `xt` | `"r."`, `"b."` |
| 4 | `e^x`, `e^-x` | `exp(xe)`, `exp(-xe)` | `xe = -3:0.05:3` | `"r-"`, `"b--"` |
| 5 | `log x`, `(log x)^2` | `log(xl)`, `log(xl).^2` | `xl = 0.05:0.05:10` | `"r-"`, `"b--"` |
| 6 | `3x - 2`, `-3x + 2` | `3*xr-2`, `-3*xr+2` | `xr = -100:0.5:100` | `"r-"`, `"b--"` |

- **Posiciones 2 y 3:** usan `ylim([-10 10])`, porque cerca de las asíntotas los valores crecen sin límite.
- **Posición 5:** `log` es el logaritmo natural en MATLAB; para base 10 se usa `log10`. El cuadrado se interpretó como `(log x)^2`, no como `log(x^2)`. El dominio empieza en `0.05` porque `log(0)` es `-Inf`.

## 3. Sistemas de ecuaciones lineales

### `Metodo_Jaccobi.m`: método de Jacobi

Resuelve `A·x = B` con un método iterativo. Empieza con una aproximación inicial y la mejora en cada vuelta hasta que el error relativo es menor que una tolerancia.

**Datos del script:**

```text
A = [10 -1  2  0          B = [ 6
     -1 11 -1  3                25
      2 -1 10 -1                11     <- ver nota sobre B(3)
      0  3 -1  8]               15]
```

**Fórmula de Jacobi:** cada variable se despeja de su propia ecuación usando solo valores de la iteración anterior.

```text
x(k,i) = ( B(i) - suma, para j ~= i, de A(i,j) * x(k-1,j) ) / A(i,i)
```

**Variables** (estilo del profesor, ver **Convenciones del proyecto**):

| Variable | Significado |
|---|---|
| `x` | Matriz de iteraciones: fila `k` = iteración `k`, columna `i` = variable `x_i`. La fila 1 es el vector inicial `[0 0 0 0]` |
| `k` | Iteración que se está calculando. Empieza en 2 |
| `cal` | Acumulador de `-A(i,j)*x(k-1,j)` para `j ~= i`. Se reinicia en `0` para cada ecuación `i` |
| `e` | Error deseado (tolerancia): `0.01` |
| `E` | Error relativo calculado. Empieza en `100` para que el `while` entre la primera vez |
| `Num`, `Den` | Numerador y denominador del error relativo |

**Pasos:**

1. `while e<E` repite mientras el error calculado sea mayor que la tolerancia.
2. Para cada ecuación `i`, el `for j` suma `-A(i,j)*x(k-1,j)` saltando la diagonal (`if i ~= j`).
3. `x(k,i) = (cal + B(i)) / A(i,i)` guarda la nueva aproximación en la fila `k`.
4. Error relativo: `E = max|x(k,:) - x(k-1,:)| / max|x(k,:)|`. `x(k,:)` es la fila completa, es decir, toda la iteración `k`.
5. `k = k + 1` y se repite. Al final se muestran `x`, `k` y `E`.

**Primera iteración a mano** (desde `x = 0`, todos los productos con `x` valen 0):

```text
x1 =  6 / 10 = 0.6
x2 = 25 / 11 = 2.272727
x3 = 11 / 10 = 1.1       (con B(3) = -11 da -1.1)
x4 = 15 /  8 = 1.875
```

**Convergencia:** `A` es estrictamente diagonal dominante (en cada fila, `|A(i,i)|` es mayor que la suma de los demás valores absolutos: `10 > 3`, `11 > 5`, `10 > 4`, `8 > 4`). Por eso Jacobi converge desde cualquier vector inicial.

#### Estado actual: tres líneas por corregir

El script corre sin mensaje de error, pero termina antes de tiempo con `E` negativo y valores que no son la solución. La línea 17, `x(k,i)`, ya sigue el estilo del profesor; lo que falla es que otras líneas no lo siguen.

1. **Línea 5, `x = [0; 0; 0; 0]`:** es una columna. Debe ser una fila, `x = [0 0 0 0]`, porque cada iteración es una fila.
2. **Línea 14, `x(j,k-1)`:** lee la iteración anterior como columna. Debe ser `x(k-1,j)`.
3. **Líneas 19-20, `x(k)` y `x(k-1)`:** con un solo índice, MATLAB recorre la matriz como lista y devuelve **un elemento**, no la fila. Además, sin `abs` el error puede salir negativo y cortar el `while`. Debe ser:

```matlab
Num = max(abs(x(k,:) - x(k-1,:)));
Den = max(abs(x(k,:)));
```

Con esos cambios, el script converge (ver **Casos de prueba**). Se comprobó en MATLAB R2026b con una copia del archivo, no con el original.

#### Nota sobre `B(3)`

El script tiene `B(3) = 11`. Este sistema coincide con el ejemplo clásico del libro de Burden, donde `B(3) = -11` y la solución exacta es `x = [1; 2; -1; 1]`. Con `11`, la solución exacta es aproximadamente `[0.544828; 2.101149; 1.326437; 1.252874]`. Las dos versiones convergen.

## 4. Taller (`Taller/`)

Tres preguntas de evaluación. Reutilizan la lógica de las secciones 1 y 2, y añaden IEEE 754, hexadecimal y funciones locales.

### `Pregunta_1.m`: gráficas trabajando en grados

**Enunciado:** graficar `f(x) = tan(x+2) + e^(2x)` y las funciones que la forman (`tan(x+2)` y `tan(x)`; `e^(2x)` y `e^x`) en `-25π ≤ x ≤ 30π/2`. Pide nombres en los ejes, título, colores, leyendas y formas diferentes en las líneas, y trabajar en grados.

**Dominio:** `-25π rad = -4500°` y `30π/2 = 15π rad = 2700°`, así que `x = -4500:1:2700` (7201 puntos). El paso de 1° es fino frente al período de la tangente, que es de 180°.

| Variable | Código | Significado |
|---|---|---|
| `x` | `-4500:1:2700` | Dominio en grados |
| `xr` | `deg2rad(x)` | El mismo dominio en radianes, para las exponenciales |
| `y1`, `y2` | `tand(x+2)`, `tand(x)` | Tangentes en grados: el `+2` también son grados |
| `y3`, `y4` | `exp(2*xr)`, `exp(xr)` | Exponenciales |
| `f` | `y1 + y3` | Función completa |

**Por qué las exponenciales usan `xr`:** con el número en grados, `exp(2*2700)` da `Inf`. En radianes, el máximo es `e^(2·15π) ≈ 8.54e40`.

**Subplots** (`subplot(3,1,k)`, uno por celda de la tabla del enunciado), cada uno con `title`, `xlabel`, `ylabel` y `legend`:

| Posición | Funciones | Estilos | `ylim` |
|---|---|---|---|
| 1 | `f(x)` | `"k."` | `[-10 10]` |
| 2 | `tan(x+2)`, `tan(x)` | `"r."`, `"b+"` | `[-10 10]` |
| 3 | `e^(2x)`, `e^x` | `"m-"`, `"g--"` | — |

- **Tangentes con puntos:** igual que en `Graficas_Subplot_2x3.m`. `tan(x)` usa `"b+"` en vez de `"b."` porque el enunciado pide formas diferentes para cada función.
- **Posición 1:** desde unos 0° hacia la derecha, `e^(2x)` crece fuera del rango `[-10 10]` y el panel queda vacío. Es correcto.
- **Posición 3:** en escala lineal, `e^x` (máximo `≈ 2.9e20`) se ve plana al lado de `e^(2x)`. Con `semilogy` se verían las dos.

**Interpretación pendiente de confirmar:** "trabajar en grados" se tomó como dominio y tangente en grados. Otra lectura sería usar el dominio en radianes y convertir solo dentro de la tangente.

### `Pregunta_2.m`: palabra de 32 bits (IEEE 754, precisión simple)

**Enunciado:** ingresar una palabra de 32 bits y mostrar el signo, el exponente en exceso, el exponente sin exceso y la mantisa.

**Estructura de la palabra:**

```text
bit 1      bits 2-9                      bits 10-32
signo      exponente en exceso 127       mantisa (23 bits)
```

**Pasos:**

1. Lee la palabra como texto con `input(..., "s")` y quita los espacios con `strrep`. Así acepta `1 01111011 1010...` o todo junto.
2. Si no quedan 32 caracteres, muestra un error y sale con `return`.
3. Divide la palabra: `binExp = bin(2:9)` y `mant = bin(10:32)`.
4. **Signo:** el mismo `if bin(1) == "1"` de `Binario_a_Decimal_con_Signo.m`.
5. **Exponente en exceso:** suma posicional de la sección 1, `str2double(binExp(i)) * 2^(nExp-i)`.
6. **Exponente sin exceso:** `expSin = expExceso - 127`, porque el exceso para 8 bits es `2^(8-1) - 1 = 127`.
7. Imprime las líneas del enunciado, terminando en `Número: <signo>1,<mantisa>x2e<exp>`.

**Ejemplo resuelto a mano** con `1 01111011 10101010101010101010111`:

```text
Signo:      1                                       -> -
Exceso:     01111011 = 64+32+16+8+2+1               =  123
Exponente:  123 - 127                               =  -4
Número:     -1,10101010101010101010111 x 2^-4
```

**Ojo con el enunciado:** su ejemplo, `1 1111011 1010...`, tiene 31 bits porque al exponente le falta el `0` inicial. Copiado tal cual, el script muestra el error de longitud.

**Limitaciones:**
- La línea `Número` muestra la mantisa completa. El enunciado la recorta (`1,1010101010`) sin explicar la regla.
- No valida que los caracteres sean `0` o `1`.
- No trata los casos especiales: exponente `00000000` (cero y desnormalizados) ni `11111111` (infinito y NaN).

### `Pregunta_3.m`: hexadecimal a binario y signo-magnitud de 8 bits

**Enunciado:** ingresar "dos bits en formato hexadecimal" (se interpretó como **dos dígitos** hexadecimales), usar una función dentro del mismo programa para pasarlos a binario, y obtener el decimal en signo y magnitud de 8 bits.

**Pasos:**

1. Lee `hex` como texto, lo pasa a mayúsculas con `upper` (acepta `a5`) y exige 2 caracteres.
2. `bin = hexABin(hex)` da los 8 bits.
3. **Signo y magnitud:** la misma lógica de `Binario_a_Decimal_con_Signo.m`. El primer bit da el signo y el ciclo desde `i = 2` suma los 7 bits restantes.
4. Imprime el hexadecimal, el binario, el signo, la magnitud y el resultado con `%s%d`.

**Función local `hexABin`** (al final del archivo):

1. Busca cada carácter en `'0123456789ABCDEF'`: `find(digitos == hex(i)) - 1` da su valor, de 0 a 15. Si no lo encuentra, `find` devuelve vacío y la función lanza un `error`.
2. Saca 4 bits por dígito con divisiones sucesivas entre 2: `mod(val, 2)` es el bit y `floor(val / 2)` sigue con el resto. Cada bit se pone **a la izquierda** de los anteriores, porque salen de derecha a izquierda.
3. Une los bits de cada dígito: 2 dígitos × 4 bits = 8 bits.

**Ejemplo resuelto a mano** con `B2`:

```text
B = 11 -> 1011        2 -> 0010        binario: 10110010
Signo:     1 -> -
Magnitud:  0110010 = 0*2^6 + 1*2^5 + 1*2^4 + 0*2^3 + 0*2^2 + 1*2^1 + 0*2^0 = 50
Resultado: -50
```

**Rango:** de `-127` (`FF`) a `+127` (`7F`). Igual que en la sección 1, hay dos ceros: `00` da `+0` y `80` da `-0`.

## 5. Casos de prueba

Después de cambiar un script, ejecútalo y compara con esta tabla.

| Script | Entrada | Resultado esperado |
|---|---|---|
| `Binario_a_Decimal` | `1011` | `11` |
| `Binario_a_Decimal_con_Signo` | `11011` | `-11` |
| `Binario_a_Decimal_con_Signo` | `01011` | `+11` |
| `Binario_a_Decimal_con_Signo` | `1000` | `-0` |
| `Transformar_de_Binario_a_Decimal` | `101,11` | `5.750000` |
| `Transformar_de_Binario_a_Decimal` | `101,0` | `5.000000` |
| `Transformar_de_Binario_a_Decimal` | `101` | `5.000000` |
| `Transformar_de_Binario_a_Decimal` | `,11` | `0.750000` |
| `Transformar_de_Binario_a_Decimal` | `101,` | `5.000000` |
| `Convertir_2` | `binD = '11'`, `decE = 5`, `sig = "-"` | `-5.750000` |
| `Graficas` | — | 2 rectas; en `x = 0`, `y = -3` y `y1 = 2` |
| `Graficas_Subplot` | — | 4 ejes; `y2` tiene 401 valores |
| `Graficas_Subplot_2x3` | — | 6 ejes, cada uno con 2 funciones y leyenda; sin advertencias; en `x = 0`, `y11 = -2` y `y12 = 2` |
| `Metodo_Jaccobi` (corregido) | `B(3) = 11`, `e = 0.01` | Fila 2 = `[0.6 2.2727 1.1 1.875]`; termina con `k = 8`, `E ≈ 0.0078827`; última fila ≈ `[0.54702 2.0965 1.3298 1.249]` |
| `Metodo_Jaccobi` (corregido) | `B(3) = 11`, `e = 0.0001` | Termina con `k = 13`, `E ≈ 9.8684e-05`; última fila ≈ `[0.54479 2.1012 1.3264 1.2529]` |
| `Metodo_Jaccobi` (corregido) | `B(3) = -11`, `e = 0.0001` | Fila 2 = `[0.6 2.2727 -1.1 1.875]`; termina con `k = 14`, `E ≈ 7.4418e-05`; última fila ≈ `[1 2 -0.99997 0.99996]` |
| `Metodo_Jaccobi` (estado actual) | `B(3) = 11` | Termina antes de tiempo con `E` negativo: **incorrecto**, ver sección 3 |
| `Pregunta_1` | — | 3 ejes con título, ejes y leyenda; `x` tiene 7201 valores; en `x = 0`, `y1 ≈ 0.034921`, `y3 = 1` y `f ≈ 1.034921`; `max(y3) ≈ 8.54e40` |
| `Pregunta_2` | `1 01111011 10101010101010101010111` | `signo=-`, `exp en exceso=123`, `exp= -4`, `Número: -1,10101010101010101010111x2e-4` |
| `Pregunta_2` | `0 10000010 01000000000000000000000` | `signo=+`, `exp en exceso=130`, `exp= 3` (es el número 10) |
| `Pregunta_2` | `1 1111011 10101010101010101010111` | `Error: la palabra debe tener 32 bits y tiene 31` |
| `Pregunta_3` | `B2` | Binario `10110010`, resultado `-50` |
| `Pregunta_3` | `A5` / `a5` | Binario `10100101`, resultado `-37` |
| `Pregunta_3` | `7F` | `01111111`, `+127` |
| `Pregunta_3` | `FF` | `11111111`, `-127` |
| `Pregunta_3` | `80` / `00` | `-0` / `+0` |
| `Pregunta_3` | `G1` | Error: `El carácter G no es un dígito hexadecimal` |
| `Pregunta_3` | `A` | `Error: debe ingresar 2 dígitos hexadecimales y tiene 1` |

`k` final es una unidad mayor que el número de filas de `x`, porque se incrementa después de la última iteración. Para comprobar el resultado, compara la última fila con `(A\B)'`.

## 6. Pendientes

Estos puntos no se cambiaron porque no son errores de la lógica actual, sino decisiones o funciones nuevas.

- [ ] **Ejecutar los archivos de `Taller` en MATLAB** cuando se renueve la licencia (o en MATLAB Online), y comparar con **Casos de prueba**.
- [ ] **Confirmar con el profesor "trabajar en grados" en `Pregunta_1.m`:** dominio y tangente en grados, o dominio en radianes con conversión solo en la tangente.
- [ ] **`Pregunta_2.m`:** decidir si la línea `Número` recorta la mantisa como en el enunciado, validar que solo haya `0` y `1`, y tratar los exponentes `00000000` y `11111111`.
- [ ] **Validar la entrada:** ningún script de la sección 1 comprueba que solo haya dígitos binarios. `10a1` y `101.11` dan `NaN`, y `102,1` da `6.500000` sin avisar.
- [ ] **Unir signo y fracción:** `Transformar_de_Binario_a_Decimal.m` no maneja el signo, y `Binario_a_Decimal_con_Signo.m` no maneja la coma.
- [ ] **Decidir qué hacer con `Convertir_2.m`:** sigue siendo un fragmento y repite el cálculo de la parte fraccionaria que ya hace `Transformar_de_Binario_a_Decimal.m`.
- [ ] **Corregir `Metodo_Jaccobi.m` en el estilo del profesor:** línea 5 (`x = [0 0 0 0]`), línea 14 (`x(k-1,j)`) y líneas 19-20 (usar `x(k,:)`, `x(k-1,:)` y `abs`). Ver sección 3.
- [ ] **Confirmar `B(3)` en `Metodo_Jaccobi.m`:** `11` o `-11` (ejemplo de Burden).
- [ ] **Generalizar `Metodo_Jaccobi.m`:** los ciclos usan `1:4` fijo; con `n = length(B)` serviría para cualquier tamaño. Tampoco tiene un máximo de iteraciones por si el sistema no converge.

## 7. Cómo actualizar este documento

Cada semana:

1. Cambia la fecha de **Última actualización**.
2. Añade los archivos nuevos a **Resumen de archivos** y a la sección de lógica que corresponda. Si un ejercicio usa otro tipo de lógica, crea una sección nueva.
3. Revisa si cambió la lógica de los archivos existentes. Compara el código con su descripción, no solo la fecha del archivo.
4. Añade casos a **Casos de prueba** y ejecuta los que se vean afectados.
5. Marca o añade **Pendientes**.
6. Agrega una entrada al **Historial de cambios**.

Para cada ejercicio nuevo, anota:

- Qué problema resuelve y qué tipo de lógica usa.
- Qué entradas recibe y qué salida produce.
- Los pasos principales, con un ejemplo resuelto a mano.
- Las variables que necesita de otros scripts, si las hay.
- Los casos límite y las limitaciones conocidas.

## 8. Historial de cambios

### 2026-12-07

**Documento:** el alcance ahora incluye la carpeta `Taller`. Se añadieron la sección 4 **Taller**, sus casos de prueba y pendientes, y convenciones nuevas: trabajar en grados, validar la longitud con `return`, `strrep` con comillas simples y funciones locales al final del script. Las secciones siguientes se renumeraron (5 a 8).

**`Taller/Pregunta_1.m`** (nuevo, 2026-12-01)
- Gráfica de `tan(x+2) + e^(2x)` y sus partes en `subplot(3,1,k)`, con el dominio en grados (`-4500:1:2700`), `tand` y `deg2rad` para las exponenciales.

**`Taller/Pregunta_2.m`** (nuevo, 2026-12-01)
- Análisis de una palabra de 32 bits: signo, exponente en exceso 127, exponente real y mantisa. Valida que tenga 32 bits.
- El ejemplo del enunciado tiene 31 bits; para probarlo hay que escribir el exponente como `01111011`.

**`Taller/Pregunta_3.m`** (nuevo, 2026-12-01)
- Dos dígitos hexadecimales a 8 bits con la función local `hexABin`, y decimal en signo-magnitud.

**Archivos de la raíz:** sin cambios desde el 2026-11-17. `Metodo_Jaccobi.m` sigue con las tres líneas pendientes.

### 2026-11-17

**`Metodo_Jaccobi.m`**
- Script nuevo: método de Jacobi para el sistema 4 x 4. Se añadió la sección 3 **Sistemas de ecuaciones lineales**.
- `K` pasó a `k` en el índice de `x`. MATLAB distingue mayúsculas y la variable `K` no existía.
- `cal = 0` pasó a estar dentro del `for i`. Antes, la suma de una ecuación se arrastraba a la siguiente.
- Por error, la lectura se cambió de `x(K-1,j)` a `x(j,k-1)` (columnas). El original seguía el estilo del profesor (filas = iteraciones) y debe volver a `x(k-1,j)`. Se añadió esta regla a **Convenciones del proyecto**.
- Se añadió el `while` con tolerancia `e` (ahora `0.01`) y error relativo `E`, y la salida de `x`, `k` y `E`.
- `B(3)` cambió de `-11` a `11`. Falta confirmar cuál es el valor correcto.
- Quedan tres líneas sin corregir (5, 14 y 19-20), registradas en **Pendientes**.

### 2026-11-04

**Documento:** creación y ampliación para que pueda mantenerse semana a semana.

**`Graficas_Subplot_2x3.m`**
- Script nuevo con seis pares de funciones en una matriz de 2 x 3.
- Se añadieron las convenciones sobre dominios y funciones con asíntotas.

**`Convertir_2.m`**
- Se corrigió `Lenght` por `length`.
- Los pesos de la parte fraccionaria pasaron de `2^(nD-i)` a `2^(-i)`. Antes, `binD = '11'` con parte entera 5 daba 8 en lugar de 5.75.
- `decI` pasó a llamarse `decE`, igual que en `Transformar_de_Binario_a_Decimal.m`.
- El formato de `fprintf` pasó de `%f` a `%s%f\n`, para imprimir `sig` y `dec` correctamente.
- El comentario inicial ahora indica las variables que requiere.

**`Transformar_de_Binario_a_Decimal.m`**
- El `while` ahora se detiene al final del texto. Antes, un número sin coma causaba un error de índice.
- El formato de `fprintf` pasó de `%d` a `%f\n`.

**`Graficas.m`**
- `3*x-+2` pasó a ser `3*x+2`. La expresión anterior calculaba `3x - 2`, aunque la leyenda dice `3x+2`.

**`Graficas_Subplot.m`**
- Se reescribió con cuatro funciones en `subplot(2,2,k)`.
- La exponencial usa `2.71.^x`, porque `2.71^x` da error con un vector.
