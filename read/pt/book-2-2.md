# Credo · 2 · Da existência a Cristo? · 41–72

[Guia de leitura](README.md) · [Ler em conjunto (5)](lessons.md) · [Passagens da Bíblia (66)](scripture.md) · [Perguntas bíblicas (265)](questions.md) · [Premissas (144)](premises.md) · [Conclusões (49)](claims.md)

Português · [English](../en/book-2-2.md) · [简体中文](../zh-Hans/book-2-2.md) · [Índice de idiomas](../../LANGUAGES.md)

> Esta tradução inclui trechos gerados por máquina e pode conter erros. Antes de ensinar ou compartilhar esta leitura, compare o texto com o original. A marca EN identifica os trechos em inglês.

Esta edição mantém a numeração original das páginas. Consulte o original para ver os diagramas, as fórmulas e os experimentos.

Páginas · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72)

## 41

**Como dizemos "pelo menos este número"?**

Primeiro certifique-se de que podemos contar o número necessário de objetos. Em seguida, combine perguntas menores em uma tabela de respostas por número.

Equality.fill\_depth Spectrum.lean 43

Pedir sucessivamente por objetos mais distintos adiciona o mesmo número de quantificadores aninhados.

Equality.makes\_space Spectrum.lean 50

Uma vez que encontramos um determinado número de objetos distintos, nenhuma lista mais curta pode conter todos eles.

Equality.fill\_correct Spectrum.lean 64

Dado alguns objetos distintos na mão, podemos encontrar o número necessário de novos exatamente quando a capacidade total é suficiente.

Equality.atLeast\_correct Spectrum.lean 85

A frase que escrevemos para "pelo menos este número" realmente expressa um limite inferior na contagem.

Equality.capacity Spectrum.lean 88

Uma sala com um número fixo de lugares pode acomodar um grupo exatamente quando as pessoas não são mais numerosas do que os lugares.

Equality.sharp Spectrum.lean 98

Para testar se há pelo menos mais um objeto, parar um curto dá uma resposta errada. Em geral, não podemos baixar o limite do cheque.

Equality.word\_ok Spectrum.lean 109

Escrever um programa de sim ou não como uma frase lógica preserva sua resposta.

Equality.yes\_branch Spectrum.lean 112

Quando a condição se mantém, precisamos apenas da primeira das duas respostas.

Equality.no\_branch Spectrum.lean 117

Quando a condição falha, só precisamos da segunda resposta.

## 42

**Quais questões estão além da própria linguagem?**

Usamos apenas lógica de primeira ordem, igualdade e variáveis sem mais significado. A adição de nomes, cores ou relações exige um novo estudo.

Equality.profile\_correct Spectrum.lean 126

Transforme as respostas para cada contagem numa sequência de perguntas. Para cada contagem além do limite escolhido, use novamente a resposta final.

Equality.profile\_depth Spectrum.lean 140

As perguntas sobre as contagens ficam dentro do limite escolhido para a nidificação.

Equality.sizes\_only Spectrum.lean 153

Em uma linguagem apenas com igualdade, cada frase sem variáveis abertas pode ser substituída por uma combinação de limiares na contagem. Isto funciona em domínios finitos e infinitos.

Equality.spectra Spectrum.lean 165

Enumere os valores de verdade para cada tamanho começando por zero. Frases usando apenas igualdade expressam exatamente as listas que eventualmente param de mudar.

Equality.formula\_fixed Spectrum.lean 189

Com apenas um lugar para identificar um objeto e sem nomes ou relações extras, renomear tudo preserva o julgamento.

Equality. formulas\_cannot\_name Spectrum.lean 193

Se uma fórmula deste tipo seleciona exatamente um objeto, não pode ter havido dois objetos distintos para começar.

Equality.no\_parity Spectrum.lean 197

Nenhuma frase usando apenas igualdade pode testar se o tamanho é par para cada tamanho finito positivo.

Equality.nat\_room Spectrum.lean 205

Por mais lugares que especifiquemos, há números naturais distintos suficientes para preenchê-los.

Equality.no\_finiteness Spectrum.lean 209

Qualquer frase que use a igualdade sozinha que seja válida em cada domínio não vazio finito também é válida no domínio infinito de todos os números naturais.

## 43

**Existindo aqui e existindo em toda parte**

A necessidade é sempre relativa às possibilidades que admitimos. Encontrar algo aqui não nos dá o direito de assumir que todos os casos são não-vazios.

Possibility.unavoidable Possibility.lean 21

Quando cada coisa deve vir com tudo o que precisa, um caso não é vazio exatamente quando a fonte comum está presente.

Possibility.necessary\_iff Possibility.lean 25

Quando todas as dependências são respeitadas, a fonte comum está presente em todos os casos exatamente quando cada caso é não vazio.

Possibility. one\_necessary\_source Possibility.lean 30

Combine as três regras para uma fonte comum com duas condições em cada mundo. Cada mundo não é vazio e contém o que quer que seus membros precisem. Então uma única fonte está presente em todos os lugares.

Possibility. path\_characterization Possibility.lean 42

Cada lista que respeita as dependências e inclui A deve incluir B exatamente quando podemos seguir dependências de A a B.

Possibility. robust\_necessity Possibility.lean 46

Entre todas as listas não vazias que respeitam as dependências, apenas a fonte comum é indispensável para cada lista.

Possibility. no\_modal\_shortcut Possibility.lean 59

Mesmo com algo aqui e uma fonte única no diagrama, permitindo uma lista vazia exclui qualquer coisa que esteja presente em todos os lugares.

Possibility.shifting Possibility.lean 69

A e B se revezam. Alguém está sempre presente, mas ninguém está sempre presente.

Possibility. common\_by\_omission Possibility.lean 82

Suponha que nenhuma lista esteja vazia, podemos combinar as ausências de quaisquer duas listas, e uma lista é finita. Pelo menos uma pessoa nunca está ausente.

Possibility.endless\_loss Possibility.lean 106

Continue elevando o ponto inicial da lista de inteiros. Cada lista é nonempty e podemos continuar a restringi-la. Eventualmente cada inteiro cai fora.

Possibility. indistinguishable\_doubles Possibility.lean 114

Duas pessoas podem sempre aparecer juntas mesmo quando todas as regras se cumprem. Só a presença constante deixa a singularidade aberta.

## 44

**Se as pessoas estão presentes juntas, por que seu número ainda é incerto?**

Reduzir a lista o mais possível só mostra que todos os que ficaram estão sempre presentes. Ainda temos de perguntar se podemos distinguir qualquer uma das duas.

Presence.minimum Presence.lean 23

Se pudermos combinar ausências e ter uma lista finita, alguma lista contém exatamente as pessoas que estão sempre presentes.

Presence.iff\_minimum Presence.lean 49

Dada uma lista finita, podemos combinar quaisquer dois conjuntos de ausências exatamente quando existe uma lista contendo todas e apenas as pessoas sempre presentes.

Presence.unique\_pattern Presence.lean 55

As condições constantes das listas garantem a presença constante de pelo menos uma pessoa. Todas essas pessoas compartilham um padrão de aparência.

Presence.unique\_bearer Presence.lean 61

Exigir uma lista que separe cada par de pessoas distintas nos dá a garantia adicional de que apenas uma pessoa está sempre presente.

Presence.joint\_room Presence.lean 72

No exemplo em que uma pessoa é opcional e todas as outras estão sempre presentes, podemos preservar as ausências de duas listas ao mesmo tempo.

Presence.necessary\_room Presence.lean 80

Neste exemplo, todos, exceto a pessoa opcional, estão sempre presentes.

Presence.mem\_enum Presence.lean 92

A lista finita de números que geramos realmente inclui todos os números no intervalo especificado.

Presence.any\_size Presence.lean 103

