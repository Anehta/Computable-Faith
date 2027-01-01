# Credo · 2 · Da existencia a Cristo? · 41–72

[Guía de lectura](README.md) · [Ler xuntos (5)](lessons.md) · [Pasaxes da Biblia (66)](scripture.md) · [Preguntas da Biblia (265)](questions.md) · [O que supomos (144)](premises.md) · [O que podemos concluír (49)](claims.md)

Galego · [English](../en/book-2-2.md) · [简体中文](../zh-Hans/book-2-2.md) · [Índice de linguas](../../LANGUAGES.md)

> Esta tradución foi feita por un ordenador e pode conter erros. Compara esta tradución co orixinal antes de ensinar a partir dela. O texto en inglés aparece onde falta unha tradución.

Esta edición de lectura segue os números de páxina orixinais. Comprobe o orixinal para diagramas, fórmulas e experimentos.

Páxinas · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72)

## 41

**Como dicimos "polo menos este número"?**

Primeiro asegúrese de que podemos contar o número necesario de obxectos. Despois, combínase preguntas máis pequenas nunha táboa de respostas por número.

Equality.fill\_depth Spectrum.lean 43

Pedir sucesivamente máis obxectos distintos engade o mesmo número de cuantificadores anidados.

Equality.makes\_space Spectrum.lean 50

Unha vez que atopamos un número determinado de obxectos distintos, ningunha lista máis curta pode conter todos eles.

Equality.fill\_correct Spectrum.lean 64

Dado que temos algúns obxectos distintos, podemos atopar o número necesario de novos exactamente cando a capacidade total é suficiente.

Equality.atLeast\_correct Spectrum.lean 85

A frase que escribimos para "polo menos este moitos" realmente expresar un límite inferior na conta.

Equality.capacity Spectrum.lean 88

Unha sala con un número fixo de asentos pode acomodar un grupo exactamente cando as persoas non son máis numerosas que os asentos.

Equality.sharp Spectrum.lean 98

Para probar se hai polo menos un obxecto máis, parar un curto dá unha resposta errónea. En xeral, non podemos baixar o límite do cheque.

Equality.word\_ok Spectrum.lean 109

Escribir un programa que diga si ou non como unha frase lóxica preserva a súa resposta.

Equality.yes\_branch Spectrum.lean 112

Cando a condición se mantén, só necesitamos a primeira das dúas respostas.

Equality.no\_branch Spectrum.lean 117

Cando a condición falla, só necesitamos a segunda resposta.

## 42

**Que preguntas están máis aló da linguaxe?**

Usamos só lóxica de primeira orde, igualdade e variables sen máis significado. Engadir nomes, cores ou relacións require un novo estudo.

Equality.profile\_correct Spectrum.lean 126

Converte as respostas para cada conta nunha secuencia de preguntas. Para cada conta máis aló do límite elixido, use a resposta final de novo.

Equality.profile\_depth Spectrum.lean 140

As preguntas sobre os contidos permanecen dentro do límite escollido para o anidación.

Equality.sizes\_only Spectrum.lean 153

Nunha linguaxe con igualdade só, cada frase sen variables abertas pode ser substituída por unha combinación de limiares na conta. Isto funciona en dominios finitos e infinitos.

Equality.spectra Spectrum.lean 165

Enumere os valores de verdade para cada tamaño a partir de cero. As oracións que usan só igualdade expresan exactamente as listas que finalmente deixan de cambiar.

Equality.formula\_fixed Spectrum.lean 189

Con só un lugar para identificar un obxecto e sen nomes ou relacións adicionais, renomear todo preserva o xuízo.

Equality. formulas\_cannot\_name Spectrum.lean 193

Se unha fórmula deste tipo selecciona exactamente un obxecto, non pode haber dous obxectos distintos para comezar.

Equality.no\_parity Spectrum.lean 197

Ningunha única frase usando só igualdade pode probar se o tamaño é par para cada tamaño finito positivo.

Equality.nat\_room Spectrum.lean 205

Por moitos lugares que especificemos, hai suficientes números naturais distintos para enchelos.

Equality.no\_finiteness Spectrum.lean 209

Calquera oración que use a igualdade só que se mantén en cada dominio non baleiro finito tamén se mantén no dominio infinito de todos os números naturais.

## 43

**Existir aquí e existir en todas partes**

A necesidade é sempre relativa ás posibilidades que admitimos. Atopar algo aquí non nos dá dereito a asumir que cada caixa non está baleira.

Possibility.unavoidable Possibility.lean 21

Cando cada cousa debe vir con todo o que precisa, un caso non está baleiro exactamente cando a fonte común está presente.

Possibility.necessary\_iff Possibility.lean 25

Cando se respectan todas as dependencias, a fonte común está presente en todos os casos exactamente cando cada caso non está baleiro.

Possibility. one\_necessary\_source Possibility.lean 30

Combina as tres regras para unha fonte común con dúas condicións en cada mundo. Cada mundo non está baleiro e contén todo o que os seus membros precisan. Entón unha única fonte está presente en todas partes.

Possibility. path\_characterization Possibility.lean 42

Cada lista que respeta as dependencias e inclúe A debe incluír B exactamente cando podemos seguir as dependencias de A a B.

Possibility. robust\_necessity Possibility.lean 46

Entre todas as listas non baleiras que respectan as dependencias, a fonte común é a única indispensable para cada lista.

Possibility. no\_modal\_shortcut Possibility.lean 59

Mesmo con algo aquí e unha fonte única no diagrama, permitindo unha lista baleira descarta calquera cousa que estea presente en todas partes.

Possibility.shifting Possibility.lean 69

A e B se turnan. Alguén está sempre presente, pero ninguén está presente todo o tempo.

Possibility. common\_by\_omission Possibility.lean 82

Supoñendo que ningunha lista está baleira, podemos combinar as ausencias de calquera dúas listas, e unha lista é finita. Polo menos unha persoa nunca está ausente.

Possibility.endless\_loss Possibility.lean 106

Continúa elevando o punto de partida da lista de números enteiros. Cada lista non está baleira e podemos seguir reducindo. Finalmente, cada número enteiro queda fóra.

Possibility. indistinguishable\_doubles Possibility.lean 114

Dúas persoas sempre poden aparecer xuntos mesmo cando todas as regras se cumpren. A presenza constante deixa aberta a singularidade.

## 44

**Se as persoas están presentes xuntos, por que o seu número aínda é incerto?**

Limitar a lista o máximo posible só mostra que todos os que quedaron están sempre presentes. Aínda temos que preguntar se hai dúas que se poden diferenciar.

Presence.minimum Presence.lean 23

Se podemos combinar as ausencias e ter unha lista finita, algunha lista contén exactamente as persoas que están sempre presentes.

Presence.iff\_minimum Presence.lean 49

Dado unha lista finita, podemos combinar calquera dos dous conxuntos de ausencias exactamente cando existe unha lista que contén todas e só as persoas sempre presentes.

Presence.unique\_pattern Presence.lean 55

As condicións das listas aseguran que sempre estea presente polo menos unha persoa. Todas estas persoas comparten un patrón de apariencia.

Presence.unique\_bearer Presence.lean 61

A necesidade dunha lista que separe cada par de persoas distintas dános a garantía adicional de que só unha persoa está sempre presente.

Presence.joint\_room Presence.lean 72

No exemplo onde unha persoa é opcional e todos os outros están sempre presentes, podemos preservar as ausencias de dúas listas á vez.

Presence.necessary\_room Presence.lean 80

Neste exemplo todos agás a persoa opcional están sempre presentes.

Presence.mem\_enum Presence.lean 92

A lista finita de números que xeramos realmente inclúe todos os números no rango especificado.

