# Credo · 2 · 존재에서 그리스도께로 갈 수 있을까? · 41–72

[독서 가이드](README.md) · [함께 읽기 (5)](lessons.md) · [성경 구절 (66)](scripture.md) · [성경 질문 (265)](questions.md) · [전제 (144)](premises.md) · [결론 (49)](claims.md)

한국어 · [English](../en/book-2-2.md) · [简体中文](../zh-Hans/book-2-2.md) · [언어 색인](../../LANGUAGES.md)

> 이 번역에는 기계 번역이 포함되어 있어 오류가 있을 수 있습니다. 다른 사람에게 가르치거나 나누기 전에 원문과 대조해 주세요. 영어로 표시되는 부분에는 EN 표시가 있습니다.

원서와 같은 쪽 번호를 사용합니다. 그림과 수식, 실험은 원서와 대조해 보세요.

쪽 · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72)

## 41

**“적어도 이만큼”을 어떻게 말할까요?**

먼저 필요한 개체 수를 셀 수 있는지 확인합니다. 그 다음 에는 더 작은 질문 들 을 합쳐서 숫자 에 따라 대답 하는 표 를 작성 하십시오.

Equality.fill\_depth Spectrum.lean 43

더욱 구별되는 객체를 연속적으로 요청하면 같은 수의 중첩된 정량화자가 추가됩니다.

Equality.makes\_space Spectrum.lean 50

일단 주어진 개체수를 찾으면 더 짧은 목록은 모두 포함할 수 없습니다.

Equality.fill\_correct Spectrum.lean 64

우리가 손에 가지고 있는 몇 가지 다른 물체들을 고려하면, 우리는 전체 용량이 충분할 때, 정확히 필요한 수의 신선한 물체를 찾을 수 있습니다.

Equality.atLeast\_correct Spectrum.lean 85

우리가 "최소 이 많은"을 위해 쓴 문장은 실제로 계산에 대한 하위 경계를 나타냅니다.

Equality.capacity Spectrum.lean 88

고정된 수의 좌석이 있는 방은 사람들이 좌석보다 많지 않을 때 그룹을 수용할 수 있습니다.

Equality.sharp Spectrum.lean 98

적어도 한 개 이상의 객체가 있는지 테스트하기 위해, 하나를 짧게 멈추면 잘못된 답을 얻습니다. 일반적으로 우리는 수표의 한계를 낮출 수 없습니다.

Equality.word\_ok Spectrum.lean 109

논리적인 문장으로 예스 또는 노스라는 프로그램을 작성하면 그 답이 보존됩니다.

Equality.yes\_branch Spectrum.lean 112

조건이 성립할 때, 우리는 두 가지 대답 중 첫 번째만 필요합니다.

Equality.no\_branch Spectrum.lean 117

조건이 실패하면 두 번째 해답만 필요합니다.

## 42

**어떤 질문들이 언어 자체를 넘어선 것일까?**

우리는 1차 논리, 평등, 더 이상의 의미가 없는 변수를 사용합니다. 이름, 색상 또는 관계를 추가하는 것은 새로운 연구를 요구합니다.

Equality.profile\_correct Spectrum.lean 126

각 카운트에 대한 답변을 질문의 순서로 바꾸십시오. 선택한 한계를 넘어선 모든 카운트에 대해 최종 답을 다시 사용합니다.

Equality.profile\_depth Spectrum.lean 140

카운트에 대한 질문은 중첩에 대해 선택한 한도 내에서 유지됩니다.

Equality.sizes\_only Spectrum.lean 153

평등한 언어에서만, 개방형 변수가 없는 모든 문장은 카운트에서 임계값의 조합으로 대체될 수 있습니다. 이것은 유한 영역과 무한 영역에서 작동합니다.

Equality.spectra Spectrum.lean 165

각 크기의 진실값을 0에서 시작해서 나열하세요. 평등만을 사용하는 문장들은 결국 변하지 않는 목록을 정확하게 표현합니다.

Equality.formula\_fixed Spectrum.lean 189

객체를 식별할 수 있는 유일한 장소가 남아있고 추가적인 이름이나 관계가 없기 때문에 모든 것에 이름을 바꾸면 판단이 유지됩니다.

Equality. formulas\_cannot\_name Spectrum.lean 193

만약 이런 종류의 공식이 정확히 하나의 객체를 선택한다면, 처음부터 두 개의 다른 객체가 있을 수 없습니다.

Equality.no\_parity Spectrum.lean 197

평등을 이용한 단일 문장으로는 모든 양의 유한 크기에 대해 크기가 짝인지 여부를 테스트할 수 없습니다.

Equality.nat\_room Spectrum.lean 205

그러나 우리가 지정하는 곳이 얼마든지, 그것들을 채우기에 충분한 독특한 자연수가 있다.

Equality.no\_finiteness Spectrum.lean 209

모든 유한 비공개 영역에서 유효한 평등만을 사용하는 모든 문장은 모든 자연수의 무한 영역에서도 유효합니다.

## 43

**여기에 존재하고 어디에나 존재하는**

필요성은 항상 우리가 인정하는 가능성과 상대적이다. 여기서 뭔가를 찾는다고 해서 모든 경우가 nonempty라고 가정할 수 있는 것은 아니다.

Possibility.unavoidable Possibility.lean 21

모든 것이 필요한 모든 것을 가져와야 할 때, 공통 소스가 존재할 때 케이스가 비어있지 않습니다.

Possibility.necessary\_iff Possibility.lean 25

모든 의존성이 존중될 때, 공통 소스는 각 케이스가 비어있을 때 모든 경우에 존재합니다.

Possibility. one\_necessary\_source Possibility.lean 30

세 가지 규칙을 조합해서 공통의 원천을 만들어 각 세계에 두 가지 조건을 두어. 각 세계는 비어있지 않으며 그 구성원들이 필요로 하는 모든 것을 포함하고 있습니다. 그렇다면 한 가지 독특한 원천이 모든 곳에 존재합니다.

Possibility. path\_characterization Possibility.lean 42

A를 포함하고 있는 모든 목록은 A에서 B까지의 의존도를 따라갈 수 있을 때 반드시 B를 포함해야 합니다.

Possibility. robust\_necessity Possibility.lean 46

의존성을 존중하는 모든 비어있는 목록 중에서 공통 소스 만이 모든 목록에 필수적입니다.

Possibility. no\_modal\_shortcut Possibility.lean 59

여기에 어떤 것이 있고, 다이어그램에 고유한 소스가 있더라도, 한 개의 빈 리스트를 허용하는 것은 모든 곳에 존재하는 어떤 것도 배제하는 것입니다.

Possibility.shifting Possibility.lean 69

A와 B는 차례로. 누군가가 항상 존재하지만, 아무도 항상 존재하지는 않습니다.

Possibility. common\_by\_omission Possibility.lean 82

어떤 리스트도 텅 비지 않았다고 가정해 두 개의 리스트의 부재들을 조합할 수 있고, 한 개의 리스트는 유한합니다. 적어도 한 사람은 절대 빠지지 않습니다.

Possibility.endless\_loss Possibility.lean 106

정수 목록의 시작 지점을 계속 올리십시오. 각 목록은 nonempty이며 계속해서 범위를 좁힐 수 있습니다. 결국 모든 정수가 떨어집니다.

Possibility. indistinguishable\_doubles Possibility.lean 114

두 사람은 항상 함께 나타날 수 있습니다. 모든 규칙이 적용되더라도 말이죠. 끊임없는 존재만으로는 독특함을 열어놓을 수 있습니다.

## 44

**사람들이 함께 존재한다면, 왜 그들의 수는 여전히 불확실한가?**

가능한 한 목록을 좁히면 남은 모든 사람이 항상 존재한다는 것을 보여줍니다. 우리는 여전히 둘을 구별할 수 있는지 물어봐야 합니다.

Presence.minimum Presence.lean 23

만약 우리가 부재를 조합해서 한 개의 유한한 목록을 만들 수 있다면 어떤 목록에는 항상 존재하는 사람들이 정확히 포함됩니다.

Presence.iff\_minimum Presence.lean 49

한 개의 유한한 목록이 주어지면, 항상 존재하는 사람들만 포함된 목록이 존재할 때 두 개의 부재 집합을 정확히 결합할 수 있습니다.

Presence.unique\_pattern Presence.lean 55

목록에 있는 조건은 적어도 한 사람이 항상 존재하는 것을 보장합니다. 그러한 모든 사람들은 하나의 외모 패턴을 공유합니다.

Presence.unique\_bearer Presence.lean 61

각각의 짝을 분리하는 목록을 요구하는 것은 항상 한 사람만이 존재한다는 추가적인 보장을 제공합니다.

Presence.joint\_room Presence.lean 72

한 사람이 선택적이고 다른 모든 사람들이 항상 존재하는 예에서 우리는 두 개의 목록에서 한 번에 부재를 보존 할 수 있습니다.

Presence.necessary\_room Presence.lean 80

이 예에서는 선택적인 사람을 제외한 모든 사람이 항상 존재합니다.

Presence.mem\_enum Presence.lean 92

우리가 생성하는 숫자의 유한 목록은 실제로 지정된 범위의 모든 숫자를 포함합니다.

Presence.any\_size Presence.lean 103

어떤 양의 정수는 항상 존재하는 사람들의 정확한 수가 될 수 있습니다. 비록 목록이 다르더라도, 그 사람들은 외모의 하나의 패턴을 공유할 수 있습니다.