Qualquer inteiro positivo pode ser o número exato de pessoas sempre presentes. Mesmo que as listas variem, essas pessoas podem compartilhar um único padrão de aparências.

## 45

**Como as dependências individuais formam um caminho?**

Aqui seguimos setas de resultados de volta às condições. Terminar cada caminho, juntar ramos e conectar o diagrama cada um aborda um problema diferente.

Path.one Dependence.lean 20

Uma única dependência direta já é um caminho de dependência.

Path.append Dependence.lean 22

Se você consegue chegar a A e depois ir de A para B, juntar os dois caminhos leva você a B.

Path.along Dependence.lean 27

Uma propriedade preservada ao longo de cada borda é preservada até o outro extremo de qualquer caminho finito.

Ground.pinned Dependence.lean 56

Retroceder de um ponto sem pré-requisitos leva-nos apenas a esse ponto em si.

Ground.bound Dependence.lean 61

Se todas as buscas para trás terminarem, podemos ir de qualquer ponto para um sem mais pré-requisitos.

Ground.normal Dependence.lean 72

Se cada busca para trás termina e cada bifurcação pode voltar a juntar-se, chegamos apenas a um ponto final de partida a partir de um determinado lugar.

Ground.transport Dependence.lean 90

Se todas as buscas para trás terminam e os ramos podem voltar a juntar-se, dois pontos conectados quando ignoramos as direções das setas levam de volta ao mesmo ponto de partida final.

Ground.one\_source Dependence.lean 100

Uma rede não vazia, o término de todas as pesquisas para trás, ramos que podem se reunir e um diagrama conectado garantem uma única fonte comum.

Forks.without\_contact Forks.lean 11

Manter a terminação e a regra para garfos, mas permitir dois pontos isolados. Podemos perder a fonte comum.

Forks.without\_join Forks.lean 28

Mantenha a conexão e a terminação, mas deixe uma coisa depender de duas condições não relacionadas. Mais uma vez podemos perder a fonte comum.

## 46

**Ter uma fonte exclui o rastreamento para sempre?**

Ser capaz de chegar ao mesmo lugar eventualmente é diferente de ter todos os caminhos chegando ao fim.

Ground.near\_forward Dependence.lean 106

Qualquer rota que possamos seguir ao longo das setas permanece aberta depois de apagarmos as direcções.

Ground.near\_backward Dependence.lean 111

Apagar as direções e também podemos seguir uma rota ao longo das setas ao contrário.

Ground.conditions Dependence.lean 116

Com uma fonte comum não há partes isoladas. Os ramos de cada bifurcação podem encontrar-se na fonte.

Ground.exact Dependence.lean 122

Em uma rede não vazia, onde cada busca para trás termina, ter uma única fonte comum é equivalente a estar conectado com cada bifurcação capaz de se juntar novamente.

Ground.unique\_primitive Dependence.lean 126

Uma vez que temos uma fonte comum sem pré-requisitos, não há um segundo ponto de partida independente no diagrama.

Ground.rank Dependence.lean 129

Se um nível marcado por um número natural diminuir estritamente a cada passo para trás, a busca deve terminar.

Forks.without\_stop Forks.lean 51

Cada número depende de um maior. O diagrama está ligado e os ramos podem encontrar-se, mas nunca chegamos a um ponto de partida.

Forks. termination\_not\_required Forks.lean 76

Em cada passo podemos ir direto para zero ou continuar indo para números maiores. Ainda há uma única fonte comum, mas alguns caminhos nunca terminam.

## 47

**O que podemos aprender com os registros?**

Ser capaz de procurar uma resposta requer apenas uma correspondência. Deixa em aberto se alguém aprendeu a usá-lo ou pode controlar o resultado.

Info.readable\_iff Information.lean 35

Podemos procurar uma resposta a partir de um sinal sozinho exatamente quando a resposta é a mesma em quaisquer duas situações que dão esse sinal.

Info.complete\_iff Information.lean 45

Um sinal responde a todas as perguntas de sim ou não sobre os ensaios se e somente se ensaios distintos sempre derem sinais distintos.

Info.propagate Information.lean 54

Suponha que haja uma fonte comum, cada busca para trás termina e as entradas determinam os resultados a jusante. Registros idênticos na fonte dão registros idênticos em toda a rede.

Info.source\_criterion Information.lean 63

Nesta rede determinista, a fonte pode distinguir todos os ensaios exatamente quando os registos de toda a rede juntos podem distingui-los.

Info.first\_difference Information.lean 71

Se a rede muda e as entradas determinam os resultados a jusante, apenas a fonte pode mudar, enquanto todas as suas entradas diretas permanecem fixas.

Info.frozen Information.lean 83

Quando os inputs determinam os resultados a jusante e cada busca para trás termina, a fixação da fonte comum fixa toda a rede.

Info.powers Information.lean 87

Se o sinal distingue todos os casos, ser capaz de configurá-lo para qualquer valor possível é equivalente a ser capaz de realizar qualquer descrição atingível de um caso.

Info.signal\_not\_control Information.lean 96

A mesma exibição distingue duas situações. Um controlador pode selecionar ambos e outro pode selecionar apenas um. Ver a diferença não dá garantia de controle.

Info.internal\_limit Information.lean 106

Se cada estado puder codificar apenas uma pergunta, pelo menos uma pergunta de sim ou não sobre os estados estará ausente da lista.

Info.two\_laws Information.lean 118

Dois pontos com uma única dependência unidirecional cumprem as três condições. Os caminhos terminam, os ramos podem voltar a juntar-se e o diagrama está ligado.

Info.need\_local\_law Information.lean 129

Permitir que um ponto a jusante mude por si só. A fonte pode ficar fixa enquanto os registos combinados ainda distinguem dois casos.

## 48

**Como podemos conectar dois nomes?**

Primeiro, precisamos de pistas consistentes. Leia cada ligação da mesma pessoa em qualquer direcção e siga os elos um a um ao longo de uma cadeia.

Names.rev Names.lean 25

Se uma cadeia de pistas da mesma pessoa leva de A para B, também leva de B para A.

Names.trans Names.lean 30

Se as evidências ligam A a B como sendo a mesma pessoa, e também ligam B a C dessa forma, elas ligam A a C.

Names.same Names.lean 32

Se cada pista da mesma pessoa for confiável, uma cadeia dessas pistas ainda identifica uma pessoa.

Names.conflict Names.lean 40

Se um registro confiável diz que nomes de dois grupos diferentes se referem a pessoas diferentes, as pessoas desses grupos devem ser distintas.

Names.card Names.lean 48

Dois nomes são conectados por links de mesma pessoa exatamente quando as listas de nomes acessíveis de cada um são idênticas.

Names.faithful Names.lean 55

Sem conflito, podemos atribuir uma pessoa diferente a cada grupo de nomes conectados e satisfazer todas as pistas.

Names.consistent Names.lean 59

Atribuir todos os nomes às pessoas é possível exatamente quando nenhum par explicitamente chamado diferente também está conectado por links de mesma pessoa.

Names.equality Names.lean 65

Com pistas consistentes e sem limite no número de pessoas, dois nomes devem referir-se à mesma pessoa apenas se uma cadeia de pistas da mesma pessoa os conectar.

## 49

**Quando podemos descartar outra pessoa?**

Podemos juntar dois nomes? Compare uma pergunta semelhante na rede. Se todos têm de passar por uma pessoa, isso exclui outras equipas de sucesso?

Names.fuse Names.lean 71

Assim que substituímos o número de B pelo de A, ambos têm o mesmo número.

Names.changed Names.lean 73

Quando unimos apenas dois grupos de números, qualquer número previamente distinto que se torne igual deve vir desses dois grupos.

Names.can\_merge Names.lean 82

Se nenhuma pista diz que os dois grupos chamam pessoas diferentes, tratá-los como uma pessoa ainda se encaixa em todas as condições conhecidas.

