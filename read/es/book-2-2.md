# Credo · 2 · ¿De la existencia a Cristo? · 41–72

[Guía de lectura](README.md) · [Leer juntos (5)](lessons.md) · [Pasajes de la Biblia (66)](scripture.md) · [Preguntas bíblicas (265)](questions.md) · [Premisas (144)](premises.md) · [Conclusiones (49)](claims.md)

Español · [English](../en/book-2-2.md) · [简体中文](../zh-Hans/book-2-2.md) · [Índice de idiomas](../../LANGUAGES.md)

> Esta traducción incluye borradores automáticos que pueden contener errores. Antes de enseñar o compartir esta lectura, compárala con el original. La marca EN señala los textos que aparecen en inglés.

Esta edición conserva la numeración del original. Para ver los diagramas, las fórmulas y los experimentos, consulta la página original.

Páginas · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72)

## 41

**¿Cómo decimos “al menos tantos”?**

Primero asegúrese de que podemos contar el número requerido de objetos. Luego combine las preguntas más pequeñas en una tabla de respuestas por número.

Equality.fill\_depth Spectrum.lean 43

Pedir sucesivamente objetos más distintos agrega el mismo número de cuantificadores anidados.

Equality.makes\_space Spectrum.lean 50

Una vez que encontramos un número determinado de objetos distintos, ninguna lista más corta puede contenerlos a todos.

Equality.fill\_correct Spectrum.lean 64

Teniendo algunos objetos distintos en la mano, podemos encontrar el número requerido de objetos frescos exactamente cuando la capacidad total es suficiente.

Equality.atLeast\_correct Spectrum.lean 85

La oración que escribimos para "al menos este muchos" realmente expresa un límite inferior en el conteo.

Equality.capacity Spectrum.lean 88

Una sala con un número fijo de asientos puede acomodar a un grupo exactamente cuando las personas no son más numerosas que los asientos.

Equality.sharp Spectrum.lean 98

Para probar si hay al menos un objeto más, detener uno corto da una respuesta incorrecta. En general, no podemos bajar el límite del cheque.

Equality.word\_ok Spectrum.lean 109

Escribir un programa de sí o no como una oración lógica preserva su respuesta.

Equality.yes\_branch Spectrum.lean 112

Cuando la condición se mantiene, sólo necesitamos la primera de las dos respuestas.

Equality.no\_branch Spectrum.lean 117

Cuando la condición falla, sólo necesitamos la segunda respuesta.

## 42

**¿Qué preguntas están más allá del lenguaje mismo?**

Solo usamos lógica de primer orden, igualdad y variables sin ningún otro significado. Añadir nombres, colores o relaciones requiere un nuevo estudio.

Equality.profile\_correct Spectrum.lean 126

Convierta las respuestas de cada conteo en una secuencia de preguntas. Para cada conteo más allá del límite elegido, use la respuesta final nuevamente.

Equality.profile\_depth Spectrum.lean 140

Las preguntas sobre los recuentos se mantienen dentro del límite elegido de anidación.

Equality.sizes\_only Spectrum.lean 153

En un lenguaje con igualdad solo, cada oración sin variables abiertas puede ser reemplazada por una combinación de umbrales en el conteo. Esto funciona en dominios finitos e infinitos.

Equality.spectra Spectrum.lean 165

Enumere los valores de verdad para cada tamaño comenzando en cero. Las oraciones que usan solo igualdad expresan exactamente las listas que eventualmente dejan de cambiar.

Equality.formula\_fixed Spectrum.lean 189

Con solo un lugar para identificar un objeto y sin nombres o relaciones adicionales, renombrar todo preserva el juicio.

Equality. formulas\_cannot\_name Spectrum.lean 193

Si una fórmula de este tipo selecciona exactamente un objeto, no puede haber dos objetos distintos para empezar.

Equality.no\_parity Spectrum.lean 197

Ninguna oración que use solo la igualdad puede probar si el tamaño es par para cada tamaño finito positivo.

Equality.nat\_room Spectrum.lean 205

No importa cuántos lugares especificemos, hay suficientes números naturales distintos para llenarlos.

Equality.no\_finiteness Spectrum.lean 209

Cualquier oración que use la igualdad sola que se mantenga en cada dominio finito no vacío también se mantiene en el dominio infinito de todos los números naturales.

## 43

**Existiendo aquí y existiendo en todas partes**

La necesidad es siempre relativa a las posibilidades que admitimos. Encontrar algo aquí no nos da derecho a asumir que cada caso es no vacío.

Possibility.unavoidable Possibility.lean 21

Cuando cada cosa debe venir con todo lo que necesita, un caso no está vacío exactamente cuando la fuente común está presente.

Possibility.necessary\_iff Possibility.lean 25

Cuando se respetan todas las dependencias, la fuente común está presente en cada caso exactamente cuando cada caso no está vacío.

Possibility. one\_necessary\_source Possibility.lean 30

Combina las tres reglas para una fuente común con dos condiciones en cada mundo. Cada mundo no está vacío y contiene todo lo que sus miembros necesitan. Entonces una fuente única está presente en todas partes.

Possibility. path\_characterization Possibility.lean 42

Cada lista que respeta las dependencias e incluye A debe incluir B exactamente cuando podemos seguir las dependencias de A a B.

Possibility. robust\_necessity Possibility.lean 46

Entre todas las listas no vacías que respetan las dependencias, solo la fuente común es indispensable para cada lista.

Possibility. no\_modal\_shortcut Possibility.lean 59

Incluso con algo aquí y una fuente única en el diagrama, permitiendo una lista vacía descarta cualquier cosa que esté presente en todas partes.

Possibility.shifting Possibility.lean 69

A y B se turnan. Alguien siempre está presente, pero nadie está presente todo el tiempo.

Possibility. common\_by\_omission Possibility.lean 82

Supongamos que ninguna lista está vacía, podemos combinar las ausencias de cualquier dos listas, y una lista es finita. Al menos una persona nunca está ausente.

Possibility.endless\_loss Possibility.lean 106

Sigue elevando el punto de partida de la lista de números enteros. Cada lista no está vacía y podemos seguir reduciéndola. Eventualmente cada entero se cae.

Possibility. indistinguishable\_doubles Possibility.lean 114

Dos personas siempre pueden aparecer juntas incluso cuando todas las reglas se mantienen. La presencia constante por sí sola deja abierta la singularidad.

## 44

**Si las personas están presentes juntas, ¿por qué su número sigue siendo incierto?**

Reducir la lista en la medida de lo posible solo muestra que todos los que quedan siempre están presentes. Todavía tenemos que preguntar si cualquier dos se puede decir aparte.

Presence.minimum Presence.lean 23

Si podemos combinar las ausencias y tener una lista finita, alguna lista contiene exactamente a las personas que siempre están presentes.

Presence.iff\_minimum Presence.lean 49

Dada una lista finita, podemos combinar dos conjuntos de ausencias exactamente cuando existe una lista que contiene todas y sólo las personas siempre presentes.

Presence.unique\_pattern Presence.lean 55

Las condiciones de las listas garantizan que siempre esté presente al menos una persona. Todas esas personas comparten un patrón de apariencia.

Presence.unique\_bearer Presence.lean 61

Exigir una lista que separe a cada par de personas distintas nos da la garantía adicional de que sólo una persona está siempre presente.

Presence.joint\_room Presence.lean 72

En el ejemplo donde una persona es opcional y todos los demás están siempre presentes, podemos preservar las ausencias de dos listas a la vez.

Presence.necessary\_room Presence.lean 80

En este ejemplo, todos excepto la persona opcional están siempre presentes.

Presence.mem\_enum Presence.lean 92

La lista finita de números que generamos realmente incluye todos los números en el rango especificado.

Presence.any\_size Presence.lean 103