Presence.any\_size Presence.lean 103

Calquera número enteiro positivo pode ser o número exacto de persoas sempre presentes. Aínda que as listas varían, esas persoas poden compartir un único patrón de aparicións.

## 45

**Como as dependencias individuais forman un camiño?**

Aquí seguimos as frechas dos resultados de volta ás condicións. A finalización de cada camiño, a reunión de ramas e a conexión do diagrama abordan cada un un problema diferente.

Path.one Dependence.lean 20

Unha dependencia directa é xa un camiño de dependencia.

Path.append Dependence.lean 22

Se podes chegar a A e despois ir de A a B, unindo os dous camiños chegarás a B.

Path.along Dependence.lean 27

Unha propiedade preservada ao longo de cada beira é preservada ata o outro extremo de calquera camiño finito.

Ground.pinned Dependence.lean 56

Retroceder desde un punto sen requisitos previos só nos leva a ese punto.

Ground.bound Dependence.lean 61

Se cada busca retrógrada remata, podemos ir de calquera punto a un sen máis requisitos.

Ground.normal Dependence.lean 72

Se cada busca retrógrada remata e cada bifurcación pode volver a unirse, só chegamos a un punto de partida final dun lugar dado.

Ground.transport Dependence.lean 90

Se cada busca ao revés remata e as ramas poden volverse a unir, dous puntos conectados cando ignoramos as direccións das frechas conducen ao mesmo punto de partida final.

Ground.one\_source Dependence.lean 100

Unha rede non baleira, a terminación de cada busca de retroceso, ramas que se poden volver a unir e un diagrama conectado garantían unha única fonte común.

Forks.without\_contact Forks.lean 11

Mantén a terminación e a regra para forquillas pero permite dous puntos illados. Podemos perder a fonte común.

Forks.without\_join Forks.lean 28

Mantén a conexión e a terminación pero deixa que unha cousa dependa de dúas condicións non relacionadas. De novo podemos perder a fonte común.

## 46

**Ter unha fonte descarta rastrexar para sempre?**

Poder chegar ao mesmo lugar finalmente é diferente de ter todos os camiños chegando ao final.

Ground.near\_forward Dependence.lean 106

Calquera ruta que podamos seguir ao longo das frechas permanece aberta despois de borrar as direccións.

Ground.near\_backward Dependence.lean 111

Elimina as direccións e tamén podemos seguir unha ruta ao longo das frechas ao revés.

Ground.conditions Dependence.lean 116

Cunha fonte común non hai partes illadas. As ramas de cada bifurcación poden reunirse na fonte.

Ground.exact Dependence.lean 122

Nunha rede non baleira onde cada busca retrógrada remata, ter unha única fonte común é equivalente a estar conectado con cada bifurcación capaz de volverse a unir.

Ground.unique\_primitive Dependence.lean 126

Unha vez que temos unha fonte común sen requisitos previos, non hai un segundo punto de partida independente no diagrama.

Ground.rank Dependence.lean 129

Se un nivel marcado por un número natural diminúe estritamente con cada paso atrás, a busca debe rematar.

Forks.without\_stop Forks.lean 51

Cada número depende dun maior. O diagrama está conectado e as ramas poden unirse, pero nunca chegamos a un punto de partida.

Forks. termination\_not\_required Forks.lean 76

En cada paso podemos ir directamente a cero ou seguir indo a números maiores. Aínda hai unha única fonte común, pero algúns camiños non rematan nunca.

## 47

**Que podemos aprender dos rexistros?**

Para poder buscar unha resposta, só se precisa correspondencia. Deixan aberto se alguén aprendeu a usalo ou pode controlar o resultado.

Info.readable\_iff Information.lean 35

Podemos buscar unha resposta dun sinal só exactamente cando a resposta é a mesma en calquera dúas situacións dando ese sinal.

Info.complete\_iff Information.lean 45

Un sinal responde a cada pregunta de si ou non sobre os ensaios se e só se ensaios distintos sempre dan sinais distintos.

Info.propagate Information.lean 54

Supoñamos que hai unha fonte común, cada busca retrógrada remata e os inputs determinan os resultados posteriores. Os rexistros idénticos na fonte dan entón rexistros idénticos en toda a rede.

Info.source\_criterion Information.lean 63

Nesta rede determinista, a fonte pode distinguir todos os ensaios exactamente cando os rexistros de toda a rede xuntos poden distinguilos.

Info.first\_difference Information.lean 71

Se a rede cambia e os inputs determinan os resultados descendentes, só a fonte pode cambiar mentres que todos os seus inputs directos permanecen fixos.

Info.frozen Information.lean 83

Cando os inputs determinan os resultados en aval e cada busca de retroceso remata, a fixación da fonte común fixa toda a rede.

Info.powers Information.lean 87

Se o sinal distingue cada caso, ser capaz de poñelo en calquera valor posible é equivalente a ser capaz de realizar calquera descrición alcanzable dun caso.

Info.signal\_not\_control Information.lean 96

A mesma pantalla distingue dúas situacións. Un controlador pode seleccionar ambos e outro pode seleccionar só un. Ver a diferenza non garante o control.

Info.internal\_limit Information.lean 106

Se cada estado pode codificar só unha pregunta, polo menos unha pregunta de si ou non sobre os estados estará ausente da lista.

Info.two\_laws Information.lean 118

Dous puntos cunha única dependencia unidireccional cumpren as tres condicións. Os camiños rematan, as ramas poden volverse a unir e o diagrama está conectado.

Info.need\_local\_law Information.lean 129

Permitir que un punto río abaixo cambie por si só. A fonte pode permanecer fixa mentres os rexistros combinados aínda distinguen dous casos.

## 48

**Como podemos conectar dous nomes?**

Primeiro, requírense pistas consistentes. Le cada un dos enlaces da mesma persoa en calquera dirección e segue os enlaces un a un ao longo dunha cadea.

Names.rev Names.lean 25

Se unha cadea de pistas da mesma persoa leva de A a B, tamén leva de B a A.

Names.trans Names.lean 30

Se a evidencia vincula A a B como a mesma persoa, e tamén vincula B a C deste xeito, liga A a C.

Names.same Names.lean 32

Se cada pista da mesma persoa é fiable, unha cadea destas pistas aínda identifica unha persoa.

Names.conflict Names.lean 40

Se un rexistro fiable di que os nomes de dous grupos diferentes refírense a persoas diferentes, as persoas destes grupos deben ser distintas.

Names.card Names.lean 48

Dous nomes están conectados por ligazóns de mesma persoa exactamente cando as listas de nomes accesibles desde cada un son idénticas.

Names.faithful Names.lean 55

Sen conflito, podemos asignar unha persoa diferente a cada grupo de nomes conectados e satisfacer todas as pistas.

Names.consistent Names.lean 59

A asignación de todos os nomes ás persoas é posible exactamente cando ningún par explicitamente chamado diferente tamén está conectado por ligazóns da mesma persoa.

Names.equality Names.lean 65

Con pistas consistentes e sen límite no número de persoas, dous nomes deben referirse á mesma persoa só se unha cadea de pistas da mesma persoa os conecta.

## 49

**Cando podemos descartar a outra persoa?**

Podemos unir dous nomes? Compara unha pregunta similar na rede. Se todos deben pasar por unha persoa, iso descarta outros equipos exitosos?

Names.fuse Names.lean 71

Unha vez que substituímos o número de Bs por As, ambos teñen o mesmo número.

Names.changed Names.lean 73

Cando unimos dous grupos de números, calquera número previamente distinto que se iguale debe vir deses dous grupos.

Names.can\_merge Names.lean 82