Names.inequality Names.lean 92

Com pistas consistentes, dois nomes devem se referir a pessoas diferentes se e somente se pelo menos uma pista entre os dois grupos disser que as pessoas são diferentes.

Names.undecided Names.lean 98

Sem uma cadeia da mesma pessoa nem provas de pessoas diferentes, podemos arranjar um caso com uma única pessoa e outro com duas.

Names.elimination Names.lean 104

Se a lista realmente inclui todos e excluímos todos os outros candidatos, podemos identificar o que resta.

Network.aligns Network.lean 10

Na rede de ensaio, a pessoa que decide se a equipa cobre todas as rotas é a mesma pessoa por quem deve passar cada rota para um terminal público.

Network.one Network.lean 24

Marque os dois terminais como pessoas também. Ainda há apenas uma pessoa através de quem todas as rotas devem passar.

Network.both\_teams Network.lean 36

Que uma pessoa sozinha pode cobrir todas as rotas. Os outros também podem ter sucesso cobrindo ambos os terminais.

Network.weaker Network.lean 44

Mesmo com apenas uma pessoa em cada rota, ambas as equipas de uma divisão podem ter sucesso. Os dois requisitos diferem em força.

## 50

**Por quais pontos cada rota deve passar?**

Especificar quais pontos poderemos utilizar ao longo de um caminho. Se existe um caminho através dessa região, podemos estudar quais pontos cada rota precisa.

Route.start Routes.lean 19

Uma região que permita uma rota completa deve incluir o seu ponto de partida.

Route.last Routes.lean 24

Uma região que permita uma rota completa deve incluir também o seu destino.

Route.relax Routes.lean 29

Ampliar a região e todas as rotas abertas anteriormente permanecem abertas.

Route.prepend Routes.lean 34

Adicione um degrau à frente e inclua o novo ponto de partida na região para fazer uma rota mais longa.

Route.append Routes.lean 38

Dois caminhos que se encontram de ponta a ponta na mesma região também formam um caminho nessa região.

Route.plain Routes.lean 43

Levantar as restrições em pontos ao longo do caminho e todas as rotas anteriormente abertas permanecem abertas.

Route.paths Routes.lean 48

Se existe um caminho, podemos segui-lo quando todos os pontos são permitidos.

Route.tails Routes.lean 53

A partir de cada ponto ao longo de uma rota permitida, podemos continuar para o seu destino original.

Route.trim Routes.lean 58

A remoção de pontos inacessíveis a partir de um ponto de partida anterior preserva esta parte da rota através do ponto de partida atual.

RouteOrder.closed Routes.lean 71

Se o rastreamento de um passo de cada vez tem de acabar, o rastreamento de pelo menos um passo de cada vez também não pode continuar para sempre.

RouteOrder.lower\_of\_ne Routes.lean 80

Ir de um ponto A a um ponto B diferente requer pelo menos uma etapa.

RouteOrder.no\_loop Routes.lean 85

Se todas as buscas para trás terminam, nenhum número positivo de passos pode nos levar de volta ao mesmo lugar.

## 51

**Em que ordem devemos passar por esses pontos?**

Rastrear uma mensagem do destinatário até à fonte. Se cada rota de volta de B passa por C, então C está mais perto da fonte do que B ou é o próprio B.

RouteOrder.antisym Routes.lean 89

Suponha que toda busca reversa precise parar. Se conseguirmos rastrear A até B e B até A, eles devem estar na mesma posição.

RouteOrder.minimal Routes.lean 95

Quando cada busca para trás termina, qualquer conjunto não vazio de pontos candidatos tem pelo menos um do qual podemos rastrear de volta para nenhum outro candidato.

RouteOrder.self Routes.lean 108

Qualquer rota que comece num ponto inclui esse ponto.

RouteOrder.endpt Routes.lean 109

Todas as rotas para um determinado destino incluem esse destino.

RouteOrder.transfer Routes.lean 111

Se um ponto exigido for diferente do ponto de partida, ele permanece inevitável após qualquer primeira etapa.

RouteOrder.below Routes.lean 114

Se conseguirmos alcançar a fonte, também podemos alcançar todos os pontos que se encontram em todos os caminhos para ela.

RouteOrder.comesAfter Routes.lean 117

Cada caminho para a fonte passa por A. Cada caminho de A para a fonte passa por B. Então o caminho original deve passar por B também.

RouteOrder.if\_children Routes.lean 120

Antes de chegarmos à fonte, se um ponto é inevitável após cada primeiro passo possível, já é inevitável.

RouteOrder.compare Routes.lean 127

Os pontos em cada rota de um determinado lugar para a fonte têm uma ordem. Pelo menos uma de qualquer duas situa-se em cada rota da outra para a fonte.

RouteOrder.nearest Routes.lean 142

De qualquer grupo não vazio de pontos compartilhados inevitáveis podemos escolher o mais próximo da fonte. Todos os outros têm de atravessá-lo para chegar à fonte.

## 52

**Quando as reuniões em pares implicam que uma pessoa esteja presente durante todo o tempo?**

Contem apenas os pontos marcados como pessoas com antecedência. As rotas podem partilhar uma máquina sem partilhar uma única pessoa.

Bottleneck.flip Bottleneck.lean 25

Se as rotas de A e B compartilham um ponto inevitável, trocar A e B preserva esse fato.

Bottleneck.backwards Bottleneck.lean 29

Se as marcas em dois caminhos não se sobrepõem, trocar os caminhos deixa-os disjuntos.

Bottleneck.consolidate Bottleneck.lean 35

Suponhamos que cada possível próximo passo para trás deste lado partilha uma pessoa inevitável com o outro lado. Podemos encontrar uma pessoa que ambos os lados já devem ter passado.

Bottleneck.advance Bottleneck.lean 48

Se os lados não têm uma pessoa inevitável em comum, um lado ainda sem a fonte pode dar pelo menos um passo para trás e manter essa propriedade.

Bottleneck.lift Bottleneck.lean 55

Suponha que duas rotas não partilhem pessoas. Se o ponto que queremos adicionar não compartilha nenhuma pessoa com a outra rota, podemos adicionar com segurança essa etapa.

Bottleneck.base Bottleneck.lean 63

Quando uma extremidade já é a fonte e os dois lados não compartilham nenhuma pessoa inevitável, podemos escolher diretamente duas rotas que não compartilham pessoas.

Bottleneck.disjoint\_routes Bottleneck.lean 70

Se cada busca para trás termina, dois lados sem uma pessoa inevitável em comum têm rotas completas que não compartilham pessoas.

Bottleneck.pair\_iff Bottleneck.lean 92

Cada par de rotas traçadas dos dois destinatários partilham uma pessoa exatamente quando há uma pessoa que nenhum dos lados pode evitar.

Bottleneck.common Bottleneck.lean 113

Dado uma fonte e um destinatário, suponhamos que cada busca para trás termina e cada par de rotas completas compartilha uma pessoa. Entre as pessoas em cada rota, exatamente uma é a mais próxima da fonte.

Bottleneck.from\_gate Bottleneck.lean 130

Se uma pessoa estiver em cada rota, quaisquer duas rotas irão, naturalmente, encontrar essa pessoa.

Bottleneck.criterion Bottleneck.lean 133

Sob as nossas condições de rede, testar se cada par de rotas compartilha uma pessoa é equivalente a testar um único mensageiro comum mais próximo da fonte.

Bottleneck.failure Bottleneck.lean 139

Se nenhuma pessoa estiver em cada rota através da rede, podemos escolher duas rotas que não compartilham nenhuma pessoa.

## 53

**Traçando diferenças no que recebemos de volta ao remetente**

Junte todas as mensagens dos destinatários. Se as entradas determinam as saídas, uma diferença nas saídas leva de volta a uma diferença a montante.