Cualquier entero positivo puede ser el número exacto de personas siempre presentes. Incluso si las listas varían, esas personas pueden compartir un solo patrón de apariencias.

## 45

**¿Cómo las dependencias individuales forman un camino?**

Aquí seguimos las flechas de los resultados de nuevo a las condiciones. Terminando cada camino, reuniendo ramas y conectando el diagrama cada uno aborda un problema diferente.

Path.one Dependence.lean 20

Una sola dependencia directa es ya un camino de dependencia.

Path.append Dependence.lean 22

Si puedes llegar a A y luego ir de A a B, unir los dos caminos te lleva a B.

Path.along Dependence.lean 27

Una propiedad conservada a lo largo de cada borde se conserva todo el camino hasta el otro extremo de cualquier camino finito.

Ground.pinned Dependence.lean 56

Trazar hacia atrás desde un punto sin prerrequisitos nos lleva solo a ese punto en sí.

Ground.bound Dependence.lean 61

Si cada búsqueda hacia atrás termina, podemos llegar desde cualquier punto a uno sin más requisitos previos.

Ground.normal Dependence.lean 72

Si cada búsqueda hacia atrás termina y cada bifurcación puede volver a unirse, llegamos a un solo punto final de partida desde un lugar determinado.

Ground.transport Dependence.lean 90

Si cada búsqueda hacia atrás termina y las ramas pueden volver a unirse, dos puntos conectados cuando ignoramos las direcciones de las flechas conducen al mismo punto de partida final.

Ground.one\_source Dependence.lean 100

Una red no vacía, la terminación de cada búsqueda hacia atrás, las ramas que pueden volver a unirse y un diagrama conectado juntos garantizan una fuente común única.

Forks.without\_contact Forks.lean 11

Mantenga la terminación y la regla para las horquillas, pero permita dos puntos aislados. Podemos perder la fuente común.

Forks.without\_join Forks.lean 28

Mantén la conexión y la terminación pero deja que una cosa dependa de dos condiciones no relacionadas. Una vez más podemos perder la fuente común.

## 46

**¿Tener una fuente excluye el rastreo para siempre?**

Ser capaz de llegar al mismo lugar finalmente difiere de tener todos los caminos llegando a su fin.

Ground.near\_forward Dependence.lean 106

Cualquier ruta que podamos seguir a lo largo de las flechas permanece abierta después de borrar las direcciones.

Ground.near\_backward Dependence.lean 111

Borrar las direcciones y también podemos seguir una ruta a lo largo de las flechas en reversa.

Ground.conditions Dependence.lean 116

Con una fuente común no hay partes aisladas. Las ramas de cada bifurcación pueden encontrarse en la fuente.

Ground.exact Dependence.lean 122

En una red no vacía donde cada búsqueda hacia atrás termina, tener una fuente común única es equivalente a estar conectado con cada bifurcación capaz de volver a unirse.

Ground.unique\_primitive Dependence.lean 126

Una vez que tenemos una fuente común sin requisitos previos, no hay un segundo punto de partida independiente en el diagrama.

Ground.rank Dependence.lean 129

Si un nivel marcado por un número natural disminuye estrictamente con cada paso hacia atrás, la búsqueda debe terminar.

Forks.without\_stop Forks.lean 51

Cada número depende de uno más grande. El diagrama está conectado y las ramas pueden encontrarse, pero nunca llegamos a un punto de partida.

Forks. termination\_not\_required Forks.lean 76

En cada paso podemos ir directamente a cero o seguir yendo a números más grandes. Todavía hay una fuente común única, pero algunos caminos nunca terminan.

## 47

**¿Qué podemos aprender de los registros?**

Para poder buscar una respuesta sólo se requiere una correspondencia. Deja abierto si alguien ha aprendido a usarlo o puede controlar el resultado.

Info.readable\_iff Information.lean 35

Podemos buscar una respuesta de una sola señal exactamente cuando la respuesta es la misma en cualquier dos situaciones que dan esa señal.

Info.complete\_iff Information.lean 45

Una señal responde a todas las preguntas de sí o no sobre los ensayos si y solo si los ensayos distintos siempre dan señales distintas.

Info.propagate Information.lean 54

Supongamos que hay una fuente común, cada búsqueda hacia atrás termina y las entradas determinan los resultados posteriores. Registros idénticos en la fuente dan registros idénticos en toda la red.

Info.source\_criterion Information.lean 63

En esta red determinista, la fuente puede distinguir todos los ensayos exactamente cuando los registros de toda la red juntos pueden distinguirlos.

Info.first\_difference Information.lean 71

Si la red cambia y las entradas determinan los resultados posteriores, solo la fuente puede cambiar mientras que todas sus entradas directas permanecen fijas.

Info.frozen Information.lean 83

Cuando las entradas determinan los resultados aguas abajo y cada búsqueda hacia atrás termina, la fijación de la fuente común fija toda la red.

Info.powers Information.lean 87

Si la señal distingue todos los casos, ser capaz de establecerlo en cualquier valor posible es equivalente a ser capaz de realizar cualquier descripción alcanzable de un caso.

Info.signal\_not\_control Information.lean 96

La misma muestra distingue dos situaciones. Un controlador puede seleccionar ambos y otro puede seleccionar sólo uno. Ver la diferencia no garantiza el control.

Info.internal\_limit Information.lean 106

Si cada estado puede codificar solo una pregunta, al menos una pregunta de sí o no sobre los estados faltará en la lista.

Info.two\_laws Information.lean 118

Dos puntos con una sola dependencia unidireccional cumplen las tres condiciones. Los caminos terminan, las ramas pueden volver a unirse y el diagrama está conectado.

Info.need\_local\_law Information.lean 129

Permita que un punto aguas abajo cambie por sí solo. La fuente puede permanecer fija mientras los registros combinados sigan diferenciando dos casos.

## 48

**¿Cómo podemos conectar dos nombres?**

Primero requieren pistas consistentes. Lea cada enlace de la misma persona en cualquier dirección y siga los enlaces uno por uno a lo largo de una cadena.

Names.rev Names.lean 25

Si una cadena de pistas de la misma persona conduce de A a B, también conduce de B a A.

Names.trans Names.lean 30

Si la evidencia vincula a A con B como la misma persona, y también vincula a B con C de esa manera, vincula a A con C.

Names.same Names.lean 32

Si cada pista de la misma persona es confiable, una cadena de estas pistas aún identifica a una persona.

Names.conflict Names.lean 40

Si un registro confiable dice que los nombres de dos grupos diferentes se refieren a personas diferentes, las personas de esos grupos deben ser distintas.

Names.card Names.lean 48

Dos nombres están conectados por vínculos de la misma persona exactamente cuando las listas de nombres accesibles desde cada uno son idénticas.

Names.faithful Names.lean 55

Sin conflicto, podemos asignar una persona diferente a cada grupo de nombres conectados y satisfacer todas las pistas.

Names.consistent Names.lean 59

Asignar todos los nombres a las personas es posible exactamente cuando ningún par explícitamente llamado diferente también está conectado por enlaces de la misma persona.

Names.equality Names.lean 65

Con pistas consistentes y sin límite en el número de personas, dos nombres deben referirse a la misma persona solo si una cadena de pistas de la misma persona los conecta.

## 49

**¿Cuándo podemos descartar a otra persona?**

¿Podemos fusionar dos nombres? Compare una pregunta similar en la red. Si todo el mundo debe pasar por una persona, ¿eso excluye a otros equipos exitosos?

Names.fuse Names.lean 71

Una vez que reemplazamos el número de B con el de A, ambos tienen el mismo número.

Names.changed Names.lean 73

Cuando combinamos solo dos grupos de números, cualquier número previamente distinto que se iguale debe provenir de esos dos grupos.

Names.can\_merge Names.lean 82

