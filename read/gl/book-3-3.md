# Credo · 3 · A estrutura interior da existencia · 81–92

[Guía de lectura](README.md) · [Ler xuntos (5)](lessons.md) · [Pasaxes da Biblia (66)](scripture.md) · [Preguntas da Biblia (265)](questions.md) · [O que supomos (144)](premises.md) · [O que podemos concluír (49)](claims.md)

Galego · [English](../en/book-3-3.md) · [简体中文](../zh-Hans/book-3-3.md) · [Índice de linguas](../../LANGUAGES.md)

> Esta tradución foi feita por un ordenador e pode conter erros. Compara esta tradución co orixinal antes de ensinar a partir dela. O texto en inglés aparece onde falta unha tradución.

Esta edición de lectura segue os números de páxina orixinais. Comprobe o orixinal para diagramas, fórmulas e experimentos.

Páxinas · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[81](#81) · [82](#82) · [83](#83) · [84](#84) · [85](#85) · [86](#86) · [87](#87) · [88](#88) · [89](#89) · [90](#90) · [91](#91) · [92](#92)

## 81

**Exclusión de mostras imposibles**

As premisas fortes poden ser imposíbeis de cumprir. Tamén comprobamos que polo menos unha máquina poida producir estas lecturas.

Evidence.sample\_of\_pattern Evidence.lean 11

Tome calquera calendario completo que permaneza si para sempre despois da recuperación. Cada parte finita desde o principio cumpre os requisitos de observación correspondentes.

Evidence.possible Evidence.lean 14

Para k e m positivos, o límite máis pequeno que permite a mostra é k máis o menor de m e 2.

Evidence.useful Evidence.lean 28

Para que a mostra sexa posible e para garantir a recuperación permanente, o límite debe ser polo menos k + 2 e estritamente menor que k + m.

Evidence.least\_days Evidence.lean 33

Supoñamos que o límite superior coñecido n é polo menos k máis 2. A serie máis curta de respostas que dan unha garantía é exactamente n menos k máis 1 días.

Evidence.every\_cut Evidence.lean 48

Por máis que veamos respostas positivas consecutivas, mentres se permitan estados k máis m, aínda temos un contraexemplo para a garantía.

Evidence.four Evidence.lean 53

Con catro estados, tanto as corridas de dous como de tres días do si son posibles. Só a máis longa garante a permanencia.

## 82

**Un reloxo de números enteiros que podemos executar cara atrás**

O reloxo engade un a cada paso. Fixe o cero e preserva o paso e o punto de partida. Só queda a función de identidade. Aínda podemos cambiar o test para ler o reloxo.

Shift.reversible Shift.lean 16

Engadir un en cada paso na liña enteira nunca funde estados e cada posición ten un predecesor.

Shift.forwards Shift.lean 19

Comeza en cero na liña de números enteiros e engade un cada día. O número do día coincide co número enteiro alcanzado.

Shift.unbounded Shift.lean 26

O reloxo de números enteiros visita un estado fresco para sempre. Ningún límite finito cobre os seus estados alcanzables.

Shift.commutant Shift.lean 32

Cada función do reloxo enteiro a si mesma que conserva o seu paso desvía toda a liña por unha distancia fixa.

Shift.rigid Shift.lean 55

Se tamén manter o cero fixo, mesmo o desprazamento debe ser cero. Cada punto queda onde está.

Shift.without\_origin Shift.lean 60

Sen un punto de partida designado, unha propiedade inalterada baixo cada renome que preserva pasos dá a mesma resposta en calquera dos dous puntos.

Shift.template Shift.lean 70

Un reloxo de número enteiro e un ensaio fixo poden producir unha interrupción de calquera duración escollida seguida dun si permanente.

Shift.alternative Shift.lean 77

Outra proba concorda ao longo do pasado infinito ata o último día de interrupción e despois nunca di que si de novo.

Shift.any\_horizon Shift.lean 91

Escolle calquera último día de observación. Sempre podemos cambiar a unha proba que concorda durante todo o día e desaparece inmediatamente despois.

Shift.unforced Shift.lean 103

Fixe o reloxo enteiro e o punto de partida. Cambiando só a proba pode producir calquera calendario a partir de cero.

## 83

**Información oculta ao comezo**

Utilice o mesmo paso reversible e o mesmo ensaio fixo. Esta vez o estado inicial contén un interruptor que as lecturas anteriores aínda non revelaron.

Hidden.orbit Hidden.lean 18

Nun estado que inclúe un interruptor, un paso cambia só o tempo. O interruptor queda posto.

Hidden.reversible Hidden.lean 20

Mesmo co interruptor incluído no estado completo, aínda podemos rastrexar cada paso cara atrás.

Hidden.state\_at Hidden.lean 25

Comeza co interruptor nunha posición. Despois de calquera número de días chegamos á data correspondente co interruptor sen cambios.

Hidden.twin Hidden.lean 33

Ambos axustes de interruptor coinciden no pasado ata o último día de interrupción. Despois, un dá un si permanente e o outro nunca dá un si de novo.

Hidden.both\_gaps Hidden.lean 50

Ambos puntos de partida realmente se encaixan no si inicial e na seguinte interrupción. As premisas son consistentes.

Hidden.two\_outcomes Hidden.lean 54

Baixo a mesma regra e proba, un punto de partida finalmente dá si para sempre mentres que o outro nunca dá outro si.

Hidden.same\_full\_state Hidden.lean 61

Se os estados completos en dous momentos coinciden, as lecturas despois de calquera número igual de pasos adicionais tamén coinciden.

Hidden.externally\_distinct Hidden.lean 67

Ningunha tradución pode preservar tanto o paso diario como a lectura, levando o primeiro punto de partida ao segundo.

## 84

**Un límite inferior nos dous camiños combinados**

Un calendario recupera permanentemente no tempo. Outro acepta a través do corte pero máis tarde non coincide. Contar todos os estados distintos visitados polos dous camiños xuntos.

Diverge.mismatch Diverge.lean 16

Se dous rexistros nunha máquina comezan iguais, unha ranura escura anterior non pode compartir o seu estado cunha ranura posterior observada no outro camiño. Para a ranura inicial, comproba a seguinte lectura tamén.

Diverge.bad\_segment Diverge.lean 34

No camiño que fallará máis tarde, cada estado desde cero ata pero excluíndo o último si coñecido debe ser distinto.

Diverge.aligned Diverge.lean 41

Se os camiños se cruzan en momentos coincidentes ou o camiño que falla uníuse ao tramo permanente do outro camiño demasiado cedo, non poden diverxer como se require.

Diverge.apart Diverge.lean 53

Ningún dos primeiros estados k + 2 no camiño da recuperación permanente pode ser compartido cos primeiros estados k + m no outro camiño.

Diverge.cost Diverge.lean 63

Engade os dous conxuntos de estados disxuntos. Unha máquina debe ter espazo para polo menos dúas veces k máis m máis 2 estados.

## 85

**Pode unha mesma máquina acomodar dous futuros?**

A mesma liña cun punto final, dous puntos de partida e un conxunto de lecturas. Visto que hai polo menos un sinal de recuperación, importa.

Common.offset Common.lean 17

Deixe que dous punteiros sigan a mesma liña recta. O punteiro principal comeza na ranura k máis m e para na última ranura.

Common.persistent Common.lean 27

Desde o punto de partida principal obtense exactamente k puntos escuros seguidos por luz permanente.

Common.early Common.lean 36

Desde o punto de partida de trailing as lecturas poden coincidir co primeiro camiño en toda a mostra, sempre que xa observemos algunha recuperación.

Common.extinguished Common.lean 45

Un intervalo despois da última observación, o punteiro de rastrexo dá un novo non.

Common.witness Common.lean 53

Baixo a mesma regra e lecturas, estes dous puntos de partida realmente dan o desacordo necesario.

Common.budget Common.lean 62

Unha liña con dúas veces k máis m máis 2 estados ten espazo para ambos os camiños.

Common.sharp Common.lean 72

Unha vez que observamos a recuperación, unha máquina compartida pode producir este desacordo exactamente cando ten polo menos dúas veces k máis m máis 2 estados.

Common.against\_known Common.lean 78

Supoñamos que un punto de partida dá recuperación permanente e o número total de estados cae por baixo do limiar de desacordo. Outro punto de partida que coincida coa mostra debe coincidir tamén co calendario completo.

Common.seven\_or\_eight Common.lean 85

Despois de dous días de non seguidos por dous días de si, sete estados compartidos non poden acomodar ambos futuros. Oito poden.

## 86

**Cando aínda temos que ver unha única recuperación**

Trata m igual a cero por separado. A construción na páxina anterior precisa un m positivo.

Before.disjoint Before.lean 9

Antes de vermos calquera recuperación, as dúas primeiras ranuras do outro camiño tamén non poden compartir os primeiros estados k máis 2 necesarios polo camiño permanente.

Before.cost Before.lean 32

Contar os dous puntos de partida xuntos. Esta ambigüidade leva polo menos k máis 4 estados completos.

Before.on\_time Before.lean 62

No exemplo adicional, comezando en cero leva-nos ao punto final no tempo e deixa-nos alí.

Before.waits Before.lean 72

O segundo punteiro comeza na ranura k máis 2 e primeiro móvese a unha ranura de espera especial.

Before.range Before.lean 77

Se nunca se libera, o segundo punteiro permanece na ranura de espera desde o primeiro paso en diante.

Before.later Before.lean 87

Se se libera, o segundo punteiro únese ao camiño orixinal ao punto final un paso máis tarde.

Before.different Before.lean 98

Os dous parámetros para a liberación dan ao segundo punteiro ou non máis respostas de si ou un retorno un día máis tarde do previsto.

Before.witness Before.lean 110

Ambos exemplos de desacordo, un día de atraso e sen retorno en absoluto, usan só k máis 4 estados.

Before.zero\_boundary Before.lean 139

Antes de ver calquera recuperación, o límite inferior exacto para un modelo con desacordo é k máis 4.

Before.all\_lengths Before.lean 147

Antes do primeiro novo si, o límite inferior é k máis 4. Despois de ver un novo si, convértese en dúas veces k máis m máis 2.

## 87

**Cada lectura a partir de agora**

Unha máquina ten un punto de partida, un paso e unha proba para ler. Dous estados son distinguibles se dan lecturas diferentes nalgún día futuro.

Observer.suffix Observer.lean 27

Comezar a gravar de novo no estado alcanzado despois de n pasos. Leemos a parte do rexistro orixinal desde o lugar n en diante.

Observer.shift Observer.lean 32

Déixase un paso dun estado dado e comeza a ler. Isto elimina exactamente a primeira entrada do rexistro orixinal.

Observer.preserves Observer.lean 38

Unha tradución que conserva pasos e lecturas tamén conserva todas as lecturas futuras de cada estado.

Observer.agreement Observer.lean 44

Coincide tamén cos puntos de partida e coinciden os calendarios completos antes e despois da tradución.

Observer.route Observer.lean 48

Unha tradución que conserva o comezo e o paso coincide cos estados completos que ambos lados visitan cada día.

Observer.one\_route Observer.lean 52

Se cada estado é alcanzable desde o comezo, como máximo unha tradución pode preservar o punto de partida, o paso e as lecturas.

Observer.into\_reduced Observer.lean 58

Supoñamos que todos os estados de ambos os lados son alcanzables e o futuro distingue os estados do lado receptor. Os rexistros idénticos dan unha tradución única que abarca todo ese sistema.

## 88

**Como podemos eliminar diferenzas que non se vexan?**

Substituír cada estado co rexistro futuro completo a partir de aí. Os rexistros distintos dan o número mínimo de estados distinguibles que necesitamos, aínda que algúns estados internos poden permanecer ocultos.

Minimal.reconstruction Minimal.lean 10

Dúas máquinas con todos os estados redundantes eliminados dan o mesmo rexistro exactamente cando hai unha coincidencia única das súas estruturas enteiras.

Minimal.path Minimal.lean 34

Tome as partes restantes dun calendario como estados. Despois de n pasos temos a parte que comeza no slot n.

Minimal.actual Minimal.lean 44

Unha máquina construída a partir das partes restantes, lé o calendario orixinal día a día.

Minimal.reduced Minimal.lean 50

Cada unha destas partes é accesible, e calquera dúas partes distintas dan diferentes lecturas nalgún momento.

Minimal.compress Minimal.lean 62

Se cada estado da máquina orixinal é alcanzable, hai unha forma única de mapealo na máquina mantendo só continuidades distinguibles.

Minimal.tails Minimal.lean 67

A máquina reducida ten como máximo n estados exactamente cando dúas das primeiras n máis 1 continuacións coinciden.

Minimal.lower Minimal.lean 74

Cada límite superior dos estados alcanzables dunha máquina que produce o mesmo calendario debe cubrir a conta de estados da máquina reducida.

Minimal.exact\_memory Minimal.lean 79

Podemos producir o calendario con no máximo n estados? Só temos que comprobar se a máquina estándar construída a partir das posibles continuacións encaixa dentro dese límite.

Minimal.price Minimal.lean 86

Para a recuperación permanente despois de k slots escuras consecutivas con k positivo, a máquina reducida necesita exactamente k máis 2 estados.

Minimal.invisible Minimal.lean 95

O mesmo calendario pode vir dunha serie finita de pasos ou dun reloxo de números enteiros que visita novas posicións para sempre.

## 89

**Que indicio de identidade nos pode dar o calendario?**

A primeira posición xa foi identificada de forma independente. Ao buscar o segundo, distingue entre probar só unha mostra finita e saber de antemán que alguén encaixa no calendario completo.

Identify.source Identify.lean 14

Se a correspondencia coñecida para a primeira persoa debe permanecer fixa, a fonte dunha segunda posición distinta debe ser unha persoa cualificada diferente.

Identify.one\_match Identify.lean 19

Con tres de cada lado e o primeiro xa identificado, o partido é único cando só un dos outros dous se cualifica.

Identify.detect Identify.lean 48

Cando cada camiño usa menos estados que o limiar de observación, un candidato que pasa a mostra é equivalente a unha correspondencia única que se adapta ao calendario completo.

Identify.known\_source Identify.lean 56

Supoñamos que xa sabemos exactamente que unha persoa encaixa no calendario completo e os dous xuntos teñen moi poucos estados para ocultar un desacordo. Entón só esa persoa pode pasar a mostra.

Identify.zero\_known Identify.lean 63

Se aínda non vimos a recuperación pero aínda sabemos exactamente que unha persoa se adapta, unha conta combinada por baixo de k máis 4 estados tamén nos permite identificar esa persoa da mostra.

Recognition.fits Recognition.lean 16

Dálle aos dous candidatos puntos de partida no mesmo sistema. Agora podemos usar o límite combinado para dous camiños no exemplo de tres persoas.

Recognition.distinguishes Recognition.lean 25

Nun par de camiños que diverxen, exactamente unha persoa encaixa no calendario completo, pero a mostra finita non pode identificar esa persoa de forma única.

Recognition.sharp Recognition.lean 39

Se sabemos exactamente que unha persoa encaixa no rexistro completo, o estado preciso que garante a identificación por observacións finitas depende de se xa vimos a primeira recuperación.

Recognition.demo\_small Recognition.lean 58

Na demostración, o camiño desde o punto de partida de calquera persoa visita como máximo catro estados completos.

Recognition.demo\_sample Recognition.lean 68

Só unha das outras dúas persoas da manifestación di non nos dous primeiros días e si do terceiro ao quinto día.

Recognition. demo\_identifies Recognition.lean 75

Neste exemplo, dada a primeira persoa e unha segunda posición distinta, a mostra finita determina unha única táboa válida de coincidencias.

## 90

**A operación orixinal no volume anterior e na partida 8**

As comparacións a continuación importan os dous primeiros libros por separado. Aquí comparamos a operación de valor único neste libro co sistema xerador anterior e preguntamos se a operación soa pode resolver tres nomes.

Calibration.number Comparison.lean 14

Os dous libros expresan "exactamente tres persoas" de forma diferente. A comprobación de cada parte mostra que as expresións son equivalentes.

Calibration.generation Comparison.lean 23

As condicións de reflexión e xeración do libro anterior son suficientes para que a súa operación de emparexamento cumpra os requisitos deste libro para intercambios e renomeacións arbitrarias.

Calibration.all\_choices Comparison.lean 37

Toma a operación deste libro e escolle dúas persoas distintas como punto de partida e a súa contraparte. Podemos completar un sistema que cumpra as condicións da xeración anterior.

Calibration.forget\_origin Comparison.lean 50

Con máis dunha persoa, deixa de lado o punto de partida e a reflexión anteriores. As condicións da operación restante son exactamente as nosas dúas regras.

Calibration.built\_in Comparison.lean 60

A interpretación anterior inclúe as condicións de xeración por definición. A operación que realiza automaticamente cumpre as novas regras.

Calibration.eight Comparison.lean 63

O punto 8 do libro anterior di que o Pai, Xesús e o Espírito Santo son distintos e xuntos representan a todas as tres persoas en vista.

Calibration.named\_points Comparison.lean 67

Baixo os papeis dados no punto 8, aplicando a operación orixinal ao Pai e a Xesús dá a persoa restante.

Calibration.every\_eighth Comparison.lean 76

Unha vez que especificamos que dúas persoas no novo modelo corresponden ao Pai e a Xesús, a terceira correspondencia e toda a mesa son únicas.

Calibration.no\_second Comparison.lean 82

Identifica só o pai e dúas coincidencias conservan toda a operación. Un deles identifica a unha persoa dada con Xesús e o outro non.

## 91

**As lecturas diarias no punto 17**

Compare a columna que rexistra a vida humana desde o día da morte no modelo anterior. A súa interpretación xa require que a vida continúe despois da recuperación.

Calibration.Days.clock Comparison.lean 100

Conta o día da morte como o día un. Engade un si inicial ao antigo rexistro con si desde o terceiro día en adiante para obter o novo patrón.

Calibration. Days.projection Comparison.lean 115

Na columna consistente tanto co punto 17 do volume anterior como co modelo de todos os 31 puntos, engadindo o si inicial dá unha serie ininterrompida de respostas si que comezan precisamente o terceiro día.

Calibration. Days.admissible Comparison.lean 121

Algúns test fixos poden coincidir cunha columna do calendario do modelo anterior xunto co día cero exactamente cando o estado completo do día dous nunca se repite.

Calibration.Days.same\_law Comparison.lean 128

A condición de que os dous primeiros días de non sexan posibles, a regra fixa non pode obrigar a todos os ensaios permitidos a encaixar no calendario do punto 17.

Calibration. Days.reversible\_needs\_infinity Comparison.lean 133

Se un paso nunca combina estados e obtemos o calendario incluíndo o día cero e o punto 17, ningún límite superior finito pode cubrir os estados.

Calibration. Days.hidden\_state Comparison.lean 139

Baixo a mesma regra e o mesmo ensaio, dous ajustes de interruptores dan rexistros anteriores idénticos. Un coincide co calendario dun modelo que cumpre os 31 elementos. O outro non chega nin ao calendario do punto 17.

Calibration.Days.enough Comparison.lean 148

Con no máximo catro estados, pasar a mostra ao día cinco dános un modelo de todos os 31 elementos que coinciden con esta columna.

Calibration. Days.insufficient Comparison.lean 152

O cadrado de catro posicións coa luz acesa nos días tres e catro non pode caber no calendario completo do anterior punto 17.

Calibration. Days.arbitrary\_length Comparison.lean 160

Sen estar ligado a estados, calquera serie finita de respostas si observadas permite dúas continuacións. Un coincide coa columna e outro non coincide.

## 92

**Comparando identidade e calendario xuntos**

Aínda comparamos só unha identidade e unha columna do calendario. O modelo anterior cumpre os 31 elementos. Outros datos que coincidan con esas dúas características aínda precisan bases independentes para todos os 31.

Calibration.Joint.dated Comparison.lean 182

Para un modelo anterior que xa cumpre o punto 17, este patrón de calendario do libro é equivalente a un si no día cero e un acordo día a día desde a morte en adiante.

Calibration. Joint.coordinate Comparison.lean 188

Unha vez que fixemos as condicións do calendario anterior, comparando a primeira persoa e as lecturas diarias é equivalente á condición do novo proxecto para combinar dúas posicións.

Calibration. Joint.identification Comparison.lean 195

Se o modelo anterior cumpre os 31 elementos e cada camiño visita como máximo catro estados, un candidato único que pasa a mostra dá exactamente unha forma de coincidir a identidade usando esa columna.

Calibration. Joint.actual\_example Comparison.lean 201

Entre os modelos anteriores que compilamos, un ten unha correspondencia única coa nosa demostración na primeira persoa e unha columna do calendario.

Calibration. Joint.same\_record Comparison.lean 210

Cambiar o interruptor oculto do candidato escollido. O rexistro de todos durante o segundo día permanece o mesmo.

Calibration.Joint.detected Comparison.lean 222

Con unha de tres persoas xa correspondida á primeira, activar o interruptor doutra persoa pode dar unha correspondencia única a esas dúas pezas de información no modelo anterior.

Calibration.Joint.nobody Comparison.lean 236

Co interruptor apagado, o calendario desde a morte en adiante fallará o punto 17 do libro anterior para cada persoa que puidésemos escoller.

Calibration. Joint.all\_structure Comparison.lean 241

Manten a operación de tres persoas, a primeira persoa, a regra, a proba e os dous primeiros días fixos. Unha diferenza no terceiro día pode deixar a un lado con unha única coincidencia e o outro sen ningunha.

Páxinas · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[Algunhas suposicións e doutrina cristiá](book-4-1.md#1)

[Guía de lectura](README.md) · [Ler xuntos (5)](lessons.md) · [Pasaxes da Biblia (66)](scripture.md) · [Preguntas da Biblia (265)](questions.md) · [O que supomos (144)](premises.md) · [O que podemos concluír (49)](claims.md)