Transmission.trace\_change Transmission.lean 22

Numa rede onde as entradas determinam os resultados a jusante, registos diferentes no destinatário permitem-nos traçar um caminho de diferenças até à fonte.

Transmission. carries\_difference Transmission.lean 40

Se os registos a jusante distinguirem dois ensaios, o registo de cada posto inevitável deve também os distinguir.

Transmission.clarity Transmission.lean 46

Se os registos recebidos distinguem todos os casos, o registo em qualquer posto comum a cada rota também os distingue a todos.

Transmission.source\_clear Transmission.lean 54

Se os registos recebidos distinguem todos os casos, o registo na fonte também os distingue a todos.

Transmission.read\_together Transmission.lean 58

Nestas condições, a fonte e o post compartilhado podem responder as mesmas perguntas de sim ou não sobre os ensaios de seus registros.

Transmission.source Transmission.lean 91

Em condições de rede completa, existe uma única fonte comum. Está presente em cada caso e os seus registos distinguem todos os julgamentos.

Transmission.channel Transmission.lean 97

Para tal fonte há exatamente um posto humano mais próximo comum a cada rota. Ocupa um lugar diferente da fonte e distingue tantas provações.

Transmission.combined Transmission.lean 104

Trazer os dois argumentos em uma rede identifica tanto a fonte comum única quanto o post compartilhado mais próximo dela.

Transmission.no\_visibility Transmission.lean 111

Se os registos a jusante não conseguem distinguir todos os ensaios, podemos dar um exemplo em que a fonte distingue ensaios que o post inevitável não pode.

## 54

**Combinando listas de infinitas pessoas**

Comece com um método matemático geral. Adicione uma pessoa de cada vez e permita que qualquer cadeia de listas aninhadas seja combinada.

Chain.le\_self Chain.lean 26

Todos na lista pertencem a essa lista.

Chain.antisym Chain.lean 28

Se cada uma das duas listas contém a outra, elas listam as mesmas pessoas.

Chain.trans Chain.lean 31

Todos na lista A estão na lista B. Todos na lista B estão na lista C. Então todos na lista A estão na Lista C.

Chain.member Chain.lean 34

Combine as pessoas de várias listas e cada lista original está contida na lista combinada.

Chain.extend Chain.lean 50

Adicionar uma pessoa escolhida mantém todos já na lista.

Chain.compareWith Chain.lean 52

Compare qualquer estágio com um estágio que cumpra a regra para adicionar uma pessoa de cada vez. O outro estágio ou se encaixa dentro dele ou já contém o seu próximo passo.

Chain.tight Chain.lean 72

Cada estágio que construímos conforme especificado cumpre a regra de adicionar uma pessoa de cada vez.

Chain.tower Chain.lean 102

As listas cultivadas da forma especificada podem ser comparadas. De qualquer dois, um deve conter o outro.

Chain.top Chain.lean 108

Escolha alguém novo sempre que alguém estiver faltando e permita que listas aninhadas sejam combinadas. Podemos eventualmente incluir todos.

Chain.induction Chain.lean 120

Suponha que uma propriedade se mantenha para a lista vazia, sobreviva adicionando qualquer pessoa e sobreviva combinando listas aninhadas. Depois vale para a lista de todos.

## 55

**Quanto implicam três regras de votação juntas?**

Mais votos sim não podem fazer mal. Reverter cada voto inverte o resultado. Contar linhas primeiro e colunas primeiro dá a mesma resposta em todas as tabelas quadradas.

Selection.endpoints Selection.lean 31

Se mais votos a favor não prejudicam e reverter todos os votos inverte o resultado, a rejeição unânime perde e a aprovação unânime ganha.

Selection.exclusive Selection.lean 36

De acordo com estas duas regras, duas equipas sem membros comuns não podem cada uma apresentar a proposta por conta própria.

Selection.no\_split Selection.lean 40

Quando todas as três regras de votação são válidas, duas equipes que perdem separadamente também perdem juntas.

Selection.chain\_limit Selection.lean 68

Pegue uma cadeia de equipes perdedoras aninhadas de qualquer comprimento. As três regras garantem que mesmo a equipa combinada perde.

Selection.single Selection.lean 86

Mesmo com um número infinito de eleitores, as três regras garantem que alguém pode fazer a proposta com um único voto.

Selection.individual Selection.lean 95

Suponha que mais votos a favor não prejudiquem e reverter cada voto inverta o resultado. Se uma pessoa pode ganhar sozinha, a proposta deve perder sem essa pessoa.

Selection.identity Selection.lean 106

Se o resultado de cada voto sempre coincide tanto com o voto de A quanto com o voto de B, A e B devem ser a mesma pessoa.

Selection.exactly\_one Selection.lean 109

Juntas, as três regras dão um único eleitor decisivo. O resultado está sempre de acordo com a resposta dessa pessoa.

Selection.point\_laws Selection.lean 114

Escolher um eleitor decidido com antecedência e tomar a resposta dessa pessoa como resultado realmente satisfaz as três regras.

Selection.as\_point Selection.lean 117

Se uma regra concorda com o voto de uma pessoa em cada votação, é a mesma função que ler esse voto diretamente.

Selection.characterization Selection.lean 122

As três condições de votação juntas são equivalentes a ter exatamente um eleitor cujo voto sempre determina o resultado.

Selection.no\_anonymous Selection.lean 132

Com duas pessoas distintas, não podemos manter as três condições e também insistir que trocar dois votos nunca muda o resultado.

## 56

**O que pode mudar se derrubarmos uma regra?**

Verifique as três condições em pequenos exemplos. Em seguida, pergunte separadamente sobre ajudar todos juntos e ajudar cada pessoa individualmente.

Choices.more\_mono Choices.lean 19

Quando uma maioria de três já aprova, mais um voto "sim" não pode causar uma perda.

Choices.more\_dual Choices.lean 25

Reverte os três votos e o resultado da maioria também reverte.

Choices.table\_result Choices.lean 33

Na mesma mesa quadrada de três pessoas, quem tiver a maioria na primeira fila ganha e quem tiver a maioria na coluna perde.

Choices.without\_exchange Choices.lean 36

A votação por maioria entre três cumpre as duas primeiras regras. Sem a regra das linhas e colunas, uma pessoa não precisa decidir o resultado.

Choices.without\_dual Choices.lean 46

Basta um voto a favor. Mais votos sim não podem prejudicar e linhas e colunas concordam, mas reverter todos os votos pode manter o resultado inalterado. Nenhum eleitor tem que decidir isso.

Choices.without\_mono Choices.lean 62

Sempre tomar o oposto de um voto em particular. Isso respeita a inversão e a ordem de contagem, mas mais votos "sim" podem prejudicar. A regra não copia o voto de ninguém.

Choices.common Choices.lean 82

Suponhamos que o sucesso para todos juntos segue as três regras e que nenhum beneficiário individual tem duas equipas de sucesso dissociadas. Uma mesma pessoa decide então o êxito de cada beneficiário.

Choices. joint\_can\_hide\_backups Choices.lean 99

Mesmo quando o sucesso de todos depende de uma única pessoa, um beneficiário em particular pode ter outros colaboradores. Verifique "todos juntos" e "cada pessoa" separadamente.

## 57

**Quem encontramos em cada caminho?**

Uma equipe é bem sucedida quando cada rota completa encontra pelo menos um membro da equipe.

Cuts.increasing Cuts.lean 23

Uma vez que uma equipa cobre todas as rotas de transmissão, adicionar pessoas mantém todas as rotas cobertas.

Cuts.presence Cuts.lean 28

Dado um destinatário e uma fonte acessível, alguém pode cobrir cada rota sozinho exatamente quando essa pessoa está em cada rota.

Cuts.all\_or\_none Cuts.lean 40