Si ninguna pista dice que los dos grupos nombran a personas diferentes, tratarlos como una persona todavía se ajusta a cada condición conocida.

Names.inequality Names.lean 92

Con pistas consistentes, dos nombres deben referirse a personas diferentes si y solo si al menos una pista entre los dos grupos dice que las personas son diferentes.

Names.undecided Names.lean 98

Sin una cadena de la misma persona ni evidencia de personas diferentes, podemos arreglar un caso con una sola persona y otro con dos.

Names.elimination Names.lean 104

Si la lista realmente incluye a todos y hemos descartado a todos los demás candidatos, podemos identificar al que queda.

Network.aligns Network.lean 10

En la red de prueba, la persona que decide si el equipo cubre todas las rutas es la misma persona por la que debe pasar cada ruta a una terminal pública.

Network.one Network.lean 24

Marque ambas terminales como personas también. Todavía hay una sola persona a través de la cual todas las rutas deben pasar.

Network.both\_teams Network.lean 36

Que una sola persona puede cubrir todas las rutas. Los otros también pueden tener éxito cubriendo ambas terminales.

Network.weaker Network.lean 44

Incluso con sólo una persona en cada ruta, ambos equipos en una división pueden tener éxito. Los dos requisitos difieren en fuerza.

## 50

**¿A través de qué puntos debe pasar cada ruta?**

Especificar qué puntos podemos utilizar a lo largo de un camino. Si existe un camino a través de esa región, podemos estudiar qué puntos necesita cada ruta.

Route.start Routes.lean 19

Una región que permita una ruta completa debe incluir su punto de partida.

Route.last Routes.lean 24

Una región que permita una ruta completa debe incluir también su destino.

Route.relax Routes.lean 29

Amplía la región y todas las rutas abiertas previamente permanecen abiertas.

Route.prepend Routes.lean 34

Agregue un paso al frente e incluya el nuevo punto de partida en la región para hacer una ruta más larga.

Route.append Routes.lean 38

Dos caminos que se encuentran de extremo a extremo en la misma región también forman un camino en esa región.

Route.plain Routes.lean 43

Levante las restricciones en los puntos a lo largo del camino y todas las rutas abiertas previamente permanecerán abiertas.

Route.paths Routes.lean 48

Si existe un camino, podemos seguirlo cuando todos los puntos están permitidos.

Route.tails Routes.lean 53

Desde cada punto a lo largo de una ruta permitida podemos continuar a su destino original.

Route.trim Routes.lean 58

La eliminación de puntos inalcanzables desde un punto de partida anterior preserva esta parte de la ruta a través del punto de partida actual.

RouteOrder.closed Routes.lean 71

Si el rastreo de un paso a la vez debe terminar, el rastreo de al menos un paso a la vez tampoco puede continuar para siempre.

RouteOrder.lower\_of\_ne Routes.lean 80

Llegar de un punto A a otro punto B requiere al menos un paso.

RouteOrder.no\_loop Routes.lean 85

Si cada búsqueda hacia atrás termina, ningún número positivo de pasos puede llevarnos de vuelta al mismo lugar.

## 51

**¿En qué orden debemos pasar por esos puntos?**

Rastrear un mensaje desde el destinatario hasta la fuente. Si cada ruta de regreso desde B pasa a través de C, entonces C está más cerca de la fuente que B o es B mismo.

RouteOrder.antisym Routes.lean 89

Supongamos que toda búsqueda hacia atrás debe parar. Si podemos rastrear A de nuevo a B y B de nuevo a A, deben ser la misma posición.

RouteOrder.minimal Routes.lean 95

Cuando cada búsqueda hacia atrás termina, cualquier conjunto no vacío de puntos candidatos tiene al menos uno de los cuales podemos rastrear a ningún otro candidato.

RouteOrder.self Routes.lean 108

Cada ruta que comienza en un punto incluye ese punto.

RouteOrder.endpt Routes.lean 109

Todas las rutas a un destino dado incluyen ese destino.

RouteOrder.transfer Routes.lean 111

Si un punto requerido es diferente del punto de partida, sigue siendo inevitable después de cualquier primer paso.

RouteOrder.below Routes.lean 114

Si podemos llegar a la fuente, también podemos llegar a todos los puntos que se encuentran en todos los caminos hacia ella.

RouteOrder.comesAfter Routes.lean 117

Cada camino a la fuente pasa por A. Cada camino de A a la fuente pasa por B. Así que el camino original debe pasar por B también.

RouteOrder.if\_children Routes.lean 120

Antes de llegar a la fuente, si un punto es ineludible después de cada posible primer paso, ya es ineludible.

RouteOrder.compare Routes.lean 127

Los puntos en cada ruta desde un lugar dado hasta la fuente tienen un orden. Al menos uno de los dos se encuentra en cada ruta desde el otro hasta la fuente.

RouteOrder.nearest Routes.lean 142

De cualquier grupo no vacío de puntos inevitables compartidos podemos elegir el más cercano a la fuente. Todos los demás deben pasar por él para llegar a la fuente.

## 52

**¿Cuándo las reuniones en parejas implican que una persona esté presente durante todo el tiempo?**

Contar sólo los puntos marcados como personas por adelantado. Las rutas pueden compartir una máquina sin compartir una sola persona.

Bottleneck.flip Bottleneck.lean 25

Si las rutas de A y B comparten un punto inevitable, el intercambio de A y B preserva ese hecho.

Bottleneck.backwards Bottleneck.lean 29

Si las marcas en dos caminos no se superponen, el intercambio de los caminos los deja desarticulados.

Bottleneck.consolidate Bottleneck.lean 35

Supongamos que cada posible siguiente paso hacia atrás en este lado comparte una persona inevitable con el otro lado. Podemos encontrar a una persona por la que ambos lados ya deben pasar.

Bottleneck.advance Bottleneck.lean 48

Si los lados no tienen ninguna persona inevitable en común, un lado aún corto de la fuente puede tomar al menos un paso atrás y mantener esa propiedad.

Bottleneck.lift Bottleneck.lean 55

Supongamos que dos rutas no comparten personas. Si el punto que queremos agregar comparte ninguna persona con la otra ruta, podemos añadir con seguridad ese paso.

Bottleneck.base Bottleneck.lean 63

Cuando un extremo ya es la fuente y los dos lados no comparten una persona inevitable, podemos elegir directamente dos rutas que no comparten personas.

Bottleneck.disjoint\_routes Bottleneck.lean 70

Si cada búsqueda hacia atrás termina, dos bandos sin una persona inevitable en común tienen rutas completas que no comparten personas en absoluto.

Bottleneck.pair\_iff Bottleneck.lean 92

Cada par de rutas trazadas desde los dos receptores comparten una persona exactamente cuando hay una persona que ninguno de los lados puede evitar.

Bottleneck.common Bottleneck.lean 113

Dado una fuente y un destinatario, supongamos que cada búsqueda hacia atrás termina y cada par de rutas completas comparte una persona. Entre las personas en cada ruta, exactamente uno está más cerca de la fuente.

Bottleneck.from\_gate Bottleneck.lean 130

Si una persona está en cada ruta, cualquier dos rutas, por supuesto, se encontrará con esa persona.

Bottleneck.criterion Bottleneck.lean 133

Bajo nuestras condiciones de red, probar si cada par de rutas comparte una persona es equivalente a probar un único mensajero común más cercano a la fuente.

Bottleneck.failure Bottleneck.lean 139

Si ninguna persona está en cada ruta a través de la red, podemos elegir dos rutas que no comparten personas.

## 53

**Rastreo de diferencias en lo que recibimos de vuelta al remitente**

Pon todos los mensajes de los destinatarios juntos. Si las entradas determinan las salidas, una diferencia en las salidas conduce a una diferencia aguas arriba.

Transmission.trace\_change Transmission.lean 22