## 45

**개별 종속성은 어떻게 경로를 형성합니까?**

여기서 우리는 결과에서 조건으로 돌아가는 화살표를 따라갑니다. 각 경로를 끝내고, 가지들을 다시 연결하고, 다이어그램을 연결하는 것은 각각 다른 문제를 해결합니다.

Path.one Dependence.lean 20

하나의 직접적인 의존성은 이미 의존성의 경로입니다.

Path.append Dependence.lean 22

A에 도달한 다음 A에서 B로 갈 수 있다면 두 경로를 연결하면 B로 갈 수 있습니다.

Path.along Dependence.lean 27

각 가장자리에 보존된 속성은 어떤 유한 경로의 다른 끝까지 보존됩니다.

Ground.pinned Dependence.lean 56

전제 조건이 없는 점에서 돌아가는 추적은 우리를 그 점 자체로만 데려간다.

Ground.bound Dependence.lean 61

만약 모든 역방향 검색이 끝난다면, 우리는 어떤 점에서 어떤 점으로 더 이상의 전제 조건 없이 갈 수 있다.

Ground.normal Dependence.lean 72

만약 모든 역행 탐구가 끝나고 모든 갈래가 다시 연결될 수 있다면, 우리는 주어진 장소에서 하나의 궁극적인 출발점에 도달할 것입니다.

Ground.transport Dependence.lean 90

만약 모든 역방향 검색이 끝나고 가지들이 다시 연결될 수 있다면, 화살표 방향을 무시했을 때 연결된 두 지점은 같은 최종 시작 지점으로 다시 이어집니다.

Ground.one\_source Dependence.lean 100

비어있지 않은 네트워크, 모든 역행 검색의 종료, 다시 연결할 수 있는 지점, 그리고 연결된 다이어그램은 하나의 고유한 공통 소스를 보장합니다.

Forks.without\_contact Forks.lean 11

끝과 포크의 규칙을 유지하지만 두 개의 고립된 점을 허용하십시오. 공통의 원천을 잃어버릴 수도 있습니다.

Forks.without\_join Forks.lean 28

연결과 종결을 유지하면서도 서로 관련 없는 두 가지 조건에 한 가지를 의존하게 합니다. 다시 우리는 공통의 원천을 잃을 수 있습니다.

## 46

**소스를 가지고 있다는 것이 추적을 영원히 배제합니까?**

결국 같은 곳에 도달하는 것은 모든 경로들이 끝나는 것과는 다릅니다.

Ground.near\_forward Dependence.lean 106

화살표를 따라 갈 수 있는 모든 경로는 지시를 지워버린 후에도 열려 있습니다.

Ground.near\_backward Dependence.lean 111

방향을 지우고 우리는 또한 역으로 화살표를 따라 경로를 따를 수 있습니다.

Ground.conditions Dependence.lean 116

공통 소스를 사용하면 고립 된 부분이 없습니다. 모든 포크의 가지는 원천에서 만날 수 있습니다.

Ground.exact Dependence.lean 122

모든 역추적 검색이 끝나는 비공개 네트워크에서, 고유한 공통 소스를 갖는 것은 다시 연결할 수 있는 모든 포크와 연결되는 것과 같습니다.

Ground.unique\_primitive Dependence.lean 126

일단 전제 조건이 없는 공통 소스가 있으면, 다이어그램에 두 번째 독립적인 출발점이 없습니다.

Ground.rank Dependence.lean 129

만약 자연수로 표시된 레벨이 뒤로 한 걸음씩 떨어지면, 검색은 끝나야 합니다.

Forks.without\_stop Forks.lean 51

각 숫자는 더 큰 숫자에 의존합니다. 다이어그램은 연결되고 가지들은 만나지만 우리는 시작점에 도달하지 못합니다.

Forks. termination\_not\_required Forks.lean 76

각 단계마다 우리는 바로 0으로 갈 수도 있고 더 큰 숫자로 갈 수도 있습니다. 여전히 독특한 공통의 원천이 있지만, 어떤 경로는 끝이 없습니다.

## 47

**우리는 기록에서 무엇을 배울 수 있습니까?**

‘확인할 수 있다’는 말은 대응시키는 방법이 하나 이상 있다는 뜻입니다. 누군가가 그 방법을 이미 익혔다거나 결과를 결정할 수 있다는 말은 아닙니다.

Info.readable\_iff Information.lean 35

우리는 신호 하나만으로 답을 찾을 수 있습니다. 정확히 그 답이 신호를 주는 두 상황 모두에서 동일할 때 말입니다.

Info.complete\_iff Information.lean 45

신호는 실험에 대한 모든 예 또는 아니오 질문에 답합니다. 만약 그리고 오직 만약 서로 다른 실험이 항상 서로 다른 신호를 준다면 말입니다.

Info.propagate Information.lean 54

하나의 공통된 소스가 있다고 가정해 봅시다. 모든 역행 검색이 끝나고 입력값이 하류의 결과를 결정합니다. 소스에서 동일한 레코드는 네트워크 전체에서 동일한 레코드를 제공합니다.

Info.source\_criterion Information.lean 63

이 결정적 네트워크에서 소스는 전체 네트워크의 레코드가 서로 구별할 수 있을 때 모든 실험을 정확하게 구별할 수 있습니다.

Info.first\_difference Information.lean 71

만약 네트워크가 변화하고 입력들이 하류의 결과를 결정한다면, 오직 소스만이 변할 수 있지만 모든 직접적인 입력들은 고정되어 있습니다.

Info.frozen Information.lean 83

입력들이 하류의 결과를 결정하고 모든 역추적 검색이 끝나면 공통 소스를 고정하면 전체 네트워크를 고정합니다.

Info.powers Information.lean 87

신호가 모든 경우를 구별한다면, 가능한 모든 값으로 설정할 수 있다는 것은 어떤 경우의 가능한 설명을 실현할 수 있다는 것과 동등합니다.

Info.signal\_not\_control Information.lean 96

같은 디스플레이는 두 가지 상황을 구별합니다. 한 컨트롤러는 둘 다 선택할 수 있고 다른 하나는 하나만 선택할 수 있습니다. 차이를 보는 것은 통제를 보장하지 않습니다.

Info.internal\_limit Information.lean 106

만약 각 주가 하나의 질문만 코딩할 수 있다면, 적어도 한 개의 네 또는 아니오 질문들은 목록에서 빠질 것입니다.

Info.two\_laws Information.lean 118

한방향 의존성을 가진 두 지점은 세 가지 조건을 모두 충족합니다. 경로가 끝나고, 가지가 다시 연결될 수 있고, 다이어그램이 연결됩니다.

Info.need\_local\_law Information.lean 129

하류의 지점이 스스로 변하도록 허용하세요. 소스는 고정되어 있을 수 있고, 결합된 기록은 여전히 두 경우를 구분할 수 있습니다.

## 48

**두 이름을 어떻게 연결할 수 있을까?**

첫째, 일관된 단서가 필요합니다. 같은 사람의 연결고리를 두 방향으로 읽고 연결고리를 하나씩 이어서 따라가세요.

Names.rev Names.lean 25

같은 사람의 단서가 A에서 B로 이어지면 B에서 A로 이어집니다.

Names.trans Names.lean 30

증거가 A를 B와 같은 사람으로 연결하고, 또한 B를 그런 식으로 C와 연결한다면, A를 C와 연결하는 것입니다.

Names.same Names.lean 32

같은 사람의 모든 단서가 신뢰할 수 있다면, 이 단서들의 사슬은 여전히 한 사람을 식별합니다.

Names.conflict Names.lean 40

신뢰 할 수 있는 기록 이 두 집단 의 이름 이 서로 다른 사람 들 을 가리키는 것 이라고 말 한다면, 그 집단 에 속한 사람 들 은 분명 다르다는 것 입니다.

Names.card Names.lean 48

두 명의 이름은 같은 사람 링크로 연결됩니다. 정확히 두 명에서 도달 할 수있는 이름 목록이 동일 할 때.

Names.faithful Names.lean 55

충돌이 없으니 서로 연결된 이름 그룹마다 다른 사람을 지정하고 모든 단서를 만족시킬 수 있습니다.

Names.consistent Names.lean 59

사람들에게 모든 이름을 부여하는 것은 명백하게 다른 이름으로 불리는 쌍이 동일한 사람의 링크로 연결되어 있지 않을 때 가능합니다.

Names.equality Names.lean 65

일관된 단서와 사람들의 수에 제한이 없으므로 두 명의 이름은 동일한 사람을 가리킬 수 있습니다. 동일한 사람의 단서들의 사슬이 그들을 연결하는 경우에만 말입니다.

## 49

**언제 다른 한 사람을 배제할 수 있을까**

두 개의 이름을 합칠 수 있나요? 네트워크에서 비슷한 질문을 비교해 보세요. 모두가 한 사람을 통과해야 한다면, 다른 성공적인 팀들도 제외되나요?

Names.fuse Names.lean 71

B의 번호를 A의 번호로 바꾸면, 둘 다 같은 번호를 갖게 됩니다.

Names.changed Names.lean 73

두 개의 숫자의 그룹을 합치면, 이전에 서로 다른 숫자가 같을 때, 그 두 그룹에서 나와야 합니다.

Names.can\_merge Names.lean 82