Se uma equipa falhar, as pessoas que restam devem ter sucesso. Esta condição é equivalente a exigir que cada par de rotas compartilhem uma pessoa.

Cuts.sole Cuts.lean 61

Todos, exceto uma determinada pessoa, falham mesmo juntos exatamente quando há uma rota que não encontra nenhum outro mensageiro.

Cuts.exact\_person Cuts.lean 76

O sucesso de uma equipa depende apenas de uma determinada pessoa juntar-se exatamente quando todas as rotas se encontram com essa pessoa e pelo menos uma das rotas se encontra apenas com essa pessoa.

Cuts.dual\_point Cuts.lean 89

Em uma rede com uma raiz onde o rastreamento para trás sempre termina, exatamente um lado de cada divisão tem sucesso se e somente se alguém estiver em cada rota e for a única pessoa em pelo menos uma rota.

Cuts.coincide Cuts.lean 103

Para estas regras sobre a cobertura de rotas, se exatamente um lado tiver sucesso em cada divisão, todas as três condições de votação já são válidas.

Cuts.no\_second Cuts.lean 111

Se exatamente um lado tem sucesso em cada divisão, duas pessoas distintas não podem cobrir todas as rotas sozinhas.

## 58

**Ser capaz de ajudar e estar disposto a ajudar**

Há duas maneiras de usar um vale. Em primeiro lugar, especifique o que pode ser feito e quanto custa. Em seguida, compare as escolhas sob diferentes formas de pontuação.

Gift.singles Gift.lean 23

Se os nomes não fazem diferença na pontuação, quaisquer dois resultados que beneficiem apenas uma pessoa devem ter pontuações iguais.

Gift.strict\_iff Gift.lean 31

Suponha que todos os beneficiários individuais contam igualmente e ajudar mais uma pessoa sempre melhora o resultado. Uma alternativa estritamente melhor do que ajudar apenas uma pessoa exatamente quando ajuda pelo menos duas.

Gift.capacity Gift.lean 57

De acordo com as regras de votação, se cada pessoa carece de uma equipe de apoio independente, exatamente um participante pode trazer sucesso para todos sozinho e é necessário para cada equipe de sucesso.

Gift.outcome Gift.lean 74

Se o participante-chave pode beneficiar todos sozinho e escolhe desistir de sua própria parte, exatamente as outras pessoas se beneficiam.

Gift.offered Gift.lean 78

Sob estes pressupostos sobre habilidade e pontuação, há uma pessoa chave única que pode transferir o seu benefício para os outros. O resultado melhora estritamente quando pelo menos dois outros se beneficiam.

Gift.still\_more Gift.lean 90

Dar pontos extra a uma pessoa em particular ainda pode preservar a regra de que manter todos os destinatários atuais e adicionar mais um melhora o resultado.

Gift.reversal Gift.lean 101

Para os mesmos dois usos do voucher, dar peso extra apenas a si mesmo pode reverter a preferência enquanto ainda valoriza cada destinatário adicional.

Roster.sample Roster.lean 10

Com objetos distintos suficientes em uma lista, podemos corresponder cada um de um dado número de rótulos a um objeto diferente.

Roster.expand Roster.lean 25

Se podemos combinar cada pessoa em A com uma pessoa diferente em B, então B tem espaço para pelo menos tantas pessoas como A.

Roster.capacity\_of Roster.lean 29

Se todos se encaixam num conjunto finito de lugares separados, há uma contagem exata. Podemos listar tantas pessoas e não mais.

Roster.finite\_score Roster.lean 41

Para qualquer população finita há uma forma de pontuação que ignora nomes e recompensas ajudando mais uma pessoa, mantendo todos os destinatários anteriores.

Roster.test\_case Roster.lean 81

Dê a três pessoas as mesmas opções para resgatar um vale. Duas maneiras de avaliar um destinatário adicional ainda podem discordar sobre desistir do voucher.

## 59

**O tempo de uma mensagem e o tempo de vida do seu remetente**

Dois ensaios têm idênticas entradas anteriores e diferentes respostas posteriores. No posto inevitável, a pessoa deve falar pessoalmente enquanto estiver viva.

History.view\_iff History.lean 54

Dois registros concordam até uma hora quando coincidem em todos os momentos na ou antes dessa hora.

History.causal History.lean 62

Se as entradas até cada momento determinam os resultados até esse momento, todo o histórico de entrada determina todo o resultado.

History.lost\_signal History.lean 68

Num posto reservado para uma pessoa viva falar pessoalmente, nenhuma mensagem é enviada no momento em que essa pessoa morre.

History.silent History.lean 74

Suponha que os registos anteriores concordam, a pessoa permanece morta durante o intervalo posterior e ninguém pode enviar uma mensagem em seu lugar. Os registos no posto ainda concordam em ambos os julgamentos.

History.living\_window History.lean 85

Se as entradas anteriores concordam, mas as novas respostas diferem, e a diferença deve passar por um post onde apenas uma pessoa viva pode falar pessoalmente, essa pessoa estava viva por pelo menos um momento no meio.

History.actual\_again History.lean 94

Liga uma morte confirmada com um momento posterior, quando a mesma pessoa está viva. Isto dá a sequência de viver novamente após a morte.

History.same\_bearer History.lean 101

Sob as condições da rede completa, suponha que a mesma pessoa inevitável realmente morreu. Uma nova resposta que preencha as condições para a fala pessoal implica que a pessoa estava viva novamente dentro do intervalo dado.

History.next\_slot History.lean 110

Se o intervalo de tempo se reduz a apenas o próximo intervalo, a atividade em questão ocorre nesse intervalo.

History.fresh\_origin History.lean 117

Em uma rede onde os pontos a jusante não podem mudar sem causa ou ver o futuro, uma diferença nas novas respostas deve refletir uma nova diferença na fonte.

## 60

**Teste de respostas pré-gravadas e ao vivo**

Um terminal liga-se a apenas um poste de retransmissão. Mudar a fiação pode deixar a saída inalterada, por isso os registos por si só podem levar-nos a identificar a pessoa errada como inevitável.

Relay.src Relay.lean 34

Com a fiação no experimento do relé, cada ponto leva de volta à mesma fonte que não depende de nenhum outro ponto.

Relay.graph Relay.lean 43

Esta fiação cumpre as três condições. Traçando as extremidades para trás, os ramos podem se juntar e todo o diagrama está conectado.

Relay.gate Relay.lean 52

O mensageiro ligado ao terminal encontra-se em cada rota completa.

Relay.short Relay.lean 63

Para cada terminal podemos dar uma rota completa com apenas três pontos, o terminal, a pessoa ligada a ele e a fonte.

Relay.unique\_gate Relay.lean 69

Siga o caminho mais curto. Nenhum outro mensageiro que não o ligado ao terminal pode estar em cada rota.

Relay.first Relay.lean 77

Este mensageiro é o mensageiro comum mais próximo da fonte.

Relay.signal Relay.lean 91

Enviar um sinal no momento escolhido e o registo do sinal distingue os dois valores de entrada.

Relay.echo Relay.lean 96

Se o recebimento não puder preceder o envio e dois registos de envio concordarem até um determinado momento, o atraso na entrega não pode criar uma diferença anterior.

Relay.causalPast Relay.lean 106

Quando uma mensagem é enviada no momento ou antes do recebimento, esta experiência de retransmissão não usa nenhuma entrada antes de existir.

Relay.laws Relay.lean 117

Se o envio precede o recebimento ou ocorrem simultaneamente, a experiência de retransmissão atende a todas as condições de rede listadas aqui.

## 61

**Como a diferença de horário afeta nosso julgamento?**

Use o intervalo 0 para a vida antes da morte e o intervalo 1 para a morte. Comparar explicações de uma mensagem recebida apenas no intervalo 2.

Relay.original Relay.lean 128

A fonte no experimento está presente em todos os casos e seu registro distingue todos os casos.