En una red donde los insumos determinan los resultados posteriores, diferentes registros en el receptor nos permiten trazar un camino de diferencias hasta la fuente.

Transmission. carries\_difference Transmission.lean 40

Si los registros posteriores distinguen dos ensayos, el registro de cada puesto inevitable debe distinguirlos también.

Transmission.clarity Transmission.lean 46

Si los registros recibidos distinguen todos los casos, el registro en cualquier puesto común a cada ruta también los distingue a todos.

Transmission.source\_clear Transmission.lean 54

Si los registros recibidos distinguen todos los casos, el registro en la fuente también los distingue a todos.

Transmission.read\_together Transmission.lean 58

Bajo estas condiciones, la fuente y la publicación compartida pueden responder las mismas preguntas de sí o no sobre los ensayos de sus registros.

Transmission.source Transmission.lean 91

En las condiciones de red completa existe una única fuente común. Está presente en todos los casos y sus registros distinguen todos los juicios.

Transmission.channel Transmission.lean 97

Para tal fuente hay exactamente un puesto humano más cercano común a cada ruta. Ocupa un lugar diferente al de la fuente y distingue otras tantas pruebas.

Transmission.combined Transmission.lean 104

Traer los dos argumentos en una red identifica tanto la fuente común única como la publicación compartida más cercana a ella.

Transmission.no\_visibility Transmission.lean 111

Si los registros aguas abajo no logran distinguir todos los ensayos, podemos dar un ejemplo donde la fuente distingue ensayos que el post inevitable no puede.

## 54

**Combinando listas de un número infinito de personas**

Comience con un método matemático general. Agregue una persona a la vez y permita que se combine cualquier cadena de listas anidadas.

Chain.le\_self Chain.lean 26

Todo el mundo en una lista pertenece a esa lista.

Chain.antisym Chain.lean 28

Si cada una de las dos listas contiene a la otra, enumeran a las mismas personas.

Chain.trans Chain.lean 31

Todos en la lista A están en la lista B. Todos en la lista B están en la lista C. Así que todos en la lista A están también en la lista C.

Chain.member Chain.lean 34

Combina las personas de varias listas y cada lista original está contenida en la lista combinada.

Chain.extend Chain.lean 50

Agregar una persona elegida mantiene a todos los que ya están en la lista.

Chain.compareWith Chain.lean 52

Compare cualquier etapa con una etapa que cumpla con la regla para agregar una persona a la vez. La otra etapa encaja dentro de ella o ya contiene su siguiente paso.

Chain.tight Chain.lean 72

Cada etapa que construimos según lo especificado cumple con la regla de agregar una persona a la vez.

Chain.tower Chain.lean 102

Se pueden comparar las listas cultivadas de la manera especificada. De cualquier dos, uno debe contener el otro.

Chain.top Chain.lean 108

Elige a alguien nuevo cada vez que falte alguien y permite que se combinen las listas anidadas. Podemos eventualmente incluir a todos.

Chain.induction Chain.lean 120

Supongamos que una propiedad se mantiene para la lista vacía, sobrevive a la adición de cualquier persona y sobrevive a la combinación de listas anidadas. Luego se mantiene para la lista de todos.

## 55

**¿Cuánto implican tres reglas de votación juntas?**

Más votos sí no puede hacer daño. Invertir cada voto invierte el resultado. Contar las filas primero y las columnas primero da la misma respuesta en cada tabla cuadrada.

Selection.endpoints Selection.lean 31

Si más votos sí no pueden hacer daño y revertir todos los votos invierte el resultado, el rechazo unánime pierde y la aprobación unánime gana.

Selection.exclusive Selection.lean 36

Según estas dos reglas, dos equipos sin miembros compartidos no pueden llevar la propuesta por su cuenta.

Selection.no\_split Selection.lean 40

Cuando se cumplen las tres reglas de votación, dos equipos que pierden por separado también pierden juntos.

Selection.chain\_limit Selection.lean 68

Tome una cadena de equipos perdedores anidados de cualquier longitud. Las tres reglas garantizan que incluso el equipo combinado pierde.

Selection.single Selection.lean 86

Incluso con un número infinito de votantes, las tres reglas aseguran que alguien puede llevar la propuesta con un solo voto.

Selection.individual Selection.lean 95

Supongamos que más votos sí no pueden hacer daño y revertir cada voto invierte el resultado. Si una persona puede ganar sola, la propuesta debe perder sin esa persona.

Selection.identity Selection.lean 106

Si el resultado de cada voto siempre coincide con el voto de A y el voto de B, A y B deben ser la misma persona.

Selection.exactly\_one Selection.lean 109

Juntas, las tres reglas dan un único votante decisivo. El resultado siempre coincide con la respuesta de esa persona.

Selection.point\_laws Selection.lean 114

Elegir un votante decisivo por adelantado y tomar la respuesta de esa persona como resultado realmente satisface las tres reglas.

Selection.as\_point Selection.lean 117

Si una regla está de acuerdo con el voto de una persona en cada boleta, es la misma función que leer ese voto directamente.

Selection.characterization Selection.lean 122

Las tres condiciones de votación juntas equivalen a tener exactamente un votante cuyo voto siempre determina el resultado.

Selection.no\_anonymous Selection.lean 132

Con dos personas distintas, no podemos mantener las tres condiciones y también insistir en que el intercambio de dos votos nunca cambia el resultado.

## 56

**¿Qué puede cambiar si dejamos caer una regla?**

Compruebe las tres condiciones en pequeños ejemplos. Luego pregunte por separado acerca de ayudar a todos juntos y ayudar a cada persona individualmente.

Choices.more\_mono Choices.lean 19

Cuando una mayoría de tres ya aprueba, un voto más sí no puede causar una pérdida.

Choices.more\_dual Choices.lean 25

Invertir los tres votos y el resultado de la mayoría se invierte también.

Choices.table\_result Choices.lean 33

En la misma mesa cuadrada de tres personas, la mayoría de la fila primero gana y la mayoría de la columna primero pierde.

Choices.without\_exchange Choices.lean 36

El voto mayoritario entre tres cumple las dos primeras reglas. Sin la regla de la fila y la columna, una persona no tiene que decidir el resultado.

Choices.without\_dual Choices.lean 46

Dejemos que un voto sí sea suficiente. Más votos sí no pueden hacer daño y filas y columnas están de acuerdo, pero revertir todos los votos puede mantener el resultado sin cambios. Ningún votante tiene que decidirlo.

Choices.without\_mono Choices.lean 62

Siempre tome lo contrario de un voto en particular. Esto respeta la reversión y el orden de recuento, sin embargo, más votos sí pueden hacer daño. La regla no copia el voto de nadie.

Choices.common Choices.lean 82

Supongamos que el éxito para todos juntos sigue las tres reglas y que ningún beneficiario individual tiene dos equipos exitosos y separados. Una misma persona decide entonces el éxito de cada beneficiario.

Choices. joint\_can\_hide\_backups Choices.lean 99

Incluso cuando el éxito de todos depende de una sola persona, un beneficiario en particular puede contar con otros colaboradores. Compruebe "todos juntos" y "cada persona por separado".

## 57

**¿Con quién nos encontramos en cada camino?**

Un equipo tiene éxito cuando cada ruta completa cumple con al menos un miembro del equipo.

Cuts.increasing Cuts.lean 23

Una vez que un equipo cubre todas las rutas de transmisión, agregar personas mantiene todas las rutas cubiertas.

Cuts.presence Cuts.lean 28

Dado un destinatario y una fuente accesible, alguien puede cubrir cada ruta solo exactamente cuando esa persona está en cada ruta.

Cuts.all\_or\_none Cuts.lean 40

Si un equipo falla, las personas restantes deben tener éxito. Esta condición es equivalente a requerir que cada par de rutas comparta una persona.

