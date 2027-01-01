# Credo · 3 · A estrutura interna da existência · 81–92

[Guia de leitura](README.md) · [Ler em conjunto (5)](lessons.md) · [Passagens da Bíblia (66)](scripture.md) · [Perguntas bíblicas (265)](questions.md) · [Premissas (144)](premises.md) · [Conclusões (49)](claims.md)

Português · [English](../en/book-3-3.md) · [简体中文](../zh-Hans/book-3-3.md) · [Índice de idiomas](../../LANGUAGES.md)

> Esta tradução inclui trechos gerados por máquina e pode conter erros. Antes de ensinar ou compartilhar esta leitura, compare o texto com o original. A marca EN identifica os trechos em inglês.

Esta edição mantém a numeração original das páginas. Consulte o original para ver os diagramas, as fórmulas e os experimentos.

Páginas · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[81](#81) · [82](#82) · [83](#83) · [84](#84) · [85](#85) · [86](#86) · [87](#87) · [88](#88) · [89](#89) · [90](#90) · [91](#91) · [92](#92)

## 81

**Descartando amostras impossíveis**

As premissas suficientemente fortes podem ser impossíveis de cumprir. Verificamos também se pelo menos uma máquina pode produzir estas leituras.

Evidence.sample\_of\_pattern Evidence.lean 11

Tome qualquer calendário completo que permaneça "sim" para sempre após a recuperação. Cada parte finita, desde o início, cumpre os requisitos de observação correspondentes.

Evidence.possible Evidence.lean 14

Para k e m positivos, o menor limite que permite a amostra é k mais o menor de m e 2.

Evidence.useful Evidence.lean 28

Para que a amostra seja possível e para garantir uma recuperação permanente, o limite deve ser pelo menos k mais 2 e estritamente inferior a k mais m.

Evidence.least\_days Evidence.lean 33

Suponha que o limite superior conhecido n é pelo menos k mais 2. A corrida mais curta de respostas sim que dá uma garantia é exatamente n menos k mais 1 dias.

Evidence.every\_cut Evidence.lean 48

Por mais respostas "sim" consecutivas que vejamos, desde que k mais m estados sejam permitidos, ainda temos um contra-exemplo para a garantia.

Evidence.four Evidence.lean 53

Com quatro estados, são possíveis as corridas de dois e três dias de sim. Só a mais longa garante permanência.

## 82

**Um relógio inteiro que podemos executar para trás**

O relógio acrescenta um a cada passo. Fixa o zero e preserva o passo e o ponto de partida. Apenas a função de identidade permanece. Ainda podemos mudar o teste para ler o relógio.

Shift.reversible Shift.lean 16

Adicionar um a cada passo na linha inteira nunca funde estados e cada posição tem um antecessor.

Shift.forwards Shift.lean 19

Comece em zero na linha inteira e adicione um cada dia. O número do dia então corresponde ao inteiro atingido.

Shift.unbounded Shift.lean 26

O relógio inteiro visita um estado fresco para sempre. Nenhum limite finito cobre seus estados alcançáveis.

Shift.commutant Shift.lean 32

Cada função do relógio inteiro para si mesmo que preserva seu passo desloca toda a linha por uma distância fixa.

Shift.rigid Shift.lean 55

Se nós também manter zero fixo, mesmo o deslocamento deve ser zero. Cada ponto fica onde está.

Shift.without\_origin Shift.lean 60

Sem ponto de partida designado, uma propriedade inalterada sob cada renomeação que preserva etapas dá a mesma resposta em qualquer dois pontos.

Shift.template Shift.lean 70

Um relógio inteiro e um teste fixo podem produzir uma interrupção de qualquer comprimento escolhido seguido por um sim permanente.

Shift.alternative Shift.lean 77

Outro teste concorda ao longo do passado infinito até ao último dia de interrupção e depois nunca mais diz "sim".

Shift.any\_horizon Shift.lean 91

Escolhe um último dia de observação. Podemos sempre mudar para um teste que concorda durante o dia e desaparece imediatamente depois.

Shift.unforced Shift.lean 103

Fixa o relógio inteiro e o ponto de partida. Mudar apenas o teste pode produzir qualquer calendário a partir de zero.

## 83

**Informações ocultas no início**

Utilize-se o mesmo passo reversível e o mesmo ensaio fixo. Desta vez, o estado inicial contém um interruptor que as leituras anteriores ainda não revelaram.

Hidden.orbit Hidden.lean 18

Em um estado que inclui um interruptor, uma etapa altera apenas o tempo. O interruptor fica colocado.

Hidden.reversible Hidden.lean 20

Mesmo com o interruptor incluído no estado completo, ainda podemos traçar cada passo para trás.

Hidden.state\_at Hidden.lean 25

Comece com o interruptor numa posição. Após qualquer número de dias, chegamos à data correspondente com o interruptor inalterado.

Hidden.twin Hidden.lean 33

Ambas as configurações do interruptor concordam ao longo do passado até o último dia de interrupção. Depois, um dá um sim permanente e o outro nunca mais dá um sim novamente.

Hidden.both\_gaps Hidden.lean 50

Ambos os pontos de partida realmente se encaixam no sim inicial e na interrupção subsequente. As premissas são consistentes.

Hidden.two\_outcomes Hidden.lean 54

Sob a mesma regra e teste, um ponto de partida finalmente dá sim para sempre, enquanto o outro nunca dá outro sim.

Hidden.same\_full\_state Hidden.lean 61

Se os estados completos em dois momentos realmente coincidem, as leituras após qualquer número igual de etapas adicionais também coincidem.

Hidden.externally\_distinct Hidden.lean 67

Nenhuma tradução pode preservar tanto o passo diário quanto a leitura, levando o primeiro ponto de partida para o segundo.

## 84

**Um limite inferior nos dois caminhos combinados**

Um calendário recupera-se permanentemente no tempo. Outro concorda com o corte, mas depois não consegue igualar. Conta todos os estados distintos visitados pelos dois caminhos juntos.

Diverge.mismatch Diverge.lean 16

Se dois registros em uma máquina começarem iguais, um slot escuro anterior não pode compartilhar seu estado com um slot observado mais tarde no outro caminho. Para o intervalo inicial, verifique também a próxima leitura.

Diverge.bad\_segment Diverge.lean 34

No caminho que falhará mais tarde, cada estado de zero até mas excluindo o último sim conhecido deve ser distinto.

Diverge.aligned Diverge.lean 41

Se os caminhos se encontram em horários coincidentes ou o caminho de falha se junta ao trecho permanente do outro caminho muito cedo, eles não podem divergir conforme necessário.

Diverge.apart Diverge.lean 53

Nenhum dos primeiros estados k mais 2 no caminho da recuperação permanente pode ser compartilhado com os primeiros estados k mais m no outro caminho.

Diverge.cost Diverge.lean 63

Somar os dois conjuntos disjuntos de estados. Uma máquina deve ter espaço para pelo menos duas vezes k mais m mais 2 estados.

## 85

**Pode a mesma máquina acomodar dois futuros?**

A mesma linha com um ponto final, dois pontos de partida e um conjunto de leituras. Ter visto pelo menos um sinal de recuperação é importante aqui.

Common.offset Common.lean 17

Deixe dois ponteiros seguirem a mesma linha reta. O ponteiro principal começa no slot k mais m e pára no último slot.

Common.persistent Common.lean 27

A partir do ponto de partida principal, obtemos exatamente k slots escuros seguidos de luz permanente.

Common.early Common.lean 36

A partir do ponto de partida final, as leituras podem corresponder ao primeiro caminho em toda a amostra, desde que já tenhamos observado alguma recuperação.

Common.extinguished Common.lean 45

Um slot após a última observação, o ponteiro de trailing dá não novamente.

Common.witness Common.lean 53

Sob a mesma regra e leituras, estes dois pontos de partida realmente dão o desacordo necessário.

Common.budget Common.lean 62

Uma linha com duas vezes k mais m mais 2 estados tem espaço para ambos os caminhos.

Common.sharp Common.lean 72

Uma vez que tenhamos observado a recuperação, uma máquina compartilhada pode produzir este desacordo exatamente quando tem pelo menos duas vezes k mais m mais 2 estados.

Common.against\_known Common.lean 78

Suponha que sabemos que um ponto de partida dá uma recuperação permanente e o número total de estados cai abaixo do limiar de desacordo. Outro ponto de partida correspondente à amostra deve também corresponder a todo o calendário.

Common.seven\_or\_eight Common.lean 85

Depois de dois dias de não seguidos por dois dias observados de sim, sete estados compartilhados não podem acomodar ambos os futuros. Oito podem.

## 86

**Quando ainda temos de ver uma única recuperação**

Tratar m igual a zero separadamente. A construção na página anterior precisa de um m positivo.

Before.disjoint Before.lean 9

Antes de termos visto qualquer recuperação, os dois primeiros slots do outro caminho também não podem compartilhar os primeiros k mais 2 estados necessários pelo caminho permanente.

Before.cost Before.lean 32

Conta os dois pontos de partida juntos. Esta ambiguidade leva pelo menos k mais 4 estados completos.

Before.on\_time Before.lean 62

No exemplo extra, começar em zero leva-nos ao ponto final no tempo e deixa-nos lá.

Before.waits Before.lean 72

O segundo ponteiro começa no slot k mais 2 e primeiro se move para um slot especial de espera.

Before.range Before.lean 77

Se nunca for liberado, o segundo ponteiro permanece no slot de espera a partir do primeiro passo em diante.

Before.later Before.lean 87

Se liberado, o segundo ponteiro junta-se ao caminho original para o ponto final um passo atrasado.

Before.different Before.lean 98

As duas configurações para libertação dão ao segundo ponteiro ou nenhuma resposta mais sim ou um retorno um dia mais tarde do que o planejado.

Before.witness Before.lean 110

Ambos os exemplos de discordância, um dia de atraso e nenhum retorno em tudo, usar apenas k mais 4 estados.

Before.zero\_boundary Before.lean 139

Antes de vermos qualquer recuperação, o limite inferior exato para um modelo com discordância é k mais 4.

Before.all\_lengths Before.lean 147

Antes do primeiro novo sim, o limite inferior é k mais 4. Depois de vermos um novo sim torna-se duas vezes k mais m mais 2.

## 87

**Cada leitura a partir de agora**

Uma máquina tem um ponto de partida, um passo e um teste para lê-la. Dois estados são distinguíveis se derem leituras diferentes em algum dia futuro.

Observer.suffix Observer.lean 27

Começar a gravação novamente no estado alcançado após n etapas. Lemos a parte do registro original a partir do intervalo n em diante.

Observer.shift Observer.lean 32

Dê um passo a partir de um determinado estado e, em seguida, comece a ler. Isso descarta exatamente a primeira entrada do registro original.

Observer.preserves Observer.lean 38

Uma tradução que preserva passos e leituras também preserva todas as leituras futuras de cada estado.

Observer.agreement Observer.lean 44

Combine os pontos de partida também e todos os calendários antes e depois da tradução concordam.

Observer.route Observer.lean 48

Uma tradução preservando o início e o passo corresponde aos estados completos que os dois lados visitam a cada dia.

Observer.one\_route Observer.lean 52

Se cada estado for alcançável desde o início, no máximo uma tradução pode preservar o ponto de partida, o passo e as leituras.

Observer.into\_reduced Observer.lean 58

Suponha que todos os estados de ambos os lados sejam alcançáveis e o futuro distinga os estados do lado receptor. Registros idênticos dão uma tradução única que abrange todo esse sistema.

## 88

**Como podemos eliminar diferenças que não conseguimos ver?**

Substitua cada estado com todo o registo futuro a partir daí. Registros distintos dão o número mínimo de estados distinguíveis que precisamos, embora alguns estados internos possam permanecer ocultos.

Minimal.reconstruction Minimal.lean 10

Duas máquinas com todos os estados redundantes removidos dão o mesmo registro exatamente quando há uma correspondência única de suas estruturas inteiras.

Minimal.path Minimal.lean 34

Tome as partes restantes de um calendário como estados. Depois de n passos temos a parte começando no slot n.

Minimal.actual Minimal.lean 44

Uma máquina construída a partir das partes restantes lê o calendário original dia a dia.

Minimal.reduced Minimal.lean 50

Cada uma dessas partes é acessível, e duas partes distintas dão leituras diferentes em algum momento.

Minimal.compress Minimal.lean 62

Se cada estado na máquina original é alcançável, há uma maneira única de mapeá-lo na máquina mantendo apenas continuações distinguíveis.

Minimal.tails Minimal.lean 67

A máquina reduzida tem no máximo n estados exatamente quando duas das primeiras n mais 1 continuações concordam.

Minimal.lower Minimal.lean 74

Cada limite superior dos estados alcançáveis de uma máquina que produz o mesmo calendário deve cobrir a contagem de estados da máquina reduzida.

Minimal.exact\_memory Minimal.lean 79

Podemos produzir o calendário com no máximo n estados? Precisamos apenas verificar se a máquina padrão construída a partir das continuações possíveis cabe dentro desse limite.

Minimal.price Minimal.lean 86

Para a recuperação permanente após k slots escuros consecutivos com k positivo, a máquina reduzida precisa exatamente de k mais 2 estados.

Minimal.invisible Minimal.lean 95

O mesmo calendário pode vir de uma série finita de passos ou de um relógio inteiro que visita novas posições para sempre.

## 89

**Que pista de identidade o calendário pode nos dar?**

A primeira posição já foi identificada de forma independente. Ao procurar o segundo, distingue entre testar apenas uma amostra limitada e saber de antemão que alguém se encaixa no calendário inteiro.

Identify.source Identify.lean 14

Se a correspondência conhecida para a primeira pessoa deve permanecer fixa, a fonte de uma segunda posição distinta deve ser uma pessoa qualificada diferente.

Identify.one\_match Identify.lean 19

Com três de cada lado e o primeiro já identificado, toda a partida é única exatamente quando apenas um dos outros dois se qualifica.

Identify.detect Identify.lean 48

Quando cada caminho utiliza menos estados do que o limiar de observação, um candidato que passa a amostra é equivalente a uma correspondência única que corresponde ao calendário completo.

Identify.known\_source Identify.lean 56

Suponhamos que já sabemos exatamente que uma pessoa se encaixa no calendário inteiro e os dois juntos têm poucos estados para esconder um desacordo. Então só essa pessoa pode passar a amostra.

Identify.zero\_known Identify.lean 63

Se ainda não vimos a recuperação, mas ainda sabemos exatamente que uma pessoa se encaixa, uma contagem combinada abaixo de k mais 4 estados também nos permite identificar essa pessoa da amostra.

Recognition.fits Recognition.lean 16

Dê aos dois candidatos pontos de partida no mesmo sistema. Podemos agora usar o limite combinado para dois caminhos no exemplo de três pessoas.

Recognition.distinguishes Recognition.lean 25

Em um par de caminhos que divergem, uma pessoa se encaixa no calendário inteiro, mas a amostra limitada não pode identificar essa pessoa de forma única.

Recognition.sharp Recognition.lean 39

Se sabemos exatamente que uma pessoa se encaixa no registro completo, o estado preciso que garante a identificação por observações finitas depende de se já vimos a primeira recuperação.

Recognition.demo\_small Recognition.lean 58

Na demonstração, o caminho a partir do ponto de partida de qualquer pessoa visita no máximo quatro estados completos.

Recognition.demo\_sample Recognition.lean 68

Apenas uma das outras duas pessoas na demonstração diz não nos dois primeiros dias e sim do terceiro ao quinto dia.

Recognition. demo\_identifies Recognition.lean 75

Nesse exemplo, dada a primeira pessoa e uma segunda posição distinta, a amostra finita determina uma tabela única e válida de correspondências.

## 90

**A operação original no volume anterior e item 8**

As comparações abaixo importam os dois primeiros livros separadamente. Aqui comparamos a operação de valor único neste livro com o sistema de geração anterior e perguntamos se a operação sozinha pode resolver três nomes.

Calibration.number Comparison.lean 14

Os dois livros expressam "exatamente três pessoas" de forma diferente. Verificar cada parte mostra que as expressões são equivalentes.

Calibration.generation Comparison.lean 23

As condições de reflexão e de geração no livro anterior são suficientes para fazer com que a sua operação de emparelhamento satisfaça os requisitos deste livro para trocas e renomeações arbitrárias.

Calibration.all\_choices Comparison.lean 37

Pegue na operação deste livro e escolha duas pessoas distintas como ponto de partida e sua contraparte. Podemos completar um sistema que satisfaça as condições da geração anterior.

Calibration.forget\_origin Comparison.lean 50

Com mais de uma pessoa, deixe de lado o ponto de partida anterior e a reflexão. As condições da operação restante são exactamente as nossas duas regras.

Calibration.built\_in Comparison.lean 60

A interpretação anterior inclui as condições de geração por definição. A sua operação corresponde automaticamente às novas regras.

Calibration.eight Comparison.lean 63

O ponto 8 do livro anterior diz que o Pai, Jesus e o Espírito Santo são distintos e juntos representam todas as três pessoas em vista.

Calibration.named\_points Comparison.lean 67

Sob os papéis dados no item 8, aplicar a operação original ao Pai e a Jesus dá a pessoa restante.

Calibration.every\_eighth Comparison.lean 76

Uma vez que especificamos que duas pessoas no novo modelo correspondem ao Pai e a Jesus, a terceira correspondência e toda a mesa são únicas.

Calibration.no\_second Comparison.lean 82

Identificar apenas o pai e duas correspondências ainda preservam toda a operação. Um corresponde a uma determinada outra pessoa com Jesus e o outro não.

## 91

**As leituras diárias no item 17**

Compare apenas a coluna registando a vida humana desde o dia da morte no modelo anterior. A sua interpretação já requer que a vida continue após a recuperação.

Calibration.Days.clock Comparison.lean 100

Conte o dia da morte como o primeiro dia. Adicione um sim inicial ao registro antigo com um sim a partir do terceiro dia para obter o novo padrão.

Calibration. Days.projection Comparison.lean 115

Na coluna consistente tanto com o item 17 do volume anterior quanto com o modelo de todos os 31 itens, a adição do sim inicial dá uma corrida ininterrupta de respostas sim começando precisamente no terceiro dia.

Calibration. Days.admissible Comparison.lean 121

Alguns testes fixos podem combinar uma coluna de calendário do modelo anterior com o dia zero exatamente quando o estado completo do dia dois nunca se repete.

Calibration.Days.same\_law Comparison.lean 128

Desde que os dois primeiros dias de "não" sejam possíveis, a regra fixa não pode obrigar todos os ensaios autorizados a ajustarem-se ao calendário do ponto 17.

Calibration. Days.reversible\_needs\_infinity Comparison.lean 133

Se um passo nunca funde estados e obtemos o calendário incluindo o dia zero e o item 17, nenhum limite superior finito pode cobrir os estados.

Calibration. Days.hidden\_state Comparison.lean 139

De acordo com a mesma regra e teste, duas configurações de interruptor dão registos anteriores idênticos. Um corresponde ao calendário de um modelo que reúne todos os 31 itens. O outro falha até mesmo no calendário do item 17.

Calibration.Days.enough Comparison.lean 148

Com no máximo quatro estados, passar a amostra pelo quinto dia nos dá um modelo de todos os 31 itens que correspondem a esta coluna.

Calibration. Days.insufficient Comparison.lean 152

O mostrador de quatro posições com a luz acesa nos dias três e quatro não pode caber em todo o calendário do item anterior 17.

Calibration. Days.arbitrary\_length Comparison.lean 160

Sem estados limitados, qualquer execução finita de respostas sim observadas permite duas continuações. Um corresponde à coluna e um não corresponde.

## 92

**Comparando identidade e calendário juntos**

Ainda comparamos apenas uma identidade e uma coluna de calendário. O modelo anterior reúne todos os 31 elementos. Outros dados correspondentes a estas duas características ainda necessitam de fundamentos independentes para todos os 31.

Calibration.Joint.dated Comparison.lean 182

Para um modelo anterior específico que já satisfaz o item 17, o padrão de calendário deste livro equivale a um sim no dia zero e um acordo dia a dia a partir da morte.

Calibration. Joint.coordinate Comparison.lean 188

Depois de fixarmos as condições do calendário anterior, comparar tanto a primeira pessoa como as leituras diárias é equivalente à condição do novo projeto para combinar duas posições.

Calibration. Joint.identification Comparison.lean 195

Se o modelo anterior atende a todos os 31 itens e cada caminho visita no máximo quatro estados, um candidato único que passa a amostra dá exatamente uma maneira de corresponder a identidade usando essa coluna.

Calibration. Joint.actual\_example Comparison.lean 201

Entre os modelos anteriores que compilamos, um tem uma correspondência única com a nossa demonstração em primeira pessoa e uma coluna de calendário.

Calibration. Joint.same\_record Comparison.lean 210

Alterar o botão oculto do candidato escolhido. O registo de todos durante o segundo dia permanece o mesmo.

Calibration.Joint.detected Comparison.lean 222

Com uma das três pessoas já combinadas com a primeira, ligar o interruptor de outra pessoa pode dar uma correspondência única para essas duas informações no modelo anterior.

Calibration.Joint.nobody Comparison.lean 236

Com o interruptor desligado, o calendário da morte em diante falha no item 17 do livro anterior para cada pessoa que pudéssemos escolher.

Calibration. Joint.all\_structure Comparison.lean 241

Mantenha a operação de três pessoas, a primeira pessoa, a regra, o teste e os dois primeiros dias fixos. Uma diferença no terceiro dia pode deixar um lado com uma combinação única e o outro sem nenhuma.

Páginas · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[Algumas premissas e a doutrina cristã](book-4-1.md#1)

[Guia de leitura](README.md) · [Ler em conjunto (5)](lessons.md) · [Passagens da Bíblia (66)](scripture.md) · [Perguntas bíblicas (265)](questions.md) · [Premissas (144)](premises.md) · [Conclusões (49)](claims.md)