Relay.channel Relay.lean 131

O posto inevitável ocupa um ponto diferente da fonte e transmite informações suficientes para distinguir cada caso.

Relay.chosen\_iff Relay.lean 135

Uma pessoa é o primeiro intermediário incontornável que buscamos se e somente se a conexão realmente passar por aquela pessoa.

Relay.timing Relay.lean 141

Neste experimento, uma nova resposta requer o envio após o limite original e o recebimento no novo prazo. Estas condições também são suficientes.

Relay.involved Relay.lean 170

Todo post humano dá sua saída ao mesmo tempo. Exigir que apenas os vivos falem é, portanto, equivalente a exigir que todas essas pessoas estejam vivas quando enviam.

Cases.died Cases.lean 26

Em ambos os calendários, a pessoa que escolhemos estava viva antes e morta no primeiro dia.

Cases.recovered Cases.lean 30

Nestes calendários, a mudança para um retorno à vida posterior determina exatamente se a pessoa escolhida vive novamente.

Cases.still Cases.lean 39

No calendário sem retorno à vida, essa pessoa permanece morta desde o primeiro dia.

Cases.old Cases.lean 57

Uma gravação feita com antecedência permite que a pessoa viva novamente mais tarde ou permaneça morta para sempre. Ambos os casos se encaixam na experiência.

Cases.newTrial Cases.lean 62

A alternativa em que a pessoa vive de novo e dá uma nova resposta no momento também preenche todas as condições.

Cases.late\_but\_old Cases.lean 67

Nenhum atraso na entrega da gravação anterior faz com que seja uma nova resposta no sentido de registros anteriores idênticos seguidos de respostas diferentes.

## 62

**Como funciona um roteiro escolhido com antecedência?**

Envia um número no início. Um sistema automático usa-o para selecionar uma resposta. Esta construção permite qualquer tabela de pesquisa e deixa sua viabilidade no mundo real aberta.

Archive.coding Archive.lean 38

Coloque um marcador de formato comum em cada registo público e ainda podemos dizer qual o conteúdo original era o mesmo.

Archive.key\_read Archive.lean 42

Dê a cada teste um número próprio. Lê-lo uma vez distingue as provações.

Archive.read Archive.lean 47

Se os registos públicos eram distintos desde o início, a aplicação do mesmo formato de publicação os mantém distintos.

Archive.key\_iff Archive.lean 51

Nessa construção dois ensaios diferentes podem ter históricos idênticos na fonte ou no post chave somente antes do número ser enviado.

Archive.causal\_iff Archive.lean 67

Podemos publicar todos os registos a tempo sem usar informações futuras antes exatamente quando diferentes ensaios têm resultados idênticos antes do número chegar.

Archive.laws Archive.lean 89

Quando os ensaios têm registos distintos e nenhum difere antes do número chegar, o nosso sistema cumpre todos os requisitos para a rede.

Archive.role Archive.lean 99

O sistema pré-estabelecido ainda tem uma fonte comum válida e um posto inevitável que transmite todas as informações distintivas.

Archive.active Archive.lean 105

Desde que todos estejam vivos quando o número é entregue, a publicação automática posterior respeita a regra de que as pessoas só falam pessoalmente enquanto estão vivas.

Archive.fresh\_iff Archive.lean 112

Com a ordem cronológica correta, uma nova diferença aparece exatamente quando o número sai após o corte original e os registros públicos diferem pelo novo prazo.

## 63

**Quanto tempo um registro público precisamos?**

Sem um limite independente sobre quando o roteiro foi escolhido, podemos manter cada mensagem pública exatamente igual e ainda dar resultados opostos para a vida.

Archive.recordable Archive.lean 147

Suponha que cada julgamento tenha um registo público distinto. Se atribuirmos números no início, podemos entregar os registos exatos, quer a pessoa volte ou não à vida.

Archive.no\_public\_test Archive.lean 155

Deixe que o roteiro seja escolhido com antecedência e até mesmo um registro público de qualquer comprimento pode caber em dois calendários opostos de vida. Ambos passam nas verificações da rede.

Archive.compatible\_live Archive.lean 163

Alguns registros que divergem somente mais tarde também podem vir de uma pessoa que voltou à vida e responde imediatamente. Estas correspondem às condições para uma resposta genuinamente nova.

Archive.remove\_duplicates Archive.lean 171

Tratar registos públicos idênticos como uma única saída. Cada julgamento original ainda pode recuperar o seu registo completo.

Archive.nobody Archive.lean 184

Numa história de duas pessoas, uma morre e permanece morta enquanto a outra permanece viva. Ninguém vive de novo depois da morte.

Archive.stronger\_target Archive.lean 194

Se permitirmos arranjos antecipados, mesmo um registro que siga um caminho pessoal especificado não pode garantir nenhuma afirmação mais forte que exija que alguém viva de novo depois da morte.

Archive.existence\_only Archive.lean 202

Se uma reivindicação exige que pelo menos uma pessoa viva novamente após a morte, a mera existência de algo não pode estabelecê-la em todos os domínios não vazios e em todos os calendários de vida.

Archive.both\_signs Archive.lean 209

No mesmo domínio não vazio, podemos fazer arranjos para que alguém viva de novo após a morte ou para que ninguém o faça.

Archive.all\_logs Archive.lean 217

Se permitirmos a escolha antecipada de um script e tabelas de pesquisa ilimitadas, cada conjunto de registros públicos permite resultados opostos para a vida. Isso inclui registros repetidos.

## 64

**O que a mesma mensagem pode descartar?**

A fixação do registo público difere da fixação dos registos completos em cada ponto. Até mesmo o último pode deixar a vida posterior incerta.

Cases.fresh Cases.lean 70

O exemplo de uma resposta no local satisfaz o requisito de registos anteriores idênticos e de novas respostas diferentes no segundo dia.

Cases.same\_visible\_history Cases.lean 73

Uma gravação anterior e uma resposta no local podem utilizar a mesma fiação e fornecer registos idênticos em todos os terminais públicos em todos os momentos.

Cases.output\_is\_sensitive Cases.lean 79

Até mesmo as respostas que refletem com exatidão dois dados diferentes podem ter sido registradas com antecedência.

Cases.both Cases.lean 86

Fixa os nomes, as rotas e todas as mensagens na rede. Ainda temos um calendário em que a pessoa vive de novo e outro em que a pessoa nunca vive.

Cases.even\_identified Cases.lean 94

Mesmo que a mesma pessoa desempenhe os papéis de fonte e mensageiro, o registro anterior ainda permite ambos os resultados para a vida.

Cases.strong\_independence Cases.lean 100

Todas estas condições estruturais, juntamente com uma morte confirmada, não garantem um posterior retorno à vida nem a ausência continuada de vida.

Cases.stronger Cases.lean 108

Se uma alegação mais forte exige que a pessoa escolhida viva novamente após a morte, as condições compartilhadas por essas experiências também não podem garantir essa alegação mais forte.

Cases.from\_existence Cases.lean 113

Neste modelo, o simples fato de um domínio não vazio certamente não pode estabelecer alegações que mesmo as condições experimentais mais fortes não conseguem estabelecer.

Cases.next\_life Cases.lean 120

Suponha que apenas esta pessoa possa falar pessoalmente no correio, a pessoa morra no primeiro dia e uma resposta genuinamente nova apareça no segundo dia. A pessoa está viva no segundo dia.

## 65

**Em que dia a pessoa está viva novamente?**

Teste uma resposta automatizada, com uma pessoa a desempenhar dois papéis e os mesmos registos sob cabos diferentes separadamente. A data ainda precisa de provas para ambos os limites.

Cases.realized Cases.lean 128

Podemos escrever um exemplo matemático concreto do argumento condicional acima. Suas premissas se encaixam.

Cases.machine Cases.lean 131