Cuts.sole Cuts.lean 61

Todos excepto una persona determinada fallan incluso juntos exactamente cuando hay una ruta que no se encuentra con ningún otro mensajero.

Cuts.exact\_person Cuts.lean 76

El éxito de un equipo depende sólo de si una persona en particular se une exactamente cuando cada ruta se encuentra con esa persona y al menos una ruta se encuentra solo con esa persona.

Cuts.dual\_point Cuts.lean 89

En una red con una raíz donde el rastreo hacia atrás siempre termina, exactamente un lado de cada división tiene éxito si y solo si alguien está en cada ruta y es la única persona en al menos una ruta.

Cuts.coincide Cuts.lean 103

Para estas reglas sobre la cobertura de rutas, si exactamente un lado tiene éxito en cada división, las tres condiciones de votación ya se cumplen.

Cuts.no\_second Cuts.lean 111

Si exactamente un lado tiene éxito en cada división, dos personas distintas no pueden cubrir todas las rutas solas.

## 58

**Ser capaz y dispuesto a ayudar**

Hay dos maneras de utilizar un vale. En primer lugar, especifique qué se puede hacer y cuánto cuesta. Luego compare las opciones bajo diferentes formas de puntuación.

Gift.singles Gift.lean 23

Si los nombres no hacen ninguna diferencia en la puntuación, cualquier dos resultados que beneficien a una sola persona deben tener puntuaciones iguales.

Gift.strict\_iff Gift.lean 31

Supongamos que todos los beneficiarios individuales cuentan por igual y ayudar a una persona más siempre mejora el resultado. Una alternativa es mejor que ayudar a una sola persona exactamente cuando ayuda al menos a dos.

Gift.capacity Gift.lean 57

Bajo las reglas de votación, si cada persona carece de un equipo de respaldo independiente, exactamente un participante puede traer el éxito a todos solo y es necesario por cada equipo exitoso.

Gift.outcome Gift.lean 74

Si el participante clave puede beneficiar a todos solo y elige renunciar a su propia parte, exactamente las otras personas se benefician.

Gift.offered Gift.lean 78

Bajo estas suposiciones sobre habilidad y puntuación, hay una persona clave única que puede transferir su beneficio a otros. El resultado mejora estrictamente cuando al menos otros dos se benefician.

Gift.still\_more Gift.lean 90

Dar puntos adicionales a una persona en particular todavía puede preservar la regla de que mantener a todos los destinatarios actuales y agregar uno más mejora el resultado.

Gift.reversal Gift.lean 101

Para los mismos dos usos del cupón, dar un peso extra solo a uno mismo puede revertir la preferencia mientras sigue valorando a cada destinatario adicional.

Roster.sample Roster.lean 10

Con suficientes objetos distintos en una lista, podemos hacer coincidir cada uno de un número dado de etiquetas con un objeto diferente.

Roster.expand Roster.lean 25

Si podemos emparejar a cada persona en A con una persona diferente en B, entonces B tiene espacio para al menos tantas personas como A.

Roster.capacity\_of Roster.lean 29

Si todos caben en un conjunto finito de asientos separados, hay un recuento exacto. Podemos enumerar a tantas personas y no más.

Roster.finite\_score Roster.lean 41

Para cualquier población finita hay una forma de puntuación que ignora los nombres y las recompensas de ayudar a una persona más mientras se mantienen todos los receptores anteriores.

Roster.test\_case Roster.lean 81

Dar a tres personas las mismas opciones para canjear un cupón. Dos maneras de valorar a un destinatario adicional aún pueden estar en desacuerdo sobre renunciar al cupón.

## 59

**El momento de un mensaje y la vida de su remitente**

Dos ensayos tienen insumos anteriores idénticos y respuestas posteriores diferentes. En el puesto inevitable la persona debe hablar en persona mientras esté viva.

History.view\_iff History.lean 54

Dos registros coinciden hasta una hora cuando coinciden en cada momento en o antes de esa hora.

History.causal History.lean 62

Si las entradas hasta cada momento determinan los resultados hasta ese momento, todo el historial de entrada determina todo el resultado.

History.lost\_signal History.lean 68

En un puesto reservado para una persona viva que habla en persona, ningún mensaje sale en el momento en que esa persona muere.

History.silent History.lean 74

Supongamos que los registros anteriores coinciden, la persona permanece muerta durante el intervalo posterior y nadie puede enviar un mensaje en su lugar. Los registros en el puesto todavía coinciden en ambos juicios.

History.living\_window History.lean 85

Si las entradas anteriores concuerdan pero las nuevas respuestas difieren, y la diferencia debe pasar por un puesto donde solo una persona viva puede hablar en persona, esa persona estuvo viva durante al menos un momento intermedio.

History.actual\_again History.lean 94

Enlazar una muerte confirmada con un momento posterior cuando la misma persona está viva. Esto da la secuencia de vivir de nuevo después de la muerte.

History.same\_bearer History.lean 101

Bajo las condiciones de la red completa, supongamos que la misma persona inevitable realmente murió. Una nueva respuesta que cumpla las condiciones para el discurso personal implica que la persona estaba viva de nuevo dentro del intervalo dado.

History.next\_slot History.lean 110

Si el intervalo de tiempo se reduce al siguiente intervalo, la actividad en cuestión tiene lugar en ese intervalo.

History.fresh\_origin History.lean 117

En una red donde los puntos aguas abajo no pueden cambiar sin causa o ver el futuro, una diferencia en las nuevas respuestas debe reflejar una nueva diferencia en la fuente.

## 60

**Prueba de respuestas pregrabadas y en vivo**

Una terminal se conecta a un solo poste de relevo. Cambiar el cableado puede dejar la salida sin cambios, así que los registros por sí solos pueden llevarnos a identificar a la persona equivocada como inevitable.

Relay.src Relay.lean 34

Con el cableado en el experimento de relés, cada punto conduce a la misma fuente que no depende de ningún otro punto.

Relay.graph Relay.lean 43

Este cableado cumple las tres condiciones. Trazando los extremos hacia atrás, las ramas pueden volver a unirse y todo el diagrama está conectado.

Relay.gate Relay.lean 52

El mensajero conectado a la terminal se encuentra en cada ruta completa.

Relay.short Relay.lean 63

Para cada terminal podemos dar una ruta completa con sólo tres puntos, la terminal, la persona conectada a ella y la fuente.

Relay.unique\_gate Relay.lean 69

Sigue el camino más corto. Ningún otro mensajero que no sea el conectado a la terminal puede estar en cada ruta.

Relay.first Relay.lean 77

Este mensajero es el mensajero más cercano a la fuente.

Relay.signal Relay.lean 91

Enviar una señal en el momento elegido y el registro de la señal distingue los dos valores de entrada.

Relay.echo Relay.lean 96

Si la recepción no puede preceder al envío y dos registros de envío coinciden hasta una fecha determinada, el retraso en la entrega no puede crear una diferencia anterior.

Relay.causalPast Relay.lean 106

Cuando un mensaje se envía en o antes de la recepción, este experimento de relé no utiliza ninguna entrada antes de que exista.

Relay.laws Relay.lean 117

Si el envío precede a la recepción o ocurren juntos, el experimento de relé cumple con todas las condiciones de red enumeradas aquí.

## 61

**¿Cómo afecta la diferencia horaria a nuestro juicio?**

Utilice el intervalo 0 para la vida antes de la muerte y el intervalo 1 para la muerte. Comparar las explicaciones de un mensaje recibido sólo en el intervalo 2.

Relay.original Relay.lean 128

La fuente en el experimento está presente en cada caso y su registro distingue todos los casos.

Relay.channel Relay.lean 131

El post ineludible ocupa un punto distinto al de la fuente y transmite información suficiente para distinguir cada caso.

