# Credo · 3 · A estrutura interior da existencia · 41–80

[Guía de lectura](README.md) · [Ler xuntos (5)](lessons.md) · [Pasaxes da Biblia (66)](scripture.md) · [Preguntas da Biblia (265)](questions.md) · [O que supomos (144)](premises.md) · [O que podemos concluír (49)](claims.md)

Galego · [English](../en/book-3-2.md) · [简体中文](../zh-Hans/book-3-2.md) · [Índice de linguas](../../LANGUAGES.md)

> Esta tradución foi feita por un ordenador e pode conter erros. Compara esta tradución co orixinal antes de ensinar a partir dela. O texto en inglés aparece onde falta unha tradución.

Esta edición de lectura segue os números de páxina orixinais. Comprobe o orixinal para diagramas, fórmulas e experimentos.

Páxinas · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72) · [73](#73) · [74](#74) · [75](#75) · [76](#76) · [77](#77) · [78](#78) · [79](#79) · [80](#80)

## 41

**Canto pequena pode ser unha soa máquina?**

Agora a pregunta é máis estrita que no exemplo do cadrado. Ambos futuros deben usar unha máquina cos mesmos pasos, luz e táboa de estados. Só o punto de partida pode diferir.

Chama a ruta con luz permanente despois de k espazos escuros A. Despois da mesma interrupción, B tamén permanece iluminado durante m espazos, pero escurece máis tarde. Tanto k como m son positivos. Contar os distintos estados que os dous camiños visitan xuntos.

Aquí temos dúas respostas non seguidas por dúas respostas si. A necesita polo menos catro estados. B precisa catro espazos máis que non pode compartir con A. As cores coincidentes só mostran que as lecturas do día coinciden.

**Por que poden compartir tan poucos espazos?**

A ten k máis 2 estados diferentes desde a ranura cero ata o primeiro retorno da luz. B precisa k máis m máis desde a ranura cero ata a ranura antes da última luz observada. Mesmo o estado inicial non pode repetirse antes. Se non, a ranura escura despois da saída caería dentro do tramo iluminado.

Os dous conxuntos tampouco se poden sobrepor. Diferentes espazos escuros están a diferentes distancias da primeira luz. A luz de apertura é seguida pola escuridade, mentres que a luz permanente nunca o é. Se os dous camiños se atopan ao mesmo tempo, o seu futuro coincidiría para sempre e B nunca volvería a escurecer.

Engade os dous conxuntos de ranuras que non podemos reutilizar. Isto dá o número mínimo de estados para unha máquina para acomodar ambos camiños.

<code dir="ltr">Limite inferior = (k + 2) + (k + m) = 2k + m + 2</code>

Con k e m ambos 2 obtemos 8. O resultado anterior de 4 foi para un único camiño. Aquí contamos ambos os camiños nun sistema con dous posibles puntos de partida.

## 42

**Probe unha liña recta de oito células**

Son oitenta estados suficientes? Arranxaos nunha liña de esquerda a dereita. Mover un lugar á dereita sempre que sexa posible e permanecer no extremo máis lonxe unha vez que o alcanza.

A comeza en 4 e B en 0. A lectura baixo cada ranura está fixada. A chega primeiro ao final. B atravesará outro tramo de escuridade.

| Día | Cero | Un | Dous | Tres | Catro | Cinco |
| --- | --- | --- | --- | --- | --- | --- |
| Posición de A | 4 | 5 | 6 | 7 | 7 | 7 |
| Posición de B | 0 | 1 | 2 | 3 | 4 | 5 |
| Luz para A | En | Desligado | Desligado | En | En | En |
| Luz para B | En | Desligado | Desligado | En | En | Desligado |

**Onde os dous punteiros son diferentes**

A queda no final desde o terceiro día. No cuarto día B chega ao punto de partida de A, aínda iluminado. Un paso máis tarde B chega á primeira ranura escura de A. B tamén acabará por parar nun lugar iluminado, pero ese día escuro xa desprende que non volva ser escuro desde o terceiro día.

Despois de dúas respostas non e dúas respostas si, pode a resposta permanecer si para sempre? Para permitir que dous puntos de partida nunha máquina discordan, sete estados son insuficientes e oito son suficientes.

<code dir="ltr">Limitar os dous camiños a 7 estados e o desacordo é imposible. Permitir 8 e podemos escribir unha táboa completa.</code>

## 43

**O caso de fronteira que nos equivocamos**

E se fixemos o número de días de luz observados en cero? Temos que facer máis que cambiar a fórmula. Aquí é exactamente onde a nosa primeira liña recta falla.

No último deseño B alcanza o punto de partida As no último día de luz observado. Pero se as nosas observacións paran no día dous, non vimos luz despois da interrupción. Levar B ao punto de partida iluminado de A ese día daría a lectura errónea para o último buraco escuro.

**Engadir dous estados**

A still pasa por catro estados, unha luz, dúas ranuras escuras e unha luz permanente. Dádelle a B un arranque iluminado e un espazo de espera escuro. B entra no primeiro día e pode quedar alí no segundo. Deixar B alí para sempre e a luz nunca volverá. Noutra versión, B entra no primeiro espazo escuro de A no día dous e recupera un día despois de A.

| Última observación | Lecturas de iluminación observadas despois da recuperación | Total mínimo que permite dúas continuacións |
| --- | --- | --- |
| Segundo día | 0 | 6 estados |
| Día tres | 1 | 7 estados |
| Día catro | 2 | 8 estados |

Ata que se observe a recuperación, B non pode compartir as súas dúas primeiras posicións co conxunto mínimo que A necesita. Dúas posicións adicionais son suficientes.

<code dir="ltr">Cando m = 0, o límite inferior é k + 4. Utilizar 2k + m + 2 só cando m sexa maior que 0.</code>

Con k igual a 2, mesmo a fórmula errada dá 6. Proba unha interrupción de tres días e a antiga fórmula dá 8 mentres que a nova construción só precisa 7. A resposta correcta a un exemplo aínda require unha proba.

## 44

**Que podemos reconstruír a partir dun diario completo?**

Imaxínase que realmente temos o rexistro desde o primeiro día, estendéndose infinitamente no futuro. Poderíamos agora identificar o estado completo detrás de cada día?

Para cada día, recorte ese día e todo o rexistro que o segue. Se dous destes tramos coinciden de principio a fin, ningún ensaio baseado en futuras lecturas desta luz pode distinguir eses dous momentos. Contádeo como un estado observable.

Ler o mesmo calendario desde diferentes posicións. As catro primeiras continuacións distintas son diferentes entre si. Despois só vemos a mesma luz ininterrompida.

**Construír unha máquina a partir do diario**

Trata cada continuación distinta como un estado. Le a luz da primeira entrada e dá un paso soltando esa entrada. Comeza co diario completo. A máquina dános as lecturas orixinais día a día. Cada estado é alcanzable e calquera dous estados distintos eventualmente dan lecturas diferentes.

Eliminar os estados inalcanzables de ambas máquinas e combinar os estados que nunca poderemos diferenciar. O mesmo rexistro completo dá unha correspondencia única de todos os seus estados.

<code dir="ltr">Calendarios completos idénticos ⇔ As dúas máquinas reducidas só se diferencian por un cambio de nome</code>

As diferenzas internas ocultas poden permanecer. A máquina máis pequena coa luz acesa desde o terceiro día ten exactamente catro estados. O reloxo de números enteiros dá o mesmo calendario con infinitos estados.

## 45

**Identificar a segunda persoa a partir dun rexistro finito**

Unir os dous argumentos. Temos tres candidatos. Información independente xa identificou o primeiro. Pode unha serie de rexistros deixar só un camiño para coincidir cos outros dous?

**Proba un exemplo de traballo**

Supoñamos que cada persoa visita como máximo catro estados completos. O segundo papel require luz no punto cero, dous puntos escuros seguidos e luz permanente despois diso. Só temos as lecturas finitas abaixo.

| Candidato | Cero | Un | Dous | Tres | Catro | Cinco |
| --- | --- | --- | --- | --- | --- | --- |
| B | En | Desligado | Desligado | En | En | En |
| C | En | En | En | En | En | En |

B comeza en cero nun contador de catro posicións. C comeza no extremo dereito. O rexistro de B cumpre o limiar da páxina 37. As mostras e o límite superior xa implican que B permanecerá iluminado, polo que non temos que asumir isto de antemán. C falla o primeiro día. B é, polo tanto, o único candidato para o segundo posto.

Supoñamos que o límite de estado en cada camiño é inferior á suma dos días escuros e os días iluminados que vimos desde entón. Exactamente unha persoa que pasa a proba finita é entón equivalente a unha única correspondencia completa de roles e calendarios.

<code dir="ltr">A primeira persoa é coñecida e a segunda identificada de forma única ⇒ A terceira tamén está determinada</code>

**Manteña unha pregunta separada en mente**

Se xa sabemos exactamente que unha persoa encaixa no calendario completo, podemos usar o límite en dous camiños xuntos para preguntar se un rexistro finito identifica a esa persoa. Non podemos usar ese argumento para establecer que calquera se encaixa. O exemplo anterior funciona sen asumir que alguén se encaixa.

Esta etapa identifica un candidato que cumpre as condicións especificadas. Aínda necesitamos razóns para que este calendario describa a Cristo e evidencia para un límite en estados na historia real.

## 46

**Comparación coa partida 8 do volume anterior**

Só agora desbloqueamos o código anterior. Os números proceden das afirmacións do estudo distinguidas neste proxecto. Aquí comparamos só a estrutura de tres persoas no punto 8. O credo completo esixiría moito máis.

O volume anterior comeza cun punto, un reflexo que volve ao punto de partida cando se aplica dúas veces, e unha operación en pares. Todos os membros deben ser alcanzables desde o punto de partida destas operacións. Aquí derivamos unha táboa de forma independente esixindo que o orden non faga diferenza e que o traballo de renomeamento sexa consistente.

**Ata onde podemos coincidir os dous puntos de partida?**

As regras para xerar a estrutura no volume anterior implican que a súa operación de emparexamento cumpre os nosos requisitos aquí. Por outra banda, dada a táboa neste volume, elixe calquera dous membros distintos como punto de partida e o seu reflexo. Podemos entón completar esta parte da estrutura anterior. Aínda temos unha opción de punto de partida.

| Que implica o punto 8? | O que pode facer a nova proba |
| --- | --- |
| O Pai, Xesús e o Espírito Santo son distintos e xuntos esgotan os tres | Aceptar o anterior e podemos tomar estes tres como un grupo. Unha vez que nomeamos dúas persoas da táboa, o que queda está fixado. |
| Tres persoas comparten unha esencia | Un rexistro compartido de aparicións por si só non pode explicar a esencia. Aínda non derivamos este paso. |
| A necesidade e a perfección desta esencia | Estes tamén usan as lecturas anteriores de necesidade e perfección. A nova operación deixalas abertas. |

Mesmo se coincidimos A co pai, B e C poden cambiar de lugar mentres conservan toda a táboa. Interpretar o resultado dun emparexamento como a orixe dunha persoa engade un significado ausente da táboa.

## 47

**Que columna comparamos para o item 17?**

"O Señor resucitou o terceiro día" é unha confesión cun tema, un evento e un tempo. Para unha comparación precisa, toma só unha columna do modelo antigo, o rexistro de se esa mesma persoa estaba viva segundo a súa natureza humana.

**Que requería o modelo anterior?**

Na narración anterior a persoa está morta o día da morte. Se está vivo nalgún día posterior, a persoa tamén está viva ao día seguinte. Aplica esa regra repetidamente para chegar a cada día posterior. Esta regra de continuidade xa estaba no modelo anterior.

Naquela lectura, o punto 17 sitúa a primeira devolución dous prazos despois do día da morte. O libro II comprobou que as lecturas do día da morte son... non, non, si, si...

| Tempo no novo proxecto | Posición de correspondencia no proxecto anterior | Lectura para comparar |
| --- | --- | --- |
| Fenda cero | Registro inicial antes do día da morte | O novo proxecto tamén require un "si" inicial. |
| As ranuras 1 e 2 | O día da morte e o día seguinte | Non, non |
| A partir do slot tres | Dous días despois do día da morte e despois | Sempre si |

Poñamos primeiro un si na posición cero. Que o resultado coincida cun calendario que cumpre a anterior condición 17 equivale a que se dea o patrón completo deste libro, dous días seguidos de non e despois si para sempre.

<code dir="ltr">Este libro ten un calendario de ⇔ días. Un primeiro si e unha correspondencia diaria con algún calendario que satisfaga o punto anterior.</code>

O modelo anterior tamén ten un exemplo no que todos os 31 elementos son válidos. A súa columna correspondente coincide tamén con cada ranura. A comparación abarca só unha columna e non nos dá ningunha derivación dos outros trinta elementos desta columna.

## 48

**Fixando o número de persoas, as súas identidades e o calendario xuntos**

E se puxésemos todo o que puidésemos da estrutura anterior? Iso forzaría finalmente unha conclusión? Dalle a este enfoque unha oportunidade xusta concedéndolle moitas condicións favorables.

Tomar calquera grupo que cumpra os requisitos de apareamento. Especifica dous membros distintos A e B. Agora temos tres persoas. Coincide A coa primeira persoa do modelo antigo. Todos seguen a mesma regra reversible para o tempo e a mesma proba para a vida. Fixe as lecturas de todos ata o día dous.

**Deixe só unha diferenza oculta**

Cambiar só o interruptor inicial B entre os dous casos. A diferenza neste interruptor aparece por primeira vez no rexistro no terceiro día.

No caso de que as lecturas posteriores de B sexan verdadeiras, hai un modelo que cumpre todos os 31 elementos anteriores cunha correspondencia única na primeira identidade e na columna do calendario. Cambiar o estado inicial e ninguén volverá á vida. Porén, se cambiamos o nome da xente, ningún calendario coincide co punto 17.

Mesmo coa mesma operación de tres persoas, unha identidade compartida, unha regra e unha proba fixos, e as mesmas observacións ata agora, máis dun resultado no terceiro día segue sendo posible.

<code dir="ltr">Un lado coincide cun modelo anterior. Do outro lado, ningunha elección de nomes pode completar a correspondencia.</code>

Estes exemplos só cuestionan a alegación de que as premisas enumeradas forzan a conclusión. Se evidencias independentes identifican a diferenza inicial ou descartan unha continuación, debemos razonar de novo con esa evidencia incluída.

## 49

**Isto descarta a Cristo?**

Se un argumento non pode demostrar que algo aconteceu, ese mesmo argumento non pode dicirnos que nunca aconteceu.

**Volver ao punto de partida máis débil**

Todo o que admitimos ao comezo é que algo existe. Un mundo cun só punto cualifica. Mesmo se engadimos un paso diario, o único estado completo posible é o mesmo todos os días. Con unha proba fixa, este mundo non pode darnos nin sequera "vivos primeiro e mortos despois".

Considérase que os mundos con moitos obxectos e tempo e temos as dúas continuacións na páxina 48 de novo. Ambos teñen obxectos e tamén cumpren moitas condicións máis fortes. Estes contraexemplos mostran que a existencia de algo só non pode resolver esa columna do calendario histórico.

**Que inferencias descartamos?**

| Pasos que non se cumpriron | Por que fallou |
| --- | --- |
| Algo existe, así que hai un Señor particular | Falta unha razón distintiva para identificar unha persoa en particular dun obxecto. |
| Comparten as mesmas propiedades necesarias, polo que só hai un | Calquera número de persoas pode compartir o mesmo rexistro. |
| Hai tres, así que identificamos o Pai, o Fillo e o Espírito Santo | Non interpretamos a operación como esencial, nin descartamos un intercambio de identidades. |
| Vivo durante varios días, así que vivo para sempre a partir de agora | Non temos unha razón independente para descartar outra interrupción máis tarde. |

As matemáticas poden ter en conta máis probas. Cando a evidencia se refire ao que alguén dixo, a quen viu ou se os rexistros son independentes, necesitamos dicir como os obtivemos e verificamos. Deixamos estes asuntos abertos ata entón.

## 50

**Ata onde nos levaron os tres libros?**

O cambio máis útil foi facer tres preguntas separadas para poder probalo. É posible algo? Ten que ser válido en todos os casos? Identificamos a unha persoa en particular?

| Fase | O que comprobamos | Como ler o conteo |
| --- | --- | --- |
| O primeiro libro | Compartir auga, testemuño, argumentos da Escritura e unha lectura común. As 31 conclusións elixidas poden ser unidas nun modelo anterior. | 1 421 resultados nomeados, xa incluíndo os 265 argumentos da Escritura. |
| Libro II | Comezar de novo cun dominio non baleiro. Que podemos establecer sen nomes? Como engadimos o tempo e a identidade por separado? | 317 resultados no proxecto independente e 20 comparacións entre libros. |
| Libro III | Recuperar obxectos de todas as operacións matemáticas. Estude quen pode ter todas as propiedades, o que require tres persoas, observacións finitas e como combinar identidades. | 314 resultados no proxecto independente e 26 comparacións entre libros. |

**Por que resistirse a sumar todos os números como unha medida de logro?**

Algunhas probas comproban as direccións opostas da mesma afirmación. Algúns dan exemplos contrarios. Outros só comproban un cálculo de datas. Reutilizar un teorema anterior nunha nova comparación non nos dá unha segunda peza de evidencia histórica independente.

Se pedimos unha doutrina completa derivada só da existencia de polo menos unha cousa sen asumir ningunha doutrina cristiá, a nova conta e a conta acumulada ambos permanecen cero.

<code dir="ltr">O libro III explica 340 resultados individualmente. Doctrinas completas derivadas da existencia de algo só · 0.</code>

Para comprobar un cambio en particular, abra o ficheiro de progreso da investigación na carpeta raíz. Os números da páxina 6 en diante seguen ese rexistro. As entradas 18 e 19 dan un exemplo concreto dunha falla e a súa reparación.

## 51

**Que comprobou exactamente o Lean 4?**

Para evitar que os ficheiros antigos prestasen apoio a un novo argumento, primeiro compilamos o volume tres só nun directorio baleiro. Só entón construímos un ambiente separado para os dous primeiros volumes e compilamos o ficheiro comparándolos.

**Tres controis con diferentes traballos**

- Repite as probas. O núcleo Lean 4.14.0 reproduciu 616 declaracións seguras no proxecto autónomo e 32 na comparación entre libros. Ningunha das partes engadiu un axioma lóxico. As declaracións inclúen definicións e resultados de apoio, polo que hai máis deles que teoremas escritos a man.

- Proba se se detectan erros. Fornecemos 18 xuízos deliberadamente errados, incluíndo unha data desprazada por un intervalo. Todos foron rexeitados. As súas versións corrixidas pasaron todas.

- Calcule exemplos de forma independente. Outro programa listaba as pequenas mesas unha por unha. Seguía os estados ata a primeira repetición antes de decidir lecturas posteriores e tamén comprobou 900 construcións de diferentes lonxitudes.

| O que listamos | Rango cuberto | Contar |
| --- | --- | --- |
| Conxuntos non baleiros de situacións posibles | Un a catro obxectos, con alguén en cada escena | 32,902 |
| Tabelas nas que o intercambio de entradas preserva o resultado | Un a catro obxectos, listados primeiro e despois probados para o cambio de nome | 1,049,314 |
| Combinacións de pasos, puntos de partida e lecturas | Un a cinco estados, con 3 413 regras para dar un paso | 517,066 |

Non engadimos axiomas lóxicos e seguimos confiando nos fundamentos lóxicos de Lean. A lista de comprobación mostra dependencias estándar como extensionalidade proposicional, elección clásica e tipos de cociente. Debemos decidir por nós mesmos cal calendario coincide coa historia real.

En forma impresa, cada páxina lista teoremas relacionados ao pé. No libro electrónico, seleccione un nome para a súa explicación. O lector offline tamén dá as condicións orixinais, a proba e a liña no ficheiro de orixe.

## 52

**Que pregunta debemos seguir a continuación?**

Se isto realmente ocorreu, que observación diferiría do que veríamos se nunca ocorrese? Esta pregunta achéganos ao último paso, en vez de engadir máis propiedades ideais ás nosas suposicións.

**Transformar tres baleiras en preguntas que poderíamos resolver con probas**

Quen é a persoa? Unha vez que coñecemos o primeiro, os outros dous poden cambiar de lugar. Que información sería falsa se o fixesen? Calquera cousa que permaneza igual non pode identificar a segunda persoa. Da próxima vez poderíamos comezar cunha táboa de pistas independentes para a identidade.

Que fai que alguén sexa a mesma persoa? Dúas respostas idénticas poden vir dunha persoa ou de alguén que responde por eles. Corpo, memoria, identidade e testemuño separados para ver que tipo de continuidade demostramos. O libro anterior deu un contraexemplo que implica un substituto.

Por que a vida nunca sería interrompida de novo? Este libro dá un límite suficientemente forte no número de estados. Se non temos razón para pensar que a realidade cumpre con ela, busque outra lei que descarte unha nova interrupción. A continuación, comprobar se esa lei simplemente repite "nunca morrer de novo".

**Mantén o mesmo estándar da próxima vez**

Cada vez que probemos unha nova condición, escribe de onde vén. Entón construír dous casos tan semellantes como sexa posible. Se manteñen a condición e dan conclusións opostas, garda o contraexemplo. Se o descartamos, comprobamos que polo menos un caso siga sendo posible.

Tomar a fe en serio comeza por dar este paso correctamente. Que se segue das nosas premisas? Onde necesitamos confiar nunha testemuña? Que queda descoñecido?

<code dir="ltr">Esta ronda remata con condicións sobre estrutura e probas. A identificación da persoa real aínda necesita fundamentos independentes.</code>

Un índice en linguaxe clara comeza na seguinte páxina. Se viñestes pola discusión, podedes pechar o libro aquí.

## 53

**Que nos di cada proba?**

Cada teorema ten unha explicación dunha frase en chinés. Para comprobar un, mira aquí baixo o seu tema. Seleccionando o nome en inglés na parte inferior dunha páxina tamén te leva directamente á súa explicación.

- [Deixando todo sen cambios e reiniciar todo · 54](book-3-2.md#54)

- [Como ler unha táboa de operacións · 55](book-3-2.md#55)

- [Reconstruíndo o mundo xunto con cada acción · 56](book-3-2.md#56)

- [Pode unha relación apuntar nunha dirección? · 57](book-3-2.md#57)

- [Re-nomeamento e transformacións arbitrarias · 58](book-3-2.md#58)

- [Ter todas as propiedades que non se poden evitar · 59](book-3-2.md#59)

- [Unha lista finita e un limiar infinito. · 60](book-3-2.md#60)

- [Ver a mesma cor e recoñecer a mesma persoa · 61](book-3-2.md#61)

- [A condición para non estar ausente · 62](book-3-2.md#62)

- [O custo das probas de dependencia común · 63](book-3-2.md#63)

- [Por que dúas entradas implican unha terceira persoa? · 64](book-3-2.md#64)

- [Traballar cara atrás de tres persoas a unha operación · 65](book-3-2.md#65)

- [E se puidésemos devolver unha lista? · 66](book-3-2.md#66)

- [Podemos darlle nomes ás tres persoas? · 67](book-3-2.md#67)

- [Coidar de nós mesmos e coidar de todos · 68](book-3-2.md#68)

- [Calquera número de persoas que emitan invitacións · 69](book-3-2.md#69)

- [Combinar as respostas de todos · 70](book-3-2.md#70)

- [Buscando unha persoa nas respostas · 71](book-3-2.md#71)

- [Transcrición e numeración interna · 72](book-3-2.md#72)

- [Gravar cada acción · 73](book-3-2.md#73)

- [Calquera número de días a un ritmo fixo · 74](book-3-2.md#74)

- [Avanzando o tempo un paso a un tempo · 75](book-3-2.md#75)

- [Aparecendo de novo e desaparecendo de novo. · 76](book-3-2.md#76)

- [O estado no último día da interrupción · 77](book-3-2.md#77)

- [Contando estados completos · 78](book-3-2.md#78)

- [Que nos pode dicir unha mostra finita do futuro? · 79](book-3-2.md#79)

- [Un cadrado giratorio e un contador que se para · 80](book-3-2.md#80)

- [Exclusión de mostras imposibles · 81](book-3-3.md#81)

- [Un reloxo de números enteiros que podemos executar cara atrás · 82](book-3-3.md#82)

- [Información oculta ao comezo · 83](book-3-3.md#83)

- [Un límite inferior nos dous camiños combinados · 84](book-3-3.md#84)

- [Pode unha mesma máquina acomodar dous futuros? · 85](book-3-3.md#85)

- [Cando aínda temos que ver unha única recuperación · 86](book-3-3.md#86)

- [Cada lectura a partir de agora · 87](book-3-3.md#87)

- [Como podemos eliminar diferenzas que non se vexan? · 88](book-3-3.md#88)

- [Que indicio de identidade nos pode dar o calendario? · 89](book-3-3.md#89)

- [A operación orixinal no volume anterior e na partida 8 · 90](book-3-3.md#90)

- [As lecturas diarias no punto 17 · 91](book-3-3.md#91)

- [Comparando identidade e calendario xuntos · 92](book-3-3.md#92)

Cada referencia resume o punto dunha proba nunha frase. Ás veces tes que ler as condicións na parte superior da páxina. Para ver as premisas completas e o código fonte, abra a sección de proba do lector offline. O número ao lado dun nome de ficheiro é a liña do código fonte.

## 54

**Deixando todo sen cambios e reiniciar todo**

Permitir que cada función matemática dun conxunto se auto-explique. Os tres primeiros resultados explican a correspondencia bidireccional. Entón preguntamos que operacións podemos recoñecer só pola forma en que se combinan en secuencia.

Iso.injective Change.lean 31

Un renome que podemos desfacer en ambas direccións nunca dá aos obxectos distintos o mesmo nome.

Iso.onto Change.lean 35

Cada novo nome ten un nome antigo para coincidir con el. Non queda ningún nome sen dono.

Iso.same Change.lean 39

Se dúas combinacións reversibles coinciden en cada punto cara adiante, tamén deben coincidir para ir cara atrás.

Change.identity\_only Change.lean 61

Exactamente unha operación deixa o resultado sen cambios cando se coloca antes ou despois de calquera operación.

Change.center Change.lean 65

De todas as funcións dun conxunto para si mesmo, só a identidade pode intercambiar lugares con cada operación nunha secuencia.

Change.erases Change.lean 73

Enviar cada entrada ao mesmo lugar borra o efecto de calquera cousa feita no paso anterior.

Change.represented Change.lean 75

Para unha operación que borra calquera paso anterior, unha entrada di cada saída.

Change.reset\_inj Change.lean 78

Enviar todo a un destino e enviar todo a un destino diferente dan dúas operacións diferentes.

## 55

**Como ler unha táboa de operacións**

Aplicar unha operación tras outra chámase composición. Aquí debemos distinguir un mundo baleiro dun mundo que contén polo menos un obxecto.

Change.points Change.lean 80

Mentres exista un obxecto, cada operación que borra completamente o paso anterior corresponde a un destino único.

Change.composition Change.lean 88

Envía todo a A, despois fai unha operación. O destino é onde esa operación envía a A.

Change.determined Change.lean 90

Se dúas operacións coinciden despois de cada reinicio, son a mesma operación.

Change.closed Change.lean 99

Nun mundo non baleiro, os reset forman un grupo de operacións non baleiro. Colocar calquera operación antes ou despois dun reinicio aínda dá un reinicio.

Change.least Change.lean 105

Cada conxunto non baleiro de operacións que permanece pechado baixo a adición de calquera operación antes ou despois dos seus membros contén todos os resets.

Change.exceptional Change.lean 112

Nun mundo baleiro, mesmo a operación de identidade borra todos os pasos anteriores, pero non podemos atopar destino.

Change.collision Change.lean 117

Un mundo baleiro e un mundo cun só obxecto teñen táboas de operacións que coinciden, pero os seus obxectos non poden ser emparexados un a un.

## 56

**Reconstruíndo o mundo xunto con cada acción**

As entradas das dúas táboas teñen que corresponderse unha a unha e manter a orde de sucesión. A unicidade refírese á correspondencia concreta que xa fixamos entre as táboas.

Recover.reverse Recover.lean 15

Se combinar as operacións cara adiante preserva a composición, combinalos cara atrás tamén a preserva.

Recover.carries Recover.lean 22

Unha operación que borra calquera paso anterior nunha táboa mantén esta capacidade na táboa correspondente.

Recover.transports Recover.lean 30

Traduza un reset para a outra táboa e proba calquera entrada para ler o seu novo destino.

Recover.decoder\_left Recover.lean 34

Translacionar o destino dun reinicio á outra mesa e volver. Recuperamos o obxecto orixinal.

Recover.acts Recover.lean 44

A correspondencia que recuperamos dos reinicios coincide incluso co que cada operación fai a cada obxecto.

Recover.unique Recover.lean 50

Se dúas formas de emparexar obxectos explican a mesma correspondencia entre táboas de operacións, os dous emparejamentos deben coincidir.

Recover.reconstruction Recover.lean 59

Cando ambos os lados son non baleiros, cada par de operacións que preserva a composición vén exactamente dun par de obxectos.

Recover.lifting Recover.lean 70

Dado un emparexamento de obxectos, traduce de volta ao nome antigo, executa a operación e traduce cara adiante. Isto dá a táboa de operacións correspondente.

Recover.forced Recover.lean 78

Unha vez que coincidimos como cada operación actúa en cada obxecto, a tradución entre táboas está fixada.

Recover. exact\_correspondence Recover.lean 86

Para dous mundos non baleiros, a tradución dada das operacións preserva a composición exactamente cando provén dun renomeamento único de obxectos.

## 57

**Pode unha relación apuntar nunha dirección?**

Exigir que a relación permaneza inalterada en cada cambio de nome dun a un. Aquí non temos un punto de partida fixo que debe permanecer no seu lugar.

Symmetry.swap Symmetry.lean 8

Escolle dous obxectos. Podemos cambiar só os seus nomes e manter todos os outros nomes no seu lugar.

Symmetry.pair Symmetry.lean 23

Tome calquera dous pares ordenados, cada un con obxectos distintos. Podemos combinar simultaneamente o primeiro co primeiro e o segundo co segundo.

Symmetry.equal\_cases Symmetry.lean 40

Unha relación que non cambia ao renomear dá a mesma resposta cando comparamos un obxecto consigo mesmo.

Symmetry.distinct\_cases Symmetry.lean 45

Baixo a mesma regra, sempre que os dous extremos difiren, obtemos a mesma resposta, sexa cal for o par que elixamos.

Symmetry.classification Symmetry.lean 50

Unha relación binaria sen cambios por renomeamento ten exactamente catro formas posibles. Pode ser válido para ningún par, para pares iguais, para pares distintos ou para todos os pares.

Symmetry.mirror Symmetry.lean 80

Para unha relación binaria independente de nomes, inverter a orde de dous obxectos preserva a verdade da relación.

Symmetry.no\_strict Symmetry.lean 84

Supoñamos que unha relación nunca pode manterse ao revés cando se mantén cara adiante. Se cada cambio de nome o conserva, non ten lugar.

Symmetry.no\_favorite Symmetry.lean 88

Un obxecto permanece no seu lugar baixo cada renome exactamente cando cada obxecto é igual a el.

## 58

**Re-nomeamento e transformacións arbitrarias**

Os primeiros catro resultados refírense a cambiar de nome nun só mundo. Os catro seguintes tamén requiren acordo cando facemos listas e agrupamos persoas en calquera orde, mesmo entre grupos de tamaños diferentes.

Intrinsic.table\_bound Intrinsic.lean 15

Mesmo se podemos consultar toda a táboa de operacións, só quedan catro tipos de relación entre destinos de reinicio cando os nomes da táboa non teñen preferencia.

Intrinsic.choices Intrinsic.lean 25

Unha función dun conxunto para si mesma que respeta cada renome deixa todo no seu lugar ou envía cada obxecto ao seu outro único.

Intrinsic.two\_only Intrinsic.lean 47

Se cada obxecto ten exactamente un destino diferente de si mesmo, entón desde calquera punto todo o conxunto consiste nese punto e no seu compañeiro.

Intrinsic.flip\_example Intrinsic.lean 54

Inverter a función verdadeira e falsa con cada renome, pero non precisa conmutar con cada función do conxunto para si mesmo.

Pick.impartial Pick.lean 13

Permitir calquera reorganización de posicións de entrada tamén e as únicas listas restantes son a lista baleira, todos os nomeados ou todos no grupo.

Pick.projection Pick.lean 34

En cada grupo non baleiro, elixir exactamente unha persoa dun xeito que respete cada fusión é equivalente a copiar unha posición fixa particular.

Pick.no\_slot Pick.lean 60

Se o resultado debe ser único, todas as posicións iguais e a regra compatible coa fusión, só pode haber unha posición de entrada.

Pick.unpointed Pick.lean 67

Sen posicións de entrada, non hai forma de escoller unha persoa para todos os grupos non baleiros.

## 59

**Ter todas as propiedades que non se poden evitar**

"Ineluctable" significa só que en cada escena algo ten a propiedade. Podemos probar cada propiedade, mesmo unha que descarta un candidato en particular.

Bearer.excludes Bearer.lean 23

Con alguén en cada escena, "sempre podemos atopar a alguén máis" falla exactamente cando hai unha escena con esta persoa soa.

Bearer.characterization Bearer.lean 36

Un obxecto ten todas as propiedades que alguén en cada escena ten se e só se hai unha escena onde só está presente.

Bearer.fixed\_iff Bearer.lean 43

Estar sempre presente e ter todas as propiedades inevitables require exactamente que a persoa apareza en todas as escenas e apareza soa en polo menos unha.

Bearer.one Bearer.lean 47

Unha vez que alguén está sempre presente e ten todas as propiedades inevitables, calquera outra persoa sempre presente debe ser esa mesma persoa.

Bearer.unique Bearer.lean 51

Ter exactamente unha persoa así é equivalente a alguén que nunca está ausente e que pode aparecer só nunha escena.

Bearer.interchange Bearer.lean 59

Podemos combinar calquera colección de propiedades inevitables en cada escena exactamente cando cada escena contén alguén que pode aparecer só.

Bearer.conjunction Bearer.lean 69

Se podemos combinar calquera número de propiedades inevitables á vez, podemos combinar calquera dúas.

Bearer.uniform Bearer.lean 74

Ter un único portador constante é equivalente a ter un obxecto cuxas propiedades son exactamente as propiedades inevitables.

## 60

**Unha lista finita e un limiar infinito.**

Unha escena pode ter moitos obxectos. A cuestión é se un obxecto en cada escena pode atopar a lista enteira á vez.

Conjunction.finite\_list Conjunction.lean 10

Se cada escena non é baleira e podemos combinar calquera dúas propiedades inevitables, tamén podemos combinar calquera lista finita.

Conjunction.finite\_scene Conjunction.lean 29

Nunha escena con moitos candidatos, ser capaz de combinar propiedades en pares permite atopar un candidato que ten todas as propiedades á vez.

Conjunction. finite\_equivalence Conjunction.lean 53

Se cada escena ten un elenco finito, non baleiro, combinar calquera dúas propiedades é equivalente a combinar calquera número delas.

Conjunction.filled Conjunction.lean 67

O contraexemplo só permite escenas que conteñan números naturais arbitrariamente grandes. Cada escena é realmente non vacía.

Conjunction.eventually Conjunction.lean 72

Neste exemplo unha propiedade pertence a alguén en cada escena exactamente cando cada número máis aló dun limiar ten.

Conjunction.jointly Conjunction.lean 89

Podemos eliminar dous limiares xuntos, así que calquera dúas propiedades poden ser atendidas ao mesmo tempo.

Conjunction.none\_all Conjunction.lean 95

Para cada número candidato hai un limiar que non pode superar que alguén sempre supera.

Conjunction.finite\_only Conjunction.lean 101

A regra para combinar dúas propiedades pode manterse mesmo cando a combinación de todas as propiedades falla.

## 61

**Ver a mesma cor e recoñecer a mesma persoa**

Se as preguntas dependen só da cor da placa, todos os presentes poden dar só un tipo de lectura. Máis adiante nesta páxina permitimos todas as listas non baleiras.

Resolution.image Resolution.lean 14

Con só unha lectura visible, unha pregunta sobre esa lectura dá o mesmo resultado que preguntalo ao obxecto que produciu a lectura.

Resolution.class\_only Resolution.lean 24

Ter todas as propiedades visibles inevitables é equivalente a ter unha escena na que todos os presentes dan a mesma lectura que este obxecto.

Resolution.recovers Resolution.lean 39

Se as lecturas distinguen a dous individuos, os exames baseados nas lecturas son tan fortes como os exames directos de individuos.

Resolution.blurred Resolution.lean 49

Dúas persoas aparecen sempre xuntos con insignias da mesma cor. Ambos se cualifican pola cor, pero nin ten todas as propiedades inevitables de individuos.

Resolution.bare Resolution.lean 64

Permitir todas as listas non baleiras. Alguén en cada lista que ten unha propiedade, entón significa exactamente que todos a teñen.

Resolution.everybody Resolution.lean 74

Cando todas as listas non baleiras están permitidas, cada obxecto ten todas as propiedades inevitables.

Resolution. unavoidable\_person Resolution.lean 76

Cando todas as listas non baleiras están permitidas, alguén nunca está ausente exactamente cando non hai ninguén máis.

Resolution.no\_name Resolution.lean 85

Dado que hai polo menos unha escena para comprobar, unha propiedade que non cambia por cada cambio de nome que alguén ten en cada escena debe pertencer a todos.

## 62

**A condición para non estar ausente**

Aquí A depende de B significa só que B está presente sempre que A está. Cando o conxunto de aparicións estrictamente crece, a nova persoa aparece en polo menos unha escena extra.

Support.chain Support.lean 19

Se A non pode estar presente sen B, e B non pode estar presente sen C, entón A non pode estar presente sin C.

Support.profiles Support.lean 22

Dúas persoas dependen unha da outra para as súas aparicións exactamente cando os seus rexistros coinciden escena por escena.

Support.ground Support.lean 29

Con alguén en cada escena, as persoas das que todos dependen son precisamente as presentes en cada escena.

Support.prevailing Support.lean 36

Se cada par ten unha dependencia compartida, as persoas cuxos conxuntos de aparicións non se poden ampliar son exactamente as que todos dependen.

Support.climb\_from Support.lean 44

Se o conxunto de aparicións de cada obxecto pode ser estritamente ampliado, podemos comezar en calquera obxecto e construír unha cadea ascendente sen fin.

Support.either Support.lean 50

Dadas as dependencias compartidas para cada par, ou alguén nunca perde unha escena ou podemos comezar co obxecto elixido e ampliar o conxunto de aparicións para sempre.

Support.criterion Support.lean 62

Dado un candidato, sen escenas baleiras e sen ampliación infinita, alguén está sempre presente exactamente cando cada parella ten unha dependencia compartida.

Support.one\_profile Support.lean 73

Unha vez que alguén está sempre presente, hai só un patrón de aparicións compartidas por todas esas persoas.

Support.individuals Support.lean 80

Dado que alguén está sempre presente, a singularidade tamén require que dous membros dese grupo sexan idénticos.

Support.collapse Support.lean 89

Supoñamos que alguén nunca perde unha escena. A súa presenza garante a presenza de todos exactamente cando todos están sempre presentes.

## 63

**O custo das probas de dependencia común**

Os dous primeiros resultados preguntan que listas conservan todas as dependencias. Despois damos contraexemplos e construímos un modelo onde calquera número de persoas comparten un rexistro de aparicións.

Scenes.generated Scenes.lean 13

As novas listas que preservan cada regra da forma "se A está presente, B está presente" son exactamente as feitas tomando os membros comúns de conxuntos de escenas e despois combinando os grupos resultantes.

Scenes.robust Scenes.lean 25

Con alguén en cada escena, calquera sempre presente tamén aparece en cada nova lista non baleira que preserva as dependencias orixinais.

Scenes.unbounded Scenes.lean 34

En cada escena deixe que aparezan números por riba do seu limiar. Cada par ten unha dependencia compartida, pero os conxuntos de aparicións poden crecer para sempre e ninguén está sempre presente.

Scenes.separated Scenes.lean 49

Que aparezan dúas persoas cada unha soa. O crecemento infinito é imposible, pero non hai dependencia compartida.

Scenes.common Scenes.lean 63

Escolla calquera grupo de persoas non baleiro e mantéñalos presentes durante todo o proceso. Engade un visitante ocasional. As dúas condicións adicionais aínda se manteñen.

Scenes.exact\_copies Scenes.lean 83

Nestes exemplos, as persoas sempre presentes coinciden co grupo elixido un a un, sexa cal sexa o grupo.

## 64

**Por que dúas entradas implican unha terceira persoa?**

Devolve unha persoa do mesmo grupo cada vez. O intercambio de entradas conserva a resposta e renomea a todos un a un renomea a resposta en consecuencia. A operación non escolle a ninguén con antelación.

Pairing.neither Pairing.lean 22

Se a orde e os nomes non dan vantaxe baixo a regra, o intercambio de dúas entradas distintas mostra que ningunha das entradas pode ser a resposta.

Pairing.no\_fourth Pairing.lean 34

Se a resposta está fóra das dúas entradas, cada candidato fóra delas debe ser igual a esa resposta.

Pairing.trio Pairing.lean 41

Dous entradas distintas xunto coa saída xa enumeran todo o grupo que cumpre as regras.

Pairing.size Pairing.lean 50

Dado dous obxectos distintos e unha operación que respecta o intercambio e renomeamento deste xeito, hai exactamente tres obxectos.

Pairing.diagonal Pairing.lean 54

Introduza o mesmo obxecto dúas veces e o único resultado posible é o propio obxecto.

Pairing.value Pairing.lean 61

Se as dúas entradas son iguais, a resposta é esa mesma persoa. Se son distintas, a resposta é outra persoa que non figura nas entradas.

Pairing.determined Pairing.lean 66

No mesmo grupo, como máximo, unha operación de valor único pode satisfacer ambas demandas.

Pairing.recovers Pairing.lean 74

Emparexamos unha entrada coa primeira resposta e recuperamos a outra entrada orixinal.

Pairing.nonassoc Pairing.lean 81

Con máis dunha persoa, cambiar os paréntesis nunha secuencia de operacións pode cambiar a resposta cambiando o par que usamos primeiro.

Pairing.no\_anchor Pairing.lean 89

Mesmo se un cambio de nome debe preservar a táboa completa de operacións, aínda podemos mover a calquera persoa que nomeamos con antelación.

## 65

**Traballar cara atrás de tres persoas a unha operación**

Agora, traballa ao revés. Con máis dunha persoa, esixir a existencia desta operación é loxicamente equivalente a esixir tres persoas.

Cardinal.transport Cardinal.lean 9

Se tres persoas distintas forman o grupo completo, aínda o fan despois de calquera cambio de nome.

Cardinal.any\_pair Cardinal.lean 19

Dado un grupo de exactamente tres, elixe dúas persoas distintas. Sempre podemos proporcionar o terceiro.

Cardinal.answer Cardinal.lean 25

Con tres persoas a regra "devolver a entrada se os dous están de acordo, se non, devolver a persoa restante" sempre ten unha resposta única.

Cardinal.construct Cardinal.lean 38

Un grupo de exactamente tres sempre admite unha operación única que ignora a orde e non dá preferencia aos nomes.

Cardinal.exact\_three Cardinal.lean 59

Unha vez que hai máis dunha persoa, a existencia dunha operación é equivalente a que haxa exactamente tres.

Cardinal.unrestricted Cardinal.lean 62

Inclúe incluso o grupo baleiro. Unha operación única deste tipo existe exactamente cando hai como máximo un membro ou exactamente tres.

Cardinal.few\_names Cardinal.lean 74

Use en branco, no e si para construír un exemplo con exactamente tres posibilidades.

Cardinal.not\_two Cardinal.lean 78

Ningunha operación de valor único nun grupo de só dous cumpre ambos requisitos.

Cardinal.independent Cardinal.lean 85

Con dúas persoas podemos satisfacer calquera requisito por separado, aínda que ningunha operación satisfaga ambos.

Cardinal.actual\_model Cardinal.lean 89

Un modelo concreto ten dependencias compartidas, non hai crecemento infinito, tres persoas sempre presentes e unha operación única deste tipo.

Cardinal.single\_profile Cardinal.lean 100

Se máis dunha persoa está sempre presente e a operación existe, temos un patrón de aparicións con tres persoas compartíndoo. O pobo segue sendo distinto.

## 66

**E se puidésemos devolver unha lista?**

Unha lista pode incluír varias persoas. Manter os requisitos para o cambio de nome e intercambio arbitrario das dúas entradas. Ao final, teremos que facer unha única elección.

Options.inclusive Options.lean 14

Se podemos listar ambas as entradas como resposta, non podemos dar preferencia a nomes ou orde nun grupo de calquera tamaño.

Options.inputs Options.lean 19

Para un par dado, unha lista que respete os intercambios e a renomeación debe incluír ambas as entradas ou ningunha.

Options.outsiders Options.lean 25

Para o mesmo par de entrada, a lista tamén debe incluír a todas as outras persoas ou a ningunha delas.

Options.four Options.lean 31

Cada par permite só catro formas de lista, ninguén, as dúas entradas, todos os demais ou todos.

Options.single Options.lean 57

Se a lista de feiras para cada par de entradas ten exactamente unha persoa, podemos recuperar unha operación de valor único que cumpre ambas as regras.

Options.no\_input\_only Options.lean 66

Con máis dunha persoa, a operación non pode sempre escoller a súa resposta entre as dúas entradas.

Options.no\_enlarging Options.lean 71

Se xa hai varias persoas e esta operación de opción única é posible, engadir un novo obxecto fai que os mesmos requisitos sexan imposíbeis.

## 67

**Podemos darlle nomes ás tres persoas?**

Saber quen cumpre cada un dos dous papeis é máis que identificar só o primeiro con antelación. A operación sobre pares non pode proporcionar a segunda identidade por si só.

Names.labels Names.lean 13

Podemos combinar unha lista ordenada de tres persoas un a un con tres símbolos distintos.

Names.match\_three Names.lean 35

Dada unha lista completa ordenada de tres en cada lado, só hai unha forma de emparexalos entrada por entrada en orde.

Names.two\_anchors Names.lean 45

Unha vez que se combinan dous nomes distintos en cada un dos dous grupos de tres, o terceiro nome e toda a táboa de correspondencia están fixos.

Names.one\_anchor Names.lean 59

Se só coincidimos co primeiro nome, temos dúas formas diferentes de coincidir cos outros.

Names.operation\_natural Names.lean 67

Calquera pareamento un a un entre grupos que cumpran as regras preserva automaticamente a operación.

Names.order\_matters Names.lean 75

Mesmo cando a operación debe ser preservada, fixar a primeira persoa deixa dous pares que non están de acordo sobre o segundo.

## 68

**Coidar de nós mesmos e coidar de todos**

A nosa condición adicional require o mesmo resultado se agrupamos a xente antes de facer unha lista ou facer a lista primeiro e despois combinar grupos. Entrar na lista é unha ilustración dunha relación.

Scope.renames Scope.lean 20

Se a elaboración de listas coincide con calquera forma de fusionar grupos, un simple cambio de nomes tamén preserva a regra.

Scope.test Scope.lean 25

Pon a persoa en cuestión nun grupo só e todos os outros noutro. Isto verifica a pertenza á lista usando só dous grupos.

Scope.other Scope.lean 38

Cando a persoa que se considera é diferente da que fai a lista, cada grupo dá o mesmo xuízo que unha proba de dúas persoas.

Scope.two\_to\_one Scope.lean 43

Se se pode seleccionar outra persoa, combinando esa persoa coa que fai a lista debe poñer o seu propio grupo na lista.

Scope.self Scope.lean 54

O exemplo de dúas persoas di-nos se alguén se incluirá a si mesmo. Mesmo un grupo de unha persoa segue o mesmo xuízo.

Scope.universal Scope.lean 70

Se as listas coinciden sempre despois da fusión, elixir a alguén, aínda que sexa unha vez, obriga á regra de elixir a todos en cada grupo.

Scope.classification Scope.lean 78

Exactamente tres tipos de regras funcionan baixo cada fusión. Non elixir a ninguén, elixir só a si mesmo ou elixir a todos.

Scope.selfish Scope.lean 100

Listar só a un pasa todas as probas de agrupación e aínda deixa a alguén fóra dun grupo de dous.

Scope.others\_fail Scope.lean 104

Listar só outras persoas non dá preferencia aos nomes, aínda que a fusión de nomes pode cambiar os grupos seleccionados.

## 69

**Calquera número de persoas que emitan invitacións**

Pode haber infinitas posicións de entrada ou ningunha. Unha persoa pode ocupar varias. Mesmo cando o número de persoas cambie, as listas deben coincidir antes e despois do agrupamento.

Lists.unnamed Lists.lean 20

Tomemos dous obxectos que non teñen nomes. Se un é seleccionado, tamén o é o outro.

Lists.extra\_copies Lists.lean 29

No ensaio cunha etiqueta separada en cada posición, se se selecciona un obxecto extra, selecciona-se calquera número de obxectos adicionais.

Lists.generic Lists.lean 40

Para comprobar que posición de entrada é copiada, unha persoa sen nome para a comparación funciona tan ben como calquera número.

Lists.formula Lists.lean 58

Podemos reconstruír a lista a partir de dous feitos. Incluímos a unha persoa sen nome? Que posicións de entrada copiamos?

Lists.classification Lists.lean 78

Unha forma de listar persoas que funciona con cada agrupación ou sempre selecciona a todos ou copia só un conxunto fixo de posicións.

Lists.no\_accidental\_extra Lists.lean 96

A regra selecciona a alguén nunca nomeado en polo menos un caso exactamente cando sempre selecciona a todos.

Lists.unique\_positions Lists.lean 107

Se a regra sempre copia un conxunto fixo de posicións de entrada, podemos identificar ese conxunto de forma única.

## 70

**Combinar as respostas de todos**

A repetición dun informe do mesmo tipo deixa a decisión sen cambios. Un voto de si ou non debe tamén respectar o acordo unánime nun grupo non baleiro.

Judgment.range\_test Judgment.lean 13

Un xuízo ignora informes repetidos exactamente cando depende só de que informes distintos ocorren.

Judgment.mixed Judgment.lean 40

Sempre que uns voten si e outros non, a fusión repítese, reducindo o caso a un si e un non.

Judgment.signs Judgment.lean 54

A aprobación por unanimidade e o rexeitamento da oposición por unanimidade xa pon o limiar nalgún lugar entre un si e todos dicindo si.

Judgment.classification Judgment.lean 68

Se un si e un non pasa, un si é suficiente. Se perden, só se aprueba un "si" unánime.

Judgment.alternatives Judgment.lean 85

En todos os grupos non baleiros as dúas condicións deixan só estas dúas formas de decidir.

Judgment.some\_rule Judgment.lean 92

Aprobar cando alguén diga que si respecta a unanimidade e a repetición da fusión. Un voto por cada lado que pase.

Judgment.all\_rule Judgment.lean 103

Exigir que todos digamos que si tamén cumpre ambas as demandas. Cada un perde un voto.

Judgment. reversal\_impossible Judgment.lean 114

Non podemos esixir a resposta global para inverter cando todas as respostas individuais inverter e, ao mesmo tempo, combinar informes repetidos libremente.

## 71

**Buscando unha persoa nas respostas**

Aquí permitimos calquera pregunta sobre un obxecto. En "Ten polo menos unha resposta?" a lista de alternativas pode ter calquera lonxitude.

Answer.order Answer.lean 18

As respostas consistentes a cada pregunta requiren aceptar o que resulte dunha afirmación que aceptamos.

Answer.pinpoint Answer.lean 33

Aceptar que é A e respectar a negación e a implicación. Cada resposta entón está de acordo con preguntar directamente sobre as propiedades de As.

Answer.identifiable Answer.lean 43

Se un conxunto completo de respostas representa tanto A como B, deben ser o mesmo obxecto.

Answer.exact\_point Answer.lean 46

Baixo as regras de negación e implicación, un si a algunha pregunta nomeando só unha persoa é equivalente a identificar de forma única o individuo representado.

Answer.coverage Answer.lean 54

A consistencia coa negación e as preguntas arbitrarias "polo menos unha" obrigan a un si a polo menos unha pregunta sobre un único individuo.

Answer.representation Answer.lean 64

Cumprir estes dous requisitos sobre respostas é equivalente a ter exactamente un obxecto cuxas propiedades coinciden con cada resposta.

Answer.no\_privilege Answer.lean 75

Se esiximos ademais que ningún cambio de nome altere estas respostas, ten que haber exactamente un obxecto. A recíproca tamén é certa.

Answer.diagonal Answer.lean 89

Asigna a cada obxecto só unha pregunta de si ou non. Faga cada pregunta do seu propio obxecto e inverta a resposta. Isto dá unha pregunta que falta na lista.

## 72

**Transcrición e numeración interna**

Os primeiros catro resultados estenden as respostas de si ou non a lecturas arbitrarias. Os sete seguintes comproban cantas preguntas podemos meter nunha táboa que dá a cada obxecto un número de pregunta.

Readout.recode\_iff Readout.lean 13

Un modo de retransmisión de lecturas respeta todas as conversións posteriores exactamente cando cada punto receptor sempre toma o seu valor dunha fonte fixa.

Readout.reports Readout.lean 26

Unha forma de transmitir respostas de si ou non respeta a negación e cada pregunta "polo menos unha" exactamente cando provén dunha única táboa de fontes.

Readout.extend Readout.lean 39

Esta regra para respostas de si ou non esténdese exclusivamente a unha regra para todos os tipos de lecturas que respeta a conversión.

Readout.reverse\_comp Readout.lean 63

Un informe vai de A a B e despois a C. Para rastrexar a lectura ata a súa fonte, comeza en C, volta a través de B e remata en A.

Inside.fixed Inside.lean 13

Faga cada pregunta do seu propio obxecto e cambie as respostas pola mesma regra. Se a pregunta resultante tamén está na táboa, a regra debe deixar sen cambios polo menos unha resposta.

Inside.smaller Inside.lean 18

Se unha regra cambia cada resposta, a pregunta que construímos a partir das propias entradas da táboa usando esa regra debe estar ausente.

Inside.two\_answers Inside.lean 24

Con dúas respostas posibles distintas, un número de pregunta por obxecto non pode cubrir todas as preguntas.

Inside.capacity Inside.lean 35

Dadas as cousas que podemos enumerar, unha táboa interna deste tipo pode listar todas as preguntas exactamente cando todas as respostas posibles son idénticas.

Inside.cannot\_close Inside.lean 44

Supoñamos que unha táboa interna lista todas as preguntas dunha clase pechada baixo negación. A pregunta feita preguntando a cada entrada sobre o seu propio número non pode pertencer a esa clase.

Inside.self\_allowed Inside.lean 53

Todos poden preguntar: "Son eu?" A dificultade vén de tentar encaixar todas as preguntas posibles na mesa.

Inside.outside Inside.lean 56

Deixe que as preguntas sexan etiquetas externas e cada pregunta ten unha etiqueta.

## 73

**Gravar cada acción**

A regra debe aplicarse a todos os sistemas con un punto de partida e accións. Unha tradución que preserva accións debe preservar o resultado. No código, a última acción vai na parte de diante da lista.

Word.commutes Word.lean 25

Se unha tradución preserva o que fai cada acción, traducir despois de calquera secuencia de accións tamén dá un resultado coincidente.

Word.universal Word.lean 31

Envía o rexistro baleiro ao punto de partida e respeta cada acción. Isto determina de forma única como traducir cada secuencia a un estado.

Word.remembers Word.lean 39

Na máquina que só rexistra accións, seguir calquera secuencia dun rexistro baleiro deixa esa mesma secuencia no ficheiro.

Word.read Word.lean 44

Se un método común simplemente realiza unha secuencia de accións, probalo unha vez no gravador revela a secuencia.

Word.action Word.lean 47

Unha regra que respeta todas as accións de preservación de tradución é equivalente a realizar unha única secuencia de accións finitas e fixas.

Word.every\_word Word.lean 58

Cada secuencia finita fixada con antelación realmente funciona consistentemente en máquinas.

Word.rename Word.lean 64

Renomear as accións no gravador e a secuencia resultante segue a entrada de renomeo por entrada.

Word.only\_silence Word.lean 69

Con polo menos dous tipos de acción, unha regra común que respecta as traducións e tamén favorece que ningún nome de acción poida executar só a secuencia baleira.

Word.no\_labels Word.lean 82

Cando non hai ningún tipo de acción, o método consistente simplemente nos deixa no punto de partida.

## 74

**Calquera número de días a un ritmo fixo**

Os primeiros cinco resultados preguntan se un xeito de escoller un tempo pode funcionar en todas partes. Os cinco seguintes consertar unha máquina e un punto de partida. As lecturas dependen só dos estados completos, pero podemos variar o exame.

Policy.clock Policy.lean 13

Proba un reloxo contando números naturais unha vez. Revéla o número único de pasos fixos para calquera regra que respete todas as traducións que conservan pasos.

Policy.all\_numbers Policy.lean 23

Cada número enteiro non negativo fixo de pasos cumpre este requisito de consistencia.

Policy.not\_forced Policy.lean 27

Nomea calquera contador de pasos. Outra regra consistente pode tomar un número diferente de pasos.

Policy.double Policy.lean 36

Cambiar de sumar un a sumar dous. Comezando en cero e facendo o mesmo número de pasos agora dá o dobre do resultado.

Policy.neutral\_pace Policy.lean 43

Se mesmo combinar dous pasos nun só debe preservar o resultado desta mesma regra, só pode devolver o punto de partida.

Trace.test Trace.lean 20

Un ensaio fixo pode producir un rexistro completo se e só se cada visita a un estado completo dado dá a mesma resposta.

Trace.unrestricted Trace.lean 30

Un camiño pode soportar calquera rexistro de lecturas exactamente cando visita un estado completo diferente cada día.

Trace.single Trace.lean 43

Dadas a regra e o camiño, as observacións anteriores establecen unha lectura exactamente cando xa observamos o estado para ese día.

Trace.future Trace.lean 63

Despois de observar a través do slot k, sabemos todas as lecturas exactamente cando o seguinte slot volve a un estado completo que vimos antes.

Trace.reachable\_known Trace.lean 79

Dous test producen o mesmo rexistro completo exactamente cando coinciden en cada estado realmente visitado.

## 75

**Avanzando o tempo un paso a un tempo**

Podemos aplicar a mesma regra repetidamente. Unha repetición significa que un estado completo ocorre de novo. Un retorno ao inicio significa que o estado é o que está no slot cero.

Step.add Step.lean 17

Fai un tramo de pasos e despois outro. Chegamos ao mesmo punto que dar o seu número combinado de pasos directamente desde o comezo.

Step.move Step.lean 22

A partir de dous estados completos idénticos, dar o mesmo número de pasos adicionais aínda dá resultados idénticos.

Step.push Step.lean 26

Unha tradución que conserva un paso tamén conserva o resultado de calquera número de pasos sucesivos desde o principio.

Step.count Step.lean 32

Comeza en cero e engade un cada vez. A lectura é igual ao número de pasos dados.

Step.injective Step.lean 37

Se un paso nunca funde estados distintos, ningún número finito de pasos os funde tampouco.

Step.forward Step.lean 42

Se un estado completo recorre, todos os estados alcanzados máis tarde ao longo dese camiño tamén recorren.

Step.no\_early\_repeat Step.lean 50

Se o estado no slot k nunca regresa, nin ese slot nin calquera slot anterior pode ter o seu estado repetido máis tarde.

Step.cycle Step.lean 58

Cando un paso nunca combina estados, unha repetición en calquera lugar do camiño é equivalente ao estado inicial que regresa.

Step.far Step.lean 68

Se o estado inicial regresa unha vez, volverá outra vez despois de calquera prazo que nomeemos.

Step.rare Step.lean 77

Cando un paso nunca se funde con estados, o estado nun momento elixido nunca volve significa exactamente que todo o camiño está libre de repeticións.

## 76

**Aparecendo de novo e desaparecendo de novo.**

Ao principio é verdadeiro e, a continuación, é falso desde a posición 1 ata a posición k. Cando se require que o rexistro sexa realizable, non se pode omitir esta condición.

Again.earliest Again.lean 24

Con un si inicial e k respostas no en fila, ningunha desas k ranuras pode ter o estado inicial.

Again.minimal Again.lean 31

Mentres o estado inicial permaneza fóra durante a interrupción, dicindo que si só no estado inicial reproduce o rexistro.

Again.admissible Again.lean 33

Un si inicial seguido por k non respostas é posible exactamente cando a máquina evita o estado inicial durante ese estiramento.

Again.at\_time Again.lean 38

Dado ese rexistro, cada proba permitida di que si nun momento determinado exactamente cando a máquina está de volta ao estado inicial.

Again.infinitely Again.lean 47

Se o estado inicial dá un si e se repite, haberá un si posterior por moito que esperemos.

Again.weak Again.lean 52

Dado un posible rexistro de interrupción, cada proba permitida debe dicir si de novo exactamente cando o estado inicial se repite.

Again.often\_iff Again.lean 60

Baixo a mesma premisa, as condicións que garanten outro si tamén garanten un si posterior máis aló de calquera prazo.

Again.after\_loss Again.lean 65

Cada proba que comeza con si e non dá ningún paso máis tarde debe dicir si de novo exactamente cando o estado inicial se repite.

Again.relapse Again.lean 75

Se a interrupción dura polo menos un intervalo e o estado inicial se repite, non se repiten respostas despois de cada prazo.

Again.incompatible Again.lean 85

Se un non pode ocorrer máis aló de cada prazo, non hai tempo desde o que a resposta permaneza si para sempre.

Again.no\_law Again.lean 90

Unha regra e unha posible interrupción de lonxitude positiva por si só non pode forzar a cada proba fixa a dicir si para sempre.

Again.split Again.lean 97

Ou todos os test permitidos din si repetidamente sen que permanezan si ou algún test permitido nunca di si de novo.

## 77

**O estado no último día da interrupción**

Leia non desde a ranura 1 ata a ranura k e si para sempre despois. Para k positivo o estado no último no determina se esta lectura é posible.

Restoration.unpack Restoration.lean 14

Un calendario que comeza con si, que se interrompe por varias franxas e que despois permanece así ten unha interrupción e unha eventual continuidade.

Restoration.forbid Restoration.lean 21

Se un si permanente finalmente segue á interrupción, o estado completo do seu slot final nunca pode volver.

Restoration.optimistic Restoration.lean 32

Se ese último estado nunca volve, excluír todos os estados visitados durante a interrupción. Entón cada ranura da seguinte en diante dá si.

Restoration.pessimistic Restoration.lean 44

Baixo a mesma condición, deixando que só o estado inicial conte como si dá un calendario con só un si no slot cero.

Restoration.criterion Restoration.lean 54

Despois de polo menos un non consecutivo, a recuperación permanente no día especificado é posible exactamente cando o estado final da interrupción nunca se repite.

Restoration.eventual Restoration.lean 60

Se algunha lectura finalmente se recupera permanentemente despois da interrupción, hai unha lectura que se recupera permanentemente tan pronto como remata a interrupción.

Restoration.alternatives Restoration.lean 67

Sempre que sexa posible a recuperación permanente, a mesma regra tamén permite outra lectura que nunca diga si de novo despois da interrupción.

Restoration. never\_compelled Restoration.lean 76

Dada unha posible interrupción, a regra por si só non pode facer que cada lectura se recupere permanentemente inmediatamente despois.

Restoration.all\_lengths Restoration.lean 81

Se un paso nunca funde estados e un rexistro de recuperación permanente despois dunha interrupción positiva é posible, entón cada rexistro é posible.

Restoration.shorter Restoration.lean 85

Se a recuperación permanente é posible despois dunha interrupción máis longa, unha lectura diferente pode producir unha interrupción máis curta tamén.

Restoration.boundary Restoration.lean 89

Cunha interrupción de lonxitude cero, un único punto estacionario pode dar un si permanente. Xa non necesitamos o último estado para manterse afastado.

## 78

**Contando estados completos**

Contar só estados distintos realmente alcanzables desde o punto de partida escollido. As mesmas lecturas poden chegar de diferentes estados en días diferentes.

Size.count\_bound Size.lean 14

Unha lista que conteña unha secuencia de estados distintos debe ser polo menos tan longa como esa secuencia.

Size.segment Size.lean 28

Se os estados nun tramo dun camiño son todos distintos, calquera límite superior na conta para todo o camiño debe ser polo menos a lonxitude dese tramo.

Size.grow Size.lean 35

Un límite superior válido na conta do estado permanece válido se o aumentamos.

Size.collision Size.lean 39

Se son alcanzables como máximo n estados, polo menos dúas ranuras desde cero ata n xa comparten un estado.

Size.forced\_cycle Size.lean 47

Con un número finito de estados alcanzables e sen fusión nun paso, o estado inicial debe repetirse.

Size.two\_signs Size.lean 51

Nun sistema tan finito, unha vez que un si cede o paso a un non, ambas lecturas recíprocanse máis aló de calquera data futura.

Size.minimum Size.lean 57

A recuperación permanente despois dunha interrupción de k slots consecutivos require polo menos k máis 2 estados completos.

Size.merging Size.lean 61

Se un número finito de estados alcanzables producen recuperación permanente, a función de paso non pode ser un a un en todo o espazo de estados.

Size.autonomous\_cover Size.lean 68

Se a ranura j repite un estado anterior, ningún novo estado aparecerá despois. Vemos no máximo j estados en todo.

Size.exact\_cap Size.lean 81

Un límite de n cobre todos os estados alcanzables se e só se algún estado xa se repite nos primeiros n máis 1 slots.

## 79

**Que nos pode dicir unha mostra finita do futuro?**

Que k conte respostas consecutivas no e m as respostas consecutivas si que vimos despois. A menos que digamos o contrario, xa vimos polo menos un si despois da interrupción.

Window.from\_forever Window.lean 15

Se a resposta inicial é si e cada ranura despois da interrupción dá si, todo o calendario cumpre o patrón de destino.

Window.across Window.lean 27

Unha vez que vimos unha recuperación, o estado completo en calquera ranura da interrupción difire de cada estado posterior na mostra.

Window.loop Window.lean 42

Se un estado completo se repite durante a execución de respostas si despois da recuperación, a resposta permanece si para sempre.

Window.cost Window.lean 58

Despois de k respostas no consecutivas seguidas por m respostas si consecutivas, un posterior no require polo menos k máis m estados completos.

Window.guarantee Window.lean 66

Dado un tramo positivo de recuperación observada, un límite superior estritamente por baixo de k máis m garante unha recuperación permanente.

Window.universal Window.lean 70

Esta desigualdade estrita funciona para cada máquina que definimos. Non necesitamos ningún diagrama de cableado para ningunha máquina en particular.

Window.three\_observations Window.lean 73

Con, como máximo, catro estados, dous días de non seguidos por si desde o terceiro ao quinto día, garantía de si para sempre.

## 80

**Un cadrado giratorio e un contador que se para**

Un exemplo escurece de novo logo de que remata a mostra. O outro permanece aceso despois diso. Mostran os límites do tempo que necesitamos ver e de cantos estados necesitamos producir o rexistro.

Wheel.position Wheel.lean 14

O mostrador avanza unha posición á vez. Divide o número total de pasos polo número de posicións e o resto di onde estamos.

Wheel.wheel\_size Wheel.lean 21

Un cadrado cun número positivo de posicións visítalos a todos. Calquera límite que o cubra debe ser polo menos o número de posicións.

Wheel.sample Wheel.lean 32

Un cadrado con só k máis m posicións pode dar un primeiro si, entón k non respostas seguidas por m respostas si.

Wheel.fails\_next Wheel.lean 48

Ao día seguinte do último "si" coñecido, este marcador volve ao "non".

Wheel.sharp Wheel.lean 54

Para k e m positivos, a mostra garante que si a partir de entón para todas as máquinas permitidas exactamente cando o límite superior é inferior a k máis m.

Wheel.stops Wheel.lean 64

Un contador diferente avanza unha posición á vez e para para sempre na posición k máis 1.

Wheel.lasts Wheel.lean 71

Este contador de parada produce o rexistro completo de exactamente k slots escuros seguidos de si para sempre.

Wheel.hold\_size Wheel.lean 78

Comezar en cero e parar no final leva só k máis 2 estados para todo o camiño.

Wheel.attainable Wheel.lean 81

Con polo menos unha ranura escura, hai un exemplo de recuperación permanente exactamente cando permitimos polo menos k máis 2 estados.

Wheel.twin Wheel.lean 88

O mostrador e o contador de parada coinciden en cada ranura ata o final das observacións. Na seguinte ranura, unha se escurece e a outra permanece iluminada.

Wheel.threshold Wheel.lean 104

Con un límite de catro estados, si nos días tres e catro queda curto. Ver o "si" ao día cinco é suficiente.

Páxinas · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[Seguinte entrada · 81](book-3-3.md#81)

[Guía de lectura](README.md) · [Ler xuntos (5)](lessons.md) · [Pasaxes da Biblia (66)](scripture.md) · [Preguntas da Biblia (265)](questions.md) · [O que supomos (144)](premises.md) · [O que podemos concluír (49)](claims.md)