Permitir que uma máquina responda depois que a pessoa morre e até mesmo uma resposta verdadeiramente nova mais tarde não dá nenhuma garantia de que a pessoa estava viva novamente.

Cases.no\_identification Cases.lean 139

Guarde a experiência completa, a morte e a nova resposta. Uma pessoa pode preencher a fonte e o post, ou duas pessoas podem preenchê-los separadamente.

Cases. same\_records\_different\_gate Cases.lean 148

Mantenha as mensagens em todos os pontos e mude apenas a fiação. Uma pessoa diferente pode tornar-se aquela através da qual todas as rotas devem passar.

Calendar.unique\_time Calendar.lean 19

Depois de uma morte, duas datas diferentes não podem ser o primeiro dia de volta à vida.

Calendar.interval Calendar.lean 22

Para estabelecer um primeiro retorno em um determinado dia, excluir a vida no período intermediário e confirmar a vida nesse dia. Juntos, estes também bastam.

Calendar.third\_iff Calendar.lean 34

Conte o dia da morte como o primeiro dia. Um primeiro retorno no terceiro dia significa exatamente que a pessoa ainda está morta no segundo dia e viva no terceiro dia.

Calendar.date Calendar.lean 48

Se a pessoa estiver morta em cada dia anterior no intervalo e uma nova resposta exigindo que essa pessoa seja verificada no prazo, podemos identificar o primeiro dia de volta à vida.

Calendar.inclusive Calendar.lean 56

Combinar a morte, a ausência de vida no segundo dia, uma nova resposta no terceiro dia e a regra que exige uma resposta pessoal numa rede. Temos um primeiro retorno no terceiro dia e um tempo de vida após a morte.

## 66

**Com que precisão uma nova resposta fixa o dia?**

Mantenha as respostas fixas e mude apenas o calendário da vida. Encontre as entradas que devem dizer "vivo" e aquelas que podem permanecer em branco.

Calendar.dies Calendar.lean 73

Qualquer que seja a data de regresso após o primeiro dia que escolhemos para este calendário, o primeiro dia corresponde à definição de estar morto.

Calendar.when Calendar.lean 76

Num calendário em que a vida retoma e continua a partir de um determinado dia, esse é realmente o primeiro dia de volta à vida.

Calendar.test\_at Calendar.lean 84

Se a pessoa retorna no momento do envio e envia no momento do recebimento, a morte, o discurso pessoal e a transmissão podem todos satisfazer as condições neste tipo de experimento.

Calendar.any\_time Calendar.lean 91

Manter a nova resposta e todos os dados de envio fixos. O primeiro retorno à vida pode ocorrer em qualquer dia após o dia 1 até e incluindo o dia da resposta.

Calendar.fixed\_data Calendar.lean 98

A mesma resposta no terceiro dia corresponde a uma devolução no segundo dia e a uma primeira devolução no terceiro dia.

Calendar.actual\_third Calendar.lean 106

Um exemplo concreto tem morte no primeiro dia, nenhuma vida no segundo dia, uma nova resposta no terceiro dia e um primeiro retorno naquele dia. Estas condições podem manter-se juntas.

Coverage.sound Coverage.lean 26

"Uma pessoa só pode falar enquanto está viva" exige exatamente que cada momento de fala pessoal seja contado entre os momentos da vida.

Coverage.range Coverage.lean 31

Dado os tempos conhecidos e a gama de vida possível, os calendários permitidos estão exatamente entre esses limites e incluem todos os dias de fala pessoal.

Coverage.extremes Coverage.lean 38

Sempre que as condições têm uma solução, tanto o menor quanto o maior conjunto possível de dias vivos dão calendários válidos.

Coverage.complete Coverage.lean 47

Por mais datas que nomeemos, para verificar se os estados necessários se sustentam em todos os calendários permitidos, precisamos apenas verificar os dois calendários extremos.

## 67

**Até onde podemos estender o registro de atividade?**

Compare perguntar sobre cada intervalo com perguntar muitas vezes ou até infinitamente muitas vezes.

Coverage.forced Coverage.lean 57

Sem outras leis sobre a vida, um dia é garantido para ser um dia de vida exatamente quando o registro existente ou o discurso pessoal confirmado o exige.

Coverage.excluded Coverage.lean 61

Quando as restrições se encaixam, a pessoa deve estar morta em um determinado dia exatamente quando o intervalo de vida permitido o exclui.

Coverage.after\_iff Coverage.lean 65

Para garantir a vida pelo menos uma vez após um determinado dia, um registro ou discurso pessoal deve forçar pelo menos um dia posterior a ser um dia de vida.

Coverage.finite\_limit Coverage.lean 74

Se as garantias independentes e as mensagens pessoais pararem numa data finita, podemos sempre acrescentar um dia posterior sem vida. A continuação da vida para sempre permanece não comprovada.

Sequence.earlier Sequence.lean 15

Quando os registos anteriores de dois julgamentos concordam em tudo, podemos mover o corte mais cedo e a diferença posterior nas respostas ainda permanece.

Sequence.forever Sequence.lean 21

A morte, a continuação da ausência de vida no dia seguinte, um papel pessoal exigido e respostas genuinamente novas todos os dias a partir do terceiro dia em diante são suficientes para estabelecer a continuação da vida dia a dia a partir do terceiro dia.

Sequence.past Sequence.lean 46

Um sistema que envia apenas um sinal numa dada altura em cada ensaio pode operar inteiramente com base nas informações já disponíveis em cada momento.

Sequence.laws Sequence.lean 53

Se todos os ensaios tiverem tempos de sinal distintos, este arranjo de sinal único satisfaz as condições da rede.

Sequence.base Sequence.lean 67

Mesmo com um sinal por ensaio, podemos ter uma fonte comum e um posto inevitável que transmite toda a informação.

## 68

**Um fluxo contínuo de respostas e uma vida contínua**

Testar todos os dias a partir do terceiro dia dá a mais forte garantia sobre o tempo. Para identificar a pessoa, ainda precisamos de dois registos sobrepostos de permissão.

Sequence.voice Sequence.lean 74

Estes julgamentos cumprem a regra da fala pessoal se e somente se cada orador estiver vivo em cada momento em que essa pessoa possa falar.

Sequence.ask Sequence.lean 84

Compare um ensaio com um sinal anterior com um com um sinal posterior. Podemos detectar uma nova diferença quando o sinal anterior desaparecer.

Sequence.repeated Sequence.lean 100

Organizar os ensaios de modo a que seja possível um sinal todos os dias a partir do terceiro dia. Podemos então testar novas respostas dia após dia.

Sequence.achieved Sequence.lean 106

Damos um exemplo concreto de satisfação de todas as condições da rede com morte no primeiro dia, sem vida no segundo dia e um teste para novas respostas todos os dias a partir do terceiro dia.

Sequence.intermittence Sequence.lean 120

Mesmo infinitamente muitas novas respostas válidas nos dias três, cinco, sete e assim por diante deixam espaço para um dia sem vida no meio.

Identification.utterance Identification.lean 20

Quando os ensaios diferem em apenas um intervalo e registros idênticos anteriores dão lugar a diferentes novas respostas, o correio inevitável realmente envia algo nesse intervalo em pelo menos um ensaio.

Identification. earlier\_source Identification.lean 38

Nesta rede determinista, verificar se os registros anteriores concordam em toda a rede é equivalente a verificar apenas os registros anteriores na fonte comum.

Identification.listed Identification.lean 46

Se apenas as pessoas listadas possam enviar mensagens, a pessoa no posto inevitável no intervalo da nova resposta deve estar na lista.

Identification.identify Identification.lean 54

Dois intervalos dão novas respostas. Se a mesma pessoa ocupa o mesmo cargo e só um candidato está nas duas listas de pessoas elegíveis, podemos identificar essa pessoa.

## 69