Relay.chosen\_iff Relay.lean 135

Una persona es el primer intermediario inevitable que buscamos si y sólo si la conexión realmente pasa a través de esa persona.

Relay.timing Relay.lean 141

En este experimento, una nueva respuesta requiere el envío después del límite original y la recepción antes de la nueva fecha límite. Esas condiciones también son suficientes.

Relay.involved Relay.lean 170

Cada puesto humano da su salida al mismo tiempo. Por lo tanto, exigir que sólo hablen los vivos equivale a exigir que todas estas personas estén vivas cuando envían.

Cases.died Cases.lean 26

En ambos calendarios la persona que elegimos estaba viva antes y muerta el primer día.

Cases.recovered Cases.lean 30

En estos calendarios el cambio para un retorno posterior a la vida determina exactamente si la persona elegida vuelve a vivir.

Cases.still Cases.lean 39

En el calendario sin retorno a la vida, esa persona permanece muerta desde el primer día en adelante.

Cases.old Cases.lean 57

Una grabación hecha de antemano permite a la persona volver a vivir más tarde o permanecer muerta para siempre. Ambos casos encajan con el experimento.

Cases.newTrial Cases.lean 62

La alternativa en la que la persona vuelve a vivir y da una nueva respuesta en ese momento también cumple con todas las condiciones.

Cases.late\_but\_old Cases.lean 67

La ausencia de retraso en la entrega del registro anterior lo convierte en una nueva respuesta en el sentido de registros anteriores idénticos seguidos de respuestas diferentes.

## 62

**¿Cómo funciona un guión elegido de antemano?**

Envía un número al principio. Un sistema automático lo usa para seleccionar una respuesta. Esta construcción permite cualquier tabla de búsqueda y deja abierta su viabilidad en el mundo real.

Archive.coding Archive.lean 38

Pon un marcador de formato común en cada registro público y todavía podemos decir cuál de los contenidos originales era el mismo.

Archive.key\_read Archive.lean 42

Dar a cada prueba un número propio. Leerlo una vez distingue las pruebas.

Archive.read Archive.lean 47

Si los registros públicos eran distintos desde el principio, la aplicación del mismo formato de publicación los mantiene distintos.

Archive.key\_iff Archive.lean 51

En esta construcción dos ensayos diferentes pueden tener historias idénticas en la fuente o el poste clave solo antes de que se envíe el número.

Archive.causal\_iff Archive.lean 67

Podemos publicar todos los registros a tiempo sin usar información futura temprano exactamente cuando diferentes ensayos tienen resultados idénticos antes de que llegue el número.

Archive.laws Archive.lean 89

Cuando los ensayos tienen registros distintos y ninguno difiere antes de que llegue el número, nuestro sistema cumple con todos los requisitos de la red.

Archive.role Archive.lean 99

El sistema preestablecido todavía tiene una fuente común válida y un puesto inevitable que transmite toda la información distintiva.

Archive.active Archive.lean 105

Mientras todos estén vivos cuando se entregue el número, la publicación automática posterior respeta la regla de que las personas solo hablan en persona mientras están vivas.

Archive.fresh\_iff Archive.lean 112

Con el orden temporal correcto, una nueva diferencia aparece exactamente cuando el número sale después del corte original y los registros públicos difieren en la nueva fecha límite.

## 63

**¿Cuánto tiempo necesitamos un registro público?**

Sin un límite independiente sobre cuándo se eligió el guión, podemos mantener cada mensaje público exactamente igual y aún dar resultados opuestos para la vida.

Archive.recordable Archive.lean 147

Suponga que cada juicio tiene un registro público distinto. Si asignamos números al principio, podemos entregar esos registros exactos si la persona vuelve a la vida más tarde o no.

Archive.no\_public\_test Archive.lean 155

Permita que el guión sea elegido de antemano e incluso un registro público de cualquier longitud puede encajar en dos calendarios opuestos de vida. Ambos pasan los controles de la red.

Archive.compatible\_live Archive.lean 163

Algunos registros que divergen sólo más tarde también pueden provenir de una persona que ha vuelto a la vida y responde en el acto. Estos cumplen las condiciones para una respuesta verdaderamente nueva.

Archive.remove\_duplicates Archive.lean 171

Tratar registros públicos idénticos como una sola salida. Cada juicio original aún puede recuperar su registro completo.

Archive.nobody Archive.lean 184

En una historia de dos personas, uno muere y permanece muerto mientras que el otro permanece vivo. Nadie vuelve a vivir después de la muerte.

Archive.stronger\_target Archive.lean 194

Si permitimos que se hagan arreglos por adelantado, ni siquiera un registro que siga una ruta personal específica puede garantizar ninguna afirmación más fuerte que requiera que alguien viva de nuevo después de la muerte.

Archive.existence\_only Archive.lean 202

Si un reclamo requiere que al menos una persona viva de nuevo después de la muerte, la mera existencia de algo no puede establecerlo en todos los dominios no vacíos y en todos los calendarios de la vida.

Archive.both\_signs Archive.lean 209

En el mismo dominio no vacío podemos arreglar para que alguien viva de nuevo después de la muerte o para que nadie lo haga.

Archive.all\_logs Archive.lean 217

Si permitimos la elección anticipada de un guión y tablas de búsqueda ilimitadas, cada conjunto de registros públicos permite resultados opuestos para la vida. Esto incluye registros repetidos.

## 64

**¿Qué puede descartar el mismo mensaje?**

La fijación del registro público difiere de la fijación de los registros completos en cada punto. Incluso esto último puede dejar la vida posterior sin tranquilidad.

Cases.fresh Cases.lean 70

El ejemplo de una respuesta in situ cumple el requisito de registros anteriores idénticos y de nuevas respuestas diferentes en el segundo día.

Cases.same\_visible\_history Cases.lean 73

Una grabación anterior y una respuesta en el lugar pueden utilizar el mismo cableado y dar registros idénticos en cada terminal pública en todo momento.

Cases.output\_is\_sensitive Cases.lean 79

Incluso las respuestas que reflejan con exactitud dos entradas diferentes pueden haber sido registradas de antemano.

Cases.both Cases.lean 86

Fija los nombres, las rutas y todos los mensajes en la red. Todavía tenemos un calendario donde la persona vive de nuevo y otro donde la persona nunca lo hace.

Cases.even\_identified Cases.lean 94

Incluso si la misma persona cumple los roles de fuente y mensajero, el registro anterior todavía permite ambos resultados para la vida.

Cases.strong\_independence Cases.lean 100

Todas estas condiciones estructurales, junto con una muerte confirmada, no garantizan ni un retorno posterior a la vida ni la continua ausencia de vida.

Cases.stronger Cases.lean 108

Si una afirmación más fuerte requiere que la persona elegida viva de nuevo después de la muerte, las condiciones compartidas por estos experimentos tampoco pueden garantizar esa afirmación más fuerte.

Cases.from\_existence Cases.lean 113

En este modelo, el mero hecho de un dominio no vacío ciertamente no puede establecer afirmaciones que incluso las condiciones experimentales más fuertes no logran establecer.

Cases.next\_life Cases.lean 120

Supongamos que sólo esta persona puede hablar en persona en el correo, la persona muere el primer día y una respuesta realmente nueva aparece el segundo día. La persona está viva en el segundo día.

## 65

**¿En qué día la persona vuelve a vivir por primera vez?**

Pruebe una respuesta automatizada, una persona que llena dos roles y los mismos registros bajo diferentes cableados por separado. La fecha todavía necesita evidencia para ambos límites.

Cases.realized Cases.lean 128

Podemos escribir un ejemplo matemático concreto del argumento condicional anterior. Sus premisas encajan entre sí.

Cases.machine Cases.lean 131

