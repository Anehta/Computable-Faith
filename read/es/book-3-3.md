# Credo · 3 · La estructura interna de la existencia · 81–92

[Guía de lectura](README.md) · [Leer juntos (5)](lessons.md) · [Pasajes de la Biblia (66)](scripture.md) · [Preguntas bíblicas (265)](questions.md) · [Premisas (144)](premises.md) · [Conclusiones (49)](claims.md)

Español · [English](../en/book-3-3.md) · [简体中文](../zh-Hans/book-3-3.md) · [Índice de idiomas](../../LANGUAGES.md)

> Esta traducción incluye borradores automáticos que pueden contener errores. Antes de enseñar o compartir esta lectura, compárala con el original. La marca EN señala los textos que aparecen en inglés.

Esta edición conserva la numeración del original. Para ver los diagramas, las fórmulas y los experimentos, consulta la página original.

Páginas · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[81](#81) · [82](#82) · [83](#83) · [84](#84) · [85](#85) · [86](#86) · [87](#87) · [88](#88) · [89](#89) · [90](#90) · [91](#91) · [92](#92)

## 81

**Exclusión de las muestras imposibles**

Las premisas lo suficientemente fuertes pueden ser imposibles de cumplir. También comprobamos que al menos una máquina pueda producir estas lecturas.

Evidence.sample\_of\_pattern Evidence.lean 11

Tome cualquier calendario completo que siga siendo sí para siempre después de la recuperación. Cada parte finita desde el principio cumple los requisitos de observación correspondientes.

Evidence.possible Evidence.lean 14

Para k y m positivos, el límite más pequeño que permite la muestra es k más el más pequeño de m y 2.

Evidence.useful Evidence.lean 28

Para que la muestra sea posible y para garantizar la recuperación permanente, el límite debe ser como mínimo k más 2 y estrictamente inferior a k más m.

Evidence.least\_days Evidence.lean 33

Supongamos que el límite superior conocido n es al menos k más 2. La racha más corta de respuestas afirmativas que dan una garantía es exactamente n menos k más 1 días.

Evidence.every\_cut Evidence.lean 48

Sin embargo, muchas respuestas consecutivas sí que vemos, siempre y cuando k más m estados están permitidos todavía tenemos un contraejemplo a la garantía.

Evidence.four Evidence.lean 53

Con cuatro estados son posibles las sesiones de dos y tres días de sí. Sólo el más largo garantiza la permanencia.

## 82

**Un reloj entero que podemos ejecutar hacia atrás**

El reloj añade uno a cada paso. Fija el cero y conserva tanto el paso como el punto de partida. Sólo queda la función de identidad. Aún podemos cambiar la prueba para leer el reloj.

Shift.reversible Shift.lean 16

La adición de uno en cada paso en la línea de números enteros nunca fusiona los estados y cada posición tiene un predecesor.

Shift.forwards Shift.lean 19

Empieza en cero en la línea de números enteros y añade uno cada día. El número del día coincide entonces con el número entero alcanzado.

Shift.unbounded Shift.lean 26

El reloj entero visita un estado fresco para siempre. Ningún límite finito cubre sus estados alcanzables.

Shift.commutant Shift.lean 32

Cada función desde el reloj entero hasta sí mismo que conserva su paso desplaza toda la línea por una distancia fija.

Shift.rigid Shift.lean 55

Si también mantenemos cero fijo, incluso el desplazamiento debe ser cero. Cada punto se queda donde está.

Shift.without\_origin Shift.lean 60

Sin un punto de partida designado, una propiedad inalterada bajo cada renombramiento que conserva pasos da la misma respuesta en cualquier dos puntos.

Shift.template Shift.lean 70

Un reloj entero y una prueba fija pueden producir una interrupción de cualquier longitud elegida seguida de un sí permanente.

Shift.alternative Shift.lean 77

Otra prueba está de acuerdo a lo largo del pasado infinito hasta el último día de interrupción y luego nunca dice que sí otra vez.

Shift.any\_horizon Shift.lean 91

Elige cualquier último día de observación. Siempre podemos cambiar a una prueba que está de acuerdo durante todo el día y se va a la oscuridad inmediatamente después.

Shift.unforced Shift.lean 103

Fija el reloj entero y el punto de partida. Cambiar solo la prueba puede producir cualquier calendario desde cero en adelante.

## 83

**Información oculta al comienzo**

Se utilizará el mismo paso reversible y el mismo ensayo fijo. Esta vez el estado inicial contiene un interruptor que las lecturas anteriores aún no han revelado.

Hidden.orbit Hidden.lean 18

En un estado que incluye un interruptor, un paso cambia solo el tiempo. El interruptor se queda puesto.

Hidden.reversible Hidden.lean 20

Incluso con el interruptor incluido en el estado completo, todavía podemos rastrear cada paso hacia atrás.

Hidden.state\_at Hidden.lean 25

Comience con el interruptor en una posición. Después de cualquier número de días llegamos a la fecha correspondiente con el interruptor sin cambios.

Hidden.twin Hidden.lean 33

Ambos ajustes del interruptor coinciden en el pasado hasta el último día de interrupción. Después uno da un sí permanente y el otro nunca vuelve a dar un sí.

Hidden.both\_gaps Hidden.lean 50

Ambos puntos de partida encajan realmente con el sí inicial y la siguiente interrupción. Las premisas son consistentes.

Hidden.two\_outcomes Hidden.lean 54

Bajo la misma regla y prueba, un punto de partida finalmente da sí para siempre mientras que el otro nunca da otro sí.

Hidden.same\_full\_state Hidden.lean 61

Si los estados completos en dos ocasiones realmente coinciden, las lecturas después de cualquier número igual de pasos adicionales también coinciden.

Hidden.externally\_distinct Hidden.lean 67

Ninguna traducción puede preservar tanto el paso diario como la lectura mientras lleva el primer punto de partida al segundo.

## 84

**Un límite inferior en los dos caminos combinados**

Un calendario se recupera permanentemente a tiempo. Otro acepta a través del corte pero luego no coincide. Cuenta todos los estados distintos visitados por los dos caminos juntos.

Diverge.mismatch Diverge.lean 16

Si dos registros en una máquina comienzan de la misma manera, una ranura oscura anterior no puede compartir su estado con una ranura posterior observada en el otro camino. Para la ranura inicial compruebe la siguiente lectura también.

Diverge.bad\_segment Diverge.lean 34

En el camino que fallará más adelante, cada estado desde cero hasta pero excluyendo el último sí conocido debe ser distinto.

Diverge.aligned Diverge.lean 41

Si los caminos se encuentran en momentos coincidentes o el camino fallido se une al tramo permanente del otro camino demasiado pronto, no pueden divergir como se requiere.

Diverge.apart Diverge.lean 53

Ninguno de los primeros estados k más 2 en el camino de la recuperación permanente puede ser compartido con los primeros estados k más m en el otro camino.

Diverge.cost Diverge.lean 63

Añadir los dos conjuntos disjuntos de estados. Una máquina debe tener espacio para al menos dos veces k más m más 2 estados.

## 85

**¿Puede la misma máquina acomodar dos futuros?**

La misma línea con un punto final, dos puntos de partida y un conjunto de lecturas. Haber visto al menos una señal de recuperación es importante aquí.

Common.offset Common.lean 17

Deja que dos punteros sigan la misma línea recta. El puntero principal comienza en la ranura k más m y termina en la última ranura.

Common.persistent Common.lean 27

Desde el punto de partida principal obtenemos exactamente k ranuras oscuras seguidas de luz permanente.

Common.early Common.lean 36

Desde el punto de partida posterior, las lecturas pueden coincidir con la primera trayectoria en toda la muestra, siempre que ya hayamos observado alguna recuperación.

Common.extinguished Common.lean 45

Una ranura después de la última observación, el puntero de arrastre da no de nuevo.

Common.witness Common.lean 53

Bajo la misma regla y lecturas, estos dos puntos de partida realmente dan el desacuerdo requerido.

Common.budget Common.lean 62

Una línea con dos veces k más m más 2 estados tiene espacio para ambos caminos.

Common.sharp Common.lean 72

Una vez que hemos observado la recuperación, una máquina compartida puede producir este desacuerdo exactamente cuando tiene al menos dos veces k más m más 2 estados.

Common.against\_known Common.lean 78

Supongamos que sabemos que un punto de partida da recuperación permanente y el número total de estados cae por debajo del umbral de desacuerdo. Otro punto de partida que coincida con la muestra también debe ajustarse a todo el calendario.

Common.seven\_or\_eight Common.lean 85

Después de dos días de no seguidos de dos días observados de sí, siete estados compartidos no pueden acomodar ambos futuros. Ocho pueden.

## 86

**Cuando todavía tenemos que ver una sola recuperación**

Tratar m igual a cero por separado. La construcción en la página anterior necesita un m positivo.

Before.disjoint Before.lean 9

Antes de que hayamos visto cualquier recuperación, las dos primeras ranuras de la otra ruta tampoco pueden compartir los primeros estados k más 2 necesarios para la ruta permanente.

Before.cost Before.lean 32

Cuenta ambos puntos de partida juntos. Esta ambigüedad requiere al menos k más 4 estados completos.

Before.on\_time Before.lean 62

En el ejemplo adicional, comenzar en cero nos lleva al punto final a tiempo y nos deja allí.

Before.waits Before.lean 72

El segundo puntero comienza en la ranura k más 2 y primero se mueve a una ranura de espera especial.

Before.range Before.lean 77

Si nunca se libera, el segundo puntero permanece en la ranura de espera desde el primer paso en adelante.

Before.later Before.lean 87

Si se libera, el segundo puntero se une a la ruta original hasta el punto final un paso más tarde.

Before.different Before.lean 98

Los dos ajustes para la liberación dan al segundo puntero no más respuestas de sí o una vuelta un día más tarde de lo planeado.

Before.witness Before.lean 110

Ambos ejemplos de desacuerdo, un día de retraso y sin retorno en absoluto, utilizar sólo k más 4 estados.

Before.zero\_boundary Before.lean 139

Antes de ver cualquier recuperación, el límite inferior exacto para un modelo con desacuerdo es k más 4.

Before.all\_lengths Before.lean 147

Antes del primer nuevo sí, el límite inferior es k más 4. Después de ver un nuevo sí se convierte en dos veces k más m más 2.

## 87

**Cada lectura a partir de ahora**

Una máquina tiene un punto de partida, un paso y una prueba para leerla. Se pueden distinguir dos estados si dan lecturas diferentes en algún día futuro.

Observer.suffix Observer.lean 27

Comience la grabación de nuevo en el estado alcanzado después de n pasos. Leemos la parte del registro original de la ranura n en adelante.

Observer.shift Observer.lean 32

Da un paso desde un estado dado y luego comienza a leer. Esto elimina exactamente la primera entrada del registro original.

Observer.preserves Observer.lean 38

Una traducción que conserva pasos y lecturas también conserva todas las lecturas futuras de cada estado.

Observer.agreement Observer.lean 44

Coincide también con los puntos de partida y todos los calendarios antes y después de la traducción coinciden.

Observer.route Observer.lean 48

Una traducción que conserva el comienzo y el paso coincide con los estados completos que ambos lados visitan cada día.

Observer.one\_route Observer.lean 52

Si cada estado es alcanzable desde el principio, como máximo una traducción puede preservar el punto de partida, el paso y las lecturas.

Observer.into\_reduced Observer.lean 58

Supongamos que todos los estados en ambos lados son alcanzables y el futuro distingue los estados en el lado receptor. Los registros idénticos dan una traducción única que cubre todo ese sistema.

## 88

**¿Cómo podemos eliminar las diferencias que no podemos ver?**

Reemplazar cada estado con todo el registro futuro a partir de ahí. Los registros distintos dan el número mínimo de estados distinguibles que necesitamos, aunque algunos estados internos pueden permanecer ocultos.

Minimal.reconstruction Minimal.lean 10

Dos máquinas con todos los estados redundantes eliminados dan el mismo registro exactamente cuando hay una coincidencia única de sus estructuras enteras.

Minimal.path Minimal.lean 34

Tome las partes restantes de un calendario como estados. Después de n pasos tenemos la parte que comienza en la ranura n.

Minimal.actual Minimal.lean 44

Una máquina construida con las partes restantes lee el calendario original día a día.

Minimal.reduced Minimal.lean 50

Cada una de estas partes es alcanzable, y dos partes distintas dan lecturas diferentes en algún momento.

Minimal.compress Minimal.lean 62

Si cada estado en la máquina original es alcanzable, hay una manera única de mapearlo en la máquina manteniendo solo continuidades distinguibles.

Minimal.tails Minimal.lean 67

La máquina reducida tiene como máximo n estados exactamente cuando dos de las primeras n más 1 continuaciones coinciden.

Minimal.lower Minimal.lean 74

Cada límite superior de los estados alcanzables de una máquina que produzca el mismo calendario debe cubrir el recuento de estados de la máquina reducida.

Minimal.exact\_memory Minimal.lean 79

¿Podemos generar el calendario con como máximo n estados? Solo necesitamos comprobar si la máquina estándar construida a partir de las posibles continuaciones encaja dentro de ese límite.

Minimal.price Minimal.lean 86

Para la recuperación permanente después de k ranuras oscuras consecutivas con k positivo, la máquina reducida necesita exactamente k más 2 estados.

Minimal.invisible Minimal.lean 95

El mismo calendario puede provenir de una serie finita de pasos o de un reloj entero que visita nuevas posiciones para siempre.

## 89

**¿Qué pista de identidad puede darnos el calendario?**

La primera posición ya ha sido identificada de forma independiente. Al buscar el segundo, distingue entre probar solo una muestra finita y saber de antemano que alguien encaja en todo el calendario.

Identify.source Identify.lean 14

Si la coincidencia conocida para la primera persona debe permanecer fija, la fuente de una segunda posición distinta debe ser una persona calificada diferente.

Identify.one\_match Identify.lean 19

Con tres en cada lado y el primero ya identificado, todo el partido es único exactamente cuando sólo uno de los otros dos califica.

Identify.detect Identify.lean 48

Cuando cada trayectoria utiliza menos estados que el umbral de observación, un candidato que pasa la muestra es equivalente a una coincidencia única que se ajusta al calendario completo.

Identify.known\_source Identify.lean 56

Supongamos que ya sabemos exactamente que una persona encaja en todo el calendario y las dos juntas tienen muy pocos estados para ocultar un desacuerdo. Entonces sólo esa persona puede pasar la muestra.

Identify.zero\_known Identify.lean 63

Si aún no hemos visto la recuperación pero aún sabemos exactamente que una persona se ajusta, un recuento combinado por debajo de k más 4 estados también nos permite identificar a esa persona de la muestra.

Recognition.fits Recognition.lean 16

Dar a los dos candidatos puntos de partida en el mismo sistema. Ahora podemos usar el límite combinado para dos caminos en el ejemplo de tres personas.

Recognition.distinguishes Recognition.lean 25

En un par de caminos que divergen, exactamente una persona encaja en todo el calendario, sin embargo, la muestra finita no puede identificar a esa persona de manera única.

Recognition.sharp Recognition.lean 39

Si sabemos exactamente que una persona se ajusta al registro completo, el estado preciso limitado que garantiza la identificación por observaciones finitas depende de si ya hemos visto la primera recuperación.

Recognition.demo\_small Recognition.lean 58

En la demostración, el camino desde el punto de partida de cualquier persona visita como máximo cuatro estados completos.

Recognition.demo\_sample Recognition.lean 68

Sólo una de las otras dos personas en la manifestación dice no en los dos primeros días y sí desde el día tres hasta el día cinco.

Recognition. demo\_identifies Recognition.lean 75

En ese ejemplo, dada la primera persona y una segunda posición distinta, la muestra finita determina una tabla de coincidencias válida única.

## 90

**La operación original en el volumen anterior y el ítem 8**

Las comparaciones a continuación importan los dos primeros libros por separado. Aquí comparamos la operación de un solo valor en este libro con el sistema de generación anterior y preguntamos si la operación por sí sola puede resolver tres nombres.

Calibration.number Comparison.lean 14

Los dos libros expresan "exactamente tres personas" de manera diferente. La comprobación de cada parte muestra que las expresiones son equivalentes.

Calibration.generation Comparison.lean 23

Las condiciones de reflexión y generación en el libro anterior son suficientes para que su operación de emparejamiento cumpla con los requisitos de este libro para intercambios y renombramientos arbitrarios.

Calibration.all\_choices Comparison.lean 37

Toma la operación en este libro y elige a dos personas distintas como punto de partida y su contraparte. Podemos completar un sistema que cumpla con las condiciones de la generación anterior.

Calibration.forget\_origin Comparison.lean 50

Con más de una persona, deja de lado el punto de partida anterior y la reflexión. Las condiciones de la operación restante son exactamente nuestras dos reglas.

Calibration.built\_in Comparison.lean 60

La interpretación anterior incluye las condiciones de generación por definición. La operación que lleva a cabo automáticamente cumple con las nuevas reglas.

Calibration.eight Comparison.lean 63

El punto 8 en el libro anterior dice que el Padre, Jesús y el Espíritu Santo son distintos y juntos representan a las tres personas en vista.

Calibration.named\_points Comparison.lean 67

Bajo los papeles dados en el punto 8, aplicando la operación original al Padre y a Jesús se da la persona restante.

Calibration.every\_eighth Comparison.lean 76

Una vez que especificamos qué dos personas en el nuevo modelo coinciden con el Padre y Jesús, la tercera coincidencia y toda la mesa son únicas.

Calibration.no\_second Comparison.lean 82

Identifica sólo al padre y dos coincidencias aún preservan toda la operación. Una coincide con una persona dada con Jesús y la otra no.

## 91

**Las lecturas diarias en el ítem 17**

Compare sólo la columna registrando la vida humana desde el día de la muerte en el modelo anterior. Su interpretación ya requiere que la vida continúe después de la recuperación.

Calibration.Days.clock Comparison.lean 100

Contemos el día de la muerte como primer día. Agregue un sí inicial al registro antiguo con un sí desde el tercer día en adelante para obtener el nuevo patrón.

Calibration. Days.projection Comparison.lean 115

En la columna consistente tanto con el ítem 17 del volumen anterior como con el modelo de los 31 ítems, al agregar el sí inicial se obtiene una serie ininterrumpida de respuestas afirmativas que comienza precisamente en el tercer día.

Calibration. Days.admissible Comparison.lean 121

Algunas pruebas fijas pueden coincidir con una columna de calendario del modelo anterior junto con el día cero exactamente cuando el estado completo del día dos nunca se repite.

Calibration.Days.same\_law Comparison.lean 128

A condición de que los dos primeros días de no sean posibles, la regla fija no puede obligar a todos los ensayos permitidos a ajustarse al calendario del punto 17.

Calibration. Days.reversible\_needs\_infinity Comparison.lean 133

Si un paso nunca fusiona estados y obtenemos el calendario que incluye el día cero y el artículo 17, ningún límite superior finito puede cubrir los estados.

Calibration. Days.hidden\_state Comparison.lean 139

Bajo la misma regla y prueba, dos ajustes de interruptor dan registros anteriores idénticos. Uno coincide con el calendario de un modelo que cumple con los 31 elementos. El otro falla incluso en el calendario del punto 17.

Calibration.Days.enough Comparison.lean 148

Con un máximo de cuatro estados, pasar la muestra hasta el quinto día nos da un modelo de los 31 elementos que coinciden con esta columna.

Calibration. Days.insufficient Comparison.lean 152

La esfera de cuatro posiciones con la luz encendida en los días tres y cuatro no puede caber en todo el calendario del punto anterior 17.

Calibration. Days.arbitrary\_length Comparison.lean 160

Sin límites en los estados, cualquier serie finita de respuestas sí observadas permite dos continuidades. Uno coincide con la columna y uno no coincide.

## 92

**Comparando identidad y calendario juntos**

Todavía comparamos solo una identidad y una columna de calendario. El modelo anterior cumple con los 31 elementos. Otros datos que coinciden con estas dos características aún necesitan fundamentos independientes para los 31.

Calibration.Joint.dated Comparison.lean 182

Para un modelo anterior en particular que ya cumple con el punto 17, el patrón de calendario de este libro equivale a un sí en el día cero y un acuerdo día a día desde la muerte en adelante.

Calibration. Joint.coordinate Comparison.lean 188

Una vez que fijamos las condiciones del calendario anterior, comparar tanto la primera persona como las lecturas diarias es equivalente a la condición del nuevo proyecto para hacer coincidir dos posiciones.

Calibration. Joint.identification Comparison.lean 195

Si el modelo anterior cumple con los 31 elementos y cada camino visita como máximo cuatro estados, un candidato único que pasa la muestra da exactamente una forma de coincidir con la identidad utilizando esa columna.

Calibration. Joint.actual\_example Comparison.lean 201

Entre los modelos anteriores que realmente compilamos, uno tiene una coincidencia única con nuestra demostración en primera persona y una columna de calendario.

Calibration. Joint.same\_record Comparison.lean 210

Cambiar el interruptor oculto del candidato elegido. El registro de todos durante el segundo día permanece igual.

Calibration.Joint.detected Comparison.lean 222

Con una de las tres personas ya emparejadas con la primera, encender el interruptor de otra persona puede dar una coincidencia única con esas dos piezas de información en el modelo anterior.

Calibration.Joint.nobody Comparison.lean 236

Con el interruptor apagado, el calendario desde la muerte en adelante falla el punto 17 del libro anterior para cada persona que pudiéramos elegir.

Calibration. Joint.all\_structure Comparison.lean 241

Mantenga la operación de tres personas, la primera persona, la regla, la prueba y los dos primeros días fijos. Una diferencia en el tercer día puede dejar a un lado con una coincidencia única y al otro sin ninguna.

Páginas · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[Unas pocas premisas y la doctrina cristiana](book-4-1.md#1)

[Guía de lectura](README.md) · [Leer juntos (5)](lessons.md) · [Pasajes de la Biblia (66)](scripture.md) · [Preguntas bíblicas (265)](questions.md) · [Premisas (144)](premises.md) · [Conclusiones (49)](claims.md)