**Como dois testes podem identificar B?**

Após o argumento geral para a identificação de uma pessoa, verifique três candidatos fixos, um a um. Uma lista nos diz quem é elegível. Ainda precisamos de determinar quem agiu.

Identification.named\_date Identification.lean 63

Utilize a rede e as duas respostas para identificar o posto comum e a pessoa que o ocupa. Adicione morte confirmada, sem vida no segundo dia e a regra da fala pessoal para estabelecer um primeiro retorno no terceiro dia.

Identification. named\_series Identification.lean 81

Exigir igualmente um teste para novas respostas a cada intervalo a partir do terceiro dia. Em seguida, segue-se a vida continuada para a mesma pessoa identificada pelas duas listas.

Lists.overlap Lists.lean 38

Apenas B pode estar nas listas de pessoas elegíveis em ambos os intervalos.

Lists.not\_single Lists.lean 41

Cada lista tem duas pessoas elegíveis. Nenhuma das listas identifica um único candidato.

Lists.past Lists.lean 46

A experiência de três pessoas nunca usa informações que chegam só mais tarde.

Lists.laws Lists.lean 56

Este diagrama de fiação para três pessoas preenche todas as condições para a transmissão.

Lists.pin Lists.lean 69

Neste dispositivo, sempre que um poste humano envia um sinal, a fiação identifica o poste B e o tempo atribuído a esse teste.

Lists.access Lists.lean 79

Cada saída pessoal do dispositivo satisfaz os requisitos de elegibilidade no momento em que ocorre.

Lists.personal Lists.lean 84

Com B no comando, todas as saídas humanas do dispositivo ocorrem enquanto a pessoa responsável está viva.

Lists.before Lists.lean 89

No exemplo B estava vivo antes, morto no primeiro dia e ainda morto no segundo dia.

## 70

**Tomando turnos como um contra-exemplo para a definição anterior do tempo**

Verifique primeiro o exemplo de três pessoas, depois compare o calendário da vida com o livro anterior. A comparação importa as interpretações anteriores separadamente.

Lists.repeated Lists.lean 92

Em cada intervalo do terceiro dia em diante, podemos encontrar dois julgamentos com histórias idênticas até esse ponto e respostas diferentes depois.

Lists.realized Lists.lean 110

No exemplo que construímos, encontramos um único primeiro post inevitável e identificamos B como seu titular. Estabelecemos que B voltou à vida no terceiro dia e permanece vivo no quarto dia.

Lists.continued Lists.lean 116

A mesma experiência com três pessoas também preenche as condições para continuar o teste todos os dias. Isto estabelece a continuidade da vida a partir do terceiro dia em diante.

Lists.relay Lists.lean 124

Que A e C se revezem. Uma pessoa viva e autorizada ainda envia cada mensagem, enquanto B pode permanecer morto durante todo o tempo.

Comparison.exact17 Comparison.lean 28

Segundo a leitura adotada no livro anterior, o item 17 equivale a um primeiro retorno à vida de acordo com a natureza humana no terceiro dia.

Comparison.transport17 Comparison.lean 36

Uma vez que combinamos a pessoa e o dia da morte explicitamente, o item 17 no livro anterior e o primeiro retorno no terceiro dia no novo calendário implicam um no outro.

Comparison.pattern17 Comparison.lean 41

O livro anterior já requer que a vida continue. Uma vez que o item 17 se mantém, isso estabelece o estado de todos os dias após a morte.

Comparison.projection Comparison.lean 56

Compare o calendário da vida com o dia da morte. Qualquer calendário que se encaixe no item 17 também pode encaixar um exemplo do livro anterior onde todos os 31 itens se encaixam. Este resultado diz apenas respeito a essa coluna.

Comparison.instantiates Comparison.lean 68

O exemplo com vida continuada a partir do terceiro dia corresponde à coluna de tempo de um modelo no livro anterior que atende a todos os 31 itens.

## 71

**Comparação com a rubrica 17 do volume anterior**

Verifica apenas o calendário da vida a partir do dia da morte. Ainda temos de fornecer separadamente as outras condições do livro anterior.

Comparison.never Comparison.lean 73

O calendário sem retorno à vida não pode caber no item 17 do livro anterior.

Comparison.old\_independent Comparison.lean 77

A mesma mensagem gravada e pessoa pode caber em dois calendários. Um corresponde à coluna de tempo do exemplo anterior completo. O outro falha até no item 17.

Comparison. fresh\_independent Comparison.lean 87

Mesmo quando se estabelece uma nova resposta e um retorno real à vida após a morte, a primeira data pode variar. Um calendário atende às condições de tempo anteriores e outro não as atende.

Comparison.alternative Comparison.lean 102

Assim que combinarmos a pessoa e a hora, confirme a ausência de vida no segundo dia e uma nova resposta pessoal no terceiro dia. O ponto 17 segue-se na leitura anterior.

Comparison.nonvacuous Comparison.lean 111

Um conjunto válido de dados realmente atende a esses requisitos adicionais juntos. A conclusão é válida sem qualquer contradição entre as condições.

Comparison.complete\_time Comparison.lean 121

Com novas respostas todos os dias e os outros requisitos em vigor, o calendário pode caber num modelo anterior completo. O exemplo anterior ainda fornece as outras colunas.

Comparison.gaps\_matter Comparison.lean 132

Mesmo com um primeiro retorno no terceiro dia, o calendário com intervalos entre dias alternados de respostas não cumpre o requisito anterior de continuidade. Não se encaixa na leitura completa do item 17.

Comparison.read\_day Comparison.lean 143

Escolha qualquer data de início e pessoa. Com uma correspondência genuína entre os calendários, podemos verificar a alegação sobre o primeiro retorno através deles.

## 72

**De volta à suposição de que algo existe**

Em qualquer domínio não vazio podemos preencher dois calendários opostos de vida se as outras condições matemáticas deixarem o calendário livre.

Comparison.named\_route Comparison.lean 150

Deixamos em aberto qual papel é decisivo. Da rede, das duas listas de qualificações e da nova resposta, deduzimos quem assume a tarefa e que a primeira recuperação ocorre no terceiro dia. Identificar essa pessoa com a pessoa do volume anterior leva um argumento à parte.

Comparison.three\_people Comparison.lean 161

O exemplo com três pessoas dá um calendário consistente com o item 17 do volume anterior. As datas se alinham. Ainda temos que estabelecer que a pessoa no experimento é o Jesus histórico.

Comparison.no\_name\_rescues Comparison.lean 171

Em um exemplo em que ninguém vive de novo depois da morte, nem mesmo escolher nomes e datas livremente depois pode nos dar uma correspondência para o item 17.

Comparison.necessary\_part Comparison.lean 186

Se o calendário da vida e da morte de uma pessoa se ajusta a um modelo completo do volume anterior, também se ajusta ao item 17 desse modelo.

Comparison.arbitrary\_name Comparison.lean 197

Escolhe qualquer candidato. Podemos fazer dois calendários concordarem até ao segundo dia. Depois disso, um corresponde à coluna de tempo do exemplo anterior completo e o outro falha o item 17 para todos.

Comparison.free\_background Comparison.lean 216

Qualquer fundo adicional com um exemplo não vazio que deixa o calendário da vida livre ainda permite essas duas conclusões opostas.

Comparison. from\_bare\_existence Comparison.lean 224

Um domínio não vazio por si só não garante que alguém morra e retorne como o item 17 exige, nem exclui um calendário que se encaixe no exemplo anterior completo.

Páginas · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[A estrutura interna da existência](book-3-1.md#1)

[Guia de leitura](README.md) · [Ler em conjunto (5)](lessons.md) · [Passagens da Bíblia (66)](scripture.md) · [Perguntas bíblicas (265)](questions.md) · [Premissas (144)](premises.md) · [Conclusões (49)](claims.md)