두 집단이 서로 다른 사람들을 지칭한다는 단서가 없다면, 그들을 한 사람으로 취급하는 것은 여전히 알려진 모든 조건에 부합합니다.

Names.inequality Names.lean 92

일관된 단서로, 두 개의 이름은 서로 다른 사람들을 가리키는 것이어야만 두 그룹 사이의 단서 중 적어도 하나가 그 사람들이 다르다고 말한다면 말입니다.

Names.undecided Names.lean 98

같은 사람의 연쇄도 없고, 다른 사람의 증거도 없으니, 우리는 한 사람의 경우와 두 사람의 경우를 조정할 수 있습니다.

Names.elimination Names.lean 104

만약 이 목록이 정말로 모두를 포함하고 다른 모든 후보들을 배제한다면, 우리는 남은 후보를 식별할 수 있을 것입니다.

Network.aligns Network.lean 10

테스트 네트워크에서, 팀이 모든 경로를 커버하는지 결정하는 사람은 공공 터미널로 가는 모든 경로가 통과해야하는 사람입니다.

Network.one Network.lean 24

두 터미널 모두 사람처럼 표시하세요. 여전히 모든 경로가 통과해야 하는 사람은 한 명뿐입니다.

Network.both\_teams Network.lean 36

한 사람이 모든 경로를 다 다룰 수 있다는 거죠. 다른 사람들은 또한 두 터미널을 모두 커버함으로써 성공할 수 있습니다.

Network.weaker Network.lean 44

각 노선에 한 사람만 있으면 두 팀 모두 성공할 수 있습니다. 두 가지 요구 사항은 강도가 다릅니다.

## 50

**모든 경로는 어떤 지점을 통과해야 합니까?**

경로를 따라 어떤 지점을 사용할 수 있는지 지정합니다. 만약 그 지역을 가로지르는 경로가 존재한다면, 우리는 각 경로에 필요한 지점을 연구할 수 있습니다.

Route.start Routes.lean 19

완전한 경로를 허용하는 지역은 출발점을 포함해야 합니다.

Route.last Routes.lean 24

완전한 경로를 허용하는 지역은 또한 목적지를 포함해야 합니다.

Route.relax Routes.lean 29

지역을 넓히면 이전에 열린 모든 경로가 열려 있습니다.

Route.prepend Routes.lean 34

앞에 한 단계 더 추가하고 그 지역의 새로운 출발점을 포함하면 더 긴 경로를 만들 수 있습니다.

Route.append Routes.lean 38

같은 지역에서 끝에서 끝으로 만나는 두 개의 경로는 그 지역에서 경로를 형성합니다.

Route.plain Routes.lean 43

길을 따라 지점의 제한을 해제하고 모든 이전에 열려있는 경로는 열려 있습니다.

Route.paths Routes.lean 48

만약 길이 존재한다면, 모든 지점이 허용될 때 그 길을 따라갈 수 있습니다.

Route.tails Routes.lean 53

허용된 경로를 따라 각 지점에서 우리는 원래 목적지로 계속 갈 수 있습니다.

Route.trim Routes.lean 58

이전 출발 지점에서 도달 할 수없는 지점을 제거하면 현재 출발 지점을 통과하는 이 부분의 경로를 보존합니다.

RouteOrder.closed Routes.lean 71

한 번에 한 단계씩 돌아가는 추적이 끝나야 한다면, 적어도 한 번에 한 걸음씩 돌아가도록 하는 추적도 영원히 계속될 수 없다.

RouteOrder.lower\_of\_ne Routes.lean 80

A에서 다른 지점인 B로 이동하려면 적어도 한 단계가 필요합니다.

RouteOrder.no\_loop Routes.lean 85

만약 모든 거꾸로 가는 검색이 끝나면, 어떤 양의 단계도 우리를 같은 곳으로 되돌릴 수 없습니다.

## 51

**우리는 어떤 순서로 그 점들을 통과해야 하는가?**

수신자로부터 출처까지 메시지를 추적해. B에서 돌아오는 모든 경로가 C를 통과한다면 C는 B보다 원천에 가깝거나 B 자체입니다.

RouteOrder.antisym Routes.lean 89

모든 역방향 탐색이 반드시 멈춰야 한다고 가정해 봅시다. 만약 우리가 A를 B로, 그리고 B를 A로 되짚어 갈 수 있다면, 둘은 같은 위치일 수밖에 없습니다.

RouteOrder.minimal Routes.lean 95

모든 역추적 검색이 끝나면 비어있지 않은 후보 점들의 집합은 적어도 다른 후보에 대한 추적을 할 수 있는 하나를 가지고 있습니다.

RouteOrder.self Routes.lean 108

어떤 지점에서 시작되는 모든 경로는 그 지점을 포함합니다.

RouteOrder.endpt Routes.lean 109

어떤 목적지까지 가는 모든 경로는 그 목적지를 포함합니다.

RouteOrder.transfer Routes.lean 111

필요한 지점이 시작 지점과는 다른 경우, 첫 번째 단계 이후에도 피할 수 없습니다.

RouteOrder.below Routes.lean 114

우리가 원천에 도달할 수 있다면, 우리는 또한 모든 경로에 놓여있는 모든 지점에 도달할 수 있습니다.

RouteOrder.comesAfter Routes.lean 117

근원으로 가는 모든 경로는 A를 거칩니다. A에서 근원으로 가는 모든 경로는 B를 거칩니다. 그러므로 원래의 경로도 반드시 B를 거쳐야 합니다.

RouteOrder.if\_children Routes.lean 120

우리가 원천에 도달하기 전에, 어떤 지점이 모든 가능한 첫 번째 단계 후에 피할 수 없다면, 그것은 이미 피할 수 없습니다.

RouteOrder.compare Routes.lean 127

주어진 장소에서 원천까지의 모든 경로의 점들은 순서를 가지고 있습니다. 적어도 둘 중 하나는 다른 것에서 원천까지의 모든 경로에 있습니다.

RouteOrder.nearest Routes.lean 142

공유된 피할 수 없는 점들의 임의의 빈 그룹에서 우리는 원점에 가장 가까운 점을 선택할 수 있다. 다른 모든 것들은 그것을 통과하여 원천에 도달해야합니다.

## 52

**쌍방향 회의는 언제 한 사람이 전반적으로 존재한다는 것을 의미합니까?**

사전에 사람으로 표시된 포인트 만 계산하십시오. 루트는 한 사람을 공유하지 않고도 기계를 공유할 수 있습니다.

Bottleneck.flip Bottleneck.lean 25

A와 B에서 출발하는 노선이 불가피한 지점을 공유한다면, A와 B를 교환하면 그 사실을 보존할 수 있습니다.

Bottleneck.backwards Bottleneck.lean 29

두 경로에 표시가 겹치지 않으면 경로를 교환하면 분리됩니다.

Bottleneck.consolidate Bottleneck.lean 35

이 측면에서 뒤로 돌아가는 각 가능한 다음 단계가 다른 측면과 피할 수없는 사람을 공유한다고 가정합니다. 우리는 한 사람을 찾을 수 있습니다 양측은 이미 통과해야합니다.

Bottleneck.advance Bottleneck.lean 48

양측이 공통적으로 피할 수없는 사람이 없다면, 여전히 소스가 부족한 측면은 적어도 하나의 뒤로 한 걸음을 내딛고 그 재산을 유지할 수 있습니다.

Bottleneck.lift Bottleneck.lean 55

두 개의 경로는 사람을 공유하지 않는다고 가정해 봅시다. 우리가 추가하려는 지점이 다른 경로와 공유하지 않는다면, 우리는 그 단계를 안전하게 추가할 수 있습니다.

Bottleneck.base Bottleneck.lean 63

한쪽 끝이 이미 원천이고 양쪽은 피할 수 없는 사람을 공유하지 않을 때, 우리는 직접적으로 사람을 공유하지 않는 두 가지 경로를 선택할 수 있습니다.

Bottleneck.disjoint\_routes Bottleneck.lean 70

만약 모든 역행 탐색이 끝나면, 피할 수 없는 공통 인물이 없는 두 쪽은 완전히 다른 길을 걸고, 전혀 다른 사람을 만나지 못합니다.

Bottleneck.pair\_iff Bottleneck.lean 92

두 명의 수신자로부터 추적된 각 쌍의 경로는 정확히 한 사람을 공유합니다. 어느 쪽도 피할 수 없는 한 사람이 있을 때 말이죠.

Bottleneck.common Bottleneck.lean 113

출처와 수신자가 주어지면, 모든 역행 검색이 끝나고 모든 완전한 경로는 한 사람을 공유한다고 가정해 봅시다. 모든 경로에 있는 사람들 중, 정확히 한 명이 원천에 가장 가깝습니다.

Bottleneck.from\_gate Bottleneck.lean 130

각 경로에 한 사람이 있다면 두 경로가 그 사람을 만나게 됩니다.

Bottleneck.criterion Bottleneck.lean 133

우리의 네트워크 조건에서 모든 쌍의 루트가 사람을 공유하는지 테스트하는 것은 원본에 가장 가까운 고유한 공통 메신저를 테스트하는 것과 같습니다.

Bottleneck.failure Bottleneck.lean 139

네트워크의 모든 경로에 사람이 없다면, 우리는 사람들이 없는 두 개의 경로를 선택할 수 있습니다.

## 53

**우리가 받은 것의 차이를 송신자에게 다시 추적**