Se non hai ningunha pista que diga que os dous grupos chaman a persoas diferentes, tratalos como unha persoa aínda se adapta a todas as condicións coñecidas.

Names.inequality Names.lean 92

Con pistas consistentes, dous nomes deben referirse a persoas diferentes se e só se polo menos unha pista entre os dous grupos di que as persoas son diferentes.

Names.undecided Names.lean 98

Sen unha cadea de persoas iguais nin probas de persoas diferentes, podemos arranxar un caso cunha persoa e outro con dúas.

Names.elimination Names.lean 104

Se a lista realmente inclúe a todos e eliminamos a todos os outros candidatos, podemos identificar o que queda.

Network.aligns Network.lean 10

Na rede de proba, a persoa que decide se o equipo cubre todas as rutas é a mesma persoa por onde debe pasar cada ruta cara a unha terminal pública.

Network.one Network.lean 24

Marca os dous terminais como persoas tamén. Aínda hai unha persoa a través da cal deben pasar todas as rutas.

Network.both\_teams Network.lean 36

Que unha persoa pode cubrir todas as rutas. Os outros tamén poden ter éxito cubrindo ambas as terminais.

Network.weaker Network.lean 44

Mesmo con só unha persoa en cada ruta, ambos equipos dunha división poden ter éxito. Os dous requisitos son diferentes en forza.

## 50

**Que puntos deben pasar por cada ruta?**

Especifica os puntos que podemos usar ao longo dun camiño. Se existe un camiño por esa rexión, podemos estudar que puntos necesita cada ruta.

Route.start Routes.lean 19

Unha rexión que permita unha ruta completa debe incluír o seu punto de partida.

Route.last Routes.lean 24

Unha rexión que permita unha ruta completa debe incluír tamén o seu destino.

Route.relax Routes.lean 29

Amplía a rexión e todas as rutas abertas permanecerán abertas.

Route.prepend Routes.lean 34

Engade un paso na parte dianteira e inclúe o novo punto de partida na rexión para facer unha ruta máis longa.

Route.append Routes.lean 38

Dous camiños que se cruzan en dúas partes na mesma rexión tamén forman un camiño nesa rexión.

Route.plain Routes.lean 43

Levante as restricións en puntos ao longo do camiño e todas as rutas abertas previamente permanecerán abertas.

Route.paths Routes.lean 48

Se existe un camiño, podemos seguirlo cando cada punto está permitido.

Route.tails Routes.lean 53

Desde cada punto ao longo dunha ruta permitida podemos continuar ao seu destino orixinal.

Route.trim Routes.lean 58

A eliminación de puntos inalcanzables desde un lugar de inicio anterior preserva esta parte da ruta polo punto de inicio actual.

RouteOrder.closed Routes.lean 71

Se o rastrexo de volta un paso a un momento debe terminar, rastrexar polo menos un paso a un momento non pode continuar para sempre.

RouteOrder.lower\_of\_ne Routes.lean 80

Para chegar dun punto A a outro punto B, hai polo menos un paso.

RouteOrder.no\_loop Routes.lean 85

Se cada busca ao revés remata, ningún número positivo de pasos pode levarnos ao mesmo lugar.

## 51

**En que orde debemos pasar por estes puntos?**

Rastrexar unha mensaxe desde o destinatario ata a fonte. Se cada ruta de volta desde B pasa por C, entón C está máis preto da fonte que B ou é B en si.

RouteOrder.antisym Routes.lean 89

Supón que toda busca ao revés debe parar. Se podemos rastrexar A de volta a B e B de volta a A, deben estar na mesma posición.

RouteOrder.minimal Routes.lean 95

Cando remata cada busca ao revés, calquera conxunto de puntos candidatos non baleiros ten polo menos un dos que podemos rastrexar ata ningún outro candidato.

RouteOrder.self Routes.lean 108

Cada ruta que comeza nun punto inclúe ese punto.

RouteOrder.endpt Routes.lean 109

Todas as rutas a un determinado destino inclúen ese destino.

RouteOrder.transfer Routes.lean 111

Se un punto requerido é diferente do punto de partida, segue sendo inevitable despois de calquera primeiro paso.

RouteOrder.below Routes.lean 114

Se podemos chegar á fonte, tamén podemos chegar a todos os puntos que se atopan en todos os camiños cara a ela.

RouteOrder.comesAfter Routes.lean 117

Cada camiño cara á fonte pasa por A. Cada camiño desde A ata a fonte pasa por B. Así que o camiño orixinal tamén debe pasar por B.

RouteOrder.if\_children Routes.lean 120

Antes de chegar á fonte, se un punto é inevitable despois de cada primeiro paso posible, xa é inevitable.

RouteOrder.compare Routes.lean 127

Os puntos de cada ruta desde un lugar dado ata a fonte teñen unha orde. Polo menos unha de calquera dúas está en cada ruta desde a outra ata a fonte.

RouteOrder.nearest Routes.lean 142

De calquera grupo non baleiro de puntos inevitables compartidos podemos escoller o máis próximo á fonte. Todos os outros deben pasar por ela para chegar á fonte.

## 52

**Cando as reunións en pares implican que unha persoa estea presente durante todo?**

Contar só puntos marcados como persoas con antelación. As rutas poden compartir unha máquina sen compartir unha soa persoa.

Bottleneck.flip Bottleneck.lean 25

Se as rutas de A e B comparten un punto inevitable, o intercambio de A e B preserva ese feito.

Bottleneck.backwards Bottleneck.lean 29

Se as marcas en dous camiños non se sobrepoñen, intercambiar os camiños deixa que sexan disxuntos.

Bottleneck.consolidate Bottleneck.lean 35

Supoñamos que cada posible paso atrás neste lado comparte unha persoa inevitable co outro lado. Podemos atopar unha persoa que ambos os lados deben pasar.

Bottleneck.advance Bottleneck.lean 48

Se os lados non teñen unha persoa inevitable en común, un lado aínda por detrás da fonte pode dar polo menos un paso atrás e manter esa propiedade.

Bottleneck.lift Bottleneck.lean 55

Supón que dúas rutas non comparten xente. Se o punto que queremos engadir non comparte ningunha persoa coa outra ruta, podemos engadir ese paso con seguridade.

Bottleneck.base Bottleneck.lean 63

Cando un extremo xa é a fonte e os dous lados non comparten ningunha persoa inevitable, podemos escoller directamente dúas rutas que non comparten ningunha persoa.

Bottleneck.disjoint\_routes Bottleneck.lean 70

Se cada busca retrospectiva remata, dous bandos sen ningunha persoa inevitable en común teñen rutas completas que non comparten ningunha persoa.

Bottleneck.pair\_iff Bottleneck.lean 92

Cada par de rutas rastrexadas desde os dous destinatarios comparten unha persoa exactamente cando hai unha persoa que ningunha das partes pode evitar.

Bottleneck.common Bottleneck.lean 113

Dado unha fonte e un destinatario, supón que cada busca retrospectiva remata e cada par de rutas completas comparte unha persoa. Entre as persoas de cada ruta, exactamente unha está máis preto da fonte.

Bottleneck.from\_gate Bottleneck.lean 130

Se unha persoa está en cada ruta, calquera dúas rutas, por suposto, vai atopar esa persoa.

Bottleneck.criterion Bottleneck.lean 133

Nas condicións da nosa rede, comprobar se cada par de rutas comparte unha persoa é equivalente a comprobar un único mensaxeiro común máis próximo á fonte.

Bottleneck.failure Bottleneck.lean 139

Se non hai ningunha persoa en cada ruta da rede, podemos escoller dúas rutas que non comparten ningunha persoa.

## 53

**Trazando diferenzas no que recibimos de volta ao remitente**