Permitir que una máquina responda después de que la persona muere, e incluso una respuesta verdaderamente nueva más tarde, no da ninguna garantía de que la persona estuviera viva de nuevo.

Cases.no\_identification Cases.lean 139

Conserva el experimento completo, la muerte y la nueva respuesta posterior. Una persona puede rellenar tanto la fuente como la publicación, o dos personas pueden rellenarlas por separado.

Cases. same\_records\_different\_gate Cases.lean 148

Mantén los mensajes en cada punto y cambia sólo el cableado. Una persona diferente puede convertirse en la persona a través de la cual debe pasar cada ruta.

Calendar.unique\_time Calendar.lean 19

Después de una muerte, dos fechas diferentes no pueden ser ambos el primer día de vuelta a la vida.

Calendar.interval Calendar.lean 22

Para establecer un primer retorno en un día determinado, descartar la vida en el período intermedio y confirmar la vida en ese día. Juntos estos también son suficientes.

Calendar.third\_iff Calendar.lean 34

Contemos el día de la muerte como primer día. Un primer regreso en el tercer día significa exactamente que la persona sigue muerta en el segundo día y viva en el tercer día.

Calendar.date Calendar.lean 48

Si la persona está muerta en cada día anterior en el intervalo y una nueva respuesta que requiere que esa persona sea verificada en la fecha límite, podemos identificar el primer día de vuelta a la vida.

Calendar.inclusive Calendar.lean 56

Combina la muerte, la ausencia continua de vida en el segundo día, una nueva respuesta en el tercer día y la regla que requiere una respuesta personal en una red. Tenemos un primer retorno en el tercer día y un tiempo de vida después de la muerte.

## 66

**¿Con qué precisión una respuesta fresca fija el día?**

Mantén las respuestas fijas y cambia sólo el calendario de la vida. Encuentra las entradas que deben decir "vivo" y las que pueden permanecer en blanco.

Calendar.dies Calendar.lean 73

Cualquiera que sea la fecha de regreso después del día uno que elijamos para este calendario, el día uno cumple con la definición de estar muerto.

Calendar.when Calendar.lean 76

En un calendario donde la vida se reanuda y continúa desde un día determinado, ese es realmente el primer día de regreso a la vida.

Calendar.test\_at Calendar.lean 84

Si la persona regresa en el momento del envío y envía en el momento de la recepción, la muerte, el habla personal y la transmisión pueden cumplir las condiciones en este tipo de experimento.

Calendar.any\_time Calendar.lean 91

Mantenga la nueva respuesta y todos los datos de envío fijos. La primera vuelta a la vida puede caer en cualquier día después del día uno hasta el día de la respuesta.

Calendar.fixed\_data Calendar.lean 98

La misma respuesta en el tercer día corresponde tanto a una devolución en el segundo día como a una primera devolución en el tercer día.

Calendar.actual\_third Calendar.lean 106

Un ejemplo concreto es la muerte en el primer día, la ausencia de vida en el segundo día, una nueva respuesta en el tercer día y el primer regreso ese mismo día. Estas condiciones pueden mantenerse juntas.

Coverage.sound Coverage.lean 26

"Una persona sólo puede hablar mientras está viva" requiere exactamente que cada momento de habla personal se cuente entre los momentos de la vida.

Coverage.range Coverage.lean 31

Teniendo en cuenta los tiempos que se sabe que están vivos y el rango de vida posible, los calendarios permitidos se encuentran exactamente entre esos límites e incluyen cada día de habla personal.

Coverage.extremes Coverage.lean 38

Siempre que las condiciones tienen una solución, tanto el conjunto más pequeño como el más grande de días vivos dan calendarios válidos.

Coverage.complete Coverage.lean 47

No importa cuántas fechas nombremos, para comprobar si los estados requeridos se mantienen en cada calendario permitido sólo necesitamos comprobar los dos calendarios extremos.

## 67

**¿Hasta dónde podemos extender el registro de actividad?**

Compare preguntar sobre cada intervalo con preguntar muchas veces o incluso infinitamente muchas veces.

Coverage.forced Coverage.lean 57

Sin otras leyes sobre la vida, un día está garantizado para ser un día de vida exactamente cuando el registro existente o el discurso personal confirmado lo requiere.

Coverage.excluded Coverage.lean 61

Cuando las restricciones encajan, la persona debe estar muerta en un día determinado exactamente cuando el rango de vida permitido lo excluye.

Coverage.after\_iff Coverage.lean 65

Para garantizar la vida al menos una vez después de un día determinado, un registro o discurso personal debe obligar al menos un día posterior a ser un día de vida.

Coverage.finite\_limit Coverage.lean 74

Si las garantías independientes y los mensajes personales se detienen en una fecha finita, siempre podemos agregar un día posterior sin vida. La continuación de la vida para siempre sigue sin ser probada.

Sequence.earlier Sequence.lean 15

Cuando los registros anteriores de dos juicios coinciden en todo, podemos mover el corte antes y la diferencia posterior en las respuestas aún permanece.

Sequence.forever Sequence.lean 21

La muerte, la continua ausencia de vida al día siguiente, un papel personal requerido y respuestas genuinamente nuevas cada día desde el tercer día en adelante son suficientes para establecer la vida continua día a día desde el tercer día.

Sequence.past Sequence.lean 46

Un sistema que envía una sola señal en un momento dado en cada ensayo puede operar completamente con la información ya disponible en cada momento.

Sequence.laws Sequence.lean 53

Si todas las pruebas tienen tiempos de señal distintos, esta disposición de una sola señal cumple las condiciones de la red.

Sequence.base Sequence.lean 67

Incluso con una señal por ensayo, podemos tener una fuente común y un puesto inevitable que transmite toda la información.

## 68

**Una corriente continua de respuestas y una vida continua**

Las pruebas diarias desde el tercer día dan la garantía más sólida sobre el tiempo. Para identificar a la persona, aún necesitamos dos registros de permiso superpuestos.

Sequence.voice Sequence.lean 74

Estas pruebas cumplen con la regla del discurso personal si y sólo si cada orador está vivo en cada momento en que esa persona podría hablar.

Sequence.ask Sequence.lean 84

Comparar un ensayo con una señal anterior a uno con una señal posterior. Podemos detectar una nueva diferencia cuando la señal anterior se apaga.

Sequence.repeated Sequence.lean 100

Organice las pruebas de modo que sea posible una señal todos los días a partir del tercer día. Entonces podemos probar nuevas respuestas día a día.

Sequence.achieved Sequence.lean 106

Damos un ejemplo concreto que cumple todas las condiciones de la red con muerte el primer día, sin vida el segundo día y una prueba para nuevas respuestas todos los días a partir del tercer día.

Sequence.intermittence Sequence.lean 120

Incluso una infinidad de nuevas respuestas válidas en los días tres, cinco, siete y así sucesivamente dejan espacio para un día sin vida en el medio.

Identification.utterance Identification.lean 20

Cuando los ensayos difieren solo en un intervalo y los registros anteriores idénticos dan paso a diferentes respuestas nuevas, el correo inevitable en realidad envía algo en ese intervalo en al menos un ensayo.

Identification. earlier\_source Identification.lean 38

En esta red determinista, comprobar que los registros anteriores concuerden en toda la red es equivalente a comprobar solo los registros anteriores en la fuente común.

Identification.listed Identification.lean 46

Si sólo las personas enumeradas pueden enviar mensajes, la persona en el puesto inevitable en el intervalo de la nueva respuesta debe estar en la lista.

Identification.identify Identification.lean 54

Dos intervalos dan nuevas respuestas. Si la misma persona ocupa el mismo puesto y solo hay un candidato en ambas listas de personas elegibles, podemos identificar a esa persona.

## 69

**¿Cómo pueden dos pruebas identificar B?**

Después del argumento general para identificar a una persona, compruebe tres candidatos fijos uno por uno. Una lista nos dice quién es elegible. Todavía tenemos que establecer quién actuó.