모든 수신자 메시지들을 한데 모아보세요. 입력이 출력을 결정한다면, 출력의 차이는 상류의 차이로 이어집니다.

Transmission.trace\_change Transmission.lean 22

입력들이 하류의 결과를 결정하는 네트워크에서, 수신자의 다른 기록들은 우리에게 원천으로 돌아가는 차이들의 경로를 추적하도록 해줍니다.

Transmission. carries\_difference Transmission.lean 40

하류 기록이 두 실험을 구별한다면, 모든 불가피한 위치의 기록은 또한 그들을 구별해야합니다.

Transmission.clarity Transmission.lean 46

수신된 기록이 모든 사건을 구분하는 경우, 모든 경로에 공통된 모든 위치의 기록은 또한 모든 것을 구분합니다.

Transmission.source\_clear Transmission.lean 54

수신된 기록이 모든 사례를 구분한다면, 소스의 기록도 모두 구분합니다.

Transmission.read\_together Transmission.lean 58

이러한 조건 하에서 소스와 공유된 포스트는 그들의 기록에서 시험에 대한 동일한 네 또는 아니오 질문에 답할 수 있습니다.

Transmission.source Transmission.lean 91

전체 네트워크 조건 하에서 단일 공통 소스가 있습니다. 그것은 모든 사건에 존재하며 그 기록은 모든 재판을 구별합니다.

Transmission.channel Transmission.lean 97

그런 소스에는 모든 경로에 공통적으로 가장 가까운 사람이 한 명 있습니다. 그것은 원천에서 다른 장소를 차지하고 똑같이 많은 시험을 구별합니다.

Transmission.combined Transmission.lean 104

두 개의 논증을 하나의 네트워크로 가져오면 고유한 공통 소스와 가장 가까운 공유 게시물을 모두 식별합니다.

Transmission.no\_visibility Transmission.lean 111

하류 기록이 모든 실험을 구별하지 못한다면, 우리는 출처가 불가피한 게시물이 할 수 없는 실험을 구별하는 예를 줄 수 있습니다.

## 54

**무한히 많은 사람들의 리스트를 조합하는 것**

일반적인 수학적 방법부터 시작하세요. 한 번에 한 명씩 추가하고 모든 체인 내장 목록이 결합되도록 허용합니다.

Chain.le\_self Chain.lean 26

목록에 있는 모든 사람들은 그 목록에 속해있죠.

Chain.antisym Chain.lean 28

두 목록이 서로 다른 것을 포함한다면, 그들은 같은 사람들을 나열합니다.

Chain.trans Chain.lean 31

목록 A에 있는 모든 사람은 목록 B에 있습니다. 목록 B에 있는 모든 사람은 목록 C에 있습니다. 그러므로 목록 A에 있는 모든 사람은 목록 C에 있습니다.

Chain.member Chain.lean 34

여러 명단에서 나온 사람들을 조합하면 각각의 원래 목록이 결합된 목록에 포함됩니다.

Chain.extend Chain.lean 50

선택된 사람을 추가하면 이미 목록에 있는 모든 사람을 유지합니다.

Chain.compareWith Chain.lean 52

어떤 단계든 한 번에 한 명씩 추가하는 규칙을 충족하는 단계와 비교합니다. 다른 단계는 그 안에 들어가거나 이미 다음 단계를 포함하고 있습니다.

Chain.tight Chain.lean 72

우리가 만든 모든 스테이지는 한 번에 한 사람을 추가하는 규칙을 충족합니다.

Chain.tower Chain.lean 102

지정된 방법으로 자란 리스트를 비교할 수 있습니다. 둘 중 하나는 다른 하나를 포함해야 합니다.

Chain.top Chain.lean 108

누군가가 누락 될 때마다 새로운 사람을 선택하고 중첩 된 목록을 결합 할 수 있습니다. 우리는 결국 모든 사람을 포함시킬 수 있습니다.

Chain.induction Chain.lean 120

속성이 빈 리스트에 대해 유지되고, 어떤 사람을 추가하더라도 살아남으며, 중첩된 리스트를 결합하더라도 생존한다고 가정하자. 그런 다음 모든 사람의 목록에 대해 유지합니다.

## 55

**세 가지 투표 규칙이 함께 얼마나 암시합니까?**

더 많은 '예' 표는 해치지 않을 겁니다. 모든 투표를 뒤집으면 결과를 뒤집을 수 있습니다. 행을 먼저 세고 열을 먼저 세면 모든 정사각형 테이블에서 동일한 답을 얻을 수 있습니다.

Selection.endpoints Selection.lean 31

더 많은 '예' 투표가 해를 끼칠 수 없다면 모든 투표를 뒤집는 것은 결과를 뒤집습니다. 만장일치의 거부는 패배하고 만장일치의 승인은 승리합니다.

Selection.exclusive Selection.lean 36

이 두 가지 규칙에 따르면, 공동 멤버가 없는 두 팀은 각각 제안서를 혼자서 수행할 수 없습니다.

Selection.no\_split Selection.lean 40

세 가지 투표 규칙이 모두 유효하다면, 개별적으로 패한 두 팀은 함께 패합니다.

Selection.chain\_limit Selection.lean 68

어떤 길이의 중첩 된 패배 팀의 사슬을 가져 가라. 세 가지 규칙은 결합 된 팀조차도 패배를 보장합니다.

Selection.single Selection.lean 86

무수히 많은 유권자들이 있더라도, 세 가지 규칙은 누군가가 하나의 투표로 제안을 수행할 수 있도록 보장합니다.

Selection.individual Selection.lean 95

더 많은 '예' 투표가 해를 끼치지 않을 수 있고 모든 투표를 뒤집는 것이 결과를 뒤집을 수 있다고 가정해 봅시다. 한 사람이 혼자 이길 수 있다면, 그 사람이 없으면 제안이 패배해야 합니다.

Selection.identity Selection.lean 106

모든 투표의 결과가 항상 A의 투표와 B의 투표 모두와 일치한다면 A와 B는 같은 사람이어야 한다.

Selection.exactly\_one Selection.lean 109

이 세 가지 규칙이 합쳐지면 결정적인 유권자를 만들어냅니다. 결과는 항상 그 사람의 대답과 일치합니다.

Selection.point\_laws Selection.lean 114

미리 결정하는 유권자를 선택하고 그 사람의 답변을 결과로 삼는 것은 세 가지 규칙을 모두 만족시킵니다.

Selection.as\_point Selection.lean 117

만약 규칙이 모든 투표에서 한 사람의 투표와 일치한다면, 그것은 그 투표를 직접 읽는 것과 같은 기능입니다.

Selection.characterization Selection.lean 122

세 가지 투표 조건이 모두 합쳐진다면 정확히 한 명의 유권자가 있는 것과 같습니다. 그의 투표가 항상 결과를 결정합니다.

Selection.no\_anonymous Selection.lean 132

두 명의 뚜렷한 사람과 함께, 우리는 세 가지 조건을 모두 유지할 수 없으며 또한 두 개의 투표를 교환하면 결과가 결코 바뀌지 않는다고 주장합니다.

## 56

**하나의 규칙을 버리면 무엇이 바뀔 수 있을까?**

세 가지 조건을 작은 예제에서 확인하세요. 그 다음 에 모든 사람 을 함께 돕는 것 과 각 사람 을 개별적 으로 돕는 것 을 따로 물어 보십시오.

Choices.more\_mono Choices.lean 19

이미 3분의 1의 다수가 찬성할 때 한 표 더 찬성하면 손실을 초래할 수 없다.

Choices.more\_dual Choices.lean 25

세 투표 모두 뒤집으면 다수결과도 뒤집어집니다.

Choices.table\_result Choices.lean 33

같은 3인제 정사각형 테이블에서 행 다수를 먼저 얻는 사람은 승리하고 열 다수를 먼저 얻는 사람은 패배합니다.

Choices.without\_exchange Choices.lean 36

3명 중 과반수의 투표는 첫 두 가지 규칙을 충족합니다. 행과 열 규칙이 없으면 한 사람이 결과를 결정할 필요가 없습니다.

Choices.without\_dual Choices.lean 46

찬성 1표로 충분하도록 하자. 더 많은 예 투표는 해를 끼칠 수 없으며 행과 열이 동의하지만 모든 투표를 반전하면 결과가 변경되지 않을 수 있습니다. 한 명의 유권자가 결정할 필요는 없다.

Choices.without\_mono Choices.lean 62

항상 특정 투표의 반대편을 가져 가라. 이것은 역전과 계산 순서를 존중하지만, 더 많은 예 투표는 상처를 줄 수 있습니다. 규칙은 아무도의 투표를 복사하지 않습니다.

Choices.common Choices.lean 82

모두가 함께 성공하는 것이 세 가지 규칙을 따르고 개별 수혜자가 두 개의 분리된 성공적인 팀을 가지고 있지 않다고 가정해 봅시다. 한 사람이 모든 수혜자의 성공을 결정합니다.

Choices. joint\_can\_hide\_backups Choices.lean 99

모두가 함께 성공하는 것이 한 사람에 의존하더라도, 특정 수혜자는 다른 도움을 받을 수 있습니다. "모두 함께"와 "각 사람"을 체크하십시오.

## 57

**우리는 모든 길에서 누구를 만나는가?**

팀이 성공하는 것은 모든 완성된 경로가 팀의 적어도 한 명의 구성원을 충족시킬 때입니다.