Pon todas as mensaxes dos destinatarios xuntos. Se os inputs determinan as saídas, unha diferenza nas saídas leva a unha diferenza a montante.

Transmission.trace\_change Transmission.lean 22

Nunha rede onde os insumos determinan os resultados posteriores, diferentes rexistros no receptor permiten rastrexar un camiño de diferenzas ata a fonte.

Transmission. carries\_difference Transmission.lean 40

Se os rexistros posteriores distinguen dous ensaios, o rexistro en cada posto inevitable debe distinguilos tamén.

Transmission.clarity Transmission.lean 46

Se os rexistros recibidos distinguen todos os casos, o rexistro en calquera posto común a cada ruta tamén os distingue a todos.

Transmission.source\_clear Transmission.lean 54

Se os rexistros recibidos distinguen todos os casos, o rexistro na fonte tamén os distingue a todos.

Transmission.read\_together Transmission.lean 58

Nestas condicións, a fonte e o post compartido poden responder as mesmas preguntas de si ou non sobre os ensaios dos seus rexistros.

Transmission.source Transmission.lean 91

En condicións de rede completa hai unha única fonte común. Está presente en todos os casos e os seus rexistros distinguen todos os ensaios.

Transmission.channel Transmission.lean 97

Para tal fonte hai exactamente un posto humano máis próximo común a cada ruta. Ocupa un lugar diferente da fonte e distingue tantas probas.

Transmission.combined Transmission.lean 104

Traer os dous argumentos nunha rede identifica tanto a fonte común única como o posto compartido máis próximo a ela.

Transmission.no\_visibility Transmission.lean 111

Se os rexistros posteriores non distinguen todos os ensaios, podemos dar un exemplo onde a fonte distingue ensaios que o inevitable post non pode.

## 54

**Combinar listas de infinitas persoas**

Comezar cun método matemático xeral. Engade unha persoa á vez e permítelle combinar calquera cadea de listas anidadas.

Chain.le\_self Chain.lean 26

Todos os que están nunha lista pertencen a esa lista.

Chain.antisym Chain.lean 28

Se cada unha das dúas listas contén a outra, enumeran as mesmas persoas.

Chain.trans Chain.lean 31

Todos na lista A están na lista B. Todos na lista B están na lista C. Así que todos na lista A están na Lista C.

Chain.member Chain.lean 34

Combina as persoas de varias listas e cada lista orixinal está contida na lista combinada.

Chain.extend Chain.lean 50

Engadir unha persoa escollida mantén a todos na lista.

Chain.compareWith Chain.lean 52

Compara calquera etapa cunha etapa que cumpra a regra para engadir unha persoa á vez. A outra etapa encaixa dentro dela ou xa contén o seu seguinte paso.

Chain.tight Chain.lean 72

Cada etapa que construímos conforme o especificado cumpre a regra de engadir unha persoa á vez.

Chain.tower Chain.lean 102

Pódese comparar as listas cultivadas da forma especificada. De calquera dos dous, un debe conter o outro.

Chain.top Chain.lean 108

Escolla alguén novo sempre que falte alguén e permita que se combinen listas anidadas. Podemos incluír a todos.

Chain.induction Chain.lean 120

Supoñamos que unha propiedade mantén a lista baleira, sobrevive engadindo calquera persoa e sobrevive combinando listas anidadas. Entón vale para a lista de todos.

## 55

**Canto implican tres regras de votación xuntas?**

Máis votos non poden facer dano. Reverter cada voto inverte o resultado. Contar as filas primeiro e as columnas primeiro dá a mesma resposta en cada táboa cadrada.

Selection.endpoints Selection.lean 31

Se máis votos a favor non poden facer dano e reverter todos os votos inverte o resultado, o rexeitamento unánime perde e a aprobación unánime gaña.

Selection.exclusive Selection.lean 36

Segundo estas dúas regras, dous equipos sen membros compartidos non poden levar a proposta cada un por si só.

Selection.no\_split Selection.lean 40

Cando se cumpren as tres regras de votación, dous equipos que perden por separado tamén perden xuntos.

Selection.chain\_limit Selection.lean 68

Toma unha cadea de equipos perdedores anidados de calquera lonxitude. As tres regras garanten que mesmo o equipo combinado perde.

Selection.single Selection.lean 86

Mesmo con un número infinito de votantes, as tres regras aseguran que alguén pode levar a proposta cun só voto.

Selection.individual Selection.lean 95

Supoñamos que máis votos non poden facer mal e que reverter cada voto inverte o resultado. Se unha persoa pode gañar soa, a proposta debe perder sen esa persoa.

Selection.identity Selection.lean 106

Se o resultado de cada voto coincide sempre co voto de A e o voto de B, A e B deben ser a mesma persoa.

Selection.exactly\_one Selection.lean 109

Xuntas, as tres regras dan un único votante decisivo. O resultado sempre coincide coa resposta daquela persoa.

Selection.point\_laws Selection.lean 114

Escoller un votante decidido con antelación e tomar a resposta desa persoa como resultado satisfai realmente as tres regras.

Selection.as\_point Selection.lean 117

Se unha regra coincide co voto dunha persoa en cada votación, é a mesma función que ler ese voto directamente.

Selection.characterization Selection.lean 122

As tres condicións de votación xuntas son equivalentes a ter exactamente un votante cuxo voto sempre determina o resultado.

Selection.no\_anonymous Selection.lean 132

Con dúas persoas distintas, non podemos manter as tres condicións e tamén insistir que o cambio de dous votos nunca cambia o resultado.

## 56

**Que pode cambiar se deixamos caer unha regra?**

Comprobar as tres condicións en pequenos exemplos. Entón, pregunte por separado sobre axudar a todos xuntos e axudar a cada persoa individualmente.

Choices.more\_mono Choices.lean 19

Cando unha maioría de tres xa aprueba, un voto máis non pode causar unha perda.

Choices.more\_dual Choices.lean 25

Inverte os tres votos e o resultado da maioría tamén se inverte.

Choices.table\_result Choices.lean 33

Na mesma mesa de tres persoas, a maioría de filas gaña primeiro e a maioría de columnas perde primeiro.

Choices.without\_exchange Choices.lean 36

A votación por maioría entre tres cumpre as dúas primeiras regras. Sen a regra de fila e columna, unha persoa non ten que decidir o resultado.

Choices.without\_dual Choices.lean 46

Que un voto de si sexa suficiente. Máis votos a favor non poden facer mal e filas e columnas están de acordo, pero reverter todos os votos pode manter o resultado sen cambios. Non ten que decidir ningún votante.

Choices.without\_mono Choices.lean 62

Sempre toman o contrario dun voto en particular. Isto respeta a reversión e a orde de conta, aínda que máis votos si poden facer mal. A regra é que ninguén copia o seu voto.

Choices.common Choices.lean 82

Supoñamos que o éxito para todos xuntos segue as tres regras e ningún beneficiario individual ten dous equipos de éxito desarticulados. Unha mesma persoa decide entón o éxito de cada beneficiario.

Choices. joint\_can\_hide\_backups Choices.lean 99

Mesmo cando o éxito de todos depende dunha soa persoa, un beneficiario en particular pode ter outros axudantes. Marque "todos xuntos" e "cada persoa" por separado.

## 57

**A quen atopamos en cada camiño?**

Un equipo ten éxito cando cada ruta completa cumpre polo menos un membro do equipo.

Cuts.increasing Cuts.lean 23

Unha vez que un equipo cubre todas as rutas de transmisión, engadindo persoas mantén todas as rutas cubertas.

Cuts.presence Cuts.lean 28

Dado un destinatario e unha fonte accesible, alguén pode cubrir cada ruta só exactamente cando esa persoa está en cada ruta.