Identification.named\_date Identification.lean 63

Usa la red y las dos respuestas para identificar el post común y la persona que lo sostiene. Agregue la muerte confirmada, sin vida en el segundo día y la regla del discurso personal para establecer un primer retorno en el tercer día.

Identification. named\_series Identification.lean 81

También se requiere una prueba para nuevas respuestas en cada intervalo a partir del tercer día. Luego sigue la vida continuada para la misma persona identificada por las dos listas.

Lists.overlap Lists.lean 38

Sólo B puede estar en las listas de personas elegibles en ambos intervalos.

Lists.not\_single Lists.lean 41

Cada lista tiene dos personas elegibles. Ninguna de las listas por sí sola identifica a un candidato único.

Lists.past Lists.lean 46

El experimento de tres personas nunca utiliza información que llega sólo más tarde.

Lists.laws Lists.lean 56

Este diagrama de cableado para tres personas cumple con todas las condiciones para la transmisión.

Lists.pin Lists.lean 69

En este dispositivo, cada vez que un poste humano envía una señal, el cableado identifica el poste B y el tiempo asignado a ese ensayo.

Lists.access Lists.lean 79

Cada salida personal del dispositivo cumple los requisitos de elegibilidad en el momento en que se produce.

Lists.personal Lists.lean 84

Con B a cargo en todo momento, cada salida humana del dispositivo ocurre mientras la persona responsable está viva.

Lists.before Lists.lean 89

En el ejemplo B estaba vivo antes, muerto el primer día y todavía muerto el segundo día.

## 70

**Tomando turnos como un contraejemplo a la definición anterior del tiempo**

Revise el ejemplo de tres personas primero, luego compare el calendario de la vida con el libro anterior. La comparación incluye las interpretaciones anteriores por separado.

Lists.repeated Lists.lean 92

En cada intervalo desde el tercer día en adelante podemos encontrar dos juicios con historias idénticas hasta ese punto y diferentes respuestas después.

Lists.realized Lists.lean 110

En el ejemplo que construimos, encontramos un único primer puesto inevitable e identificamos a B como su titular. Establecemos que B regresa a la vida en el tercer día y permanece vivo en el cuarto día.

Lists.continued Lists.lean 116

El mismo experimento de tres personas también cumple las condiciones para continuar la prueba todos los días. Esto establece la vida continua desde el tercer día en adelante.

Lists.relay Lists.lean 124

Que A y C se turnen. Una persona viva y autorizada aún envía cada mensaje, mientras que B puede permanecer muerto todo el tiempo.

Comparison.exact17 Comparison.lean 28

Bajo la lectura adoptada en el libro anterior, el punto 17 es equivalente a un primer retorno a la vida de acuerdo con la naturaleza humana en el tercer día.

Comparison.transport17 Comparison.lean 36

Una vez que coincidamos la persona y el día de la muerte explícitamente, el punto 17 en el libro anterior y el primer regreso en el tercer día en el nuevo calendario se implican entre sí.

Comparison.pattern17 Comparison.lean 41

El libro anterior ya requiere la vida para continuar. Una vez que el punto 17 se sostiene, eso resuelve el estado de cada día después de la muerte.

Comparison.projection Comparison.lean 56

Compare el calendario de la vida con el día de la muerte. Cualquier calendario que se ajuste a la partida 17 también puede ajustar un ejemplo del libro anterior donde se ajustan las 31 partidas. Este resultado se refiere sólo a esa columna.

Comparison.instantiates Comparison.lean 68

El ejemplo con vida continuada desde el tercer día coincide con la columna de tiempo de un modelo en el libro anterior que cumple con los 31 elementos.

## 71

**Comparación con el apartado 17 del volumen anterior**

Sólo revisa el calendario de la vida desde el día de la muerte. Todavía necesitamos suministrar las otras condiciones del libro anterior por separado.

Comparison.never Comparison.lean 73

El calendario sin regreso a la vida no puede encajar en el punto 17 del libro anterior.

Comparison.old\_independent Comparison.lean 77

El mismo mensaje grabado y la misma persona pueden caber en dos calendarios. Uno coincide con la columna de tiempo del ejemplo anterior completo. El otro falla incluso en el punto 17.

Comparison. fresh\_independent Comparison.lean 87

Incluso cuando se establece una nueva respuesta y un verdadero retorno a la vida después de la muerte, la primera fecha puede variar. Un calendario cumple las condiciones de tiempo anteriores y otro no las cumple.

Comparison.alternative Comparison.lean 102

Una vez que coincidamos con la persona y la hora, confirma la ausencia de vida en el segundo día y una nueva respuesta personal en el tercer día. El punto 17 sigue en la lectura anterior.

Comparison.nonvacuous Comparison.lean 111

Un conjunto válido de datos realmente cumple con esos requisitos adicionales juntos. La conclusión se mantiene sin ninguna contradicción entre las condiciones.

Comparison.complete\_time Comparison.lean 121

Con nuevas respuestas todos los días y los demás requisitos establecidos, el calendario puede ajustarse a un modelo anterior completo. El ejemplo anterior sigue suministrando las otras columnas.

Comparison.gaps\_matter Comparison.lean 132

Incluso con una primera respuesta en el tercer día, el calendario con brechas entre días alternos de respuestas no cumple el requisito anterior de continuidad. No puede encajar en la lectura completa del punto 17.

Comparison.read\_day Comparison.lean 143

Elige cualquier fecha de inicio y persona. Con una coincidencia genuina entre los calendarios, podemos comprobar la afirmación sobre el primer regreso a través de ellos.

## 72

**De vuelta a la suposición de que algo existe**

En cualquier dominio no vacío podemos llenar dos calendarios opuestos de la vida si las otras condiciones matemáticas dejan el calendario libre.

Comparison.named\_route Comparison.lean 150

Dejamos abierto qué papel es decisivo. De la red, de las dos listas de cualificaciones y de la nueva respuesta, se deduce quién asume la tarea y que la primera recuperación se produce al tercer día. Identificar a esta persona con la persona del volumen anterior requiere un argumento separado.

Comparison.three\_people Comparison.lean 161

El ejemplo con tres personas da un calendario consistente con el punto 17 del volumen anterior. Las fechas se alinean. Todavía tenemos que establecer que la persona en el experimento es el Jesús histórico.

Comparison.no\_name\_rescues Comparison.lean 171

En un ejemplo en el que nadie vuelve a vivir después de la muerte, ni siquiera elegir nombres y fechas libremente después puede darnos una coincidencia con el punto 17.

Comparison.necessary\_part Comparison.lean 186

Si el calendario de muerte y vida de una persona encaja con un modelo completo del volumen anterior, también encaja con el ítem 17 de ese modelo.

Comparison.arbitrary\_name Comparison.lean 197

Elige cualquier candidato. Podemos hacer que dos calendarios coincidan durante el segundo día. Después de eso, uno coincide con la columna de tiempo del ejemplo anterior completo y el otro falla el punto 17 para todos.

Comparison.free\_background Comparison.lean 216

Cualquier fondo adicional con un ejemplo no vacío que deje el calendario de la vida libre aún permite esas dos terminaciones opuestas.

Comparison. from\_bare\_existence Comparison.lean 224

Un dominio no vacío por sí solo no garantiza que alguien muera y regrese como lo requiere el punto 17 ni descarta un calendario que se ajuste al ejemplo anterior completo.

Páginas · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[La estructura interna de la existencia](book-3-1.md#1)

[Guía de lectura](README.md) · [Leer juntos (5)](lessons.md) · [Pasajes de la Biblia (66)](scripture.md) · [Preguntas bíblicas (265)](questions.md) · [Premisas (144)](premises.md) · [Conclusiones (49)](claims.md)