Cuts.increasing Cuts.lean 23

일단 팀이 모든 전파 경로를 덮으면, 사람들을 추가하면 모든 경로가 커버됩니다.

Cuts.presence Cuts.lean 28

수신자와 접근 가능한 출처가 주어지면, 그 사람이 모든 경로에 있을 때 정확하게 모든 경로를 다룰 수 있습니다.

Cuts.all\_or\_none Cuts.lean 40

한 팀이 실패하면, 남은 사람들은 성공해야 합니다. 이 조건은 모든 쌍의 경로가 한 사람을 공유하도록 요구하는 것과 같습니다.

Cuts.sole Cuts.lean 61

특정 사람을 제외한 모든 사람들은 다른 메신저와 만나지 않는 경로가 있을 때 같이 실패합니다.

Cuts.exact\_person Cuts.lean 76

팀의 성공은 모든 경로가 그 사람을 만나고 적어도 한 경로가 그 사람을 만 만날 때 특정 사람이 정확히 합류하는지 여부에 달려 있습니다.

Cuts.dual\_point Cuts.lean 89

뿌리를 가진 네트워크에서 뒤로 추적하는 것은 항상 끝납니다. 각 분단의 한 쪽이 성공하는 것은 모든 경로에 누군가가 있고 적어도 한 경로에 있는 유일한 사람이어야만 성공합니다.

Cuts.coincide Cuts.lean 103

노선을 덮는 규칙에 따르면, 각 구역에서 정확히 한 쪽이 성공한다면, 세 가지 투표 조건은 이미 유효합니다.

Cuts.no\_second Cuts.lean 111

만약 한 쪽이 모든 분단에서 성공한다면, 두 명의 다른 사람들이 모든 경로를 혼자 다룰 수 없습니다.

## 58

**도움 을 줄 수 있고 기꺼이 도울 수 있는 사람**

바우처를 사용하는 방법에는 두 가지가 있습니다. 먼저 무엇을 할 수 있고 비용이 얼마인지 지정하십시오. 그런 다음 점수를 매기는 다른 방법 아래에서 선택 사항을 비교합니다.

Gift.singles Gift.lean 23

만약 이름이 점수에 아무런 영향을 미치지 않는다면 한 사람에게만 이익이 되는 두 결과가 동등한 점수를 가져야 합니다.

Gift.strict\_iff Gift.lean 31

모든 단일 수혜자가 동등하게 계산되고 한 사람을 더 돕는 것이 항상 결과를 개선한다고 가정해 봅시다. 대안은 딱 한 사람을 돕는 것보다 두 사람을 돕는 것이 낫습니다.

Gift.capacity Gift.lean 57

투표 규칙에 따르면, 각 사람이 독립적인 백업 팀이 없다면, 정확히 한 명의 참가자가 모든 사람에게 성공을 가져다 줄 수 있고 모든 성공적인 팀에 필요합니다.

Gift.outcome Gift.lean 74

핵심 참여자가 모든 사람에게 혜택을 줄 수 있고 자신의 몫을 포기하는 것을 선택한다면, 다른 사람들이 바로 이득을 얻습니다.

Gift.offered Gift.lean 78

능력과 점수에 대한 이러한 가정 아래, 그들의 이익을 다른 사람들에게 전달할 수 있는 독특한 핵심 인물이 있습니다. 적어도 두 명이 더 혜택을 받으면 결과가 더 좋아집니다.

Gift.still\_more Gift.lean 90

특정 사람에게 추가 포인트를 주는 것은 여전히 모든 현재 수혜자를 유지하고 하나 더 추가하는 것이 결과를 개선한다는 규칙을 유지할 수 있습니다.

Gift.reversal Gift.lean 101

동일한 두 가지 용도에 대해, 자신에게만 추가적인 무게를 부여하는 것은 선호도를 뒤집을 수 있지만, 여전히 각 추가 수혜자에게 가치를 부여할 수 있습니다.

Roster.sample Roster.lean 10

리스트에 충분한 개체들이 있을 때, 주어진 수의 레이블을 각각 다른 개체와 일치시킬 수 있습니다.

Roster.expand Roster.lean 25

만약 우리가 A의 각 사람을 B의 서로 다른 사람과 일대일로 매칭할 수 있다면, B에는 A만큼이나 적어도 그만큼의 사람을 수용할 여유가 있습니다.

Roster.capacity\_of Roster.lean 29

만약 모든 사람이 한정된 좌석에 들어갈 수 있다면, 정확한 수치가 있습니다. 우리는 그 많은 사람들을 나열할 수 있습니다. 그 이상은 아닙니다.

Roster.finite\_score Roster.lean 41

어떤 유한한 인구에 대한 점수는 이름과 보상을 무시하고 한 사람을 더 돕는 동시에 이전의 모든 수혜자를 유지하는 것입니다.

Roster.test\_case Roster.lean 81

세 명에게 동일한 바우처 사용 옵션을 제공하십시오. 추가 수신자를 평가하는 두 가지 방법은 여전히 바우처를 포기하는 것에 대해 동의하지 않을 수 있습니다.

## 59

**메시지의 타이밍과 발신자의 수명**

두 실험은 동일한 초기 입력값과 다른 후기 답변을 가지고 있습니다. 피할 수 없는 지점에서 그 사람은 살아 있는 동안 직접 말해야 합니다.

History.view\_iff History.lean 54

두 레코드가 일치하는 시기는 그 시점의 모든 순간이나 그 이전 시점까지입니다.

History.causal History.lean 62

각 시간까지의 입력들이 그 시간까지의 결과를 결정한다면, 전체 입력 역사는 전체 결과를 결정한다.

History.lost\_signal History.lean 68

살아있는 사람이 직접 말하는 곳에선 그 사람이 죽은 순간 어떤 메시지도 나오지 않습니다.

History.silent History.lean 74

이전 기록이 일치한다고 가정해 봅시다. 그 사람은 그 후의 기간 내내 죽은 채로 남아 있고 아무도 그 대신 메시지를 보낼 수 없습니다. 포스트의 기록은 여전히 두 재판에서 일치합니다.

History.living\_window History.lean 85

만약 이전의 입력들이 일치하지만 새로운 응답들이 다르다면, 그리고 그 차이가 살아있는 사람만이 직접 말할 수 있는 게시물을 통해서 이루어져야 한다면, 그 사람은 그 사이에 적어도 한 순간 동안 살아 있었습니다.

History.actual\_again History.lean 94

확인된 죽음과 같은 사람이 살아 있는 후의 순간을 연결해 보세요. 이것은 죽음 이후의 삶의 순서를 보여줍니다.

History.same\_bearer History.lean 101

완전한 네트워크 조건 하에서, 같은 피할 수 없는 사람이 정말로 죽었다고 가정해 봅시다. 개인 연설의 조건을 충족하는 새로운 답변은 그 사람이 주어진 간격 내에 다시 살아 있었다는 것을 암시합니다.

History.next\_slot History.lean 110

만약 시간 범위가 단지 다음 간격으로 줄어들면, 해당 활동은 그 간격에서 이루어집니다.

History.fresh\_origin History.lean 117

계류 지점이 이유 없이 변하거나 미래를 볼 수 없는 네트워크에서 새로운 응답의 차이는 원천에서 새로운 차이를 반영해야합니다.

## 60

**미리 녹음된 답변과 실시간 답변 테스트**

터미널은 단지 하나의 릴레이 기둥에 연결됩니다. 배선을 바꾸면 출력이 변하지 않을 수 있습니다. 그래서 기록만으로도 잘못된 사람을 피할 수 없도록 할 수 있습니다.

Relay.src Relay.lean 34

릴레이 실험의 전선으로 모든 지점은 다른 지점에 의존하지 않는 동일한 소스로 이어집니다.

Relay.graph Relay.lean 43

이 배선은 세 가지 조건을 충족합니다. 뒤쪽으로 끝을 추적하면, 가지들이 다시 연결될 수 있고 전체 다이어그램이 연결됩니다.

Relay.gate Relay.lean 52

터미널에 연결된 메신저는 모든 완전한 경로에 있습니다.

Relay.short Relay.lean 63

각 터미널에 대해 우리는 단지 세 점으로 완전한 경로를 제공 할 수 있습니다. 터미널, 그것에 연결된 사람 및 소스.

Relay.unique\_gate Relay.lean 69

가장 짧은 길을 따라가세요. 터미널에 연결된 메신저를 제외한 메신저는 모든 노선에 존재할 수 없습니다.

Relay.first Relay.lean 77

이 메신저는 소스에 가장 가까운 일반적인 메신저입니다.

Relay.signal Relay.lean 91

선택한 시간에 신호를 보내고 신호 레코드는 두 입력 값을 구별합니다.

Relay.echo Relay.lean 96

수신이 발송보다 앞당겨질 수 없고 두 개의 발송 로그가 주어진 시간까지 동의한다면, 배달이 지연되면 이전 차이가 생기지 않습니다.

Relay.causalPast Relay.lean 106

메시지가 수신 시 또는 수신 전에 전송될 때, 이 릴레이 실험은 존재하기 전에 어떤 입력도 사용하지 않습니다.

Relay.laws Relay.lean 117

전송이 수신에 앞서거나 동시에 발생하면, 릴레이 실험은 여기에 나열된 모든 네트워크 조건을 충족합니다.

## 61

**시간 차이 는 우리 의 판단 에 어떤 영향 을 미치는가?**