Cuts.all\_or\_none Cuts.lean 40

Se un equipo falla, os que quedan deben triunfar. Esta condición é equivalente a esixir que cada par de rutas comparta unha persoa.

Cuts.sole Cuts.lean 61

Todos agás unha persoa determinada fallan xusto cando hai unha ruta que non se atopa con ningún outro mensaxeiro.

Cuts.exact\_person Cuts.lean 76

O éxito dun equipo depende só de que unha persoa particular se incorpore exactamente cando cada ruta se cruza con esa persoa e polo menos unha ruta se cruza só con esa persoa.

Cuts.dual\_point Cuts.lean 89

Nunha rede cunha raíz onde o rastrexo sempre remata, exactamente un lado de cada división ten éxito se e só se alguén está en cada ruta e é a única persoa en polo menos unha ruta.

Cuts.coincide Cuts.lean 103

Para estas regras sobre cubrir rutas, se exactamente un lado ten éxito en cada división, as tres condicións de votación xa se cumpren.

Cuts.no\_second Cuts.lean 111

Se exactamente un lado ten éxito en cada división, dúas persoas distintas non poden cubrir todas as rutas só.

## 58

**Ser capaz e disposto a axudar**

Hai dúas formas de usar un vale. Primeiro especifica o que se pode facer e o que custa. A continuación, compara as opcións baixo diferentes formas de puntuación.

Gift.singles Gift.lean 23

Se os nomes non fan diferenza na puntuación, calquera dos resultados que beneficien só a unha persoa deben ter puntuacións iguais.

Gift.strict\_iff Gift.lean 31

Supoñamos que todos os beneficiarios contan igual e axudar a unha persoa máis sempre mellora o resultado. Unha alternativa é estritamente mellor que axudar a unha persoa cando axuda a dúas.

Gift.capacity Gift.lean 57

Segundo as regras de votación, se cada persoa carece dun equipo de apoio independente, exactamente un participante pode traer éxito a todos por si só e é necesario por cada equipo exitoso.

Gift.outcome Gift.lean 74

Se o participante clave pode beneficiar a todos e decide renunciar á súa propia parte, exactamente as outras persoas beneficianse.

Gift.offered Gift.lean 78

Baixo estas suposicións sobre a habilidade e a puntuación, hai unha persoa clave única que pode transferir o seu beneficio a outros. O resultado mellora estritamente cando polo menos outros dous se benefician.

Gift.still\_more Gift.lean 90

Dar puntos extra a unha persoa en particular aínda pode preservar a regra de que manter todos os destinatarios actuais e engadir un máis mellora o resultado.

Gift.reversal Gift.lean 101

Para os mesmos dous usos do cupón, darlle máis peso só a si mesmo pode reverter a preferencia mentres aínda valora cada destinatario adicional.

Roster.sample Roster.lean 10

Con obxectos distintos suficientes nunha lista, podemos relacionar cada un dun número dado de etiquetas a un obxecto diferente.

Roster.expand Roster.lean 25

Se podemos combinar cada persoa de A con outra de B, entón B ten espazo para polo menos tantas persoas como A.

Roster.capacity\_of Roster.lean 29

Se todos caben nun conxunto finito de asentos separados, hai un número exacto. Podemos listar a tanta xente e non máis.

Roster.finite\_score Roster.lean 41

Para calquera poboación finita hai unha forma de puntuar que ignora os nomes e recompensas axudando a unha persoa máis mantendo todos os receptores anteriores.

Roster.test\_case Roster.lean 81

Dá a tres persoas as mesmas opcións para rescatar un vale. Dúas formas de valorar un destinatario adicional aínda poden discrepar sobre renunciar ao vale.

## 59

**O momento dunha mensaxe e a vida do seu remitente**

Dous ensaios teñen insumos anteriores idénticos e respostas posteriores diferentes. No posto inevitable a persoa debe falar en persoa mentres viva.

History.view\_iff History.lean 54

Dous rexistros coinciden ata unha hora cando coinciden en cada momento antes ou durante esa hora.

History.causal History.lean 62

Se as entradas ata cada momento determinan os resultados ata ese momento, todo o historial de entrada determina todo o resultado.

History.lost\_signal History.lean 68

Nun posto reservado para unha persoa viva que fala en persoa, non se emite ningunha mensaxe no momento en que esa persoa morre.

History.silent History.lean 74

Supoñamos que os rexistros anteriores coincidan, a persoa permanece morta durante todo o intervalo posterior e ninguén pode enviar unha mensaxe no seu lugar. Os rexistros do posto coinciden en ambos os ensaios.

History.living\_window History.lean 85

Se as entradas anteriores coinciden pero as novas respostas son diferentes, e a diferenza debe pasar por un post onde só unha persoa viva pode falar en persoa, esa persoa estivo viva polo menos un momento no medio.

History.actual\_again History.lean 94

Conectar unha morte confirmada cun momento posterior cando a mesma persoa está viva. Isto dá a secuencia de vivir de novo despois da morte.

History.same\_bearer History.lean 101

En condicións de rede completa, supoñamos que a mesma persoa inevitable realmente morreu. Unha nova resposta que cumpra as condicións para a fala persoal implica que a persoa estaba viva de novo no intervalo dado.

History.next\_slot History.lean 110

Se o intervalo de tempo se reduce ao seguinte intervalo, a actividade en cuestión ten lugar nese intervalo.

History.fresh\_origin History.lean 117

Nunha rede onde os puntos descendentes non poden cambiar sen causa nin ver o futuro, unha diferenza nas novas respostas debe reflectir unha nova diferenza na fonte.

## 60

**Probar respostas pregrabadas e en directo**

Un terminal conecta a un só poste de retransmisión. Cambiar o cableado pode deixar a saída sen cambios, así que só os rexistros poden levarnos a identificar a persoa errada como inevitable.

Relay.src Relay.lean 34

Coa conexión no experimento de relés, cada punto conduce á mesma fonte que non depende doutro punto.

Relay.graph Relay.lean 43

Este cableado cumpre as tres condicións. Trazando os extremos cara atrás, as ramas poden volverse a unir e todo o diagrama está conectado.

Relay.gate Relay.lean 52

O mensaxeiro conectado ao terminal atópase en cada ruta completa.

Relay.short Relay.lean 63

Para cada terminal podemos dar unha ruta completa con só tres puntos, o terminal, a persoa conectada a el e a fonte.

Relay.unique\_gate Relay.lean 69

Segue o camiño máis curto. Ningún outro mensaxeiro que non sexa o conectado á terminal pode estar en cada ruta.

Relay.first Relay.lean 77

Este mensaxeiro é o mensaxeiro común máis próximo á fonte.

Relay.signal Relay.lean 91

Enviar un sinal no momento escollido e o rexistro de sinal distingue os dous valores de entrada.

Relay.echo Relay.lean 96

Se a recepción non pode preceder o envío e dous rexistros de envío coinciden ata un tempo determinado, a entrega atrasada non pode crear unha diferenza anterior.

Relay.causalPast Relay.lean 106

Cando unha mensaxe é enviada antes da recepción, este experimento de retransmisión non usa ningunha entrada antes de que exista.

Relay.laws Relay.lean 117

Se o envío precede o recibo ou ocorren xuntos, o experimento de relé cumpre todas as condicións de rede listadas aquí.

## 61

**Como afecta a diferenza de tempo ao noso xuízo?**

Use o intervalo 0 para a vida antes da morte e o intervalo 1 para a morte. Compara as explicacións dunha mensaxe recibida só no intervalo 2.

Relay.original Relay.lean 128

A fonte do experimento está presente en todos os casos e o seu rexistro distingue todos os casos.

