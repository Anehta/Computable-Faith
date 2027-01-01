# Credo · 3 · La estructura interna de la existencia · 41–80

[Guía de lectura](README.md) · [Leer juntos (5)](lessons.md) · [Pasajes de la Biblia (66)](scripture.md) · [Preguntas bíblicas (265)](questions.md) · [Premisas (144)](premises.md) · [Conclusiones (49)](claims.md)

Español · [English](../en/book-3-2.md) · [简体中文](../zh-Hans/book-3-2.md) · [Índice de idiomas](../../LANGUAGES.md)

> Esta traducción incluye borradores automáticos que pueden contener errores. Antes de enseñar o compartir esta lectura, compárala con el original. La marca EN señala los textos que aparecen en inglés.

Esta edición conserva la numeración del original. Para ver los diagramas, las fórmulas y los experimentos, consulta la página original.

Páginas · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72) · [73](#73) · [74](#74) · [75](#75) · [76](#76) · [77](#77) · [78](#78) · [79](#79) · [80](#80)

## 41

**¿Qué tan pequeña puede ser una sola máquina?**

Ahora la pregunta es más estricta que en el ejemplo del dial. Ambos futuros deben usar una máquina con los mismos pasos, luz y tabla de estados. Sólo el punto de partida puede diferir.

Llama al camino con luz permanente después de k ranuras oscuras A. Después de la misma interrupción, B también permanece iluminado durante m ranuras, pero se oscurece más tarde. Ambos k y m son positivos. Cuenta los distintos estados que los dos caminos visitan juntos.

Aquí tenemos dos respuestas no seguidas de dos respuestas sí. A necesita al menos cuatro estados. B necesita cuatro ranuras más que no puede compartir con A. Los colores coincidentes solo muestran que las lecturas del día coinciden.

**¿Por qué pueden compartir tan pocos espacios?**

A tiene k más 2 estados diferentes desde la ranura cero hasta el primer retorno de la luz. B necesita k más m más desde la ranura cero a través de la ranura antes de la última luz observada. Incluso el estado inicial no puede repetirse antes. De lo contrario, la ranura oscura después de la salida caería dentro del tramo iluminado.

Los dos conjuntos tampoco pueden superponerse. Diferentes ranuras oscuras están a diferentes distancias de la primera luz. La luz de apertura es seguida por la oscuridad mientras que la luz permanente nunca lo es. Si los dos caminos se encontraran al mismo tiempo, sus futuros coincidirían para siempre y B nunca podría volver a oscurecerse.

Agregue los dos juegos de ranuras que no podemos reutilizar. Esto da el recuento mínimo de estados para una máquina para acomodar ambos caminos.

<code dir="ltr">Límite inferior = (k + 2) + (k + m) = 2k + m + 2</code>

Con k y m ambos 2 obtenemos 8. El resultado anterior de 4 fue para un solo camino. Aquí contamos ambos caminos en un sistema con dos posibles puntos de partida.

## 42

**Prueba una línea recta de ocho celdas**

¿Ocho estados son suficientes? Arreglalos en una línea de izquierda a derecha. Mueve un lugar a la derecha siempre que sea posible y permanece en el extremo más alejado una vez que lo alcances.

A comienza en 4 y B en 0. La lectura debajo de cada ranura es fija. A llega primero al final. B cruzará otro tramo de oscuridad.

| El día | Cero | Uno | Dos | Tres | Cuatro | Cinco |
| --- | --- | --- | --- | --- | --- | --- |
| Posición de A | 4 | 5 | 6 | 7 | 7 | 7 |
| Posición de B | 0 | 1 | 2 | 3 | 4 | 5 |
| Luz para A | Encendida | Apagada | Apagada | Encendida | Encendida | Encendida |
| Luz para B | Encendida | Apagada | Apagada | Encendida | Encendida | Apagada |

**Donde los dos punteros difieren**

A se queda al final desde el tercer día. En el cuarto día, B alcanza el punto de partida de A, todavía encendido. Un paso más tarde, B alcanza la primera ranura oscura de A. B eventualmente se detendrá en una ranura iluminada también, pero ese día oscuro ya desmiente "nunca más oscuro desde el tercer día".

Después de dos respuestas no y dos respuestas sí, ¿puede la respuesta seguir siendo sí para siempre? Para permitir que dos puntos de partida en una máquina estén en desacuerdo, siete estados se quedan cortos y ocho son suficientes.

<code dir="ltr">Limite los dos caminos juntos a 7 estados y el desacuerdo es imposible. Permitir 8 y podemos escribir una tabla completa.</code>

## 43

**El caso de la frontera nos equivocamos**

¿Y si fijamos el número de días de luz observados en cero? Tenemos que hacer más que cambiar la fórmula. Aquí es exactamente donde nuestra primera línea recta falla.

En el último diseño, B alcanza el punto de partida de A en el último día de luz observado. Pero si nuestras observaciones se detienen en el segundo día, no hemos visto luz después de la interrupción. Llevar B al punto de partida iluminado de A ese día daría una lectura equivocada para la última ranura oscura.

**Añadir dos estados**

A todavía pasa por cuatro estados, una luz, dos ranuras oscuras y una luz permanente. Dar a B un arranque iluminado por separado y una ranura de espera oscura. B entra en el primer día y puede quedarse allí en el segundo día. Deja a B allí para siempre y la luz nunca regresará. En otra versión, B entra en la primera ranura oscura de A en el segundo día y se recupera un día más tarde que A.

| Última observación | Lecturas de iluminación observadas después de la recuperación | Total mínimo que permite dos continuidades |
| --- | --- | --- |
| El segundo día | 0 | 6 estados |
| El tercer día | 1 | 7 estados |
| Cuarto día | 2 | 8 estados |

Hasta que se observe la recuperación, B no puede compartir sus dos primeras posiciones con el conjunto mínimo que A necesita. Dos posiciones adicionales son suficientes.

<code dir="ltr">Cuando m = 0, el límite inferior es k + 4. Utilizar 2k + m + 2 sólo cuando m sea mayor que 0.</code>

Con k igual a 2, incluso la fórmula equivocada da 6. Prueba una interrupción de tres días y la vieja fórmula da 8 mientras que la nueva construcción sólo necesita 7. Una respuesta correcta a un ejemplo todavía requiere una prueba.

## 44

**¿Qué podemos reconstruir a partir de un diario completo?**

Imaginemos que realmente tenemos el registro desde el primer día en adelante, extendiéndose infinitamente en el futuro. ¿Podríamos ahora identificar el estado completo detrás de cada día?

Para cada día cortar ese día y todo el registro que sigue. Si dos de esos tramos coinciden de principio a fin, ninguna prueba basada en futuras lecturas de esta luz puede distinguir esos dos momentos. Contarlos como un estado observable.

Leer el mismo calendario desde diferentes posiciones. Las primeras cuatro continuidades distintas difieren entre sí. Después sólo vemos la misma luz ininterrumpida.

**Construye una máquina a partir del diario**

Trate cada continuación distinta como un estado. Lea la luz de la primera entrada y dé un paso dejando caer esa entrada. Empieza con todo el diario. La máquina nos da las lecturas originales día a día. Cada estado es alcanzable y dos estados distintos eventualmente dan lecturas diferentes.

Quita los estados inalcanzables de ambas máquinas y combina los estados que nunca podremos distinguir. El mismo registro completo da entonces una coincidencia única de todos sus estados.

<code dir="ltr">Calendarios completos idénticos ⇔ Las dos máquinas reducidas sólo difieren por un cambio de nombre</code>

Las diferencias internas ocultas pueden persistir. La máquina más pequeña con la luz encendida desde el tercer día tiene exactamente cuatro estados. El reloj entero da el mismo calendario con infinitos estados.

## 45

**Identificación de la segunda persona a partir de un registro finito**

Juntar los dos argumentos. Tenemos tres candidatos. Información independiente ya ha identificado el primero. ¿Puede una extensión de registros dejar sólo una forma de coincidir con los otros dos?

**Pruebe un ejemplo de trabajo**

Supongamos que cada persona visita como máximo cuatro estados completos. El segundo papel requiere luz en la ranura cero, dos ranuras oscuras en una fila y luz permanente después de eso. Sólo tenemos las lecturas finitas abajo.

| Candidato | Cero | Uno | Dos | Tres | Cuatro | Cinco |
| --- | --- | --- | --- | --- | --- | --- |
| B | Encendida | Apagada | Apagada | Encendida | Encendida | Encendida |
| C | Encendida | Encendida | Encendida | Encendida | Encendida | Encendida |

B comienza en cero en un contador de cuatro posiciones. C comienza en el extremo derecho. El registro de B cumple con el umbral de la página 37. Las muestras y el límite superior ya implican que B permanecerá encendida, por lo que no necesitamos asumirlo de antemano. C falla el primer día. B es, por tanto, el único candidato para el segundo puesto.

Supongamos que el límite de estado en cada camino es inferior a la suma de los días oscuros y los días iluminados que hemos visto desde entonces. Exactamente una persona que pasa la prueba finita es entonces equivalente a una coincidencia completa única de roles y calendarios.

<code dir="ltr">La primera persona es conocida y la segunda identificada de forma única ⇒ La tercera también está determinada</code>

**Mantenga una pregunta separada a la vista**

Si ya sabemos exactamente que una persona encaja en todo el calendario, podemos usar el límite en dos caminos juntos para preguntar si un registro finito identifica a esa persona. Entonces no podemos usar ese argumento para establecer que alguien encaja. El ejemplo anterior funciona sin asumir que alguien encaja.

Esta etapa identifica a un candidato que cumple las condiciones especificadas. Todavía necesitamos razones por las que este calendario describe a Cristo y evidencia de un límite en los estados en la historia real.

## 46

**Comparación con la partida 8 del volumen anterior**

Sólo ahora desciframos el código anterior. Los números provienen de las afirmaciones de estudio distinguidas en este proyecto. Aquí comparamos sólo la estructura de tres personas en el punto 8. El credo completo requeriría mucho más.

El volumen anterior comienza con un punto, un reflejo que te devuelve a donde empezaste al aplicarlo dos veces, y una operación sobre pares. Cada miembro debe ser alcanzable desde el punto de partida por estas operaciones. Aquí hemos derivado una tabla de forma independiente al requerir que el orden no haga ninguna diferencia y que el renombrado funcione de manera consistente.

**¿Hasta dónde podemos igualar los dos puntos de partida?**

Las reglas para generar la estructura en el volumen anterior implican que su operación de emparejamiento cumple con nuestros requisitos aquí. A la inversa, dada la tabla de este volumen, elija dos miembros distintos como punto de partida y su reflejo. Entonces podemos completar esta parte de la estructura anterior. Todavía tenemos una opción de punto de partida.

| ¿Qué incluye el punto 8? | Lo que puede hacer la nueva prueba |
| --- | --- |
| El Padre, Jesús y el Espíritu Santo son distintos y juntos agotan los tres | Acepta el punto anterior y podemos tomar estos tres como un grupo. Una vez que nombramos a dos personas en la tabla, el restante está fijo. |
| Tres personas comparten una esencia | Un registro compartido de apariencias por sí solo no puede explicar la esencia. Todavía tenemos que derivar este paso. |
| La necesidad y la perfección de esta esencia | Estos también usan las lecturas anteriores de necesidad y perfección. La nueva operación por sí sola las deja abiertas. |

Incluso si coincidimos A con el Padre, B y C pueden cambiar de lugar mientras conservan toda la tabla. Interpretar el resultado de un emparejamiento como el origen de una persona agrega un significado ausente de la tabla.

## 47

**¿Qué columna comparamos para el ítem 17?**

"El Señor resucitó al tercer día" es una confesión con un tema, un evento y un tiempo. Para una comparación precisa, tome sólo una columna del modelo antiguo, el registro de si esa misma persona vivió de acuerdo con su naturaleza humana.

**¿Qué requería el modelo anterior?**

En la narración anterior la persona está muerta el día de la muerte. Si está vivo en cualquier día posterior, la persona también está viva al día siguiente. Aplica esa regla repetidamente para alcanzar todos los días posteriores. Esta regla de continuidad ya estaba en el modelo anterior.

En ese punto de lectura 17 coloca la primera devolución dos ranuras después del día de la muerte. Libro II comprobó que las lecturas del día de la muerte son no, no, sí, sí...

| Tiempo en el nuevo proyecto | Posición coincidente en el proyecto anterior | Lectura para comparar |
| --- | --- | --- |
| Ranura de cero | Registro inicial antes del día del fallecimiento | El nuevo proyecto también requiere un sí inicial |
| Las ranuras uno y dos | El día de la muerte y el día siguiente | No, no es eso. |
| Desde la ranura tres en adelante | Dos días después del día de la muerte y posteriormente | Siempre sí |

Proporciona un sí en la ranura cero. La coincidencia de un calendario que cumple con el punto 17 anterior es entonces equivalente al patrón completo de este libro de dos días de no seguidos de sí para siempre.

<code dir="ltr">El patrón de calendario de este libro ⇔ Un sí inicial y una coincidencia día a día con algún calendario que satisfaga el punto anterior</code>

El modelo anterior también tiene un ejemplo en el que se mantienen los 31 elementos. Su columna correspondiente coincide también con cada ranura. La comparación cubre sólo una columna y no nos da ninguna derivación de los otros treinta artículos de esa columna.

## 48

**Fijar juntos el número de personas, sus identidades y el calendario**

¿Qué tal si juntamos todo lo que podamos de la estructura anterior? ¿Eso finalmente forzaría una conclusión? Da a este enfoque una oportunidad justa concediéndole muchas condiciones favorables.

Tome cualquier grupo que cumpla con los requisitos de apareamiento. Especifique dos miembros distintos A y B. Ahora tenemos tres personas. Coincide con la primera persona en el modelo antiguo. Todos siguen la misma regla reversible para el tiempo y la misma prueba para la vida. Arregla las lecturas de todos hasta el segundo día.

**Deja sólo una diferencia oculta**

Cambiar sólo el interruptor inicial B entre los dos casos. La diferencia en ese interruptor aparece por primera vez en el registro en el tercer día.

En el caso de que las lecturas posteriores de B puedan ser ciertas, hay un modelo que cumple con los 31 elementos anteriores con una coincidencia única en la primera identidad y la columna del calendario. Cambia el estado inicial y nadie volverá a la vida. Sin embargo, cambiamos el nombre de la gente, ningún calendario coincide con el punto 17.

Incluso con la misma operación de tres personas, una identidad compartida, una regla y prueba fijas, y las mismas observaciones hasta ahora, más de un resultado en el tercer día sigue siendo posible.

<code dir="ltr">Un lado coincide con un modelo anterior. En el otro lado ninguna elección de nombres puede completar el partido.</code>

Estos ejemplos desafían únicamente la alegación de que las premisas enumeradas obligan a la conclusión. Si la evidencia independiente identifica la diferencia inicial o descarta una continuación, debemos razonar nuevamente con esa evidencia incluida.

## 49

**¿Esto descarta a Cristo?**

Si un argumento no puede establecer que algo sucedió, ese mismo argumento no puede decirnos que nunca sucedió.

**Regreso al punto de partida más débil**

Todo lo que concedemos al principio es que algo existe. Un mundo con sólo un punto califica. Incluso si agregamos un paso diario, el único estado completo posible es el mismo todos los días. Con una prueba fija, este mundo ni siquiera puede darnos "vivo primero y muerto después".

Permitir mundos con muchos objetos y tiempo y tenemos las dos continuidades en la página 48 de nuevo. Ambos tienen objetos y cumplen muchas condiciones más fuertes también. Estos contraejemplos muestran que la existencia de algo por sí sola no puede resolver esa columna del calendario histórico.

**¿Qué inferencias hemos descartado?**

| Paso que falló | Por qué fracasó |
| --- | --- |
| Algo existe, así que hay un Señor en particular | Nos falta una razón distintiva para identificar a una persona en particular de un objeto. |
| Comparten las mismas propiedades necesarias, por lo que sólo hay una | Cualquier número de personas puede compartir el mismo registro. |
| Hay tres, así que hemos identificado al Padre, al Hijo y al Espíritu Santo | No hemos interpretado la operación como esencial ni descartado un intercambio de identidades. |
| Vivo por varios días, vivo para siempre a partir de ahora | Nos falta una razón independiente para descartar otra interrupción más tarde. |

Las matemáticas pueden tener en cuenta más pruebas. Cuando la evidencia se refiere a lo que alguien dijo, a quién vio o si los registros son independientes, necesitamos decir cómo lo obtuvimos y verificamos. Dejamos esos asuntos abiertos hasta entonces.

## 50

**¿Hasta dónde nos han llevado los tres libros?**

El cambio más útil aquí fue hacer tres preguntas separadas que podemos probar. ¿Es posible algo? ¿Debe mantenerse en todos los casos? ¿Hemos identificado a una persona en particular?

| Etapa | Lo que hemos comprobado | Cómo leer el conteo |
| --- | --- | --- |
| El primer libro | Compartir el agua, el testimonio, los argumentos de las Escrituras y una lectura común. Las 31 conclusiones elegidas pueden mantenerse juntas en un modelo anterior. | 1 421 resultados nombrados, incluyendo ya los 265 argumentos de las Escrituras. |
| Libro II | Comience de nuevo con un dominio no vacío. ¿Qué podemos establecer sin nombres? ¿Cómo añadimos el tiempo y la identidad por separado? | 317 resultados en el proyecto independiente y 20 comparaciones entre libros. |
| El libro III | Recuperar objetos de todas las operaciones matemáticas. Estudia quién puede tener todas las propiedades, qué requiere tres personas, observaciones finitas y cómo coincidir las identidades. | 314 resultados en el proyecto independiente y 26 comparaciones entre libros. |

**¿Por qué resistirse a sumar todos los números como una medida de logro?**

Algunas pruebas comprueban direcciones opuestas de la misma declaración. Algunos dan contraejemplos. Otros solo comprueban un cálculo de fechas. Reutilizar un teorema anterior en una nueva comparación no nos da una segunda pieza de evidencia histórica independiente.

Si pedimos una doctrina completa derivada solo de la existencia de al menos una cosa sin asumir ninguna doctrina cristiana, tanto el nuevo recuento como el recuento acumulado siguen siendo cero.

<code dir="ltr">En el libro III se explican individualmente 340 resultados. Doctrinas completas derivadas de la existencia de algo solo · 0.</code>

Para comprobar un cambio en particular, abra el archivo de progreso de la investigación en la carpeta raíz. Los números de la página 6 en adelante siguen ese registro. Las entradas 18 y 19 dan un ejemplo concreto de un fallo y su reparación.

## 51

**¿Qué comprobó exactamente el Lean 4?**

Para evitar que los archivos antiguos prestaran apoyo a un nuevo argumento, primero compilamos el volumen tres solo en un directorio vacío. Sólo entonces construimos un entorno separado para los dos primeros volúmenes y compilamos el archivo comparándolos.

**Tres cheques con diferentes trabajos**

- Repite las pruebas. El núcleo Lean 4.14.0 reprodujo 616 declaraciones seguras en el proyecto independiente y 32 en la comparación entre libros. Ninguna de las partes añadió un axioma lógico. Las declaraciones incluyen definiciones y resultados de apoyo, por lo que hay más de ellos que teoremas escritos a mano.

- Ensayar si se detectan errores. Hemos suministrado 18 juicios deliberadamente erróneos, incluyendo una fecha desplazada por un espacio. Todos fueron rechazados. Sus versiones corregidas todas pasaron.

- Calcule ejemplos de forma independiente. Otro programa enumeraba las mesas pequeñas una por una. Siguió los estados hasta la primera repetición antes de decidir lecturas posteriores y también comprobó 900 construcciones de diferentes longitudes.

| Lo que hemos enumerado | Rango cubierto | Cuenta |
| --- | --- | --- |
| Conjuntos no vacíos de situaciones posibles | De uno a cuatro objetos, con alguien en cada escena | 32,902 |
| Tablas en las que el intercambio de las entradas conserva el resultado | De uno a cuatro objetos, enumerados primero y luego probados para el cambio de nombre | 1,049,314 |
| Combinaciones de pasos, puntos de partida y lecturas | De uno a cinco estados, con 3 413 reglas para dar un paso | 517,066 |

No añadimos axiomas lógicos y seguimos confiando en los fundamentos lógicos de Lean. La lista de verificación muestra dependencias estándar como la extensionalidad proposicional, la elección clásica y los tipos de cociente. Debemos decidir por nosotros mismos cuál calendario coincide con la historia real.

En la impresión, cada página enumera teoremas relacionados al pie. En el libro electrónico, seleccione un nombre para su explicación. El lector fuera de línea también da las condiciones originales, la prueba y la línea en el archivo fuente.

## 52

**¿Qué pregunta debemos perseguir a continuación?**

Si esto realmente sucediera, ¿qué observación diferiría de lo que veríamos si nunca sucediera? Esa pregunta nos lleva más cerca del último paso que agregar más propiedades ideales a nuestras suposiciones.

**Convierte tres lagunas en preguntas que podríamos resolver con pruebas.**

¿Quién es esa persona? Una vez que conocemos el primero, los otros dos pueden cambiar de lugar. ¿Qué información sería falsa si lo hicieran? Cualquier cosa que permanezca igual no puede identificar a la segunda persona. La próxima vez podríamos comenzar con una tabla de pistas independientemente verificables de identidad.

¿Qué hace a alguien la misma persona? Dos respuestas idénticas pueden provenir de una persona o de alguien que responde por ellos. Separar el cuerpo, la memoria, la identidad y el testimonio para ver qué tipo de continuidad hemos mostrado. El libro anterior dio un contraejemplo que implicaba un sustituto.

¿Por qué la vida nunca sería interrumpida de nuevo? Este libro da un límite suficientemente fuerte en el número de estados. Si no tenemos ninguna razón para pensar que la realidad lo cumple, busquemos otra ley que descarte una nueva interrupción. Entonces compruebe si esa ley simplemente repite "nunca morirá de nuevo".

**Mantenga el mismo estándar la próxima vez**

Cada vez que probemos una nueva condición, escribe de dónde vino. Entonces construye dos casos lo más parecidos posible. Si mantienen la condición y dan conclusiones opuestas, guarde el contraejemplo. Si lo descartamos, compruebe que al menos un caso sigue siendo posible.

Tomar la fe en serio comienza con dar este paso correctamente. ¿Qué sigue de nuestras premisas? ¿Dónde necesitamos confiar en un testigo? ¿Qué es lo que se desconoce?

<code dir="ltr">Esta ronda termina con condiciones sobre la estructura y las pruebas. La identificación de la persona real aún necesita fundamentos independientes.</code>

Un índice en lenguaje sencillo comienza en la página siguiente. Si vino por la discusión, puede cerrar el libro aquí.

## 53

**¿Qué nos dice cada prueba?**

Cada teorema tiene una explicación de una oración en chino. Para comprobar uno, mire aquí bajo su tema. Seleccionar el nombre en inglés al pie de la página también te lleva directamente a su explicación.

- [Dejar todo sin cambios y restablecer todo · 54](book-3-2.md#54)

- [Cómo leer una tabla de operaciones · 55](book-3-2.md#55)

- [Reconstruyendo el mundo junto con cada acción · 56](book-3-2.md#56)

- [¿Puede una relación apuntar en una dirección? · 57](book-3-2.md#57)

- [Renombramiento solo y transformaciones arbitrarias · 58](book-3-2.md#58)

- [Tener cada propiedad que no puede ser evitada · 59](book-3-2.md#59)

- [Una lista finita y un umbral infinito · 60](book-3-2.md#60)

- [Ver el mismo color y reconocer a la misma persona · 61](book-3-2.md#61)

- [La condición para nunca estar ausente · 62](book-3-2.md#62)

- [El costo de las pruebas para una dependencia común · 63](book-3-2.md#63)

- [¿Por qué dos entradas implican una tercera persona? · 64](book-3-2.md#64)

- [Trabajando hacia atrás de tres personas a una operación · 65](book-3-2.md#65)

- [¿Qué pasa si podemos devolver una lista? · 66](book-3-2.md#66)

- [¿Podemos dar nombres a las tres personas? · 67](book-3-2.md#67)

- [Cuidando de nosotros mismos y cuidando de todos · 68](book-3-2.md#68)

- [Cualquier número de personas que emitan invitaciones · 69](book-3-2.md#69)

- [Combinando las respuestas de todos · 70](book-3-2.md#70)

- [Buscando a una persona en las respuestas · 71](book-3-2.md#71)

- [Transcripción y numeración interna · 72](book-3-2.md#72)

- [Registrando cada acción · 73](book-3-2.md#73)

- [Cualquier número de días a un ritmo fijo · 74](book-3-2.md#74)

- [Avanzando el tiempo un paso a la vez · 75](book-3-2.md#75)

- [Apareciendo de nuevo y desapareciendo de nuevo · 76](book-3-2.md#76)

- [El estado en el último día de la interrupción · 77](book-3-2.md#77)

- [Contando estados completos · 78](book-3-2.md#78)

- [¿Qué puede decirnos una muestra finita sobre el futuro? · 79](book-3-2.md#79)

- [Un dial giratorio y un contador que se detiene · 80](book-3-2.md#80)

- [Exclusión de las muestras imposibles · 81](book-3-3.md#81)

- [Un reloj entero que podemos ejecutar hacia atrás · 82](book-3-3.md#82)

- [Información oculta al comienzo · 83](book-3-3.md#83)

- [Un límite inferior en los dos caminos combinados · 84](book-3-3.md#84)

- [¿Puede la misma máquina acomodar dos futuros? · 85](book-3-3.md#85)

- [Cuando todavía tenemos que ver una sola recuperación · 86](book-3-3.md#86)

- [Cada lectura a partir de ahora · 87](book-3-3.md#87)

- [¿Cómo podemos eliminar las diferencias que no podemos ver? · 88](book-3-3.md#88)

- [¿Qué pista de identidad puede darnos el calendario? · 89](book-3-3.md#89)

- [La operación original en el volumen anterior y el ítem 8 · 90](book-3-3.md#90)

- [Las lecturas diarias en el ítem 17 · 91](book-3-3.md#91)

- [Comparando identidad y calendario juntos · 92](book-3-3.md#92)

Cada entrada de referencia resume el punto de una prueba en una frase. A veces tienes que leerlo con las condiciones en la parte superior de la página. Para las premisas completas y el código fuente, abra la sección de prueba del lector fuera de línea. El número al lado de un nombre de archivo es la línea en el código fuente.

## 54

**Dejar todo sin cambios y restablecer todo**

Permitir que cada función matemática de un conjunto a sí mismo. Los tres primeros resultados explican el emparejamiento bidireccional. Luego preguntamos qué operaciones podemos reconocer sólo por la forma en que se combinan en secuencia.

Iso.injective Change.lean 31

Un renombramiento que podemos deshacer en ambas direcciones nunca da a objetos distintos el mismo nombre.

Iso.onto Change.lean 35

Cada nombre nuevo tiene un nombre antiguo que coincide con él. Ningún nombre se queda sin dueño.

Iso.same Change.lean 39

Si dos coincidencias reversibles están de acuerdo en cada punto hacia adelante, deben estar de acuerdo para ir hacia atrás también.

Change.identity\_only Change.lean 61

Exactamente una operación deja el resultado sin cambios cuando se coloca antes o después de cualquier operación.

Change.center Change.lean 65

De todas las funciones desde un conjunto hasta sí mismo, solo la identidad puede intercambiar lugares con cada operación en una secuencia.

Change.erases Change.lean 73

Enviar cada entrada al mismo lugar borra el efecto de cualquier cosa hecha en el paso anterior.

Change.represented Change.lean 75

Para una operación que borra cualquier paso anterior, una entrada nos dice cada salida.

Change.reset\_inj Change.lean 78

Enviando todo a un destino y enviando todo a un destino diferente dar dos operaciones diferentes.

## 55

**Cómo leer una tabla de operaciones**

La aplicación de una operación tras otra se llama composición. Aquí debemos distinguir un mundo vacío de un mundo que contiene al menos un objeto.

Change.points Change.lean 80

Mientras haya un objeto, cada operación que borra por completo el paso anterior corresponde a un destino único.

Change.composition Change.lean 88

Envía todo a A, luego realiza una operación. El destino es donde esa operación envía A.

Change.determined Change.lean 90

Si dos operaciones coinciden después de cada restablecimiento, son la misma operación.

Change.closed Change.lean 99

En un mundo no vacío los reajustes forman un grupo no vacío de operaciones. Colocar cualquier operación antes o después de un reset todavía da un reset.

Change.least Change.lean 105

Cada conjunto no vacío de operaciones que permanece cerrado bajo la adición de cualquier operación antes o después de sus miembros contiene todos los reajustes.

Change.exceptional Change.lean 112

En un mundo vacío, incluso la operación de identidad borra todos los pasos anteriores, pero no podemos encontrar el destino.

Change.collision Change.lean 117

Un mundo vacío y un mundo con un solo objeto tienen tablas de operaciones que coinciden, pero sus objetos no pueden emparejarse uno a uno.

## 56

**Reconstruyendo el mundo junto con cada acción**

Las dos tablas deben coincidir entrada por entrada y conservar la composición. La unicidad se refiere a esa coincidencia particular entre las tablas.

Recover.reverse Recover.lean 15

Si hacer coincidir las operaciones hacia adelante preserva la composición, hacerlas coincidir hacia atrás también la preserva.

Recover.carries Recover.lean 22

Una operación que borra cualquier paso anterior en una tabla mantiene esta capacidad en la tabla correspondiente.

Recover.transports Recover.lean 30

Traducir un restablecimiento a la otra tabla y probar cualquier entrada para leer su nuevo destino.

Recover.decoder\_left Recover.lean 34

Traducir el destino de un restablecimiento a la otra mesa y viceversa. Recuperamos el objeto original.

Recover.acts Recover.lean 44

La coincidencia que recuperamos de los reajustes incluso coincide en lo que cada operación hace a cada objeto.

Recover.unique Recover.lean 50

Si dos formas de emparejar objetos explican la misma coincidencia entre tablas de operaciones, los dos emparejamientos deben coincidir.

Recover.reconstruction Recover.lean 59

Cuando ambos lados no están vacíos, cada pareja de operaciones que conserva la composición proviene exactamente de un par de objetos.

Recover.lifting Recover.lean 70

Dado un emparejamiento de objetos, traducir de nuevo al antiguo nombre, realizar la operación y traducir hacia adelante. Esto da la tabla de operaciones correspondiente.

Recover.forced Recover.lean 78

Una vez que coincidimos cómo cada operación actúa en cada objeto, la traducción entre las tablas se fija.

Recover. exact\_correspondence Recover.lean 86

Para dos mundos no vacíos, la traducción dada de las operaciones conserva la composición exactamente cuando proviene de un renombramiento único de objetos.

## 57

**¿Puede una relación apuntar en una dirección?**

Exigir que la relación se mantenga sin cambios en cada cambio de nombre de uno a uno. Aquí no tenemos un punto de partida fijo que debe permanecer en su lugar.

Symmetry.swap Symmetry.lean 8

Elige dos objetos. Podemos cambiar sólo sus nombres y mantener todos los demás nombres en su lugar.

Symmetry.pair Symmetry.lean 23

Tomemos dos pares ordenados, cada uno con objetos distintos. Podemos hacer coincidir simultáneamente el primero con el primero y el segundo con el segundo.

Symmetry.equal\_cases Symmetry.lean 40

Una relación no cambiada por el cambio de nombre da la misma respuesta cada vez que comparamos un objeto consigo mismo.

Symmetry.distinct\_cases Symmetry.lean 45

Bajo la misma regla, cada vez que los dos extremos difieren obtenemos la misma respuesta sea cual sea el par que elijamos.

Symmetry.classification Symmetry.lean 50

Una relación binaria sin cambios por el cambio de nombre tiene exactamente cuatro formas posibles. Puede mantenerse para ningún par, para pares iguales, para pares distintos o para todos los pares.

Symmetry.mirror Symmetry.lean 80

Para una relación binaria independiente de nombres, invertir el orden de dos objetos preserva la verdad de la relación.

Symmetry.no\_strict Symmetry.lean 84

Supongamos que una relación nunca puede sostenerse en reversa cuando sostiene hacia adelante. Si cada renombrado lo conserva, no se sostiene en ninguna parte.

Symmetry.no\_favorite Symmetry.lean 88

Un objeto permanece en su lugar bajo cada renombramiento exactamente cuando cada objeto es igual a él.

## 58

**Renombramiento solo y transformaciones arbitrarias**

Los primeros cuatro resultados se refieren al cambio de nombre dentro de un mundo. Las siguientes cuatro también requieren acuerdo cuando hacemos listas y agrupamos a las personas en cualquier orden, incluso en grupos de diferentes tamaños.

Intrinsic.table\_bound Intrinsic.lean 15

Incluso si podemos consultar toda la tabla de operaciones, solo quedan cuatro tipos de relación entre los destinos de reinicio cuando los nombres en la tabla no reciben preferencia.

Intrinsic.choices Intrinsic.lean 25

Una función de un conjunto a sí mismo que respeta cada renombramiento deja todo en su lugar o envía cada objeto a su otro único.

Intrinsic.two\_only Intrinsic.lean 47

Si cada objeto tiene exactamente un destino diferente de sí mismo, entonces desde cualquier punto todo el conjunto consiste en ese punto y su compañero.

Intrinsic.flip\_example Intrinsic.lean 54

Invertir true y false conmuta con cada renombramiento, pero no necesita conmutar con cada función desde el conjunto hasta sí mismo.

Pick.impartial Pick.lean 13

Permita cualquier reordenamiento de las posiciones de entrada también y las únicas listas que quedan son la lista vacía, todos los nombrados o todos en el grupo.

Pick.projection Pick.lean 34

En cada grupo no vacío, elegir exactamente a una persona de una manera que respete cada fusión es equivalente a copiar una posición fija en particular.

Pick.no\_slot Pick.lean 60

Si el resultado debe ser único, todas las posiciones iguales y la regla compatible con la fusión, solo puede haber una posición de entrada.

Pick.unpointed Pick.lean 67

Sin posiciones de entrada en absoluto, ninguna forma de elegir a una persona funciona para todos los grupos no vacíos.

## 59

**Tener cada propiedad que no puede ser evitada**

“Inevitable” significa solamente que en cada escena algo tiene la propiedad. Podemos probar cada propiedad, incluso una que descarte a un candidato en particular.

Bearer.excludes Bearer.lean 23

Con alguien en cada escena, "siempre podemos encontrar a alguien más" falla exactamente cuando hay una escena con esta persona sola.

Bearer.characterization Bearer.lean 36

Un objeto tiene todas las propiedades que alguien en cada escena tiene si y solo si hay una escena donde solo está presente.

Bearer.fixed\_iff Bearer.lean 43

Estar siempre presente y tener todas las propiedades inevitables requiere exactamente que la persona aparezca en todas las escenas y aparezca sola en al menos una.

Bearer.one Bearer.lean 47

Una vez que alguien está siempre presente y tiene todas las propiedades inevitables, cualquier otra persona siempre presente debe ser esa misma persona.

Bearer.unique Bearer.lean 51

Tener exactamente una persona así equivale a alguien que nunca está ausente y que puede aparecer solo en una escena.

Bearer.interchange Bearer.lean 59

Podemos combinar cualquier colección de propiedades inevitables en cada escena exactamente cuando cada escena contiene a alguien que puede aparecer solo.

Bearer.conjunction Bearer.lean 69

Si podemos combinar cualquier número de propiedades inevitables a la vez, sin duda podemos combinar cualquier dos.

Bearer.uniform Bearer.lean 74

Tener un único portador constante es equivalente a tener un objeto cuyas propiedades son exactamente las propiedades inevitables.

## 60

**Una lista finita y un umbral infinito**

Una escena puede tener muchos objetos. La pregunta es si un objeto en cada escena puede cumplir con toda la lista a la vez.

Conjunction.finite\_list Conjunction.lean 10

Si cada escena no está vacía y podemos combinar cualquier dos propiedades inevitables, también podemos combinar cualquier lista finita.

Conjunction.finite\_scene Conjunction.lean 29

En una escena con un número finito de candidatos, ser capaz de combinar propiedades en pares nos permite encontrar un candidato que tiene todas las propiedades a la vez.

Conjunction. finite\_equivalence Conjunction.lean 53

Si cada escena tiene un elenco finito, no vacío, la combinación de dos propiedades es equivalente a la combinación de cualquier número de ellos.

Conjunction.filled Conjunction.lean 67

El contraejemplo permite solo escenas que contienen números naturales arbitrariamente grandes. Toda escena de este tipo no está vacía.

Conjunction.eventually Conjunction.lean 72

En este ejemplo una propiedad pertenece a alguien en cada escena exactamente cuando cada número más allá de algún umbral lo tiene.

Conjunction.jointly Conjunction.lean 89

Podemos despejar dos umbrales juntos, por lo que cualquier dos de estas propiedades se pueden cumplir a la vez.

Conjunction.none\_all Conjunction.lean 95

Para cada número de candidatos hay un umbral que falla en aclarar que alguien siempre aclara.

Conjunction.finite\_only Conjunction.lean 101

La regla para combinar dos propiedades puede mantenerse incluso cuando la combinación de todas las propiedades falla.

## 61

**Ver el mismo color y reconocer a la misma persona**

Si las preguntas sólo dependen del color de la placa, todos los presentes pueden dar un solo tipo de lectura. Más adelante en esta página permitimos todas las listas no vacías.

Resolution.image Resolution.lean 14

Con solo una lectura visible, una pregunta sobre esa lectura da el mismo resultado que preguntarla al objeto que produjo la lectura.

Resolution.class\_only Resolution.lean 24

Tener todas las propiedades visibles inevitables es equivalente a que haya una escena donde todos los presentes dan la misma lectura que este objeto.

Resolution.recovers Resolution.lean 39

Si las lecturas distinguen a dos individuos, las pruebas basadas en las lecturas son tan fuertes como las pruebas directas de individuos.

Resolution.blurred Resolution.lean 49

Dos personas siempre aparecen juntas con insignias del mismo color. Ambos califican por color, sin embargo ninguno tiene todas las propiedades inevitables de los individuos.

Resolution.bare Resolution.lean 64

Permitir todas las listas no vacías. Alguien en cada lista que tiene una propiedad entonces significa exactamente que todos la tienen.

Resolution.everybody Resolution.lean 74

Cuando se permiten todas las listas no vacías, cada objeto tiene todas las propiedades inevitables.

Resolution. unavoidable\_person Resolution.lean 76

Cuando se permiten todas las listas no vacías, alguien nunca está ausente exactamente cuando no hay nadie más.

Resolution.no\_name Resolution.lean 85

Dado al menos una escena para comprobar, una propiedad inalterada por cada cambio de nombre que alguien tiene en cada escena debe pertenecer a todos.

## 62

**La condición para nunca estar ausente**

Aquí A depende de B significa solo que B está presente siempre que A lo esté. Cuando el conjunto de apariciones crece estrictamente, la nueva persona aparece en al menos una escena adicional.

Support.chain Support.lean 19

Si A no puede estar presente sin B, y B no puede estar presente sin C, entonces A no puede estar presente sin C.

Support.profiles Support.lean 22

Dos personas dependen el uno del otro para sus apariciones exactamente cuando sus registros coinciden escena por escena.

Support.ground Support.lean 29

Con alguien en cada escena, las personas de las que todos dependen son precisamente las presentes en cada escena.

Support.prevailing Support.lean 36

Si cada pareja tiene una dependencia compartida, las personas cuyos conjuntos de apariencias no pueden ampliarse son exactamente de quienes todos dependen.

Support.climb\_from Support.lean 44

Si el conjunto de apariencias de cada objeto puede ampliarse estrictamente, podemos comenzar con cualquier objeto y construir una cadena ascendente sin fin.

Support.either Support.lean 50

Dada una dependencia compartida para cada pareja, o alguien nunca se pierde una escena o podemos comenzar con el objeto elegido y ampliar el conjunto de apariencias para siempre.

Support.criterion Support.lean 62

Dado un candidato, sin escenas vacías y sin ampliación sin fin, alguien siempre está presente exactamente cuando cada pareja tiene una dependencia compartida.

Support.one\_profile Support.lean 73

Una vez que alguien está siempre presente, solo hay un patrón de apariencias compartido por todas esas personas.

Support.individuals Support.lean 80

Dado que alguien siempre está presente, la singularidad también requiere que dos miembros de ese grupo sean idénticos.

Support.collapse Support.lean 89

Supongamos que alguien nunca se pierde una escena. Su presencia garantiza la presencia de todos exactamente cuando todos están siempre presentes.

## 63

**El costo de las pruebas para una dependencia común**

Los dos primeros resultados preguntan qué listas conservan todas las dependencias. Luego damos contraejemplos y construimos un modelo donde cualquier número de personas comparten un registro de apariciones.

Scenes.generated Scenes.lean 13

Las nuevas listas que conservan cada regla de la forma "si A está presente, B está presente" son exactamente las que se hacen tomando los miembros comunes de conjuntos de escenas y luego combinando los grupos resultantes.

Scenes.robust Scenes.lean 25

Con alguien en cada escena, cualquier persona siempre presente también aparece en cada nueva lista no vacía que conserva las dependencias originales.

Scenes.unbounded Scenes.lean 34

En cada escena que aparezcan números por encima de su umbral. Cada pareja tiene una dependencia compartida, sin embargo los conjuntos de apariencias pueden crecer para siempre y nadie está siempre presente.

Scenes.separated Scenes.lean 49

Que dos personas aparezcan solas. El crecimiento infinito es imposible, pero no hay dependencia compartida.

Scenes.common Scenes.lean 63

Elige cualquier grupo de personas no vacíos y mantenerlos presentes en todo momento. Añade un visitante ocasional. Las dos condiciones adicionales siguen vigentes.

Scenes.exact\_copies Scenes.lean 83

En estos ejemplos las personas siempre presentes coinciden con el grupo elegido uno a uno, sea cual sea ese grupo.

## 64

**¿Por qué dos entradas implican una tercera persona?**

Vuelva una persona del mismo grupo cada vez. Intercambiar las entradas conserva la respuesta y renombrar a todos uno a uno renombra la respuesta en consecuencia. La operación no señala a nadie de antemano.

Pairing.neither Pairing.lean 22

Si el orden y los nombres no dan ninguna ventaja bajo la regla, el intercambio de dos entradas distintas muestra que ninguna de las entradas puede ser la respuesta.

Pairing.no\_fourth Pairing.lean 34

Si la respuesta está fuera de las dos entradas, cada candidato fuera de ellas debe ser igual a esa respuesta.

Pairing.trio Pairing.lean 41

Dos entradas distintas junto con la salida ya enumeran todo el grupo que cumple con las reglas.

Pairing.size Pairing.lean 50

Dado dos objetos distintos y una operación que respeta el intercambio y el cambio de nombre de esta manera, hay exactamente tres objetos.

Pairing.diagonal Pairing.lean 54

Introduzca el mismo objeto dos veces y el único resultado posible es el propio objeto.

Pairing.value Pairing.lean 61

Si las entradas son iguales, se devuelve esa misma persona. Si son distintas, se devuelve la única persona que no figura en las entradas.

Pairing.determined Pairing.lean 66

En el mismo grupo, como máximo, una operación de valor único puede satisfacer ambas demandas.

Pairing.recovers Pairing.lean 74

Parear una entrada con la primera respuesta y recuperamos la otra entrada original.

Pairing.nonassoc Pairing.lean 81

Con más de una persona, cambiar los paréntesis en una secuencia de operaciones puede cambiar la respuesta cambiando el par que usamos primero.

Pairing.no\_anchor Pairing.lean 89

Incluso si un cambio de nombre debe preservar la tabla completa de operaciones, todavía podemos mover a cualquier persona que nombramos de antemano.

## 65

**Trabajando hacia atrás de tres personas a una operación**

Ahora trabaja hacia atrás. Con más de una persona, requerir que esta operación exista es lógicamente equivalente a requerir tres personas.

Cardinal.transport Cardinal.lean 9

Si tres personas distintas forman todo el grupo, todavía lo hacen después de cualquier cambio de nombre uno a uno.

Cardinal.any\_pair Cardinal.lean 19

Dado un grupo de exactamente tres, elige a dos personas distintas. Siempre podemos suministrar el tercero.

Cardinal.answer Cardinal.lean 25

Con tres personas, la regla "devolver la entrada si los dos están de acuerdo, de lo contrario devolver a la persona restante" siempre tiene una respuesta única.

Cardinal.construct Cardinal.lean 38

Un grupo de exactamente tres siempre admite una operación única que ignora el orden y no da preferencia a los nombres.

Cardinal.exact\_three Cardinal.lean 59

Una vez que hay más de una persona, la existencia de tal operación es equivalente a que haya exactamente tres.

Cardinal.unrestricted Cardinal.lean 62

Incluye incluso el grupo vacío. Una operación única de este tipo existe exactamente cuando hay como máximo un miembro o exactamente tres.

Cardinal.few\_names Cardinal.lean 74

Utilice en blanco, no y sí para construir un ejemplo con exactamente tres posibilidades.

Cardinal.not\_two Cardinal.lean 78

Ninguna operación de un solo valor en un grupo de sólo dos cumple ambos requisitos.

Cardinal.independent Cardinal.lean 85

Con dos personas podemos satisfacer cualquiera de los requisitos por separado, sin embargo, ninguna operación satisface ambos.

Cardinal.actual\_model Cardinal.lean 89

Un modelo concreto tiene dependencias compartidas, sin crecimiento interminable, tres personas siempre presentes y una operación única de este tipo.

Cardinal.single\_profile Cardinal.lean 100

Si más de una persona está siempre presente y la operación existe, obtenemos un patrón de apariencias con tres personas que lo comparten. La gente sigue siendo distinta.

## 66

**¿Qué pasa si podemos devolver una lista?**

Una lista puede incluir a varias personas. Mantener los requisitos para el cambio de nombre arbitrario y el intercambio de las dos entradas. Al final requeriremos una sola elección de nuevo.

Options.inclusive Options.lean 14

Si podemos enumerar ambas entradas como respuesta, no podemos dar preferencia a los nombres ni al orden en un grupo de cualquier tamaño.

Options.inputs Options.lean 19

Para un par dado, una lista que respete los intercambios y los cambios de nombre debe incluir ambas entradas o ninguna.

Options.outsiders Options.lean 25

Para el mismo par de entradas, la lista también debe incluir a todas las demás personas o a ninguna de ellas.

Options.four Options.lean 31

Por lo tanto, cada par permite solo cuatro formas de lista, nadie, las dos entradas, todos los demás o todos.

Options.single Options.lean 57

Si la lista justa para cada par de entradas tiene exactamente una persona, podemos recuperar una operación de un solo valor que cumpla con ambas reglas.

Options.no\_input\_only Options.lean 66

Con más de una persona, la operación no siempre puede elegir su respuesta entre las dos entradas.

Options.no\_enlarging Options.lean 71

Si ya hay varias personas y esta operación de elección única es posible, agregar un nuevo objeto hace que los mismos requisitos sean imposibles.

## 67

**¿Podemos dar nombres a las tres personas?**

Saber quién cumple cada uno de los dos papeles va más allá de identificar sólo el primero de antemano. La operación en pares no puede proporcionar la segunda identidad por sí sola.

Names.labels Names.lean 13

Podemos hacer coincidir una lista ordenada de tres personas uno a uno con tres símbolos distintos.

Names.match\_three Names.lean 35

Dada una lista ordenada completa de tres en cada lado, solo hay una forma de emparejarlos entrada por entrada en orden.

Names.two\_anchors Names.lean 45

Una vez que se comparan dos nombres distintos en cada uno de los dos grupos de tres, se fijan el tercer nombre y toda la tabla de correspondencia.

Names.one\_anchor Names.lean 59

Si solo coincidimos con el primer nombre, tenemos dos maneras diferentes de coincidir con los otros.

Names.operation\_natural Names.lean 67

Cualquier emparejamiento uno a uno entre grupos que cumplan las reglas conserva automáticamente la operación.

Names.order\_matters Names.lean 75

Incluso cuando la operación debe ser preservada, fijar a la primera persona deja dos parejas que no están de acuerdo con la segunda.

## 68

**Cuidando de nosotros mismos y cuidando de todos**

Nuestra condición adicional requiere el mismo resultado si agrupamos a las personas antes de hacer una lista o hacer la lista primero y luego combinar grupos. Entrar en la lista es una ilustración de una relación.

Scope.renames Scope.lean 20

Si la elaboración de listas está de acuerdo con todas las formas de fusión de grupos, un simple cambio de nombres también preserva la regla.

Scope.test Scope.lean 25

Pon a la persona bajo consideración en un grupo solo y a todos los demás en otro. Esto prueba la pertenencia a la lista usando sólo dos grupos.

Scope.other Scope.lean 38

Cuando la persona que se considera es diferente de la que hace la lista, cada grupo da el mismo juicio que una prueba de dos personas.

Scope.two\_to\_one Scope.lean 43

Si otra persona puede ser seleccionada, la fusión de esa persona con la que hace la lista debe poner su propio grupo en la lista.

Scope.self Scope.lean 54

El ejemplo de dos personas nos dice si alguien se incluirá a sí mismo. Incluso un grupo de una persona sigue el mismo juicio.

Scope.universal Scope.lean 70

Si las listas siempre coinciden después de la fusión, elegir a alguien más incluso una vez obliga a la regla a elegir a todos en cada grupo.

Scope.classification Scope.lean 78

Exactamente tres tipos de reglas funcionan bajo cada fusión. No elegir a nadie, elegir sólo a uno mismo o elegir a todos.

Scope.selfish Scope.lean 100

Enumerar sólo a uno mismo pasa todas las pruebas de agrupación y aún deja a alguien en un grupo de dos.

Scope.others\_fail Scope.lean 104

Listar solo a otras personas no da preferencia a los nombres, sin embargo, la fusión de nombres puede cambiar qué grupos se seleccionan.

## 69

**Cualquier número de personas que emitan invitaciones**

Puede haber infinitamente muchas posiciones de entrada o ninguna. Una persona puede ocupar varias. Incluso cuando el número de personas cambia, las listas deben coincidir antes y después de la agrupación.

Lists.unnamed Lists.lean 20

Toma dos objetos que no tienen nombres de entrada. Si uno es seleccionado, también lo es el otro.

Lists.extra\_copies Lists.lean 29

En el ensayo con una etiqueta separada en cada posición, si se selecciona un objeto adicional, se seleccionarán cualquier número de objetos adicionales.

Lists.generic Lists.lean 40

Para comprobar qué posición de entrada se copia, una persona sin nombre para la comparación funciona tan bien como cualquier número.

Lists.formula Lists.lean 58

Podemos reconstruir la lista de dos hechos. ¿Incluimos a una persona sin nombre? ¿Qué posiciones de entrada copiamos?

Lists.classification Lists.lean 78

Una forma de enumerar personas que funciona con cada agrupación siempre selecciona a todos o copia solo un conjunto fijo de posiciones.

Lists.no\_accidental\_extra Lists.lean 96

La regla selecciona a alguien nunca nombrado en al menos un caso exactamente cuando siempre selecciona a todos.

Lists.unique\_positions Lists.lean 107

Si la regla siempre copia un conjunto fijo de posiciones de entrada, podemos identificar ese conjunto de forma única.

## 70

**Combinando las respuestas de todos**

La repetición de un informe del mismo tipo deja la decisión sin cambios. Un voto de sí o no también debe respetar el acuerdo unánime en un grupo no vacío.

Judgment.range\_test Judgment.lean 13

Una sentencia ignora los informes repetidos exactamente cuando depende sólo de qué informes distintos ocurren.

Judgment.mixed Judgment.lean 40

Siempre que algunos voten sí y otros no, la fusión repite reduce el caso a un sí y un no.

Judgment.signs Judgment.lean 54

La aprobación unánime y el rechazo de la oposición unánime ya ponen el umbral en algún lugar entre un sí y todos diciendo sí.

Judgment.classification Judgment.lean 68

Si un sí y uno no pasa, un sí es suficiente. Si pierden, sólo un sí unánime pasa.

Judgment.alternatives Judgment.lean 85

En todos los grupos no vacíos, las dos condiciones solo dejan estas dos formas de decidir.

Judgment.some\_rule Judgment.lean 92

Pasar siempre que alguien diga que sí respeta tanto la unanimidad como la fusión de repeticiones. Un voto en cada sentido pasa.

Judgment.all\_rule Judgment.lean 103

Exigir que todos digan sí también satisface ambas demandas. Un voto de cada lado pierde.

Judgment. reversal\_impossible Judgment.lean 114

No podemos exigir que la respuesta global se invierta cuando todas las respuestas individuales se invierten y, al mismo tiempo, se fusionan libremente los informes repetidos.

## 71

**Buscando a una persona en las respuestas**

Aquí permitimos cualquier pregunta verdadera o falsa sobre un objeto. En "¿Se mantiene al menos uno?" la lista de alternativas puede tener cualquier longitud.

Answer.order Answer.lean 18

Las respuestas coherentes a cada "al menos una" pregunta requieren aceptar lo que sea que resulte de una afirmación que aceptamos.

Answer.pinpoint Answer.lean 33

Acepta “es A” y respeta la negación y la implicación. Cada respuesta entonces está de acuerdo con preguntar directamente sobre las propiedades de A.

Answer.identifiable Answer.lean 43

Si un conjunto completo de respuestas representa tanto A como B, deben ser el mismo objeto.

Answer.exact\_point Answer.lean 46

Bajo las reglas de negación e implicación, un sí a alguna pregunta nombrando solo a una persona es equivalente a identificar de manera única al individuo representado.

Answer.coverage Answer.lean 54

La consistencia con la negación y las preguntas arbitrarias "al menos una" obliga a un sí a al menos una pregunta sobre un solo individuo.

Answer.representation Answer.lean 64

Cumplir con estos dos requisitos en las respuestas es equivalente a tener exactamente un objeto cuyas propiedades concuerdan con cada respuesta.

Answer.no\_privilege Answer.lean 75

Si también necesitamos cada cambio de nombre para preservar estas respuestas, debe haber exactamente un objeto. También se cumple la implicación recíproca.

Answer.diagonal Answer.lean 89

Asigna a cada objeto sólo una pregunta de sí o no. Haga cada pregunta de su propio objeto y invierta la respuesta. Esto da una pregunta que falta en la lista.

## 72

**Transcripción y numeración interna**

Los primeros cuatro resultados extienden las respuestas de sí o no a lecturas arbitrarias. Los siguientes siete comprueban cuántas preguntas podemos encajar en una tabla que da a cada objeto un número de pregunta.

Readout.recode\_iff Readout.lean 13

Una forma de retransmitir lecturas respeta todas las conversiones posteriores exactamente cuando cada punto receptor siempre toma su valor de una fuente fija.

Readout.reports Readout.lean 26

Una forma de transmitir respuestas de sí o no respeta la negación y cada "al menos una" pregunta exactamente cuando proviene de una tabla única de fuentes.

Readout.extend Readout.lean 39

Dicha regla para respuestas de sí o no se extiende exclusivamente a una regla para todos los tipos de lecturas que respeta la conversión.

Readout.reverse\_comp Readout.lean 63

Un informe va de A a B y luego a C. Para rastrear la lectura hasta su origen, comience en C, regrese a través de B y termine en A.

Inside.fixed Inside.lean 13

Haga cada pregunta de su propio objeto y cambie las respuestas por la misma regla. Si la pregunta resultante también está en la tabla, la regla debe dejar al menos una respuesta sin cambios.

Inside.smaller Inside.lean 18

Si una regla cambia cada respuesta, la pregunta que construimos a partir de las propias entradas de la tabla usando esa regla debe estar ausente.

Inside.two\_answers Inside.lean 24

Con dos respuestas posibles distintas, un número de pregunta por objeto no puede cubrir todas las preguntas.

Inside.capacity Inside.lean 35

Dados los objetos que podemos numerar, una tabla interna de este tipo puede enumerar todas las preguntas exactamente cuando todas las respuestas posibles son idénticas.

Inside.cannot\_close Inside.lean 44

Supongamos que una tabla interna enumera todas las preguntas de una clase cerrada bajo negación. La pregunta hecha preguntando a cada entrada sobre su propio número tampoco puede pertenecer a esa clase.

Inside.self\_allowed Inside.lean 53

Todo el mundo puede preguntar ¿Soy yo? La dificultad viene de tratar de encajar todas las preguntas posibles en la mesa.

Inside.outside Inside.lean 56

Permitir que las propias preguntas sirvan como etiquetas externas y cada pregunta tiene una etiqueta.

## 73

**Registrando cada acción**

La regla debe aplicarse a todo sistema con un punto de partida y acciones. Una traducción que preserve acciones debe preservar el resultado. En el código la última acción va al principio de la lista.

Word.commutes Word.lean 25

Si una traducción conserva lo que hace cada acción, traducir después de cualquier secuencia de acciones también da un resultado coincidente.

Word.universal Word.lean 31

Envíe el registro vacío al punto de partida y respete cada acción. Esto determina de manera única cómo traducir cada secuencia en un estado.

Word.remembers Word.lean 39

En la máquina que sólo registra acciones, siguiendo cualquier secuencia de un registro vacío deja esa misma secuencia en el archivo.

Word.read Word.lean 44

Si un método común simplemente realiza una secuencia de acciones, probarlo una vez en el grabador revela la secuencia.

Word.action Word.lean 47

Una regla que respeta todas las acciones de preservación de la traducción es equivalente a llevar a cabo una secuencia única fija y finita de acciones.

Word.every\_word Word.lean 58

Cada secuencia finita fijada de antemano realmente funciona consistentemente en todas las máquinas.

Word.rename Word.lean 64

Cambie el nombre de las acciones en la grabadora y la secuencia resultante seguirá la entrada de cambio de nombre por entrada.

Word.only\_silence Word.lean 69

Con al menos dos tipos de acción, una regla común que respeta las traducciones y también favorece ningún nombre de acción puede realizar solo la secuencia vacía.

Word.no\_labels Word.lean 82

Cuando no hay ningún tipo de acción, el método consistente simplemente nos deja en el punto de partida.

## 74

**Cualquier número de días a un ritmo fijo**

Los primeros cinco resultados preguntan si una forma de elegir una hora puede funcionar en todas partes. Los siguientes cinco arreglan una máquina y un punto de partida. Las lecturas dependen sólo de los estados completos, pero podemos variar la prueba.

Policy.clock Policy.lean 13

Prueba un reloj contando números naturales una vez. Revela el número único de pasos fijos para cualquier regla que respete todas las traducciones que preservan los pasos.

Policy.all\_numbers Policy.lean 23

Cada número entero no negativo fijo de pasos cumple este requisito de consistencia.

Policy.not\_forced Policy.lean 27

Nombra cualquier conteo de pasos. Otra regla consistente puede tomar un número diferente de pasos.

Policy.double Policy.lean 36

Cambiar de sumar uno a sumar dos. Empezar de cero y dar el mismo número de pasos ahora da el doble de resultado.

Policy.neutral\_pace Policy.lean 43

Si incluso combinar dos pasos en uno debe preservar el resultado de esta misma regla, solo puede devolver el punto de partida.

Trace.test Trace.lean 20

Una prueba fija puede producir un registro completo si y sólo si cada visita a un estado completo dado da la misma respuesta.

Trace.unrestricted Trace.lean 30

Un camino puede soportar cualquier registro de lecturas exactamente cuando visita un estado completo diferente cada día.

Trace.single Trace.lean 43

Dada la regla y la trayectoria, las observaciones anteriores establecen una lectura exactamente cuando ya hemos observado el estado para ese día.

Trace.future Trace.lean 63

Después de observar a través de la ranura k, sabemos todas las lecturas exactamente cuando la siguiente ranura vuelve a un estado completo que hemos visto antes.

Trace.reachable\_known Trace.lean 79

Dos pruebas producen el mismo registro completo exactamente cuando coinciden en cada estado realmente visitado.

## 75

**Avanzando el tiempo un paso a la vez**

Podemos aplicar la misma regla una y otra vez. Una repetición significa que un estado completo ocurre de nuevo. Un retorno al inicio significa que el estado es el que está en la ranura cero.

Step.add Step.lean 17

Toma un tramo de pasos y luego otro. Llegamos al mismo punto que si tomáramos su número combinado de pasos directamente desde el principio.

Step.move Step.lean 22

De dos estados completos idénticos, tomar el mismo número de pasos adicionales todavía da resultados idénticos.

Step.push Step.lean 26

Una traducción que conserva un paso también conserva el resultado de cualquier número de pasos sucesivos desde el principio.

Step.count Step.lean 32

Empieza en cero y agrega uno cada vez. La lectura es igual al número de pasos dados.

Step.injective Step.lean 37

Si un paso nunca fusiona estados distintos, ningún número finito de pasos los fusiona tampoco.

Step.forward Step.lean 42

Si un estado completo se repite, cada estado alcanzado más tarde a lo largo de ese camino también se repite.

Step.no\_early\_repeat Step.lean 50

Si el estado en la ranura k nunca regresa, ni esa ranura ni ninguna ranura anterior pueden tener su estado recurrente más tarde.

Step.cycle Step.lean 58

Cuando un paso nunca fusiona estados, una repetición en cualquier lugar en el camino es equivalente al retorno del estado inicial.

Step.far Step.lean 68

Si el estado inicial regresa una vez, regresará otra vez más allá de cualquier fecha límite que nombremos.

Step.rare Step.lean 77

Cuando un paso nunca fusiona estados, el estado en un momento elegido que nunca regresa significa exactamente que todo el camino está libre de repeticiones.

## 76

**Apareciendo de nuevo y desapareciendo de nuevo**

Comience con sí, luego no desde la ranura 1 hasta la ranura k. Siempre que un resultado requiera que el registro sea posible, mantenga esa condición explícita.

Again.earliest Again.lean 24

Con un sí inicial y k no respuestas en una fila, ninguna de esas ranuras k puede tener el estado inicial.

Again.minimal Again.lean 31

Mientras el estado inicial se mantenga alejado durante la interrupción, decir sí solo en el estado inicial reproduce el registro.

Again.admissible Again.lean 33

Un sí inicial seguido de k respuestas no es posible exactamente cuando la máquina evita el estado inicial durante ese estiramiento.

Again.at\_time Again.lean 38

Dado ese registro, cada prueba permitida dice que sí en un momento determinado exactamente cuando la máquina está de vuelta en el estado inicial entonces.

Again.infinitely Again.lean 47

Si el estado inicial da un sí y se repite, habrá un sí posterior por mucho tiempo que esperemos.

Again.weak Again.lean 52

Teniendo en cuenta un posible registro de interrupción, cada prueba permitida debe decir "sí" de nuevo exactamente cuando se repite el estado inicial.

Again.often\_iff Again.lean 60

Bajo la misma premisa, las condiciones que garantizan otro sí también garantizan un sí posterior más allá de cualquier plazo.

Again.after\_loss Again.lean 65

Cada prueba que comienza con sí y no da un paso más tarde debe decir sí nuevamente exactamente cuando se repite el estado inicial.

Again.relapse Again.lean 75

Si la interrupción dura al menos una ranura y el estado de inicio se repite, ninguna respuesta también se repite más allá de cada plazo.

Again.incompatible Again.lean 85

Si un no puede ocurrir después de cada fecha límite, no hay tiempo desde el cual la respuesta siga siendo sí para siempre.

Again.no\_law Again.lean 90

Una regla y una posible interrupción de la longitud positiva por sí sola no pueden obligar a cada prueba fija a decir sí para siempre.

Again.split Again.lean 97

O bien todas las pruebas permitidas dicen sí repetidamente sin permanecer sí o alguna prueba permitida nunca dice sí de nuevo.

## 77

**El estado en el último día de la interrupción**

Leer no desde la ranura 1 hasta la ranura k y sí para siempre después. Para k positivo el estado en el último no determina si esta lectura es posible.

Restoration.unpack Restoration.lean 14

Un calendario que comienza con sí, se interrumpe por varias ranuras y luego se mantiene sí tiene una interrupción y una eventual continuidad.

Restoration.forbid Restoration.lean 21

Si un sí permanente eventualmente sigue a la interrupción, el estado completo de su ranura final nunca puede regresar.

Restoration.optimistic Restoration.lean 32

Si ese último estado nunca regresa, excluya todos los estados visitados durante la interrupción. Entonces cada ranura desde la siguiente en adelante dice que sí.

Restoration.pessimistic Restoration.lean 44

Bajo la misma condición, dejar que solo el estado inicial cuente como sí da un calendario con solo un sí en la ranura cero.

Restoration.criterion Restoration.lean 54

Después de al menos un no consecutivo, la recuperación permanente en el día especificado es posible exactamente cuando el estado final de la interrupción nunca se repite.

Restoration.eventual Restoration.lean 60

Si alguna lectura finalmente se recupera permanentemente después de la interrupción, hay una lectura que se recupera permanentemente tan pronto como termina la interrupción.

Restoration.alternatives Restoration.lean 67

Siempre que sea posible la recuperación permanente, la misma regla también permite otra lectura que nunca dice sí nuevamente después de la interrupción.

Restoration. never\_compelled Restoration.lean 76

Dada una posible interrupción, la regla por sí sola no puede hacer que cada lectura se recupere permanentemente inmediatamente después.

Restoration.all\_lengths Restoration.lean 81

Si un paso nunca fusiona estados y un registro de recuperación permanente después de una interrupción positiva es posible, entonces todos los registros son posibles.

Restoration.shorter Restoration.lean 85

Si es posible una recuperación permanente después de una interrupción más larga, una lectura diferente también puede producir una interrupción más corta.

Restoration.boundary Restoration.lean 89

Con una interrupción de longitud cero, un solo punto estacionario puede dar un sí permanente. Ya no necesitamos que el último estado se mantenga alejado.

## 78

**Contando estados completos**

Contar sólo los estados distintos realmente alcanzables desde el punto de partida elegido. Las lecturas idénticas pueden venir de diferentes estados en diferentes días.

Size.count\_bound Size.lean 14

Una lista que contenga una secuencia de estados distintos debe ser al menos tan larga como esa secuencia.

Size.segment Size.lean 28

Si los estados en un tramo de una trayectoria son todos distintos, cualquier límite superior en el recuento para toda la trayectoria debe ser al menos la longitud de ese tramo.

Size.grow Size.lean 35

Un límite superior válido en el conteo del estado permanece válido si lo aumentamos.

Size.collision Size.lean 39

Si se pueden alcanzar como máximo n estados, al menos dos ranuras desde cero hasta n ya comparten un estado.

Size.forced\_cycle Size.lean 47

Con un número finito de estados alcanzables y sin fusión en un solo paso, el estado inicial debe repetirse.

Size.two\_signs Size.lean 51

En un sistema tan finito, una vez que un sí da paso a un no, ambas lecturas se repiten más allá de cualquier fecha futura.

Size.minimum Size.lean 57

La recuperación permanente después de una interrupción de k ranuras consecutivas requiere al menos k más 2 estados completos.

Size.merging Size.lean 61

Si finitamente muchos estados alcanzables producen recuperación permanente, la función de paso no puede ser uno a uno en todo el espacio de estados.

Size.autonomous\_cover Size.lean 68

Si la ranura j repite un estado anterior, ningún nuevo estado aparecerá después. Vemos en la mayoría de los estados j en todos.

Size.exact\_cap Size.lean 81

Un límite de n cubre todos los estados alcanzables si y solo si algún estado ya se repite en las primeras ranuras de n más 1.

## 79

**¿Qué puede decirnos una muestra finita sobre el futuro?**

Dejemos que k cuente las respuestas consecutivas no y m las respuestas consecutivos sí que hemos visto después. A menos que digamos lo contrario, ya hemos visto al menos un sí después de la interrupción.

Window.from\_forever Window.lean 15

Si la respuesta inicial es sí y cada ranura después de la interrupción da sí, todo el calendario cumple con el patrón objetivo.

Window.across Window.lean 27

Una vez que hemos visto una recuperación, el estado completo en cualquier ranura de la interrupción difiere de cada estado posterior en la muestra.

Window.loop Window.lean 42

Si un estado completo se repite durante la ejecución de las respuestas sí después de la recuperación, la respuesta sigue siendo sí para siempre.

Window.cost Window.lean 58

Después de k respuestas no consecutivas seguidas por m respuestas sí consecutivas, un no posterior requiere al menos k más m estados completos.

Window.guarantee Window.lean 66

Dado un tramo positivo de recuperación observada, un límite superior estrictamente por debajo de k más m garantiza una recuperación permanente.

Window.universal Window.lean 70

Esta desigualdad estricta funciona para cada máquina que hemos definido. No necesitamos un diagrama de cableado para ninguna máquina en particular.

Window.three\_observations Window.lean 73

Con un máximo de cuatro estados, dos días de no seguidos de sí desde el día tres hasta el día cinco garantizan el sí para siempre después.

## 80

**Un dial giratorio y un contador que se detiene**

Un ejemplo vuelve a oscurecerse justo después de que termina la muestra. El otro permanece encendido después de eso. Muestran los límites de cuánto tiempo necesitamos ver y cuántos estados necesitamos para producir el registro.

Wheel.position Wheel.lean 14

El dial avanza una posición a la vez. Divide el número total de pasos por el número de posiciones y el resto nos dice dónde estamos.

Wheel.wheel\_size Wheel.lean 21

Un dial con un número positivo de posiciones las visita todas. Cualquier límite que lo cubra debe ser al menos el número de posiciones.

Wheel.sample Wheel.lean 32

Un dial con solo k más m posiciones puede dar un sí inicial, luego k respuestas no seguidas por m respuestas sí.

Wheel.fails\_next Wheel.lean 48

Al día siguiente después del último sí conocido este dial vuelve a no.

Wheel.sharp Wheel.lean 54

Para k y m positivos, la muestra garantiza que sí a partir de ese momento para todas las máquinas permitidas exactamente cuando el límite superior es inferior a k más m.

Wheel.stops Wheel.lean 64

Un contador diferente avanza una posición a la vez y se detiene para siempre en la posición k más 1.

Wheel.lasts Wheel.lean 71

Este contador de paradas produce el registro completo de exactamente k ranuras oscuras seguidas de sí para siempre.

Wheel.hold\_size Wheel.lean 78

Comenzando en cero y deteniéndose en el final toma sólo k más 2 estados para todo el camino.

Wheel.attainable Wheel.lean 81

Con al menos una ranura oscura, hay un ejemplo de recuperación permanente exactamente cuando permitimos al menos k más 2 estados.

Wheel.twin Wheel.lean 88

El dial y el contador de frenada coinciden en cada ranura hasta el final de las observaciones. En la siguiente ranura uno se oscurece y el otro se mantiene encendido.

Wheel.threshold Wheel.lean 104

Con un límite de cuatro estados, sí en los días tres y cuatro se queda corto. Ver que sí a través del día cinco es suficiente.

Páginas · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[Siguiente · 81](book-3-3.md#81)

[Guía de lectura](README.md) · [Leer juntos (5)](lessons.md) · [Pasajes de la Biblia (66)](scripture.md) · [Preguntas bíblicas (265)](questions.md) · [Premisas (144)](premises.md) · [Conclusiones (49)](claims.md)