사망하기 전의 생명에 대해 간격 0을 사용하고 사망에 대해 간격 1을 사용하십시오. 2 간격에서만 수신된 메시지의 설명을 비교합니다.

Relay.original Relay.lean 128

실험의 원천은 모든 경우에 존재하며 그 기록은 모든 경우를 구별합니다.

Relay.channel Relay.lean 131

피할 수 없는 포스트는 소스에서 다른 지점을 차지하고 모든 사례를 구별하기에 충분한 정보를 전달합니다.

Relay.chosen\_iff Relay.lean 135

사람은 연결이 실제로 그 사람을 통과하는 경우에만 우리가 찾는 첫 번째 피할 수없는 중개자입니다.

Relay.timing Relay.lean 141

이 실험에서 새로운 응답은 원래의 절단 후 새로운 기한에 의해 수신 전송을 요구합니다. 이 조건들도 충분합니다.

Relay.involved Relay.lean 170

모든 인간 포스트는 동시에 출력을 제공합니다. 그러므로 살아있는 사람만이 말할 수 있도록 요구하는 것은 그들이 보낼 때 이 모든 사람들이 살아있도록 요구하는 것과 같습니다.

Cases.died Cases.lean 26

두 달력 모두에서 우리가 선택한 사람은 살아있었고 첫날에는 죽었습니다.

Cases.recovered Cases.lean 30

이 달력에서 나중에 다시 살아나기 위한 스위치는 선택된 사람이 다시 살지 여부를 정확히 결정합니다.

Cases.still Cases.lean 39

생명으로 돌아갈 수 없는 달력에서, 그 사람은 첫 날부터 죽은 채로 남아있다.

Cases.old Cases.lean 57

미리 만들어진 녹음은 그 사람이 나중에 다시 살거나 영원히 죽은 채로 남을 수 있게 해준다. 두 경우 모두 실험에 맞는다.

Cases.newTrial Cases.lean 62

그 사람이 다시 살아서 새로운 대답을 할 수 있는 대안 또한 모든 조건을 충족합니다.

Cases.late\_but\_old Cases.lean 67

이전 기록을 전달하는 데 지연이 없다면 동일한 이전 기록을 따라 다른 답변이 나오는 의미에서 새로운 응답이 됩니다.

## 62

**미리 선택한 스크립트는 어떻게 작동합니까?**

처음에 번호를 보내세요. 자동 시스템이 그것을 사용하여 답변을 선택합니다. 이 구조는 모든 검색 테이블을 허용하고 실제 세계의 실현 가능성을 열어두고 있습니다.

Archive.coding Archive.lean 38

모든 공공 기록에 공통 형식의 표시를 붙이면 어떤 내용이 원래 같았는지 알 수 있습니다.

Archive.key\_read Archive.lean 42

실험마다 고유 번호를 쓰면 번호를 한 번만 읽어도 서로 다른 실험을 구별할 수 있습니다.

Archive.read Archive.lean 47

만약 공공 기록이 처음부터 분리되어 있었다면, 같은 출판 형식을 적용하면 분리되어 있습니다.

Archive.key\_iff Archive.lean 51

이 구조에서 두 개의 다른 시험은 숫자가 전송되기 전에 소스 또는 키 포스트에서 동일한 역사를 가질 수 있습니다.

Archive.causal\_iff Archive.lean 67

우리는 미래의 정보를 이용하지 않고도 모든 기록을 제때 발표할 수 있습니다. 숫자가 도착하기 전에 정확히 다른 실험이 동일한 결과물을 가지고 있을 때 말이죠.

Archive.laws Archive.lean 89

실험이 서로 다른 기록을 가지고 있고 숫자가 도착하기 전에 차이가 없을 때, 우리의 시스템은 네트워크의 모든 요구 사항을 충족합니다.

Archive.role Archive.lean 99

미리 정해진 시스템은 여전히 유효한 공통 소스를 가지고 있으며 모든 구별 정보를 전달하는 피할 수 없는 게시물을 가지고 있습니다.

Archive.active Archive.lean 105

숫자가 전달될 때 모든 사람이 살아 있는 한, 나중에 자동으로 발행하는 것은 사람들이 살아있을 때만 직접 말하는 규칙을 존중합니다.

Archive.fresh\_iff Archive.lean 112

올바른 시간 순서로, 새로운 차이는 원래의 절단 후 숫자가 나올 때 정확히 나타납니다. 그리고 공공 기록은 새로운 기한에 따라 다릅니다.

## 63

**얼마나 긴 공공 기록이 필요합니까?**

대본이 언제 선택되었는지에 대한 독립적인 제한이 없다면, 우리는 모든 공공 메시지를 정확히 동일하게 유지하면서도 인생에 대한 반대 결과를 줄 수 있습니다.

Archive.recordable Archive.lean 147

모든 재판이 명백한 공개 기록을 가지고 있다고 가정해 봅시다. 만약 우리가 처음에 숫자를 지정한다면, 우리는 그 정확한 기록을 전달할 수 있습니다. 그 사람이 나중에 살아나든 안나든 말이죠.

Archive.no\_public\_test Archive.lean 155

사전에 대본을 선택하도록 허용하고 어떤 길이의 공공 기록이라도 두 개의 상반된 삶의 달력에 맞을 수 있습니다. 둘 다 네트워크 검사를 통과했습니다.

Archive.compatible\_live Archive.lean 163

나중에만 갈라지는 일부 기록은 또한 생명으로 돌아온 사람으로부터 올 수 있으며 현장에서 답변합니다. 이들은 진정으로 새로운 답변의 조건을 충족합니다.

Archive.remove\_duplicates Archive.lean 171

동일한 공공 레코드를 단일 출력으로 처리합니다. 모든 원본의 재판은 여전히 완전한 기록을 복구할 수 있습니다.

Archive.nobody Archive.lean 184

두 사람의 이야기 중 하나는 한 사람이 죽고 죽은 채로 남는 반면 다른 한 사람은 살아 남는 이야기입니다. 아무도 죽음 후에 다시 살지 않습니다.

Archive.stronger\_target Archive.lean 194

우리 가 사전 의 계획 을 허용 한다면, 특정 한 개인적 경로 를 따르는 기록 이라도, 어떤 사람 이 죽은 후 다시 살아야 한다는 것 보다 더 강력 한 주장 을 보장 할 수 없다.

Archive.existence\_only Archive.lean 202

만약 어떤 주장이 적어도 한 사람이 죽음 후에 다시 살아야 한다고 한다면, 무언가의 존재만으로도 모든 비공용 영역과 모든 삶의 달력을 통해 그것을 확립할 수 없습니다.

Archive.both\_signs Archive.lean 209

같은 nonempty 도메인에서 우리는 누군가가 죽은 후 다시 살거나 아무도 그렇게하지 않도록 조정할 수 있습니다.

Archive.all\_logs Archive.lean 217

스크립트와 무한한 검색 테이블의 사전 선택을 허용하면 모든 공공 기록은 인생에 대해 반대되는 결과를 허용합니다. 반복된 기록도 포함됩니다.

## 64

**같은 메시지가 무엇을 배제할 수 있습니까?**

공공기록을 수정하는 것은 모든 지점에서 완전한 기록을 수정하는 것과 다릅니다. 심지어 후자는 나중에 불안한 삶을 남길 수 있습니다.

Cases.fresh Cases.lean 70

현장 응답의 예는 동일한 이전 기록과 두 번째 날에 다른 새로운 응답의 요구 사항을 충족합니다.

Cases.same\_visible\_history Cases.lean 73

이전 녹음과 현장 응답은 동일한 배선을 사용하여 모든 공공 터미널에서 항상 동일한 기록을 제공 할 수 있습니다.

Cases.output\_is\_sensitive Cases.lean 79

두 가지 다른 입력을 정확하게 반영하는 답변도 미리 기록되었을 수 있습니다.

Cases.both Cases.lean 86

네트워크의 이름, 경로 및 모든 메시지를 수정합니다. 우리는 여전히 사람이 다시 살고있는 한 달력과 사람이 결코하지 않는 한 달력을 가지고 있습니다.

Cases.even\_identified Cases.lean 94

같은 사람이 소스와 메신저의 역할을 수행하더라도, 이전 기록은 여전히 두 가지 결과를 평생 동안 허용합니다.

Cases.strong\_independence Cases.lean 100

이러한 모든 구조적 조건과 함께 확인된 사망은 나중에 생명을 되찾거나 생명을 잃는 것을 보장하지 않습니다.

Cases.stronger Cases.lean 108

만약 더 강력한 주장이 선택된 사람이 죽음 후에 다시 살아야 한다고 한다면, 이 실험들이 공유하는 조건들은 더 강력한 주장을 보장할 수 없습니다.

Cases.from\_existence Cases.lean 113

이 모델에서 비공백 도메인의 단순한 사실은 더 강력한 실험 조건조차도 확립하지 못하는 주장을 확실히 확립할 수 없습니다.

Cases.next\_life Cases.lean 120

이 사람만이 게시물에서 직접 말할 수 있다고 가정하면, 그 사람은 첫 번째 날에 죽었고 두 번째 날에는 진정으로 새로운 답장이 나타납니다. 그 사람은 둘째 날에 살아있다.

## 65

**어느 날에 그 사람이 처음으로 다시 살아납니까?**