Relay.channel Relay.lean 131

O inevitable posto ocupa un punto diferente da fonte e transmite información suficiente para distinguir cada caso.

Relay.chosen\_iff Relay.lean 135

Unha persoa é o primeiro intermediario inevitable que buscamos se e só se a conexión realmente pasa a través desa persoa.

Relay.timing Relay.lean 141

Neste experimento, unha nova resposta require o envío despois do corte orixinal e a recepción no novo prazo. Estas condicións tamén son suficientes.

Relay.involved Relay.lean 170

Cada posto humano dá a súa saída ao mesmo tempo. Exigir que só os vivos falemos é, polo tanto, equivalente a esixir que todas estas persoas estean vivas cando envían.

Cases.died Cases.lean 26

En ambos os calendarios a persoa que eliximos estaba viva antes e morta o primeiro día.

Cases.recovered Cases.lean 30

Nestes calendarios o cambio para un retorno posterior á vida determina exactamente se a persoa elixida vive de novo.

Cases.still Cases.lean 39

No calendario sen retorno á vida, esa persoa permanece morta desde o primeiro día en diante.

Cases.old Cases.lean 57

Unha gravación feita con antelación permite que a persoa viva de novo máis tarde ou que permaneza morta para sempre. Ambos casos encaixan no experimento.

Cases.newTrial Cases.lean 62

A alternativa na que a persoa vive de novo e dá unha nova resposta no momento tamén cumpre todas as condicións.

Cases.late\_but\_old Cases.lean 67

A falta de demora na entrega da gravación anterior fai que sexa unha nova resposta no sentido de gravacións anteriores idénticas seguidas de respostas diferentes.

## 62

**Como funciona un guión elixido con antelación?**

Envía un número ao principio. Un sistema automático usa para seleccionar unha resposta. Esta construción permite calquera táboa de busca e deixa a súa viabilidade no mundo real aberta.

Archive.coding Archive.lean 38

Pon un marcador de formato común en cada rexistro público e aínda podemos dicir que contido orixinal era o mesmo.

Archive.key\_read Archive.lean 42

Cada proba ten un número propio. Ler unha vez distingue as probas.

Archive.read Archive.lean 47

Se os rexistros públicos eran distintos para comezar, a aplicación do mesmo formato de publicación mantén os distintos.

Archive.key\_iff Archive.lean 51

Nesta construción, dous ensaios diferentes poden ter historias idénticas na fonte ou no posto clave só antes de que se envíe o número.

Archive.causal\_iff Archive.lean 67

Podemos publicar todos os rexistros no tempo sen usar información futura antes exactamente cando diferentes ensaios teñen resultados idénticos antes de que chegue o número.

Archive.laws Archive.lean 89

Cando os ensaios teñen rexistros distintos e non hai diferenzas antes de que chegue o número, o noso sistema cumpre todos os requisitos para a rede.

Archive.role Archive.lean 99

O sistema preestablecido aínda ten unha fonte común válida e un posto inevitable que transmite toda a información distintiva.

Archive.active Archive.lean 105

Mentres todos estean vivos cando se entregue o número, a publicación automática posterior respecta a regra de que as persoas só falan en persoa mentres están vivas.

Archive.fresh\_iff Archive.lean 112

Coa orde temporal correcta, unha nova diferenza aparece exactamente cando o número sae despois do corte orixinal e os rexistros públicos difieren polo novo prazo.

## 63

**Canto tempo necesitamos un rexistro público?**

Sen un límite independente sobre cando se escolleu o guión, podemos manter cada mensaxe pública exactamente igual e aínda dar resultados opostos para a vida.

Archive.recordable Archive.lean 147

Supoñamos que cada xuízo ten un rexistro público distinto. Se asignamos números ao comezo, podemos entregar os rexistros exactos, se a persoa volve ou non á vida.

Archive.no\_public\_test Archive.lean 155

Deixe que o guión sexa escollido con antelación e mesmo un rexistro público de calquera duración pode encaixar dous calendarios opostos de vida. Ambos pasan os controis da rede.

Archive.compatible\_live Archive.lean 163

Algúns rexistros que diverxen só máis tarde tamén poden vir dunha persoa que volveu á vida e responde no acto. Estas respostas cumpren as condicións para unha resposta verdadeiramente nova.

Archive.remove\_duplicates Archive.lean 171

Tratar os rexistros públicos idénticos como unha única saída. Cada xuízo orixinal aínda pode recuperar o seu rexistro completo.

Archive.nobody Archive.lean 184

Nunha historia de dúas persoas, unha morre e permanece morta mentres a outra permanece viva. Ninguén vive de novo despois da morte.

Archive.stronger\_target Archive.lean 194

Se permitimos que se fixen arranxos anticipados, mesmo un rexistro que siga un camiño persoal especificado non pode garantir ningunha afirmación máis forte que esixa que alguén viva de novo despois da morte.

Archive.existence\_only Archive.lean 202

Se unha reivindicación require que polo menos unha persoa viva de novo despois da morte, a mera existencia de algo non pode establecelo en todos os dominios non baleiros e en todos os calendarios de vida.

Archive.both\_signs Archive.lean 209

No mesmo dominio non baleiro podemos arranxar que alguén viva de novo despois da morte ou que ninguén o faga.

Archive.all\_logs Archive.lean 217

Se permitimos a elección previa dun guión e táboas de busca ilimitadas, cada conxunto de rexistros públicos permite resultados opostos para a vida. Isto inclúe rexistros repetidos.

## 64

**Que pode excluír a mesma mensaxe?**

Fixar o rexistro público difire de fixar os rexistros completos en cada punto. Mesmo este último pode deixar a vida posterior incerta.

Cases.fresh Cases.lean 70

O exemplo dunha resposta no lugar cumpre o requisito de rexistros anteriores idénticos e novas respostas diferentes no segundo día.

Cases.same\_visible\_history Cases.lean 73

Unha gravación anterior e unha resposta no lugar poden usar a mesma rede e dar rexistros idénticos en cada terminal público en todo momento.

Cases.output\_is\_sensitive Cases.lean 79

Incluso as respostas que reflicten con precisión dous inputs diferentes poden ter sido anotadas con antelación.

Cases.both Cases.lean 86

Fixe os nomes, as rutas e todas as mensaxes da rede. Aínda temos un calendario no que a persoa volve a vivir e outro no que nunca volve.

Cases.even\_identified Cases.lean 94

Mesmo se a mesma persoa cumpre os papeis de fonte e mensaxeiro, o rexistro anterior aínda permite ambos os resultados para a vida.

Cases.strong\_independence Cases.lean 100

Todas estas condicións estruturais, xunto cunha morte confirmada, non garanten un retorno posterior á vida nin a ausencia de vida.

Cases.stronger Cases.lean 108

Se unha afirmación máis forte require que a persoa elixida viva de novo despois da morte, as condicións compartidas por estes experimentos non poden garantir esa afirmación máis forte tampouco.

Cases.from\_existence Cases.lean 113

Neste modelo o feito de que un dominio non sexa baleiro certamente non pode establecer afirmacións que nin as condicións experimentais máis fortes poden establecer.

Cases.next\_life Cases.lean 120

Supoñamos que só esta persoa pode falar en persoa no correo, a persoa está morta o primeiro día e unha resposta realmente nova aparece o segundo día. A persoa está viva o segundo día.

## 65

**En que día a persoa volve a vivir?**

Proba unha resposta automatizada, unha persoa que cumpre dous papeis e os mesmos rexistros baixo diferentes cables por separado. A data aínda precisa probas para ambos os límites.

Cases.realized Cases.lean 128

Podemos escribir un exemplo matemático concreto do argumento condicional de arriba. As súas premisas encaixan.

