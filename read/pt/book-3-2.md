# Credo · 3 · A estrutura interna da existência · 41–80

[Guia de leitura](README.md) · [Ler em conjunto (5)](lessons.md) · [Passagens da Bíblia (66)](scripture.md) · [Perguntas bíblicas (265)](questions.md) · [Premissas (144)](premises.md) · [Conclusões (49)](claims.md)

Português · [English](../en/book-3-2.md) · [简体中文](../zh-Hans/book-3-2.md) · [Índice de idiomas](../../LANGUAGES.md)

> Esta tradução inclui trechos gerados por máquina e pode conter erros. Antes de ensinar ou compartilhar esta leitura, compare o texto com o original. A marca EN identifica os trechos em inglês.

Esta edição mantém a numeração original das páginas. Consulte o original para ver os diagramas, as fórmulas e os experimentos.

Páginas · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72) · [73](#73) · [74](#74) · [75](#75) · [76](#76) · [77](#77) · [78](#78) · [79](#79) · [80](#80)

## 41

**Quão pequena pode ser uma única máquina?**

Agora a pergunta é mais estrita do que no exemplo do mostrador. Ambos os futuros devem usar uma máquina com os mesmos passos, luz e tabela de estados. Só o ponto de partida pode ser diferente.

Chame o caminho com luz permanente após k slots escuros A. Após a mesma interrupção, B também permanece iluminado por m slots, mas fica escuro mais tarde. Ambos k e m são positivos. Conta os estados distintos que os dois caminhos visitam juntos.

Aqui temos duas respostas não seguidas por duas respostas sim. A precisa de pelo menos quatro estados. B precisa de mais quatro espaços que não pode compartilhar com A. Correspondência de cores só mostra que as leituras do dia estão de acordo.

**Por que eles podem compartilhar tão poucos slots?**

A tem k mais 2 estados diferentes do slot zero ao primeiro retorno da luz. B precisa de k mais m mais do slot zero através do slot antes da última luz observada. Mesmo o estado inicial não pode ser repetido mais cedo. Caso contrário, a fenda escura após o início cairia dentro do trecho iluminado.

Os dois conjuntos também não podem se sobrepor. Diferentes fendas escuras são distâncias diferentes da primeira luz. A luz de abertura é seguida de escuridão, enquanto a luz permanente nunca é. Se os dois caminhos se encontrassem ao mesmo tempo, os seus futuros concordariam para sempre e o B nunca mais voltaria a escurecer.

Adicione os dois conjuntos de slots que não podemos reutilizar. Isso dá a contagem mínima de estados para uma máquina acomodar ambos os caminhos.

<code dir="ltr">Limite inferior = (k + 2) + (k + m) = 2k + m + 2</code>

Com k e m ambos 2 obtemos 8. O resultado anterior de 4 foi para um único caminho. Aqui contamos ambos os caminhos em um sistema com dois possíveis pontos de partida.

## 42

**Tente uma linha reta de oito células**

Oito estados são suficientes? Arranjem-nos numa linha da esquerda para a direita. Mova-se um lugar para a direita sempre que possível e fique no extremo quando chegar lá.

A começa em 4 e B em 0. A leitura sob cada fenda é fixa. A chega primeiro ao fim. B atravessará outro trecho de escuridão.

| Dia | Zero | Um | Dois | Três | Quatro | Cinco |
| --- | --- | --- | --- | --- | --- | --- |
| Posição de A | 4 | 5 | 6 | 7 | 7 | 7 |
| Posição de B | 0 | 1 | 2 | 3 | 4 | 5 |
| Luz para A | Acesa | Apagada | Apagada | Acesa | Acesa | Acesa |
| Luz para B | Acesa | Apagada | Apagada | Acesa | Acesa | Apagada |

**Onde os dois ponteiros diferem**

A fica no final do terceiro dia. No quarto dia, B atinge o ponto de partida de A, ainda iluminado. Um passo mais tarde, B atinge o primeiro buraco escuro de A. B acabará por parar em um slot iluminado também, mas que um dia escuro já refuta "nunca escuro novamente a partir do terceiro dia".

Depois de duas respostas "não" e duas respostas "sim", a resposta pode permanecer "sim" para sempre? Para permitir que dois pontos de partida de uma máquina discordem, sete estados são insuficientes e oito são suficientes.

<code dir="ltr">Limite os dois caminhos juntos a 7 estados e a discordância é impossível. Permitir 8 e podemos escrever uma tabela completa.</code>

## 43

**O caso limite que nós erramos**

E se definirmos o número de dias de luz observados em zero? Temos de fazer mais do que mudar a fórmula. Isto é exatamente onde a nossa primeira linha reta falha.

No último desenho, B atinge o ponto de partida de A no último dia de luz observado. Mas se nossas observações pararem no segundo dia, não teremos visto luz após a interrupção. Levar B para o ponto de partida iluminado de A nesse dia daria a leitura errada para o último slot escuro.

**Adicionar dois estados**

Um alambique passa por quatro estados, uma luz, dois espaços escuros e uma luz permanente. Dar a B um arranque iluminado separado e um espaço de espera escuro. B entra no primeiro dia e pode ficar lá no segundo. Deixe o B lá para sempre e a luz nunca voltará. Em outra versão, B entra no primeiro slot escuro de A no segundo dia e se recupera um dia depois de A.

| Última observação | Leituras de iluminação observadas após a recuperação | Total mínimo que permite duas continuações |
| --- | --- | --- |
| Segundo dia | 0 | 6 estados |
| Terceiro dia | 1 | 7 estados |
| Quarto dia | 2 | 8 estados |

Até que a recuperação seja observada, B não pode compartilhar suas duas primeiras posições com o conjunto mínimo de que A precisa. Duas posições adicionais são suficientes.

<code dir="ltr">Quando m = 0, o limite inferior é k + 4. Utilizar 2k + m + 2 apenas quando m for maior que 0.</code>

Com k igual a 2, até a fórmula errada dá 6. Tente uma interrupção de três dias e a velha fórmula dá 8, enquanto a nova construção só precisa de 7. A resposta correta a um exemplo ainda requer uma prova.

## 44

**O que podemos reconstruir a partir de um diário completo?**

Imaginem que realmente temos o registo desde o primeiro dia, estendendo-se infinitamente para o futuro. Poderíamos agora identificar o estado completo por trás de cada dia?

Para cada dia, corte esse dia e todo o registro que se segue. Se dois desses trechos coincidirem do começo ao fim, nenhum teste baseado em leituras futuras desta luz poderá distinguir esses dois momentos. Conta-os como um estado observável.

Leia o mesmo calendário de diferentes posições. As primeiras quatro continuações distintas diferem umas das outras. Depois vemos apenas a mesma luz ininterrupta.

**Construir uma máquina a partir do diário**

Tratar cada continuação distinta como um estado. Leia a luz da primeira entrada e dê um passo, soltando essa entrada. Começa com o diário inteiro. A máquina dá-nos as leituras originais dia a dia. Cada estado é alcançável e quaisquer dois estados distintos eventualmente dão leituras diferentes.

Remova os estados inalcançáveis de ambas as máquinas e combina os estados que nunca poderemos distinguir. O mesmo registro completo dá então uma correspondência única de todos os seus estados.

<code dir="ltr">Calendários completos idênticos ⇔ As duas máquinas reduzidas diferem apenas por uma renomeação</code>

Podem persistir diferenças internas ocultas. A máquina mais pequena com a luz acesa desde o terceiro dia tem exatamente quatro estados. O relógio inteiro dá o mesmo calendário com infinitos estados.

## 45

**Identificando a segunda pessoa a partir de um registro finito**

Juntem os dois argumentos. Temos três candidatos. Informações independentes já identificaram o primeiro. Pode uma série de registos deixar apenas um caminho para corresponder aos outros dois?

**Tente um exemplo de trabalho**

Suponha que cada pessoa visite no máximo quatro estados completos. O segundo papel requer luz no slot zero, dois slots escuros em uma fileira e luz permanente depois disso. Temos apenas as leituras finitas abaixo.

| Candidato | Zero | Um | Dois | Três | Quatro | Cinco |
| --- | --- | --- | --- | --- | --- | --- |
| B | Acesa | Apagada | Apagada | Acesa | Acesa | Acesa |
| C | Acesa | Acesa | Acesa | Acesa | Acesa | Acesa |

B começa em zero em um contador de quatro posições. O C começa no extremo direito. O registo de B atinge o limiar na página 37. As amostras e o limite superior já implicam que B permanecerá aceso, por isso não precisamos de assumir isso de antemão. C falha no primeiro dia. B é, portanto, o único candidato para a segunda posição.

Suponha que o limite de estado em cada caminho é inferior à soma dos dias escuros e os dias iluminados que vimos desde então. Exatamente uma pessoa que passa no teste finito é então equivalente a uma combinação completa única de papéis e calendários.

<code dir="ltr">A primeira pessoa é conhecida e a segunda identificada de forma única ⇒ A terceira é determinada também</code>

**Mantenha uma pergunta separada em vista**

Se já sabemos exatamente uma pessoa se encaixa no calendário inteiro, podemos usar o limite em dois caminhos juntos para perguntar se um registro finito identifica essa pessoa. Não podemos então usar esse argumento para estabelecer que alguém se encaixa. O exemplo acima funciona sem assumir que alguém se encaixa.

Esta etapa identifica um candidato que preenche as condições especificadas. Ainda precisamos de razões para que este calendário descreva Cristo e evidências para um limite em estados na história real.

## 46

**Comparação com o item 8 do volume anterior**

Só agora é que abrimos o código anterior. Os números provêm das reivindicações de estudo distinguidas neste projecto. Aqui comparamos apenas a estrutura de três pessoas no item 8. O credo completo exigiria muito mais.

O volume anterior começa com um ponto, uma reflexão que te devolve a onde você começou quando aplicada duas vezes, e uma operação sobre pares. Cada membro deve ser alcançável a partir do ponto de partida por essas operações. Aqui nós derivamos uma tabela de forma independente, exigindo que a ordem não faça diferença e que a renomeação funcione de forma consistente.

**Até onde podemos combinar os dois pontos de partida?**

As regras para gerar a estrutura no volume anterior implicam que sua operação de emparelhamento atenda aos nossos requisitos aqui. Inversamente, dada a tabela neste volume, escolha quaisquer dois membros distintos como ponto de partida e seu reflexo. Podemos então completar esta parte da estrutura anterior. Ainda temos uma escolha de ponto de partida.

| O que envolve o item 8? | O que a nova prova pode fazer |
| --- | --- |
| O Pai, Jesus e o Espírito Santo são distintos e juntos esgotam os três | Aceita o item anterior e podemos tomar estes três como um grupo. Assim que nomearmos duas pessoas na tabela, a restante é fixada. |
| Três pessoas compartilham uma essência. | Um registro compartilhado de aparições por si só não pode explicar "essência". Ainda temos de deduzir este passo. |
| A necessidade e a perfeição desta essência | Estes também usam as leituras anteriores de necessidade e perfeição. Só a nova operação os deixa abertos. |

Mesmo que combinemos A com o Pai, B e C podem trocar de lugar, preservando toda a tabela. Interpretar o resultado de um emparelhamento como a origem de uma pessoa acrescenta um significado ausente da tabela.

## 47

**Qual coluna comparamos para o item 17?**

"O Senhor ressuscitou no terceiro dia" é uma confissão com um tema, um evento e um tempo. Para uma comparação precisa, tome apenas uma coluna do modelo antigo, o registro de se essa mesma pessoa estava viva de acordo com sua natureza humana.

**O que exigia o modelo anterior?**

Na narrativa anterior, a pessoa está morta no dia da morte. Se estiver vivo em qualquer dia posterior, a pessoa também estará viva no dia seguinte. Aplique essa regra repetidamente para alcançar todos os dias seguintes. Esta regra de continuidade já existia no modelo anterior.

Nessa leitura, o item 17 coloca a primeira devolução dois intervalos após o dia da morte. O Livro II verificou que as leituras do dia da morte são... Não, não, sim, sim...

| Tempo no novo projecto | Posição correspondente no projecto anterior | Leitura para comparação |
| --- | --- | --- |
| Fenda zero | Registo inicial antes do dia da morte | O novo projecto também requer um "sim" inicial. |
| Fendas um e dois | Dia da morte e no dia seguinte | Não, não. |
| A partir da ranhura três | Dois dias após o dia da morte e depois disso | Sempre sim. |

Forneça um sim no slot zero. A correspondência com um calendário que corresponde ao item 17 anterior é então equivalente ao padrão completo deste livro de dois dias de não seguidos de sim para sempre.

<code dir="ltr">O padrão do calendário deste livro ⇔ Um sim inicial e uma correspondência dia a dia com algum calendário que satisfaça o item anterior</code>

O modelo anterior também tem um exemplo em que todos os 31 itens são válidos. A coluna correspondente também corresponde em cada slot. A comparação abrange apenas uma coluna e não nos dá nenhuma derivação dos outros trinta itens dessa coluna.

## 48

**Fixando o número de pessoas, suas identidades e o calendário juntos**

E se juntarmos o máximo possível da estrutura anterior? Isso forçaria finalmente uma conclusão? Dê a esta abordagem uma oportunidade justa, concedendo-lhe muitas condições favoráveis.

Tomar qualquer grupo que satisfaça os requisitos de emparelhamento. Especifique dois membros distintos A e B. Agora temos três pessoas. Combine A com a primeira pessoa do modelo antigo. Todos seguem a mesma regra reversível para o tempo e o mesmo teste para a vida. Fixa as leituras de todos até ao segundo dia.

**Deixe apenas uma diferença oculta**

Alterar apenas o interruptor inicial Bs entre os dois casos. A diferença naquele interruptor aparece pela primeira vez no registo no terceiro dia.

No caso em que as leituras posteriores de B podem ser verdadeiras, há um modelo que atende a todos os 31 itens anteriores com uma correspondência única na primeira identidade e na coluna do calendário. Mudar o estado inicial e ninguém volta à vida. Seja qual for o nome das pessoas, nenhum calendário corresponde ao item 17.

Mesmo com a mesma operação de três pessoas, uma identidade compartilhada, uma regra e teste fixos, e as mesmas observações até agora, mais de um resultado no terceiro dia continua possível.

<code dir="ltr">Um lado corresponde a um modelo anterior. Do outro lado, nenhuma escolha de nomes pode completar a correspondência.</code>

Estes exemplos contestam apenas a alegação de que as premissas enumeradas forçam a conclusão. Se a evidência independente identificar a diferença inicial ou descartar uma continuação, devemos raciocinar novamente com essa evidência incluída.

## 49

**Isso exclui Cristo?**

Se um argumento não pode estabelecer que algo aconteceu, esse mesmo argumento não pode nos dizer que nunca aconteceu.

**Regresso ao ponto de partida mais fraco**

Tudo o que admitimos no início é que algo existe. Um mundo com apenas um ponto qualifica-se. Mesmo que adicionemos um passo diário, o único estado completo possível é o mesmo todos os dias. Com um teste fixo, este mundo não pode nos dar "vivos primeiro e mortos depois".

Admitir mundos com muitos objetos e tempo e temos as duas continuações na página 48 novamente. Ambos têm objetos e cumprem muitas condições mais fortes também. Estes contra-exemplos mostram que a existência de algo por si só não pode resolver essa coluna do calendário histórico.

**Quais inferências descartamos?**

| Passo que falhou | Por que falhou |
| --- | --- |
| Algo existe, então há um Senhor em particular. | Falta-nos uma razão distintiva para identificar uma pessoa específica a partir de um objeto. |
| Eles compartilham as mesmas propriedades necessárias, então há apenas um | Qualquer número de pessoas pode partilhar o mesmo registo. |
| Há três, então nós identificamos o Pai, o Filho e o Espírito Santo | Não interpretamos a operação como essência nem descartamos uma troca de identidades. |
| Vivo por vários dias, vivo para sempre a partir de agora. | Falta-nos uma razão independente para descartar outra interrupção mais tarde. |

A matemática pode levar em conta mais evidências. Quando a evidência diz respeito ao que alguém disse, quem viu ou se os registos são independentes, precisamos dizer como obtivemos e verificamos. Deixamos esses assuntos em aberto até lá.

## 50

**Até onde nos levaram os três livros?**

A mudança mais útil aqui foi fazer três perguntas separadas que podemos testar. Há alguma possibilidade? Tem de se manter em todos os casos? Identificámos uma pessoa em particular?

| Etapa | O que verificamos | Como ler a contagem |
| --- | --- | --- |
| O primeiro livro | Compartilhamento de água, testemunho, argumentos da Escritura e uma leitura comum. As 31 conclusões escolhidas podem ser mantidas em conjunto num modelo anterior. | 1 421 resultados nomeados, já incluindo os 265 argumentos das Escrituras. |
| Livro II | Comece de novo com um domínio não vazio. O que podemos estabelecer sem nomes? Como adicionamos tempo e identidade separadamente? | 317 resultados no projecto independente e 20 comparações entre livros. |
| Livro III | Recuperar objetos de todas as operações matemáticas. Estude quem pode ter todas as propriedades, o que requer três pessoas, observações finitas e como combinar identidades. | 314 resultados no projecto independente e 26 comparações entre livros. |

**Por que resistir a somar todos os números como medida de realização?**

Algumas provas verificam direções opostas da mesma declaração. Alguns dão contraexemplos. Outros apenas verificam um cálculo de datas. Reutilizar um teorema anterior em uma nova comparação não nos dá uma segunda peça de evidência histórica independente.

Se pedirmos uma doutrina completa derivada apenas da existência de pelo menos uma coisa sem assumir qualquer doutrina cristã, a nova contagem e a contagem cumulativa permanecem nulas.

<code dir="ltr">O Livro III explica 340 resultados individualmente. Doutrinas completas derivadas da existência de algo sozinho · 0.</code>

Para verificar uma alteração específica, abra o arquivo de progresso da pesquisa na pasta raiz. Os números da página 6 em diante seguem esse registro. As entradas 18 e 19 dão um exemplo concreto de uma avaria e da sua reparação.

## 51

**O que exatamente o Lean 4 verificou?**

Para evitar que os arquivos antigos prestem apoio a um novo argumento, compilamos primeiro o volume três sozinho em um diretório vazio. Só então construímos um ambiente separado para os dois primeiros volumes e compilamos o arquivo comparando-os.

**Três verificações com trabalhos diferentes**

- Repete as provas. O kernel Lean 4.14.0 reproduziu 616 declarações seguras no projeto autônomo e 32 na comparação entre livros. Nenhuma das partes acrescentou um axioma lógico. As declarações incluem definições e resultados de apoio, então há mais deles do que teoremas escritos à mão.

- Teste se são detectados erros. Fornecemos 18 julgamentos deliberadamente errados, incluindo uma data adiada por um intervalo. Todos foram rejeitados. Suas versões corrigidas foram todas aprovadas.

- Compute exemplos de forma independente. Outro programa listava as pequenas mesas uma a uma. Ele seguiu os estados até a primeira repetição antes de decidir leituras posteriores e também verificou 900 construções de diferentes comprimentos.

| O que listamos | Gama coberta | Contar |
| --- | --- | --- |
| Conjuntos não vazios de situações possíveis | Um a quatro objetos, com alguém em cada cena | 32,902 |
| Tabelas em que a troca das entradas preserva o resultado | Um a quatro objetos, listados primeiro e depois testados para mudança de nome | 1,049,314 |
| Combinações de etapas, pontos de partida e leituras | Um a cinco estados, com 3 413 regras para dar um passo | 517,066 |

Não adicionamos axiomas lógicos e ainda confiamos nos fundamentos lógicos de Lean. A lista de verificação mostra dependências padrão, como extensionalidade proposicional, escolha clássica e tipos de quociente. Temos de decidir por nós mesmos qual calendário corresponde à história real.

Em impressão, cada página lista teoremas relacionados no pé. No livro eletrónico, escolha um nome para a sua explicação. O leitor offline também fornece as condições originais, a prova e a linha no arquivo de origem.

## 52

**Qual pergunta devemos perseguir a seguir?**

Se isso realmente aconteceu, que observação seria diferente do que veríamos se nunca tivesse acontecido? Essa pergunta leva-nos mais perto do último passo do que adicionar mais propriedades ideais às nossas suposições.

**Transformar três lacunas em perguntas que poderíamos resolver com provas.**

Quem é a pessoa? Uma vez que conheçamos o primeiro, os outros dois ainda podem trocar de lugar. Que informação se tornaria falsa se o fizessem? Qualquer coisa que permaneça a mesma não pode identificar a segunda pessoa. Da próxima vez, podemos começar com uma tabela de pistas independentes de identidade.

O que torna alguém a mesma pessoa? Duas respostas idênticas podem vir de uma pessoa ou de alguém que responde por elas. Corpo, memória, identidade e testemunho separados para ver que tipo de continuidade mostramos. O livro anterior deu um contra-exemplo envolvendo um substituto.

Porque é que a vida nunca mais seria interrompida? Este livro dá um limite suficientemente forte no número de estados. Se não temos razão para pensar que a realidade o atende, procuremos outra lei que descarte uma nova interrupção. Então verifique se essa lei simplesmente repete "nunca mais morrer".

**Mantenha o mesmo padrão da próxima vez**

Cada vez que experimentarmos uma nova condição, escreva de onde ela veio. Então constrói dois casos o mais parecidos possível. Se eles mantiverem a condição e derem conclusões opostas, guarde o contra-exemplo. Se descartá-lo, verifique se pelo menos um caso é possível.

Tomar a fé a sério começa com fazer este passo corretamente. O que se segue das nossas premissas? Onde é que precisamos de confiar numa testemunha? O que permanece desconhecido?

<code dir="ltr">Esta ronda termina com condições sobre estrutura e provas. A identificação da pessoa real ainda precisa de fundamentos independentes.</code>

Um índice em linguagem simples começa na página seguinte. Se veio para a discussão, pode fechar o livro aqui.

## 53

**O que cada prova nos diz?**

Cada teorema tem uma explicação de uma frase em chinês. Para verificar um, olhe aqui sob o seu tópico. Selecionando o nome em inglês no pé da página, você também vai diretamente à sua explicação.

- [Deixando tudo inalterado e redefinindo tudo · 54](book-3-2.md#54)

- [Como ler uma tabela de operações · 55](book-3-2.md#55)

- [Reconstruindo o mundo junto com cada ação · 56](book-3-2.md#56)

- [Uma relação pode apontar em uma direção? · 57](book-3-2.md#57)

- [Renomear sozinho e transformações arbitrárias · 58](book-3-2.md#58)

- [Ter cada propriedade que não pode ser evitada · 59](book-3-2.md#59)

- [Uma lista finita e um limiar infinito. · 60](book-3-2.md#60)

- [Ver a mesma cor e reconhecer a mesma pessoa · 61](book-3-2.md#61)

- [A condição para nunca estar ausente · 62](book-3-2.md#62)

- [O custo de testar uma dependência comum · 63](book-3-2.md#63)

- [Por que duas entradas implicam uma terceira pessoa? · 64](book-3-2.md#64)

- [Trabalhando para trás de três pessoas para uma operação · 65](book-3-2.md#65)

- [E se pudermos retornar uma lista? · 66](book-3-2.md#66)

- [Podemos dar nomes às três pessoas? · 67](book-3-2.md#67)

- [Cuidar de nós mesmos e cuidar de todos · 68](book-3-2.md#68)

- [Qualquer número de pessoas que emitem convites · 69](book-3-2.md#69)

- [Combinando as respostas de todos · 70](book-3-2.md#70)

- [À procura de uma pessoa nas respostas · 71](book-3-2.md#71)

- [Transcrição e numeração interna · 72](book-3-2.md#72)

- [Gravando cada ação · 73](book-3-2.md#73)

- [Qualquer número de dias a um ritmo fixo · 74](book-3-2.md#74)

- [Avançando o tempo um passo de cada vez · 75](book-3-2.md#75)

- [Aparecendo novamente e desaparecendo novamente · 76](book-3-2.md#76)

- [O estado no último dia da interrupção · 77](book-3-2.md#77)

- [Contando estados completos · 78](book-3-2.md#78)

- [O que uma amostra finita pode nos dizer sobre o futuro? · 79](book-3-2.md#79)

- [Um mostrador rotativo e um contador que pára · 80](book-3-2.md#80)

- [Descartando amostras impossíveis · 81](book-3-3.md#81)

- [Um relógio inteiro que podemos executar para trás · 82](book-3-3.md#82)

- [Informações ocultas no início · 83](book-3-3.md#83)

- [Um limite inferior nos dois caminhos combinados · 84](book-3-3.md#84)

- [Pode a mesma máquina acomodar dois futuros? · 85](book-3-3.md#85)

- [Quando ainda temos de ver uma única recuperação · 86](book-3-3.md#86)

- [Cada leitura a partir de agora · 87](book-3-3.md#87)

- [Como podemos eliminar diferenças que não conseguimos ver? · 88](book-3-3.md#88)

- [Que pista de identidade o calendário pode nos dar? · 89](book-3-3.md#89)

- [A operação original no volume anterior e item 8 · 90](book-3-3.md#90)

- [As leituras diárias no item 17 · 91](book-3-3.md#91)

- [Comparando identidade e calendário juntos · 92](book-3-3.md#92)

Cada entrada de referência resume o ponto de uma prova em uma frase. Às vezes é preciso lê-lo com as condições no topo da página. Para as premissas completas e código fonte, abra a seção de prova do leitor offline. O número ao lado de um nome de arquivo é a linha no código fonte.

## 54

**Deixando tudo inalterado e redefinindo tudo**

Permitir cada função matemática de um conjunto para si mesmo. Os três primeiros resultados explicam a correspondência de duas vias. Então perguntamos quais operações podemos reconhecer apenas pela forma como se combinam em sequência.

Iso.injective Change.lean 31

Uma renomeação que podemos desfazer em ambas as direções nunca dá aos objetos distintos o mesmo nome.

Iso.onto Change.lean 35

Cada novo nome tem um nome antigo para corresponder. Nenhum nome fica sem um dono.

Iso.same Change.lean 39

Se duas combinações reversíveis concordam em cada ponto para a frente, devem concordar em ir para trás também.

Change.identity\_only Change.lean 61

Exatamente uma operação deixa o resultado inalterado quando colocado antes ou depois de qualquer operação.

Change.center Change.lean 65

De todas as funções de um conjunto para si mesmo, apenas a identidade pode trocar de lugar com cada operação em uma sequência.

Change.erases Change.lean 73

Enviar todas as entradas para o mesmo lugar apaga o efeito de qualquer coisa feita na etapa anterior.

Change.represented Change.lean 75

Para uma operação que apague qualquer passo anterior, uma entrada nos diz cada saída.

Change.reset\_inj Change.lean 78

Enviar tudo para um destino e enviar tudo para um destino diferente dão duas operações diferentes.

## 55

**Como ler uma tabela de operações**

A aplicação de uma operação após a outra é chamada composição. Aqui devemos distinguir um mundo vazio de um mundo contendo pelo menos um objeto.

Change.points Change.lean 80

Enquanto houver um objeto, cada operação que apague completamente a etapa anterior corresponde a um destino único.

Change.composition Change.lean 88

Envia tudo para A, depois executa uma operação. O destino é onde essa operação envia A.

Change.determined Change.lean 90

Se duas operações concordam após cada redefinição, elas são a mesma operação.

Change.closed Change.lean 99

Em um mundo não vazio, as reinicializações formam um grupo de operações não vazio. Colocar qualquer operação antes ou depois de uma redefinição ainda dá uma redefinição.

Change.least Change.lean 105

Todo conjunto não vazio de operações que permanece fechado sob a adição de qualquer operação antes ou depois de seus membros contém todas as redefinições.

Change.exceptional Change.lean 112

Num mundo vazio até a operação de identidade apaga todos os passos anteriores, mas não conseguimos encontrar o destino.

Change.collision Change.lean 117

Um mundo vazio e um mundo com apenas um objeto têm tabelas de operações correspondentes, mas seus objetos não podem ser emparelhados um a um.

## 56

**Reconstruindo o mundo junto com cada ação**

As duas tabelas devem corresponder entrada por entrada e preservar a composição. A singularidade diz respeito a essa correspondência particular entre as tabelas.

Recover.reverse Recover.lean 15

Se combinar operações para a frente preserva a composição, combiná-las para trás também a preserva.

Recover.carries Recover.lean 22

Uma operação que apaga qualquer etapa anterior em uma tabela mantém essa habilidade na tabela correspondente.

Recover.transports Recover.lean 30

Traduza uma redefinição para a outra tabela e tente qualquer entrada para ler seu novo destino.

Recover.decoder\_left Recover.lean 34

Traduza o destino de uma redefinição para a outra tabela e de volta. Recuperamos o objecto original.

Recover.acts Recover.lean 44

A correspondência que recuperamos de reinicializações até concorda com o que cada operação faz a cada objeto.

Recover.unique Recover.lean 50

Se duas maneiras de emparelhar objetos explicam a mesma correspondência entre tabelas de operações, os dois emparelhamentos devem coincidir.

Recover.reconstruction Recover.lean 59

Quando ambos os lados são não vazios, cada par de operações que preserva a composição vem exatamente de um par de objetos.

Recover.lifting Recover.lean 70

Dado um emparelhamento de objetos, traduzir de volta para o nome antigo, executar a operação e traduzir para a frente. Isto dá a tabela correspondente de operações.

Recover.forced Recover.lean 78

Uma vez que combinamos como cada operação age em cada objeto, a tradução entre tabelas é fixada.

Recover. exact\_correspondence Recover.lean 86

Para dois mundos não vazios, a tradução dada de operações preserva a composição exatamente quando vem de uma renomeação única de objetos.

## 57

**Uma relação pode apontar em uma direção?**

Exigir que a relação permaneça inalterada em cada renomeação de um para um. Aqui não temos um ponto de partida fixo que deve permanecer no lugar.

Symmetry.swap Symmetry.lean 8

Escolhe dois objetos. Podemos trocar apenas os nomes deles e manter todos os outros nomes no lugar.

Symmetry.pair Symmetry.lean 23

Pegue quaisquer dois pares ordenados, cada um contendo objetos distintos. Podemos combinar simultaneamente o primeiro com o primeiro e o segundo com o segundo.

Symmetry.equal\_cases Symmetry.lean 40

Uma relação inalterada pela renomeação dá a mesma resposta sempre que comparamos um objeto consigo mesmo.

Symmetry.distinct\_cases Symmetry.lean 45

Sob a mesma regra, sempre que as duas extremidades diferem, obtemos a mesma resposta, seja qual for o par que escolhermos.

Symmetry.classification Symmetry.lean 50

Uma relação binária inalterada pela renomeação tem exatamente quatro formas possíveis. Pode ser válido para nenhum par, para pares iguais, para pares distintos ou para todos os pares.

Symmetry.mirror Symmetry.lean 80

Para uma relação binária independente de nomes, inverter a ordem de dois objetos preserva a verdade da relação.

Symmetry.no\_strict Symmetry.lean 84

Suponha que uma relação nunca pode manter-se no sentido inverso quando se mantém para a frente. Se cada mudança de nome a preserva, não se mantém em lugar algum.

Symmetry.no\_favorite Symmetry.lean 88

Um objeto permanece no lugar sob cada renomeação exatamente quando cada objeto é igual a ele.

## 58

**Renomear sozinho e transformações arbitrárias**

Os primeiros quatro resultados dizem respeito à mudança de nome dentro de um mundo. As quatro seguintes também requerem acordo quando fazemos listas e agrupamos pessoas em qualquer ordem, mesmo em grupos de tamanhos diferentes.

Intrinsic.table\_bound Intrinsic.lean 15

Mesmo que possamos consultar toda a tabela de operações, apenas quatro tipos de relação entre destinos de redefinição permanecem quando os nomes na tabela não recebem preferência.

Intrinsic.choices Intrinsic.lean 25

Uma função de um conjunto para si mesma que respeita cada renomeação deixa tudo no lugar ou envia cada objeto para seu outro único.

Intrinsic.two\_only Intrinsic.lean 47

Se cada objeto tem exatamente um destino diferente de si mesmo, então a partir de qualquer ponto, todo o conjunto consiste desse ponto e de seu parceiro.

Intrinsic.flip\_example Intrinsic.lean 54

Inverter verdade e falso comuta com cada renomeação, mas não precisa comutar com cada função do conjunto para si mesmo.

Pick.impartial Pick.lean 13

Permitir qualquer rearranjo de posições de entrada também e as únicas listas restantes são a lista vazia, todos os nomeados ou todos no grupo.

Pick.projection Pick.lean 34

Em cada grupo não vazio, escolher exatamente uma pessoa de uma forma que respeite cada fusão é equivalente a copiar uma posição fixa particular.

Pick.no\_slot Pick.lean 60

Se o resultado tiver de ser único, todas as posições iguais e a regra compatível com a fusão, só pode haver uma posição de entrada.

Pick.unpointed Pick.lean 67

Sem posições de entrada, nenhuma maneira de escolher uma pessoa funciona para todos os grupos não vazios.

## 59

**Ter cada propriedade que não pode ser evitada**

“Inevitável” significa apenas que em cada cena algo tem a propriedade. Podemos testar todas as propriedades, mesmo aquelas que descartam um candidato em particular.

Bearer.excludes Bearer.lean 23

Com alguém em cada cena, "sempre podemos encontrar outra pessoa" falha exatamente quando há uma cena com essa pessoa sozinha.

Bearer.characterization Bearer.lean 36

Um objeto tem todas as propriedades que alguém em cada cena tem se e somente se houver uma cena onde ele sozinho está presente.

Bearer.fixed\_iff Bearer.lean 43

Estar sempre presente e ter todas as propriedades inevitáveis exige exatamente que a pessoa apareça em todas as cenas e apareça sozinha em pelo menos uma.

Bearer.one Bearer.lean 47

Uma vez que alguém está sempre presente e tem todas as propriedades inevitáveis, qualquer outra pessoa sempre presente deve ser a mesma pessoa.

Bearer.unique Bearer.lean 51

Ter exatamente uma pessoa assim é equivalente a alguém nunca estar ausente e poder aparecer sozinho em uma cena.

Bearer.interchange Bearer.lean 59

Podemos combinar qualquer coleção de propriedades inevitáveis em cada cena exatamente quando cada cena contém alguém que pode aparecer sozinho.

Bearer.conjunction Bearer.lean 69

Se podemos combinar qualquer número de propriedades inevitáveis de uma só vez, podemos certamente combinar quaisquer duas.

Bearer.uniform Bearer.lean 74

Ter um único portador constante é equivalente a ter um objeto cujas propriedades são exatamente as propriedades inevitáveis.

## 60

**Uma lista finita e um limiar infinito.**

Uma cena pode ter muitos objetos. A questão é se um objeto em cada cena pode atender a lista inteira de uma só vez.

Conjunction.finite\_list Conjunction.lean 10

Se cada cena não é vazia e podemos combinar quaisquer duas propriedades inevitáveis, também podemos combinar qualquer lista finita.

Conjunction.finite\_scene Conjunction.lean 29

Em uma cena com um número finito de candidatos, ser capaz de combinar propriedades em pares nos permite encontrar um candidato que tem todas as propriedades ao mesmo tempo.

Conjunction. finite\_equivalence Conjunction.lean 53

Se cada cena tem um elenco finito e não vazio, combinar quaisquer duas propriedades é equivalente a combinar qualquer número delas.

Conjunction.filled Conjunction.lean 67

O contraexemplo permite apenas cenas contendo números naturais arbitrariamente grandes. Toda tal cena é de fato não-vazia.

Conjunction.eventually Conjunction.lean 72

Neste exemplo uma propriedade pertence a alguém em cada cena exatamente quando cada número além de algum limiar tem.

Conjunction.jointly Conjunction.lean 89

Podemos limpar dois limiares juntos, então quaisquer duas propriedades podem ser atendidas ao mesmo tempo.

Conjunction.none\_all Conjunction.lean 95

Para cada número de candidato existe um limite ele falha em limpar que alguém sempre limpa.

Conjunction.finite\_only Conjunction.lean 101

A regra para a combinação de duas propriedades pode ser mantida mesmo quando a combinação de todas as propriedades falha.

## 61

**Ver a mesma cor e reconhecer a mesma pessoa**

Se as perguntas dependem apenas da cor do crachá, todos os presentes podem dar apenas um tipo de leitura. Mais adiante nesta página nós permitimos todas as listas não vazias.

Resolution.image Resolution.lean 14

Com apenas uma leitura visível, uma pergunta sobre essa leitura dá o mesmo resultado que perguntar ao objeto que produziu a leitura.

Resolution.class\_only Resolution.lean 24

Ter todas as propriedades visíveis inevitáveis é equivalente a haver uma cena em que todos os presentes dão a mesma leitura que este objeto.

Resolution.recovers Resolution.lean 39

Se as leituras distinguirem dois indivíduos, os testes baseados nas leituras são tão fortes quanto os testes diretos de indivíduos.

Resolution.blurred Resolution.lean 49

Duas pessoas aparecem sempre juntas com crachás da mesma cor. Ambos se qualificam pela cor, mas nenhum tem todas as propriedades inevitáveis dos indivíduos.

Resolution.bare Resolution.lean 64

Permitir cada lista não vazia. Alguém em cada lista que tem uma propriedade então significa exatamente que todos a têm.

Resolution.everybody Resolution.lean 74

Quando todas as listas não vazias são permitidas, cada objeto tem todas as propriedades inevitáveis.

Resolution. unavoidable\_person Resolution.lean 76

Quando todas as listas não vazias são permitidas, alguém nunca está ausente exatamente quando não há mais ninguém.

Resolution.no\_name Resolution.lean 85

Dado pelo menos uma cena para verificar, uma propriedade inalterada por cada renome que alguém tem em cada cena deve pertencer a todos.

## 62

**A condição para nunca estar ausente**

Aqui A depende de B significa apenas que B está presente sempre que A está. Quando o conjunto de aparições cresce estritamente, a nova pessoa aparece em pelo menos uma cena extra.

Support.chain Support.lean 19

Se A não pode estar presente sem B, e B não pode estar presente sem C, então A não pode estar presente sem C.

Support.profiles Support.lean 22

Duas pessoas dependem umas das outras para as suas aparições exatamente quando os seus registos concordam cena por cena.

Support.ground Support.lean 29

Com alguém em cada cena, as pessoas de quem todos dependem são precisamente as presentes em cada cena.

Support.prevailing Support.lean 36

Se cada par tem uma dependência compartilhada, as pessoas cujos conjuntos de aparências não podem ser ampliados são exatamente aqueles de quem todos dependem.

Support.climb\_from Support.lean 44

Se o conjunto de aparências de cada objeto puder ser estritamente ampliado, podemos começar em qualquer objeto e construir uma cadeia ascendente sem fim.

Support.either Support.lean 50

Dada uma dependência compartilhada para cada par, ou alguém nunca perde uma cena ou podemos começar com o objeto escolhido e ampliar o conjunto de aparições para sempre.

Support.criterion Support.lean 62

Dado um candidato, sem cenas vazias e sem ampliação infinita, alguém está sempre presente exatamente quando cada par tem uma dependência compartilhada.

Support.one\_profile Support.lean 73

Uma vez que alguém está sempre presente, há apenas um padrão de aparência compartilhado por todas essas pessoas.

Support.individuals Support.lean 80

Dado alguém que está sempre presente, a singularidade também requer que dois membros desse grupo sejam idênticos.

Support.collapse Support.lean 89

Suponha que alguém nunca perca uma cena. A sua presença garante a presença de todos exatamente quando todos estão sempre presentes.

## 63

**O custo de testar uma dependência comum**

Os dois primeiros resultados perguntam quais listas preservam todas as dependências. Depois damos contra-exemplos e construímos um modelo onde qualquer número de pessoas partilha um registo de aparições.

Scenes.generated Scenes.lean 13

As novas listas que preservam todas as regras da forma "se A está presente, B está presente" são exatamente aquelas feitas tomando os membros comuns de conjuntos de cenas e, em seguida, combinando os grupos resultantes.

Scenes.robust Scenes.lean 25

Com alguém em cada cena, qualquer pessoa sempre presente também aparece em cada nova lista não vazia que preserva as dependências originais.

Scenes.unbounded Scenes.lean 34

Em cada cena, deixe aparecer números acima do seu limiar. Cada par tem uma dependência compartilhada, mas os conjuntos de aparências podem crescer para sempre e ninguém está sempre presente.

Scenes.separated Scenes.lean 49

Deixe duas pessoas aparecerem sozinhas. O crescimento infinito é impossível, mas não há dependência partilhada.

Scenes.common Scenes.lean 63

Escolha qualquer grupo de pessoas e mantenha-os presentes. Acrescente um visitante ocasional. As duas condições adicionais mantêm-se.

Scenes.exact\_copies Scenes.lean 83

Nestes exemplos, as pessoas sempre presentes correspondem ao grupo escolhido um a um, seja qual for esse grupo.

## 64

**Por que duas entradas implicam uma terceira pessoa?**

Devolva uma pessoa do mesmo grupo de cada vez. Trocar entradas preserva a resposta e renomear todos um a um renomeia a resposta de acordo. A operação não escolhe ninguém de antemão.

Pairing.neither Pairing.lean 22

Se a ordem e os nomes não derem vantagem sob a regra, trocar duas entradas distintas mostra que nenhuma das entradas pode ser a resposta.

Pairing.no\_fourth Pairing.lean 34

Se a resposta estiver fora das duas entradas, cada candidato fora delas deve ser igual a essa resposta.

Pairing.trio Pairing.lean 41

Duas entradas distintas juntamente com a saída já listam todo o grupo que cumpre as regras.

Pairing.size Pairing.lean 50

Dado dois objetos distintos e uma operação que respeita a troca e renomeação desta forma, há exatamente três objetos.

Pairing.diagonal Pairing.lean 54

Digite o mesmo objeto duas vezes e o único resultado possível é o próprio objeto.

Pairing.value Pairing.lean 61

Para entradas iguais, retornar a entrada. Para entradas distintas, retorna a pessoa que sobrou.

Pairing.determined Pairing.lean 66

No mesmo grupo, no máximo uma operação de valor único pode satisfazer ambas as exigências.

Pairing.recovers Pairing.lean 74

Pare uma entrada com a primeira resposta e recuperamos a outra entrada original.

Pairing.nonassoc Pairing.lean 81

Com mais de uma pessoa, alterar os parênteses numa sequência de operações pode alterar a resposta, alterando o par que usamos primeiro.

Pairing.no\_anchor Pairing.lean 89

Mesmo que uma mudança de nome deva preservar a tabela completa de operações, ainda podemos mover qualquer pessoa que nomearmos de antemão.

## 65

**Trabalhando para trás de três pessoas para uma operação**

Agora trabalha para trás. Com mais de uma pessoa, exigir que esta operação exista é logicamente equivalente a exigir três pessoas.

Cardinal.transport Cardinal.lean 9

Se três pessoas distintas compõem todo o grupo, eles ainda o fazem depois de qualquer mudança de nome de um para um.

Cardinal.any\_pair Cardinal.lean 19

Dado um grupo de exactamente três, escolhe duas pessoas distintas. Podemos sempre fornecer o terceiro.

Cardinal.answer Cardinal.lean 25

Com três pessoas, a regra "retornar a entrada se os dois concordarem, caso contrário, retornar a pessoa restante" sempre tem uma resposta única.

Cardinal.construct Cardinal.lean 38

Um grupo de exatamente três sempre admite uma operação única que ignora a ordem e não dá preferência a nomes.

Cardinal.exact\_three Cardinal.lean 59

Uma vez que há mais de uma pessoa, a existência de tal operação é equivalente a haver exatamente três.

Cardinal.unrestricted Cardinal.lean 62

Inclua até o grupo vazio. Uma operação única deste tipo existe exatamente quando há no máximo um membro ou exatamente três.

Cardinal.few\_names Cardinal.lean 74

Use blank, no e yes para construir um exemplo com exatamente três possibilidades.

Cardinal.not\_two Cardinal.lean 78

Nenhuma operação de valor único em um grupo de apenas dois atende a ambos os requisitos.

Cardinal.independent Cardinal.lean 85

Com duas pessoas, podemos satisfazer cada um dos requisitos separadamente, mas nenhuma operação satisfaz ambos.

Cardinal.actual\_model Cardinal.lean 89

Um modelo concreto tem dependências partilhadas, sem crescimento infinito, três pessoas sempre presentes e uma operação única deste tipo.

Cardinal.single\_profile Cardinal.lean 100

Se mais de uma pessoa está sempre presente e a operação existe, temos um padrão de aparições com três pessoas a partilhá-lo. O povo permanece distinto.

## 66

**E se pudermos retornar uma lista?**

Uma lista pode incluir várias pessoas. Manter os requisitos para a renomeação arbitrária e troca das duas entradas. No final, vamos precisar de uma única escolha novamente.

Options.inclusive Options.lean 14

Se pudermos listar ambas as entradas como resposta, não podemos dar preferência a nomes ou ordem em um grupo de qualquer tamanho.

Options.inputs Options.lean 19

Para um determinado par, uma lista que respeite os swaps e a renomeação deve incluir ambas as entradas ou nenhuma delas.

Options.outsiders Options.lean 25

Para o mesmo par de entradas, a lista também deve incluir todas as outras pessoas ou nenhuma delas.

Options.four Options.lean 31

Cada par, portanto, permite apenas quatro formas de lista, ninguém, as duas entradas, todos os outros ou todos.

Options.single Options.lean 57

Se a lista justa para cada par de entradas tem exatamente uma pessoa, podemos recuperar uma operação de valor único que atende a ambas as regras.

Options.no\_input\_only Options.lean 66

Com mais de uma pessoa, a operação não pode sempre escolher sua resposta entre as duas entradas.

Options.no\_enlarging Options.lean 71

Se já existem várias pessoas e esta operação de escolha única é possível, adicionar um novo objeto torna impossíveis os mesmos requisitos.

## 67

**Podemos dar nomes às três pessoas?**

Saber quem cumpre cada um dos dois papéis vai além de identificar apenas o primeiro de antemão. A operação em pares não pode fornecer a segunda identidade por si só.

Names.labels Names.lean 13

Podemos combinar uma lista ordenada de três pessoas um a um com três símbolos distintos.

Names.match\_three Names.lean 35

Dada uma lista completa ordenada de três em cada lado, há apenas uma maneira de emparelhá-los entrada por entrada em ordem.

Names.two\_anchors Names.lean 45

Uma vez que dois nomes distintos em cada um dos dois grupos de três são correspondidos, o terceiro nome e toda a tabela de correspondência são fixados.

Names.one\_anchor Names.lean 59

Se combinarmos apenas o primeiro nome, temos duas maneiras diferentes de combinar os outros.

Names.operation\_natural Names.lean 67

Qualquer emparelhamento um-para-um entre grupos que satisfaçam as regras automaticamente preserva a operação.

Names.order\_matters Names.lean 75

Mesmo quando a operação deve ser preservada, a fixação da primeira pessoa deixa dois pares que discordam sobre o segundo.

## 68

**Cuidar de nós mesmos e cuidar de todos**

Nossa condição extra requer o mesmo resultado se agruparmos pessoas antes de fazer uma lista ou fazer a lista primeiro e depois combinar grupos. Entrar na lista é uma ilustração de uma relação.

Scope.renames Scope.lean 20

Se a elaboração de listas está de acordo com todas as formas de fusão de grupos, uma simples mudança de nomes também preserva a regra.

Scope.test Scope.lean 25

Coloque a pessoa em questão num grupo sozinho e todos os outros noutro. Isto testa a pertença à lista usando apenas dois grupos.

Scope.other Scope.lean 38

Quando a pessoa a ser considerada difere daquele que faz a lista, cada grupo dá o mesmo julgamento que um teste de duas pessoas.

Scope.two\_to\_one Scope.lean 43

Se outra pessoa pode ser selecionada, a fusão dessa pessoa com a que faz a lista deve colocar seu próprio grupo na lista.

Scope.self Scope.lean 54

O exemplo de duas pessoas nos diz se alguém vai incluir-se. Mesmo um grupo de uma pessoa segue o mesmo julgamento.

Scope.universal Scope.lean 70

Se as listas sempre concordam após a fusão, escolher alguém, mesmo que uma vez, força a regra a escolher todos em cada grupo.

Scope.classification Scope.lean 78

Exatamente três tipos de regras funcionam em cada fusão. Não escolhas ninguém, escolhes só a ti mesmo ou escolhes todos.

Scope.selfish Scope.lean 100

Listar apenas a si mesmo passa todos os testes de agrupamento e ainda deixa alguém fora de um grupo de dois.

Scope.others\_fail Scope.lean 104

Listar apenas outras pessoas não dá preferência aos nomes, mas a fusão de nomes pode mudar quais grupos são selecionados.

## 69

**Qualquer número de pessoas que emitem convites**

Pode haver infinitas posições de entrada ou nenhuma. Uma pessoa pode ocupar várias. Mesmo quando o número de pessoas muda, as listas devem coincidir antes e depois do agrupamento.

Lists.unnamed Lists.lean 20

Pegue dois objetos que não têm nomes de entrada. Se um é escolhido, o outro também é.

Lists.extra\_copies Lists.lean 29

No ensaio com um rótulo separado em cada posição, se for seleccionado um objecto extra, será seleccionado qualquer número de objectos extra.

Lists.generic Lists.lean 40

Para verificar qual posição de entrada é copiada, uma pessoa anônima para comparação funciona tão bem quanto qualquer número.

Lists.formula Lists.lean 58

Podemos reconstruir a lista a partir de dois fatos. Incluímos uma pessoa anónima? Que posições de entrada copiamos?

Lists.classification Lists.lean 78

Uma maneira de listar pessoas que funciona com cada agrupamento ou sempre seleciona todos ou copia apenas um conjunto fixo de posições.

Lists.no\_accidental\_extra Lists.lean 96

A regra seleciona alguém nunca nomeado em pelo menos um caso exatamente quando sempre seleciona todos.

Lists.unique\_positions Lists.lean 107

Se a regra sempre copia um conjunto fixo de posições de entrada, podemos identificar esse conjunto de forma única.

## 70

**Combinando as respostas de todos**

A repetição de um relatório do mesmo tipo mantém a decisão inalterada. Uma votação "sim" ou "não" também deve respeitar o acordo unânime de um grupo não vazio.

Judgment.range\_test Judgment.lean 13

Um acórdão ignora relatórios repetidos exatamente quando depende apenas de quais relatórios distintos ocorrem.

Judgment.mixed Judgment.lean 40

Sempre que alguns votam sim e outros não, a fusão repete reduz o caso a um sim e um não.

Judgment.signs Judgment.lean 54

Passar a aprovação unânime e rejeitar a oposição unânime já coloca o limiar em algum lugar entre um sim e todos dizendo sim.

Judgment.classification Judgment.lean 68

Se um sim e um não passar, um sim é suficiente. Se perderem, só passa um sim unânime.

Judgment.alternatives Judgment.lean 85

Em todos os grupos não vazios, as duas condições deixam apenas essas duas maneiras de decidir.

Judgment.some\_rule Judgment.lean 92

Passar sempre que alguém diz sim respeita tanto a unanimidade quanto a mesclagem de repetições. Um voto de cada lado passa.

Judgment.all\_rule Judgment.lean 103

Exigir que todos digam sim também atende a ambas as exigências. Um voto de cada lado perde.

Judgment. reversal\_impossible Judgment.lean 114

Não podemos exigir que a resposta global seja invertida quando todas as respostas individuais são invertidas e, ao mesmo tempo, os relatórios repetidos se fundem livremente.

## 71

**À procura de uma pessoa nas respostas**

Aqui permitimos qualquer pergunta verdadeira ou falsa sobre um objeto. Em "Does at least one hold?" a lista de alternativas pode ter qualquer comprimento.

Answer.order Answer.lean 18

Respostas consistentes a cada "pelo menos uma" pergunta exigem aceitar o que quer que resulte de uma alegação que aceitamos.

Answer.pinpoint Answer.lean 33

Aceitar "é A" e respeitar a negação e a implicação. Cada resposta então concorda em perguntar diretamente sobre as propriedades de As.

Answer.identifiable Answer.lean 43

Se um conjunto completo de respostas representa tanto A como B, eles devem ser o mesmo objeto.

Answer.exact\_point Answer.lean 46

Sob as regras de negação e implicação, um sim a alguma pergunta nomeando apenas uma pessoa é equivalente a identificar exclusivamente o indivíduo representado.

Answer.coverage Answer.lean 54

A consistência com a negação e as perguntas arbitrárias "pelo menos uma" forçam um sim a pelo menos uma pergunta sobre um único indivíduo.

Answer.representation Answer.lean 64

Cumprir esses dois requisitos em respostas é equivalente a ter exatamente um objeto cujas propriedades concordam com cada resposta.

Answer.no\_privilege Answer.lean 75

Se também exigimos cada renomeação para preservar essas respostas, deve haver exatamente um objeto. A recíproca também é verdadeira.

Answer.diagonal Answer.lean 89

Atribua a cada objecto apenas uma pergunta de "sim" ou "não". Faça cada pergunta sobre o seu próprio objecto e inverta a resposta. Isso dá uma pergunta ausente da lista.

## 72

**Transcrição e numeração interna**

Os primeiros quatro resultados estendem as respostas de sim ou não a leituras arbitrárias. Os sete seguintes verificam quantas perguntas podemos encaixar numa tabela que dá a cada objecto um número de pergunta.

Readout.recode\_iff Readout.lean 13

Uma forma de retransmissão de leituras respeita todas as conversões posteriores exatamente quando cada ponto de recepção toma sempre o seu valor de uma fonte fixa.

Readout.reports Readout.lean 26

Uma forma de retransmitir respostas de sim ou não respeita a negação e cada "pelo menos uma" pergunta exatamente quando vem de uma tabela única de fontes.

Readout.extend Readout.lean 39

Esta regra para respostas de sim ou não estende-se exclusivamente a uma regra para todos os tipos de leituras que respeite a conversão.

Readout.reverse\_comp Readout.lean 63

Um relatório vai de A para B e depois para C. Para rastrear a leitura de volta à sua fonte, comece em C, vá de volta através de B e termine em A.

Inside.fixed Inside.lean 13

Faça cada pergunta do seu próprio objeto e mude as respostas pela mesma regra. Se a pergunta resultante também estiver na tabela, a regra deve deixar pelo menos uma resposta inalterada.

Inside.smaller Inside.lean 18

Se uma regra altera todas as respostas, a pergunta que construímos a partir das próprias entradas da tabela usando essa regra deve estar ausente.

Inside.two\_answers Inside.lean 24

Com duas respostas possíveis distintas, um número de pergunta por objeto não pode cobrir todas as perguntas.

Inside.capacity Inside.lean 35

Dado os objetos que podemos numerar, uma tabela interna deste tipo pode listar todas as perguntas exatamente quando todas as respostas possíveis são idênticas.

Inside.cannot\_close Inside.lean 44

Suponha que uma tabela interna lista todas as perguntas em uma classe fechada sob negação. A pergunta feita ao perguntar a cada entrada sobre o seu próprio número também não pode pertencer a essa classe.

Inside.self\_allowed Inside.lean 53

Todos podem perguntar: "Sou eu?" A dificuldade vem de tentar encaixar todas as perguntas possíveis na tabela.

Inside.outside Inside.lean 56

Permitir que as próprias perguntas sirvam como rótulos externos e cada pergunta tem um rótulo.

## 73

**Gravando cada ação**

A regra deve aplicar-se a todos os sistemas com um ponto de partida e acções. Uma tradução que preserva ações deve preservar o resultado. No código, a última ação vai na frente da lista.

Word.commutes Word.lean 25

Se uma tradução preserva o que cada ação faz, traduzir após qualquer sequência de ações também dá um resultado correspondente.

Word.universal Word.lean 31

Enviar o registo vazio para o ponto de partida e respeitar cada acção. Isso determina de forma única como traduzir cada sequência em um estado.

Word.remembers Word.lean 39

Na máquina que só registra ações, seguir qualquer sequência de um registro vazio deixa essa mesma sequência no arquivo.

Word.read Word.lean 44

Se um método comum simplesmente executa uma sequência de ações, experimentá-lo uma vez no gravador revela a sequência.

Word.action Word.lean 47

Uma regra que respeita todas as ações de preservação de tradução é equivalente a realizar uma sequência única e fixa de ações.

Word.every\_word Word.lean 58

Cada sequência finita fixada com antecedência realmente funciona consistentemente em todas as máquinas.

Word.rename Word.lean 64

Renomeie as ações no gravador e a sequência resultante segue a entrada de renomeação por entrada.

Word.only\_silence Word.lean 69

Com pelo menos dois tipos de ação, uma regra comum que respeita as traduções e também favorece nenhum nome de ação pode executar apenas a sequência vazia.

Word.no\_labels Word.lean 82

Quando não há nenhum tipo de ação, o método consistente simplesmente nos deixa no ponto de partida.

## 74

**Qualquer número de dias a um ritmo fixo**

Os primeiros cinco resultados perguntam se uma forma de escolher um horário pode funcionar em todos os lugares. Os próximos cinco consertam uma máquina e um ponto de partida. As leituras dependem apenas dos estados completos, mas podemos variar o teste.

Policy.clock Policy.lean 13

Tenta um relógio a contar números naturais uma vez. Ele revela a contagem única de passos fixos para qualquer regra que respeite todas as traduções preservando passos.

Policy.all\_numbers Policy.lean 23

Cada número inteiro não negativo fixo de passos satisfaz este requisito de consistência.

Policy.not\_forced Policy.lean 27

Nomeie qualquer contagem de passos. Outra regra consistente pode levar um número diferente de etapas.

Policy.double Policy.lean 36

Mude de adicionar um para adicionar dois. Começar de zero e dar o mesmo número de passos agora dá o dobro do resultado.

Policy.neutral\_pace Policy.lean 43

Se mesmo a combinação de duas etapas em uma deve preservar o resultado desta mesma regra, ela só pode retornar o ponto de partida.

Trace.test Trace.lean 20

Um teste fixo pode produzir um registo completo se e apenas se cada visita a um determinado estado completo der a mesma resposta.

Trace.unrestricted Trace.lean 30

Um caminho pode suportar qualquer registo de leituras exatamente quando visita um estado completo diferente a cada dia.

Trace.single Trace.lean 43

Dada a regra e o caminho, observações anteriores estabelecem uma leitura exatamente quando já observamos o estado para esse dia.

Trace.future Trace.lean 63

Depois de observar através do slot k, sabemos todas as leituras exatamente quando o próximo slot retorna a um estado completo que vimos antes.

Trace.reachable\_known Trace.lean 79

Dois testes produzem o mesmo registro completo exatamente quando concordam em cada estado realmente visitado.

## 75

**Avançando o tempo um passo de cada vez**

Podemos aplicar a mesma regra repetidamente. Uma repetição significa que um estado completo ocorre novamente. Um retorno ao início significa que o estado é o do slot zero.

Step.add Step.lean 17

Dê um passo e depois outro. Chegamos ao mesmo ponto que dar o número combinado de passos deles desde o início.

Step.move Step.lean 22

A partir de dois estados completos idênticos, dar o mesmo número de etapas adicionais ainda dá resultados idênticos.

Step.push Step.lean 26

Uma tradução que preserva uma etapa também preserva o resultado de qualquer número de etapas sucessivas desde o início.

Step.count Step.lean 32

Começa em zero e acrescenta um a cada vez. A leitura é igual ao número de passos dados.

Step.injective Step.lean 37

Se um passo nunca funde estados distintos, nenhum número finito de passos os funde também.

Step.forward Step.lean 42

Se um estado completo se repete, todos os estados alcançados mais tarde ao longo desse caminho também se repete.

Step.no\_early\_repeat Step.lean 50

Se o estado no slot k nunca retorna, nem esse slot nem qualquer slot anterior pode ter seu estado recorrente mais tarde.

Step.cycle Step.lean 58

Quando um passo nunca funde estados, uma repetição em qualquer lugar no caminho é equivalente ao retorno do estado inicial.

Step.far Step.lean 68

Se o estado inicial retornar uma vez, ele retornará novamente além de qualquer prazo que nomearmos.

Step.rare Step.lean 77

Quando um passo nunca funde estados, o estado em um momento escolhido nunca retornar significa exatamente que todo o caminho é livre de repetições.

## 76

**Aparecendo novamente e desaparecendo novamente**

Comece com sim, depois não do slot 1 até o slot k. Sempre que um resultado exigir que o registro seja possível, mantenha essa condição explícita.

Again.earliest Again.lean 24

Com um inicial sim e k não respostas em uma fileira, nenhum desses k slots pode ter o estado inicial.

Again.minimal Again.lean 31

Desde que o estado inicial permaneça afastado durante a interrupção, dizendo sim apenas no estado inicial reproduz o registro.

Again.admissible Again.lean 33

Um sim inicial seguido de k não respostas é possível exatamente quando a máquina evita o estado inicial durante esse alongamento.

Again.at\_time Again.lean 38

Dado esse registro, cada teste permitido diz sim em um determinado momento exatamente quando a máquina está de volta ao estado inicial então.

Again.infinitely Again.lean 47

Se o estado inicial dá um sim e se repete, haverá um sim posterior por mais tempo que esperemos.

Again.weak Again.lean 52

Dado um possível registo de interrupção, todos os ensaios autorizados devem dizer "sim" novamente exatamente quando o estado inicial se repete.

Again.often\_iff Again.lean 60

Sob a mesma premissa, as condições que garantem um outro sim também garantem um sim posterior para além de qualquer prazo.

Again.after\_loss Again.lean 65

Cada teste que começa com sim e não dá nenhum passo mais tarde deve dizer sim novamente exatamente quando o estado inicial se repete.

Again.relapse Again.lean 75

Se a interrupção durar pelo menos um intervalo e o estado inicial se repetir, a ausência de respostas também se repetirá após cada prazo.

Again.incompatible Again.lean 85

Se um não pode ocorrer depois de cada prazo, não há tempo a partir do qual a resposta permanece sim para sempre.

Again.no\_law Again.lean 90

Uma regra e uma possível interrupção de duração positiva por si só não podem forçar cada teste fixo a dizer sim para sempre.

Again.split Again.lean 97

Ou todos os testes permitidos dizem sim repetidamente sem permanecer sim ou algum teste permitido nunca diz sim novamente.

## 77

**O estado no último dia da interrupção**

Leia não do slot 1 até o slot k e sim para sempre depois. Para k positivo o estado no último não determina se esta leitura é possível.

Restoration.unpack Restoration.lean 14

Um calendário que começa com sim, interrompe por vários intervalos e depois permanece sim tem tanto uma interrupção quanto uma eventual continuidade.

Restoration.forbid Restoration.lean 21

Se um sim permanente eventualmente seguir a interrupção, o estado completo de seu slot final nunca poderá retornar.

Restoration.optimistic Restoration.lean 32

Se esse último estado nunca retornar, excluir todos os estados visitados durante a interrupção. Então, cada slot a partir do próximo dá sim.

Restoration.pessimistic Restoration.lean 44

Sob a mesma condição, deixar apenas o estado inicial contar como sim dá um calendário com apenas um sim no slot zero.

Restoration.criterion Restoration.lean 54

Após pelo menos um "não" consecutivo, a recuperação permanente no dia especificado é possível exatamente quando o estado final da interrupção nunca se repete.

Restoration.eventual Restoration.lean 60

Se alguma leitura eventualmente se recupera permanentemente após a interrupção, há uma leitura que se recupera permanentemente assim que a interrupção termina.

Restoration.alternatives Restoration.lean 67

Sempre que a recuperação permanente for possível, a mesma regra também permite outra leitura que nunca diz sim novamente após a interrupção.

Restoration. never\_compelled Restoration.lean 76

Dada uma possível interrupção, a regra por si só não pode fazer com que todas as leituras se recuperem permanentemente imediatamente depois.

Restoration.all\_lengths Restoration.lean 81

Se um passo nunca funde estados e um registro de recuperação permanente após uma interrupção positiva é possível, então todos os registros são possíveis.

Restoration.shorter Restoration.lean 85

Se a recuperação permanente for possível após uma interrupção mais longa, uma leitura diferente também pode produzir uma interrupção mais curta.

Restoration.boundary Restoration.lean 89

Com uma interrupção de comprimento zero, um único ponto estacionário pode dar um sim permanente. Já não precisamos do último estado para nos manter afastados.

## 78

**Contando estados completos**

Contar apenas os estados distintos realmente acessíveis a partir do ponto de partida escolhido. Leituras idênticas podem vir de diferentes estados em dias diferentes.

Size.count\_bound Size.lean 14

Uma lista contendo uma sequência de estados distintos deve ser pelo menos tão longa quanto essa sequência.

Size.segment Size.lean 28

Se os estados em um trecho de um caminho são todos distintos, qualquer limite superior na contagem para todo o caminho deve ser pelo menos o comprimento desse trecho.

Size.grow Size.lean 35

Um limite superior válido na contagem do estado permanece válido se o aumentarmos.

Size.collision Size.lean 39

Se no máximo n estados são alcançáveis, pelo menos dois slots de zero a n já compartilham um estado.

Size.forced\_cycle Size.lean 47

Com um número finito de estados atingíveis e sem fusão em uma etapa, o estado inicial deve recorrer.

Size.two\_signs Size.lean 51

Nesse sistema finito, uma vez que um sim dá lugar a um não, ambas as leituras se repetem além de qualquer data futura.

Size.minimum Size.lean 57

A recuperação permanente após uma interrupção de k slots consecutivos requer pelo menos k mais 2 estados completos.

Size.merging Size.lean 61

Se um número finito de estados alcançáveis produzem recuperação permanente, a função de passo não pode ser um para um em todo o espaço de estados.

Size.autonomous\_cover Size.lean 68

Se o slot j repetir um estado anterior, nenhum novo estado aparecerá depois. Vemos no máximo j estados em todos.

Size.exact\_cap Size.lean 81

Um limite de n cobre todos os estados alcançáveis se e somente se algum estado já se repete nos primeiros n mais 1 slots.

## 79

**O que uma amostra finita pode nos dizer sobre o futuro?**

Deixe k contar as respostas não consecutivas e m as respostas sim consecutivas que vimos depois. A menos que digamos o contrário, já vimos pelo menos um sim depois da interrupção.

Window.from\_forever Window.lean 15

Se a resposta inicial for sim e todos os intervalos após a interrupção forem sim, todo o calendário atende ao padrão alvo.

Window.across Window.lean 27

Uma vez que vimos uma recuperação, o estado completo em qualquer slot da interrupção difere de cada estado posterior na amostra.

Window.loop Window.lean 42

Se um estado completo se repete durante a execução de respostas "sim" após a recuperação, a resposta permanece "sim" para sempre.

Window.cost Window.lean 58

Após k respostas não consecutivas seguidas por m respostas sim consecutivas, um não posterior requer pelo menos k mais m estados completos.

Window.guarantee Window.lean 66

Dado um intervalo positivo de recuperação observada, um limite superior estritamente inferior a k mais m garante uma recuperação permanente.

Window.universal Window.lean 70

Esta desigualdade estrita funciona para todas as máquinas que definimos. Não precisamos de um diagrama de fiação para qualquer máquina em particular.

Window.three\_observations Window.lean 73

Com no máximo quatro estados, dois dias de "não" seguidos de "sim" do terceiro ao quinto dia garantem "sim" para sempre.

## 80

**Um mostrador rotativo e um contador que pára**

Um exemplo escurece novamente logo após a amostra terminar. O outro permanece aceso depois disso. Eles mostram os limites de quanto tempo precisamos assistir e quantos estados precisamos para produzir o registro.

Wheel.position Wheel.lean 14

O mostrador avança uma posição de cada vez. Divida a contagem total de passos pelo número de posições e o resto diz-nos onde estamos.

Wheel.wheel\_size Wheel.lean 21

Um mostrador com um número positivo de posições visita todos eles. Qualquer limite que o cubra deve ser pelo menos igual ao número de posições.

Wheel.sample Wheel.lean 32

Um mostrador com apenas k mais m posições pode dar um sim inicial, então k não respostas seguidas por m respostas sim.

Wheel.fails\_next Wheel.lean 48

No dia seguinte ao último "sim" conhecido, este mostrador volta ao "não".

Wheel.sharp Wheel.lean 54

Para k e m positivos, a amostra garante que sim a partir de então para todas as máquinas permitidas exatamente quando o limite superior for inferior a k mais m.

Wheel.stops Wheel.lean 64

Um contador diferente avança uma posição de cada vez e pára para sempre na posição k mais 1.

Wheel.lasts Wheel.lean 71

Este contador de parada produz o registro completo de exatamente k slots escuros seguidos de sim para sempre.

Wheel.hold\_size Wheel.lean 78

Começando em zero e parando no final leva apenas k mais 2 estados para todo o caminho.

Wheel.attainable Wheel.lean 81

Com pelo menos um buraco escuro, há um exemplo de recuperação permanente exatamente quando permitimos pelo menos k mais 2 estados.

Wheel.twin Wheel.lean 88

O mostrador e o contador de travagem coincidem em cada ranhura até ao final das observações. No próximo espaço, um escurece e o outro permanece iluminado.

Wheel.threshold Wheel.lean 104

Com um limite de quatro estados, sim nos dias três e quatro fica aquém. Ver sim através do dia cinco é suficiente.

Páginas · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[Seguinte · 81](book-3-3.md#81)

[Guia de leitura](README.md) · [Ler em conjunto (5)](lessons.md) · [Passagens da Bíblia (66)](scripture.md) · [Perguntas bíblicas (265)](questions.md) · [Premissas (144)](premises.md) · [Conclusões (49)](claims.md)