한 사람이 두 개의 역할을 수행하고 서로 다른 배선 하에서 동일한 레코드를 분리하여 자동 응답을 테스트하십시오. 그 날짜는 여전히 두 제한에 대한 증거가 필요합니다.

Cases.realized Cases.lean 128

우리는 위의 조건부 인수의 구체적인 수학적 예제를 써낼 수 있습니다. 그 전제는 서로 맞아 떨어진다.

Cases.machine Cases.lean 131

그 사람이 죽고 나서 기계가 대답하도록 허용하고 나중에 정말로 새로운 답변이 그 사람이 다시 살아있다는 것을 보장하지 않습니다.

Cases.no\_identification Cases.lean 139

전체 실험, 죽음 그리고 나중에 새로운 답변을 유지하세요. 한 사람이 출처와 포스트를 모두 채울 수 있고, 두 사람이 따로 채울 수 있습니다.

Cases. same\_records\_different\_gate Cases.lean 148

모든 지점에서 메시지를 보관하고 전선만 바꿔라. 다른 사람이 모든 경로가 통과해야하는 사람이 될 수 있습니다.

Calendar.unique\_time Calendar.lean 19

한 사람이 죽고, 두 개의 다른 날짜가 모두 부활의 첫날이 될 수 없습니다.

Calendar.interval Calendar.lean 22

주어진 날 첫 번째 복귀를 확정하기 위해 중간 기간의 생명을 배제하고 그 날까지의 생명을 확인합니다. 이것들도 함께 충분합니다.

Calendar.third\_iff Calendar.lean 34

죽은 날을 첫째 날로 셉니다. 세 번째 날에 처음 돌아온다는 것은 정확히 그 사람이 두 번째 날에 여전히 죽고 세 번째 날에 살아 있다는 것을 의미합니다.

Calendar.date Calendar.lean 48

만약 그 사람이 그 기간의 모든 앞날에 사망하고 그 사람이 검증되어야 하는 새로운 응답이 마감일에 확인된다면, 우리는 첫날의 부활을 알아낼 수 있습니다.

Calendar.inclusive Calendar.lean 56

사망, 2일째 계속된 생의 부재, 3일째 새로운 답변, 그리고 개인 답변을 요구하는 규칙을 하나의 네트워크로 합쳐보세요. 우리는 3일째에 첫 귀환을 받고 사후의 삶을 경험합니다.

## 66

**신선한 답변은 하루를 얼마나 정확하게 핀 다운합니까?**

답은 고정하고 삶의 달력만 바꾸세요. 반드시 '살아있다'라고 써야 하는 항목과 빈 상태로 남아 있을 수 있는 항목을 찾아보세요.

Calendar.dies Calendar.lean 73

이 달력에서 1일 이후에 어떤 반환 날짜를 선택하든 1일은 죽은 사람의 정의에 부합합니다.

Calendar.when Calendar.lean 76

주어진 날로부터 생명이 재개되고 계속되는 달력에서는, 그 날은 정말로 생명으로 돌아온 첫날입니다.

Calendar.test\_at Calendar.lean 84

만약 사람이 보내는 시간에 돌아가고, 받는 시간에 보내면, 죽음, 개인적인 말, 그리고 전송이 모두 이런 종류의 실험의 조건을 충족시킬 수 있습니다.

Calendar.any\_time Calendar.lean 91

새 응답과 모든 전송 데이터를 고정합니다. 첫 번째 부활은 1일 이후 어느 날에도 일어날 수 있습니다. 응답의 날까지 말이죠.

Calendar.fixed\_data Calendar.lean 98

세 번째 날에 동일한 답변은 두 번째 날의 반환과 세 번째 날의 첫 번째 반환에 모두 적합합니다.

Calendar.actual\_third Calendar.lean 106

한 가지 구체적인 예는 첫날 사망, 두 번째 날에는 생명이 없으며, 세 번째 날에는 새로운 응답이 있고 그 날 첫 번째 반환입니다. 이 조건들은 함께 유지될 수 있습니다.

Coverage.sound Coverage.lean 26

"사람은 살아 있을 때만 말을 할 수 있다"는 말은 개인의 말의 모든 순간이 삶의 순간으로 간주되는 것을 요구합니다.

Coverage.range Coverage.lean 31

살아있는 것으로 알려진 시간들과 가능한 삶의 범위를 감안할 때, 허용된 달력은 정확히 그 경계 사이에 있으며, 매일의 개인적인 말을 포함합니다.

Coverage.extremes Coverage.lean 38

조건이 해답을 가지고 있을 때, 가능한 가장 작은 세트와 가장 큰 세트의 살아있는 날들은 유효한 달력을 제공합니다.

Coverage.complete Coverage.lean 47

우리가 지정한 날짜에 상관없이, 필요한 주들이 허용된 모든 달력을 지키는지 확인하려면 두 가지 극단적인 달력만 확인해야 합니다.

## 67

**우리 는 활동 기록 을 얼마나 확장 할 수 있는가?**

모든 간격에 대해 묻는 것과 여러 번 또는 무한히 여러 번 묻는 것을 비교해보세요.

Coverage.forced Coverage.lean 57

삶에 대한 다른 법이 없기 때문에, 하루는 정확히 존재하는 기록이나 확인된 개인적인 연설이 요구되는 삶의 하루가 될 것을 보장합니다.

Coverage.excluded Coverage.lean 61

제약 조건이 합쳐지면, 그 사람은 주어진 날에 정확히 죽어야 합니다. 허용된 삶의 범위가 그것을 배제할 때 말이죠.

Coverage.after\_iff Coverage.lean 65

주어진 날 이후에 적어도 한 번이라도 생명을 보장하기 위해서는, 기록이나 개인적인 연설은 적어도 한 번의 후일을 삶의 날로 강요해야 합니다.

Coverage.finite\_limit Coverage.lean 74

만약 독립적인 보증과 개인 메시지가 유한한 날짜에 멈춘다면, 우리는 항상 나중에 생이 없는 날을 추가할 수 있습니다. 영원히 계속되는 삶은 증명되지 않은 채로 남아 있습니다.

Sequence.earlier Sequence.lean 15

두 재판의 초기 기록이 전체적으로 일치할 때, 우리는 경계를 이전으로 옮길 수 있습니다. 그리고 응답의 차이는 여전히 남아 있습니다.

Sequence.forever Sequence.lean 21

죽음, 다음날 계속되는 삶의 부재, 요구되는 개인적인 역할과 3일 이후 매일 새로운 답변은 3일 이후 매일 계속되는 삶을 확립하기에 충분합니다.

Sequence.past Sequence.lean 46

각각의 실험에서 주어진 시간에 하나의 신호만 보내는 시스템은 모든 순간에 이미 사용할 수 있는 정보에 전적으로 작동할 수 있습니다.

Sequence.laws Sequence.lean 53

모든 시험이 서로 다른 신호 시간을 가지고 있다면, 이 단일 신호 배치는 네트워크 조건을 충족합니다.

Sequence.base Sequence.lean 67

실험당 하나의 신호만 있다면, 우리는 공통의 소스를 가질 수 있고 모든 정보를 전달하는 불가피한 포스트를 가질 수 있습니다.

## 68

**답의 연속적인 흐름과 연속적인 삶**

3일째부터 매일 테스트를 하면 시간적 측면에서 가장 확실한 보증을 얻을 수 있습니다. 그 사람을 알아내기 위해서는 여전히 두 개의 서로 겹치는 허가 기록이 필요합니다.

Sequence.voice Sequence.lean 74

이러한 시험은 개인 연설 규칙에 부합합니다. 만약 모든 연설자가 그 사람이 말할 수 있는 모든 순간에 살아있다면요.

Sequence.ask Sequence.lean 84

이전 신호를 가진 시도를 나중 신호를 가진 하나와 비교합니다. 우리는 이전 신호가 꺼지면 새로운 차이를 감지 할 수 있습니다.

Sequence.repeated Sequence.lean 100

3일부터 매일 신호가 가능하도록 실험을 준비하세요. 그러면 우리는 매일 새로운 응답을 테스트 할 수 있습니다.

Sequence.achieved Sequence.lean 106

우리는 첫날 사망, 두 번째 날 생명 없는 모든 네트워크 조건에 부합하는 구체적인 예를 제시하고 세 번째 날부터 매일 새로운 응답을 테스트합니다.

Sequence.intermittence Sequence.lean 120

심지어 무한히 많은 유효한 새로운 답변 날짜 3, 5, 7 등은 사이에 생명이없는 하루를위한 공간을 남깁니다.

Identification.utterance Identification.lean 20

실험이 단 한 번의 간격으로 차이가 났고 동일한 이전 기록이 다른 새로운 응답으로 자리를 잡았을 때, 피할 수 없는 우편은 실제로 적어도 한 번의 실험에서 그 간격에서 무언가를 전송합니다.

Identification. earlier\_source Identification.lean 38

이 결정적 네트워크에서 이전 레코드가 네트워크 전체에서 일치하는지 확인하는 것은 일반적인 소스에서 이전 레코드만 확인하는 것과 같습니다.

Identification.listed Identification.lean 46

목록에 있는 사람들만 메시지를 보낼 수 있다면, 새로운 응답의 간격에서 피할 수 없는 위치에 있는 사람은 목록에 있어야 합니다.

Identification.identify Identification.lean 54