Cases.machine Cases.lean 131

Deixar que unha máquina responda despois de que a persoa morra e mesmo unha resposta realmente nova máis tarde non dá ningunha garantía de que a persoa volveu a vivir.

Cases.no\_identification Cases.lean 139

Conserva o experimento completo, a morte e a nova resposta posterior. Unha persoa pode cubrir tanto a fonte como o post, ou dúas persoas poden cubrir separadamente.

Cases. same\_records\_different\_gate Cases.lean 148

Mantén as mensaxes en cada punto e cambia só o cableado. Unha persoa diferente pode converterse na que cada ruta debe pasar.

Calendar.unique\_time Calendar.lean 19

Despois dunha morte, dúas datas diferentes non poden ser o primeiro día de volta á vida.

Calendar.interval Calendar.lean 22

Para establecer un primeiro retorno nun día determinado, descartar a vida no período intermedio e confirmar a vida ese día. Xuntos estes tamén son suficientes.

Calendar.third\_iff Calendar.lean 34

Conta o día da morte como o día un. Un primeiro retorno no terceiro día significa exactamente que a persoa está morta no segundo día e viva no terceiro.

Calendar.date Calendar.lean 48

Se a persoa está morta cada día anterior no intervalo e unha nova resposta que require que a persoa sexa verificada no prazo, podemos identificar o primeiro día de volta á vida.

Calendar.inclusive Calendar.lean 56

Combina a morte, a ausencia de vida no segundo día, unha nova resposta no terceiro día e a regra que require unha resposta persoal nunha rede. Temos un primeiro retorno no terceiro día e un tempo de vida despois da morte.

## 66

**Como se pode definir o día cunha resposta fresca?**

Mantén as respostas fixas e cambia só o calendario da vida. Busca as entradas que deben dicir "vivo" e aquelas que poden quedar en branco.

Calendar.dies Calendar.lean 73

Calquera que sexa a data de regreso despois do primeiro día que elixamos para este calendario, o primeiro día cumpre coa definición de estar morto.

Calendar.when Calendar.lean 76

Nun calendario onde a vida retoma e continúa a partir dun día determinado, ese é realmente o primeiro día de volta á vida.

Calendar.test\_at Calendar.lean 84

Se a persoa regresa no momento do envío e envía no momento da recepción, a morte, a fala persoal e a transmisión poden cumprir as condicións neste tipo de experimento.

Calendar.any\_time Calendar.lean 91

Mantén a nova resposta e todos os datos de envío fixos. A primeira volta á vida pode ocorrer en calquera día despois do día 1 ata o día da resposta.

Calendar.fixed\_data Calendar.lean 98

A mesma resposta no terceiro día corresponde tanto a unha devolución no segundo día como a unha primeira devolución no terceiro día.

Calendar.actual\_third Calendar.lean 106

Un exemplo concreto ten a morte no primeiro día, ningunha vida no segundo día, unha nova resposta no terceiro día e un primeiro retorno ese día. Estas condicións poden manterse xuntas.

Coverage.sound Coverage.lean 26

"Unha persoa só pode falar mentres está viva" esixe exactamente que cada momento de fala persoal sexa contado entre os momentos da vida.

Coverage.range Coverage.lean 31

Dadas as épocas coñecidas e a gama de vida posible, os calendarios permitidos están exactamente entre eses límites e inclúen cada día de fala persoal.

Coverage.extremes Coverage.lean 38

Sempre que as condicións teñen unha solución, tanto o conxunto máis pequeno como o máis grande de días vivos dan calendarios válidos.

Coverage.complete Coverage.lean 47

Por moitas datas que nomeemos, para comprobar se os estados requiridos se manteñen en cada calendario permitido só necesitamos comprobar os dous calendarios extremos.

## 67

**Ata onde podemos estender o rexistro de actividade?**

Compara preguntar sobre cada intervalo con preguntar moitas veces ou incluso infinitamente moitas veces.

Coverage.forced Coverage.lean 57

Sen outras leis sobre a vida, un día está garantido para ser un día de vida exactamente cando o rexistro existente ou o discurso persoal confirmado o esixe.

Coverage.excluded Coverage.lean 61

Cando as restricións se axustan, a persoa debe estar morta nun día determinado exactamente cando o rango de vida permitido o exclúe.

Coverage.after\_iff Coverage.lean 65

Para garantir a vida polo menos unha vez despois dun día determinado, un rexistro ou discurso persoal debe forzar polo menos un día posterior a ser un día de vida.

Coverage.finite\_limit Coverage.lean 74

Se as garantías independentes e as mensaxes persoais se detiven nunha data finita, sempre podemos engadir un día posterior sen vida. A vida eterna continua sen probas.

Sequence.earlier Sequence.lean 15

Cando os rexistros anteriores de dous ensaios coinciden en todo, podemos mover o corte antes e a diferenza posterior nas respostas aínda permanece.

Sequence.forever Sequence.lean 21

A morte, a continua ausencia de vida ao día seguinte, un papel persoal requerido e respostas verdadeiramente novas cada día desde o terceiro día en adiante son suficientes para establecer a vida continuada día a día desde o terceiro día.

Sequence.past Sequence.lean 46

Un sistema que envía só un sinal nun momento dado en cada proba pode operar integramente con información xa dispoñible en cada momento.

Sequence.laws Sequence.lean 53

Se todas as probas teñen tempos de sinal distintos, este arranxo de sinal único cumpre as condicións da rede.

Sequence.base Sequence.lean 67

Mesmo cun sinal por proba, podemos ter unha fonte común e un posto inevitable que transmite toda a información.

## 68

**Un fluxo continuo de respostas e unha vida continua.**

A proba todos os días desde o terceiro día dá a maior garantía sobre o tempo. Para identificar a persoa, aínda necesitamos dous rexistros de permiso que se sobrepoñan.

Sequence.voice Sequence.lean 74

Estes ensaios cumpren a regra do discurso persoal se e só se cada falante está vivo en cada momento cando esa persoa pode falar.

Sequence.ask Sequence.lean 84

Compara un ensaio cun sinal anterior a outro cun sinal posterior. Podemos detectar unha nova diferenza cando o sinal anterior se apaga.

Sequence.repeated Sequence.lean 100

Arranxa os ensaios de xeito que sexa posible unha señal todos os días a partir do terceiro día. Podemos probar novas respostas día a día.

Sequence.achieved Sequence.lean 106

Damos un exemplo concreto de que se cumpren todas as condicións da rede, con morte o día un, sen vida o día dous e unha proba de novas respostas cada día a partir do terceiro día.

Sequence.intermittence Sequence.lean 120

Mesmo infinitamente moitas novas respostas válidas nos días tres, cinco, sete e así por diante deixan espazo para un día sen vida no medio.

Identification.utterance Identification.lean 20

Cando os ensaios difieren só nun intervalo e os rexistros anteriores idénticos dan paso a diferentes respostas novas, o correo inevitable envía algo nese intervalo polo menos nun ensaio.

Identification. earlier\_source Identification.lean 38

Nesta rede determinista, comprobar que os rexistros anteriores coinciden en toda a rede é equivalente a comprobar só os rexistros anteriores na fonte común.

Identification.listed Identification.lean 46

Se só as persoas que figuran na lista poden enviar mensaxes, a persoa que se atopa no posto inevitable no intervalo da nova resposta debe estar na lista.

Identification.identify Identification.lean 54

Dous intervalos dan novas respostas. Se a mesma persoa ocupa o mesmo posto e só hai un candidato nas dúas listas de persoas elixibles, podemos identificar a esa persoa.

## 69

**Como poden dous exames identificar a B?**

