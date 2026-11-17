# Lógica de los ejercicios de Métodos Numéricos

**Última actualización:** 2026-11-17
**Probado con:** MATLAB R2026b

Este documento registra qué lógica usa cada ejercicio, cómo comprobar que funciona y qué queda pendiente. Se actualiza cada semana y debe entenderse por sí solo, sin el historial de ningún chat.

## Alcance

- **Incluye:** los archivos `.m` de la raíz del proyecto.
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

- **Formato de salida:** `%d` para enteros y `%f` para valores con decimales. `%d` muestra `5.75` como `5.750000e+00`.
- **Operaciones con vectores:** las potencias elemento a elemento usan `.^`. Por ejemplo, `2.71^x` da error cuando `x` es un vector.
- **Estilos de `plot`:** son una letra de color en inglés y un marcador, como `"ro"` (círculos rojos) o `"g--"` (línea verde discontinua).
- **Dominio de las gráficas:** se elige según la función. `-100:0.5:100` sirve para rectas, pero no para logaritmos, que solo existen con `x > 0`, ni para trigonométricas, que necesitan un paso más fino.
- **Funciones con asíntotas:** se dibujan con puntos (`"r."`) y `ylim`, porque una línea uniría las ramas con trazos verticales falsos.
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

## 4. Casos de prueba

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

`k` final es una unidad mayor que el número de filas de `x`, porque se incrementa después de la última iteración. Para comprobar el resultado, compara la última fila con `(A\B)'`.

## 5. Pendientes

Estos puntos no se cambiaron porque no son errores de la lógica actual, sino decisiones o funciones nuevas.

- [ ] **Validar la entrada:** ningún script comprueba que solo haya dígitos binarios. `10a1` y `101.11` dan `NaN`, y `102,1` da `6.500000` sin avisar.
- [ ] **Unir signo y fracción:** `Transformar_de_Binario_a_Decimal.m` no maneja el signo, y `Binario_a_Decimal_con_Signo.m` no maneja la coma.
- [ ] **Decidir qué hacer con `Convertir_2.m`:** sigue siendo un fragmento y repite el cálculo de la parte fraccionaria que ya hace `Transformar_de_Binario_a_Decimal.m`.
- [ ] **Corregir `Metodo_Jaccobi.m` en el estilo del profesor:** línea 5 (`x = [0 0 0 0]`), línea 14 (`x(k-1,j)`) y líneas 19-20 (usar `x(k,:)`, `x(k-1,:)` y `abs`). Ver sección 3.
- [ ] **Confirmar `B(3)` en `Metodo_Jaccobi.m`:** `11` o `-11` (ejemplo de Burden).
- [ ] **Generalizar `Metodo_Jaccobi.m`:** los ciclos usan `1:4` fijo; con `n = length(B)` serviría para cualquier tamaño. Tampoco tiene un máximo de iteraciones por si el sistema no converge.

## 6. Cómo actualizar este documento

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

## 7. Historial de cambios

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