두 개의 간격으로 새로운 답을 얻습니다. 만약 같은 사람이 같은 직책을 계속 맡고 있고 두 명 명단 모두에서 한 명의 후보자가 있다면 그 사람을 식별할 수 있습니다.

## 69

**어떻게 두 가지 검사가 B를 식별 할 수 있습니까?**

사람을 식별하기위한 일반적인 주장 후에 3 개의 고정 후보를 하나씩 확인하십시오. 목록은 누가 자격이 있는지 알려줍니다. 아직 누가 행동했는지 확인해야 합니다.

Identification.named\_date Identification.lean 63

네트워크와 두 개의 답변을 사용하여 공통 포스트와 그것을 보유하고있는 사람을 식별하십시오. 확인된 사망, 2 일 생명이 없음 및 3 일 첫 번째 반환을 확립하기위한 개인 연설 규칙을 추가하십시오.

Identification. named\_series Identification.lean 81

또한 세 번째 날부터 매 간격마다 새로운 응답에 대한 테스트를 요구합니다. 그렇다면 두 목록에 의해 식별 된 동일한 사람에 대한 지속적인 삶이 따릅니다.

Lists.overlap Lists.lean 38

오직 B만이 두 시간 간격의 자격이 있는 사람들의 목록에 있을 수 있습니다.

Lists.not\_single Lists.lean 41

각 목록에는 두 명의 다른 자격이 있는 사람들이 있습니다. 두 명단 모두 단독으로 한 명의 후보자를 식별할 수 없습니다.

Lists.past Lists.lean 46

3인 실험은 나중에 들어오는 정보를 절대 사용하지 않습니다.

Lists.laws Lists.lean 56

세 사람을 위한 이 특정 배선 다이어그램은 전송을 위한 모든 조건을 충족합니다.

Lists.pin Lists.lean 69

이 장치에서, 인간 포스트가 신호를 보낼 때마다, 배선으로 B의 포스트와 그 시험에 할당된 시간을 식별합니다.

Lists.access Lists.lean 79

장치의 모든 개인 출력은 발생시 적격 요구 사항을 충족합니다.

Lists.personal Lists.lean 84

B가 책임질 때, 장치의 모든 출력은 책임자가 살아있는 동안 발생합니다.

Lists.before Lists.lean 89

예제에서 B는 이전에 살아 있었고, 첫날에는 죽었고, 두 번째 날에도 여전히 죽었습니다.

## 70

**시간의 이전 정의에 대한 반사 예로서 차례로 사용함**

세 사람의 예제를 먼저 살펴보고, 그 다음에는 삶의 달력을 이전 책과 비교해 보세요. 비교는 이전 해석을 개별적으로 가져옵니다.

Lists.repeated Lists.lean 92

3일 이후의 모든 기간 동안 우리는 그 시점까지 동일한 역사와 그 후의 다른 답변을 가진 두 개의 재판을 찾을 수 있습니다.

Lists.realized Lists.lean 110

우리가 만든 예제에서, 우리는 독특한 첫 번째 불가피한 게시물을 찾아내고 B를 그 소유자로 식별합니다. 우리는 B가 3일째에 다시 살아났고 4일째에 계속 살아있다는 것을 알아냈습니다.

Lists.continued Lists.lean 116

동일한 3인 실험은 또한 매일 테스트를 계속할 수 있는 조건을 충족시킵니다. 3 일 부터 계속 된 생명 을 확립 한다.

Lists.relay Lists.lean 124

A와 C가 번갈아 가도록 하죠. 살아있는, 권한 있는 사람은 여전히 모든 메시지를 보내지만 B는 계속 죽은 상태로 남아있을 수 있습니다.

Comparison.exact17 Comparison.lean 28

이전 책에서 채택된 내용에 따르면, 17번 항목은 인간의 본성에 따라 3일째 생을 되찾는 것과 같습니다.

Comparison.transport17 Comparison.lean 36

우리가 그 사람과 사망 날짜를 정확히 일치시킨다면, 이전 책에서 17번째 항목과 새 달력에서 3일째로 돌아온 첫 번째 항목은 서로 연관됩니다.

Comparison.pattern17 Comparison.lean 41

이전 책은 이미 생명을 계속하기 위해 필요했습니다. 17항이 성립되면 죽음 이후의 모든 날의 상태가 결정됩니다.

Comparison.projection Comparison.lean 56

죽은 날부터 생애의 달력만 비교해 보십시오. 항목 17에 맞는 모든 달력은 또한 31 개의 항목이 모두 유지되는 이전 책의 예제에도 맞을 수 있습니다. 이 결과는 단지 그 열에 관한 것입니다.

Comparison.instantiates Comparison.lean 68

세 번째 날부터 계속된 삶을 가진 예는 31개의 항목을 모두 충족하는 이전 책의 모델의 시간 열과 일치합니다.

## 71

**이전 부문의 17 항목과 비교**

죽음의 날부터 생명의 달력 만 확인하십시오. 우리는 여전히 이전 책의 다른 조건을 별도로 공급해야합니다.

Comparison.never Comparison.lean 73

다시 살아나지 않는 달력은 이전 책 17번 항목에 맞지 않습니다.

Comparison.old\_independent Comparison.lean 77

같은 녹음된 메시지와 사람은 두 개의 캘린더에 들어갈 수 있습니다. 하나는 이전 예제의 시간 열과 일치합니다. 다른 쪽은 17번 항목에도 실패합니다.

Comparison. fresh\_independent Comparison.lean 87

새로운 대답 과 죽음 이후 의 실제적 인 부활 이 확립 된 경우 에도, 첫 번째 날짜 는 달라질 수 있다. 한 달력 은 이전 시간 조건 을 충족 하고 다른 달력 은 그렇지 않다.

Comparison.alternative Comparison.lean 102

일단 우리가 사람과 시간을 일치시키면 두 번째 날에 생명의 부재를 확인하고 세 번째 날에는 새로운 개인 답장을합니다. 17번 항목은 이전 읽기 아래에 따라 다음과 같습니다.

Comparison.nonvacuous Comparison.lean 111

유효한 데이터 집합은 실제로 이러한 추가 요구 사항을 모두 충족합니다. 결론은 조건들 사이에 모순이 없는 채로 유효합니다.

Comparison.complete\_time Comparison.lean 121

매일 새로운 답변과 다른 요구 사항이 있으면 달력은 이전 모델에 완전히 맞을 수 있습니다. 이전 예는 여전히 다른 열을 공급합니다.

Comparison.gaps\_matter Comparison.lean 132

세 번째 날에 첫 번째 반환이 있더라도 답변의 교대 일 사이에 간격이있는 달력은 연속성의 이전 요구 사항을 실패합니다. 17항 전체 읽기에는 맞지 않습니다.

Comparison.read\_day Comparison.lean 143

원하는 시작일과 사람을 선택하십시오. 달력 사이의 진정한 일치로, 우리는 그들을 가로질러 첫 번째 반환에 대한 주장을 확인할 수 있습니다.

## 72

**무언가가 존재한다는 가정으로 돌아가기**

비어있지 않은 모든 영역에서 우리는 다른 수학적 조건이 달력을 자유로울 경우 두 개의 반대되는 삶의 달력을 채울 수 있습니다.

Comparison.named\_route Comparison.lean 150

우리는 어떤 역할이 결정적인지를 열어 둡니다. 네트워크, 자격 요건의 두 목록 및 새로운 응답에서 우리는 누가 작업을 수행하고 첫 번째 회복이 세 번째 날에 발생한다는 것을 파생합니다. 이 사람을 이전 권의 사람과 동일시하는 것은 별도의 논쟁이 필요합니다.

Comparison.three\_people Comparison.lean 161

3명의 사람을 가진 예제는 이전 권의 항목 17과 일치하는 달력을 제공합니다. 날짜가 줄지어 서 있습니다. 우리는 아직 실험에 참여한 사람이 역사적 예수라는 것을 확인하지 못하고 있다.

Comparison.no\_name\_rescues Comparison.lean 171

죽음 후 에 다시 살아 있는 사람 이 없 는 예 를 보면, 그 후 에 이름 과 날짜 를 자유자재 로 선택 하는 것 도 제 17항 과 일치 할 수 없다.

Comparison.necessary\_part Comparison.lean 186

사람의 죽음과 삶의 달력이 이전 권의 완전한 모델에 맞는다면, 그 모델의 항목 17에도 맞는다.

Comparison.arbitrary\_name Comparison.lean 197

어떤 후보를 선택하세요. 우리는 두 달력을 두 번째 날까지 일치시킬 수 있습니다. 그 후, 하나는 완전한 이전 예제의 시간 열과 일치하고 다른 하나는 모든 사람에게 항목 17을 실패합니다.

Comparison.free\_background Comparison.lean 216

비어있는 예와 함께 추가적인 배경이 있으면 삶의 달력이 자유로울 것입니다. 여전히 두 개의 반대되는 완성도를 허용합니다.

Comparison. from\_bare\_existence Comparison.lean 224

비어있지 않은 도메인은 17항의 요구와 같이 누군가가 죽고 돌아온다는 것을 보장하지도 않고 이전 예에 완전히 맞는 달력을 배제하지도 않습니다.

쪽 · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[존재의 내적 구조](book-3-1.md#1)

[독서 가이드](README.md) · [함께 읽기 (5)](lessons.md) · [성경 구절 (66)](scripture.md) · [성경 질문 (265)](questions.md) · [전제 (144)](premises.md) · [결론 (49)](claims.md)