Despois do argumento xeral para identificar a unha persoa, comproba tres candidatos fixos un por un. Unha lista nos di quen é elixido. Aínda temos que determinar quen actuou.

Identification.named\_date Identification.lean 63

Utilice a rede e as dúas respostas para identificar o posto común e a persoa que o ocupa. Engade a morte confirmada, non hai vida no día dous e a regra do discurso persoal para establecer un primeiro retorno no terceiro día.

Identification. named\_series Identification.lean 81

Tamén se requirirá unha proba para novas respostas en cada intervalo a partir do terceiro día. A continuación, segue a vida continuada para a mesma persoa identificada polas dúas listas.

Lists.overlap Lists.lean 38

Só B pode estar nas listas de persoas elixibles en ambos intervalos.

Lists.not\_single Lists.lean 41

Cada lista ten dúas persoas distintas que son elixibles. Ningunha lista por si soa identifica un candidato único.

Lists.past Lists.lean 46

O experimento de tres persoas nunca usa información que chega só máis tarde.

Lists.laws Lists.lean 56

Este diagrama de cableado para tres persoas cumpre todas as condicións para a transmisión.

Lists.pin Lists.lean 69

Neste dispositivo, sempre que un poste humano envía un sinal, o cableado identifica o poste B e o tempo asignado a ese ensaio.

Lists.access Lists.lean 79

Cada saída persoal do dispositivo cumpre os requisitos de elexibilidade no momento en que se produce.

Lists.personal Lists.lean 84

Con B no mando, cada saída humana do dispositivo ocorre mentres a persoa responsable está viva.

Lists.before Lists.lean 89

No exemplo B estaba vivo antes, morto o primeiro día e aínda morto o segundo día.

## 70

**Tomar turnos como un contraexemplo á definición anterior do tempo**

Revisa primeiro o exemplo de tres persoas, e despois compara o calendario da vida co libro anterior. A comparación importa as interpretacións anteriores por separado.

Lists.repeated Lists.lean 92

En cada intervalo do terceiro día en diante podemos atopar dous ensaios con historias idénticas ata ese punto e respostas diferentes despois.

Lists.realized Lists.lean 110

No exemplo que construímos, atopamos un único primeiro posto inevitable e identificamos a B como o seu titular. Establecemos que B volve á vida o terceiro día e permanece vivo o cuarto.

Lists.continued Lists.lean 116

O mesmo experimento de tres persoas tamén cumpre as condicións para continuar a proba todos os días. Isto establece a vida continuada desde o terceiro día en diante.

Lists.relay Lists.lean 124

Que A e C se turnen. Unha persoa viva e autorizada aínda envía cada mensaxe, mentres que B pode permanecer morto durante todo o tempo.

Comparison.exact17 Comparison.lean 28

Segundo a lectura adoptada no libro anterior, o punto 17 é equivalente a un primeiro retorno á vida segundo a natureza humana no terceiro día.

Comparison.transport17 Comparison.lean 36

Unha vez que coincidamos a persoa e o día da morte, o punto 17 do libro anterior e o primeiro regreso no terceiro día do novo calendario implican entre si.

Comparison.pattern17 Comparison.lean 41

O libro anterior xa require a vida para continuar. Unha vez que o punto 17 se cumpre, iso determina o estado de cada día despois da morte.

Comparison.projection Comparison.lean 56

Compara o calendario da vida co día da morte. Calquera calendario que se adapte ao item 17 tamén pode encaixar un exemplo do libro anterior onde se manteñen todos os 31 elementos. Este resultado só se refire a esa columna.

Comparison.instantiates Comparison.lean 68

O exemplo coa vida continuada desde o terceiro día coincide coa columna de tempo dun modelo no libro anterior que cumpre os 31 elementos.

## 71

**Comparación coa partida 17 do volume anterior**

Comproba só o calendario da vida desde o día da morte. Aínda temos que subministrar as outras condicións do libro anterior por separado.

Comparison.never Comparison.lean 73

O calendario sen regreso á vida non pode encaixar no número 17 do libro anterior.

Comparison.old\_independent Comparison.lean 77

A mesma mensaxe e persoa gravada pode caber en dous calendarios. Un coincide coa columna de tempo do exemplo anterior completo. O outro fallouse incluso no punto 17.

Comparison. fresh\_independent Comparison.lean 87

Mesmo cando se establece unha nova resposta e un verdadeiro retorno á vida despois da morte, a primeira data pode variar. Un calendario cumpre as condicións de tempo anteriores e outro non as cumpre.

Comparison.alternative Comparison.lean 102

Unha vez que coincidamos coa persoa e o tempo, confirma a ausencia de vida no día dous e unha nova resposta persoal no día tres. A continuación, segue o punto 17 da lectura anterior.

Comparison.nonvacuous Comparison.lean 111

Un conxunto válido de datos realmente cumpre estes requisitos adicionais xuntos. A conclusión é válida sen ningunha contradición entre as condicións.

Comparison.complete\_time Comparison.lean 121

Con novas respostas cada día e os outros requisitos en vigor, o calendario pode encaixar nun modelo anterior completo. O exemplo anterior aínda abastece as outras columnas.

Comparison.gaps\_matter Comparison.lean 132

Mesmo cun primeiro retorno no terceiro día, o calendario con intervalos entre días de resposta alternados non cumpre o requisito anterior de continuidade. Non pode encaixar na lectura completa do punto 17.

Comparison.read\_day Comparison.lean 143

Escolle calquera data de inicio e persoa. Con unha coincidencia real entre os calendarios, podemos comprobar a afirmación sobre o primeiro retorno a través deles.

## 72

**Volvemos á suposición de que algo existe.**

En calquera dominio non baleiro podemos encher dous calendarios opostos de vida se as outras condicións matemáticas deixan o calendario libre.

Comparison.named\_route Comparison.lean 150

Deixamos aberto que papel é decisivo. A partir da rede, as dúas listas de cualificacións e a nova resposta, deducimos quen asume a tarefa e que a primeira recuperación ocorre o terceiro día. Identificar a esta persoa coa persoa do volume anterior require un argumento separado.

Comparison.three\_people Comparison.lean 161

O exemplo con tres persoas dá un calendario consistente co punto 17 do volume anterior. As datas están en liña. Aínda temos que establecer que a persoa do experimento é o Xesús histórico.

Comparison.no\_name\_rescues Comparison.lean 171

Nun exemplo onde ninguén vive de novo despois da morte, mesmo escoller nomes e datas libremente despois non pode darnos unha correspondencia para o punto 17.

Comparison.necessary\_part Comparison.lean 186

Se o calendario da morte e a vida dunha persoa se axusta a un modelo completo do volume anterior, tamén se axusta ao punto 17 dese modelo.

Comparison.arbitrary\_name Comparison.lean 197

Escolla calquera candidato. Podemos facer que dous calendarios coincidan ata o segundo día. Despois diso, unha coincide coa columna de tempo do exemplo anterior completo e a outra falla o punto 17 para todos.

Comparison.free\_background Comparison.lean 216

Calquera fondo adicional cun exemplo non baleiro que deixe o calendario da vida libre aínda permite esas dúas terminacións opostas.

Comparison. from\_bare\_existence Comparison.lean 224

Un dominio non baleiro por si só non garante que alguén morra e volva como o punto 17 require nin descarta un calendario que se adapte ao exemplo anterior completo.

Páxinas · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[A estrutura interior da existencia](book-3-1.md#1)

[Guía de lectura](README.md) · [Ler xuntos (5)](lessons.md) · [Pasaxes da Biblia (66)](scripture.md) · [Preguntas da Biblia (265)](questions.md) · [O que supomos (144)](premises.md) · [O que podemos concluír (49)](claims.md)
