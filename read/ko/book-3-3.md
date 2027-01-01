# Credo · 3 · 존재의 내적 구조 · 81–92

[독서 가이드](README.md) · [함께 읽기 (5)](lessons.md) · [성경 구절 (66)](scripture.md) · [성경 질문 (265)](questions.md) · [전제 (144)](premises.md) · [결론 (49)](claims.md)

한국어 · [English](../en/book-3-3.md) · [简体中文](../zh-Hans/book-3-3.md) · [언어 색인](../../LANGUAGES.md)

> 이 번역에는 기계 번역이 포함되어 있어 오류가 있을 수 있습니다. 다른 사람에게 가르치거나 나누기 전에 원문과 대조해 주세요. 영어로 표시되는 부분에는 EN 표시가 있습니다.

원서와 같은 쪽 번호를 사용합니다. 그림과 수식, 실험은 원서와 대조해 보세요.

쪽 · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[81](#81) · [82](#82) · [83](#83) · [84](#84) · [85](#85) · [86](#86) · [87](#87) · [88](#88) · [89](#89) · [90](#90) · [91](#91) · [92](#92)

## 81

**불가능한 샘플 배제**

충분히 강한 전제는 만나기가 불가능할 수 있습니다. 또한 적어도 하나의 기계가 이러한 판독값을 생성할 수 있는지 확인합니다.

Evidence.sample\_of\_pattern Evidence.lean 11

회복 후에도 영원히 '예'로 남아 있는 완전한 달력을 선택하세요. 시작부터 모든 유한 부분은 해당 관찰 요구 사항을 충족합니다.

Evidence.possible Evidence.lean 14

양수 k와 m의 경우 샘플을 허용하는 가장 작은 묶음은 k 더하기 m와 2의 작은 값이다.

Evidence.useful Evidence.lean 28

샘플이 가능하고 영구적 인 회수를 보장하기 위해, 결합은 적어도 k 더하기 2이고 k 더하기 m보다 엄격하게 작아야합니다.

Evidence.least\_days Evidence.lean 33

알려진 상단계 n이 적어도 k 더하기 2라고 가정해 봅시다. 가장 짧은 '예' 답은 정확히 n 빼기 k 더하기 1일입니다.

Evidence.every\_cut Evidence.lean 48

얼마나 많은 '예' 답이 연속적으로 나오더라도, k+m 상태가 허용되는 한 우리는 여전히 보증에 대한 반사례가 있습니다.

Evidence.four Evidence.lean 53

4개 주가 있으면 찬성의 2일과 3일 운영 모두 가능합니다. 오직 더 긴 것만이 영구성을 보장합니다.

## 82

**우리가 뒤로 실행할 수있는 정수 시계**

시계는 한 걸음마다 하나씩 더합니다. 0을 고정하고 단계와 출발점을 모두 유지합니다. 정체성 기능만 남아 있습니다. 우리는 여전히 시계를 읽는 테스트를 바꿀 수 있습니다.

Shift.reversible Shift.lean 16

정수 선의 각 단계에 1을 더하면 상태가 합쳐지지 않으며 모든 위치에는 선배가 있습니다.

Shift.forwards Shift.lean 19

정수 줄에서 0에서 시작하여 매일 하나씩 더합니다. 그렇다면 하루의 숫자는 도달한 정수와 일치한다.

Shift.unbounded Shift.lean 26

정수 시계는 새로운 상태를 영원히 방문합니다. 어떤 유한한 경계도 도달 가능한 상태를 덮지 않습니다.

Shift.commutant Shift.lean 32

모든 함수는 정수 시계에서 그 자체로 그 단계를 보존하는 모든 함수는 일정한 거리로 전체 선을 이동시킵니다.

Shift.rigid Shift.lean 55

만약 우리가 또한 0을 고정적으로 유지한다면, 시프트조차도 0이어야 합니다. 모든 점은 그 자리에 머무릅니다.

Shift.without\_origin Shift.lean 60

지정된 시작점 없이, 단계들을 보존하는 모든 개명 하에서 변하지 않는 속성은 두 지점에서 동일한 답을 제공합니다.

Shift.template Shift.lean 70

정수 시계와 하나의 고정 테스트는 선택된 길이의 인터럽트를 생성할 수 있고, 그 다음에는 영구적인 '예'를 생성할 수 있습니다.

Shift.alternative Shift.lean 77

또 다른 테스트는 무한한 과거를 통해 마지막 하루의 중단까지 동의하고 다시는 "예"라고 말하지 않습니다.

Shift.any\_horizon Shift.lean 91

관찰의 마지막 날을 선택하십시오. 우리는 항상 그 날을 통해 동의하고 직후 어두워지는 시험으로 전환 할 수 있습니다.

Shift.unforced Shift.lean 103

정수 시계와 시작 지점을 고정합니다. 테스트만 변경하면 0부터 모든 달력을 생성할 수 있습니다.

## 83

**시작에 숨겨진 정보**

동일한 가역 단계와 동일한 고정 테스트를 사용합니다. 이번에는 시작 상태가 초기 판독에서 아직 밝혀지지 않은 스위치를 포함하고 있습니다.

Hidden.orbit Hidden.lean 18

스위치를 포함하는 상태에서는 스텝이 시간만 변경합니다. 스위치는 놓여있다.

Hidden.reversible Hidden.lean 20

완전 상태의 스위치를 포함하더라도, 우리는 여전히 모든 단계를 거슬러 올라갈 수 있습니다.

Hidden.state\_at Hidden.lean 25

스위치를 한 위치에서 시작하세요. 얼마든지 많은 날 후에 우리는 스위치가 변하지 않은 상태에서 해당 날짜에 도달합니다.

Hidden.twin Hidden.lean 33

두 스위치 설정은 중단의 마지막 날을 통해 과거를 통해 동의합니다. 그 후에 하나는 영구적인 예스를 주고 다른 하나는 다시는 예스를 주지 않습니다.

Hidden.both\_gaps Hidden.lean 50

두 출발점 모두 정말로 초기 예와 다음 중단에 맞습니다. 전제는 일관성이 있습니다.

Hidden.two\_outcomes Hidden.lean 54

같은 규칙과 테스트 하에서, 하나의 출발점은 결국 영원히 "예"를 말하지만 다른 하나는 결코 "예"를 말하지 않습니다.

Hidden.same\_full\_state Hidden.lean 61

만약 두 단계의 완전한 상태가 일치한다면, 같은 수의 추가 단계 이후의 판독도 일치합니다.

Hidden.externally\_distinct Hidden.lean 67

어떤 번역도 첫 번째 출발점을 두 번째로 가져가는 동안 매일의 단계와 독서를 둘 다 보존 할 수 없습니다.

## 84

**두 경로를 결합한 상태에서의 하한선**

하나의 달력은 영구적으로 시간에 복구됩니다. 다른 하나는 컷오프를 통해 동의하지만 나중에 일치하지 않습니다. 두 경로에 의해 방문된 모든 구별되는 상태를 함께 계산합니다.

Diverge.mismatch Diverge.lean 16

한 기계에서 두 개의 레코드가 똑같이 시작되면, 이전 어두운 슬롯은 다른 경로에서 나중에 관찰 된 슬롯과 상태를 공유 할 수 없습니다. 초기 슬롯은 다음 판독도 확인합니다.

Diverge.bad\_segment Diverge.lean 34

나중에 실패할 수 있는 경로에서, 0부터 마지막 알려진 '예'를 제외한 모든 상태는 구별되어야 합니다.

Diverge.aligned Diverge.lean 41

경로가 일치하는 시간에 만나거나 실패하는 경로가 너무 빨리 다른 경로의 영구 구간에 합류하면 필요에 따라 갈라질 수 없습니다.

Diverge.apart Diverge.lean 53

영구 회복 경로에 있는 첫 번째 k 더하기 2 상태는 다른 경로에 있는 첫 k 더하기 m 상태와 공유할 수 없습니다.

Diverge.cost Diverge.lean 63

두 개의 분리된 상태 세트를 더합니다. 하나의 기계에는 적어도 두 번 k 더하기 m 더하기 2개의 상태가 있어야 합니다.

## 85

**같은 기계가 두 개의 미래를 수용할 수 있을까요?**

끝점과 시작점 두 개, 그리고 한 세트의 판독으로 같은 선입니다. 적어도 한 번이라도 회복의 징후를 본다는 것은 중요한 일입니다.

Common.offset Common.lean 17

두 개의 포인터가 같은 직선을 따라가도록 하죠. 선두 포인터는 k+m 슬롯에서 시작해서 마지막 슬롯에서 멈춥니다.

Common.persistent Common.lean 27

선도적인 시작 지점에서 우리는 정확히 k개의 어두운 슬롯을 얻는데, 그 다음에는 영구적인 빛을 얻습니다.

Common.early Common.lean 36

마지막 출발점부터는 표본 전체의 첫 번째 경로와 일치할 수 있습니다. 우리가 이미 어느 정도 회복을 관찰한 상태에서 말이죠.

Common.extinguished Common.lean 45

마지막 관찰 후 한 슬롯, 후속 포인터는 다시 "아니오"를 줍니다.

Common.witness Common.lean 53

같은 규칙과 판독에 따라, 이 두 가지 출발점은 실제로 필요한 불일치를 제공합니다.

Common.budget Common.lean 62

두 번 k 더하기 m 더하기 2개의 상태가 있는 선은 두 경로를 모두 가질 수 있습니다.

Common.sharp Common.lean 72

일단 회복을 관찰하면 공유된 기계는 이 불일치를 정확히 생성할 수 있습니다. 적어도 두 번 k 더하기 m 더하기 2개의 상태가 있을 때 말이죠.

Common.against\_known Common.lean 78

우리가 하나의 출발점이 영구적인 회복을 제공하고 상태의 총 수가 불일치에 대한 임계 값 아래로 떨어지는 것을 알고 있다고 가정합니다. 샘플과 일치하는 또 다른 출발점은 전체 달력에도 맞아야합니다.

Common.seven\_or\_eight Common.lean 85

두 번의 관찰 된 네 날 후에 두 번의 아니오 날이 지나면 일곱 개의 공유 상태는 두 미래를 수용 할 수 없습니다. 8개 캔.

## 86

**우리가 아직 단 하나의 회복을 볼 수 없을 때**

m=0을 별도로 처리합니다. 이전 페이지의 구조는 양수 m를 필요로 합니다.

Before.disjoint Before.lean 9

우리가 어떤 회복을 보기도 전에, 다른 경로의 첫 두 슬롯은 또한 영구 경로에 필요한 첫 k 더하기 2 상태를 공유할 수 없습니다.

Before.cost Before.lean 32

두 출발점을 함께 세고. 이 모호성은 적어도 k 더하기 4개의 완전한 상태를 필요로 한다.

Before.on\_time Before.lean 62

추가적인 예에서, 0에서 시작하는 것은 우리를 시간에 맞춰 끝점으로 데려가서 거기서 우리를 남겨줍니다.

Before.waits Before.lean 72

두 번째 포인터는 k+2 슬롯에서 시작해서 먼저 특별한 대기 슬롯으로 이동합니다.

Before.range Before.lean 77

절대 풀리지 않으면 두 번째 포인터는 첫 번째 단계부터 대기 슬롯에 머물러 있습니다.

Before.later Before.lean 87

만약 풀리면 두 번째 포인터는 한 단계 늦게 원래 경로와 연결됩니다.

Before.different Before.lean 98

두 가지 설정은 두번째 포인터에게 더 이상 '예' 답이 없거나 계획보다 하루 늦게 돌아올 수 있도록 합니다.

Before.witness Before.lean 110

양쪽의 불일치의 예는, 하루 늦게 돌아왔고 전혀 돌아가지 않았는데, 그냥 k+4 상태를 사용했습니다.

Before.zero\_boundary Before.lean 139

우리가 어떤 회복을 보기 전에, 불일치를 가진 모델의 정확한 하위 경계는 k+4입니다.

Before.all\_lengths Before.lean 147

첫 번째 새로운 예스 이전에, 하한은 k 플러스 4입니다. 우리가 새로운 예스를 본 후에는 두 번 k 플러스 m 플러스 2가됩니다.

## 87

**이제부터 모든 판독은**

기계는 시작점, 단계, 그리고 그것을 읽는 테스트를 가지고 있습니다. 두 개의 상태가 서로 다른 판독을 내놓으면 구별이 가능합니다.

Observer.suffix Observer.lean 27

n 단계 후에 도달한 상태에서 다시 녹음을 시작합니다. 우리는 n 슬롯부터 원본 기록의 일부를 읽습니다.

Observer.shift Observer.lean 32

주어진 상태에서 한 걸음 물러나서 읽기 시작하세요. 이것은 원래 기록에서 정확히 첫 번째 항목을 떨어뜨립니다.

Observer.preserves Observer.lean 38

단계와 판독을 보존하는 번역은 또한 모든 상태에서 모든 미래의 판독을 보존합니다.

Observer.agreement Observer.lean 44

시작 지점도 일치시키면 번역 전과 후의 전체 달력이 일치합니다.

Observer.route Observer.lean 48

시작과 단계를 보존하는 번역은 양측이 매일 방문하는 완전한 국가와 일치합니다.

Observer.one\_route Observer.lean 52

모든 상태가 처음부터 도달 가능하다면, 한 번역은 시작점, 단계 및 판독을 보존 할 수 있습니다.

Observer.into\_reduced Observer.lean 58

양쪽의 모든 상태가 도달 가능하다고 가정하고, 미래는 수신 쪽의 상태를 구별합니다. 동일 한 기록 은 그 전체 체계 를 포괄 하는 독특 한 번역 을 제공한다.

## 88

**우리가 볼 수 없는 차이점을 어떻게 제거할 수 있을까?**

각 주 (州) 를 그 주 (州) 에서 시작되는 모든 미래 기록으로 대체합니다. 뚜렷한 기록은 우리가 필요로 하는 구별 가능한 상태의 최소한의 수를 제공하지만, 일부 내부 상태는 숨겨져 있을 수 있습니다.

Minimal.reconstruction Minimal.lean 10

두 개의 기계는 모든 불필요한 상태가 제거되어 전체 구조의 고유한 일치가 있을 때 동일한 기록을 제공합니다.

Minimal.path Minimal.lean 34

달력의 나머지 부분을 상태로 가져가세요. n 단계를 거친 후 우리는 슬롯 n에서 시작하는 부분을 갖게 됩니다.

Minimal.actual Minimal.lean 44

남은 부분들로 만들어진 기계가 원래의 달력을 매일 읽어냅니다.

Minimal.reduced Minimal.lean 50

이 부분들 각각은 도달할 수 있고, 어떤 두 개의 다른 부분은 어떤 시점에서 다른 판독을 제공합니다.

Minimal.compress Minimal.lean 62

만약 원본 기계의 모든 상태가 도달 가능하다면, 그것을 기계에 매핑할 수 있는 독특한 방법이 있습니다. 구별할 수 있는 연속만 유지해서 말이죠.

Minimal.tails Minimal.lean 67

축소된 기계는 첫 번째 n 더하기 1의 연속 중 두 개가 일치할 때 최대 n 상태를 갖는다.

Minimal.lower Minimal.lean 74

동일한 캘린더를 생산하는 기계의 도달 가능한 상태의 모든 상한은 축소된 기계의 상태 카운트를 커버해야합니다.

Minimal.exact\_memory Minimal.lean 79

우리는 최대 n개의 상태를 가진 달력을 만들 수 있을까요? 가능한 연속들로 구성된 표준 기계가 그 한도 안에 들어맞는지만 확인하면 됩니다.

Minimal.price Minimal.lean 86

k개의 연속적인 어두운 슬롯과 k개의 긍정적인 슬롯을 영구적으로 복구하려면, 축소된 기계는 정확히 k 더하기 2개의 상태가 필요합니다.

Minimal.invisible Minimal.lean 95

같은 캘린더는 유한한 일련의 단계로부터 또는 새로운 위치를 영원히 방문하는 정수 시계로부터 나올 수 있습니다.

## 89

**달력이 우리에게 주는 정체성의 단서는 무엇일까?**

첫 번째 위치는 이미 독립적으로 확인되었습니다. 두 번째를 찾는데, 제한된 샘플을 테스트하는 것과 누군가 전체 달력에 맞는지 미리 아는 것을 구별합니다.

Identify.source Identify.lean 14

첫 번째 사람에 대한 알려진 일치가 고정되어야 한다면, 두 번째 위치의 출처는 다른 자격을 갖춘 사람이어야 합니다.

Identify.one\_match Identify.lean 19

각 측면에 세 개와 이미 식별 된 첫 번째로, 전체 경기는 다른 두 가지 중 하나 만 자격을 갖출 때 정확히 고유합니다.

Identify.detect Identify.lean 48

각 경로가 관측 임계보다 적은 상태를 사용할 때, 샘플을 통과 한 후보자는 전체 달력에 맞는 고유 한 일치와 동등합니다.

Identify.known\_source Identify.lean 56

우리가 이미 정확히 알고 있는 한 사람이 전체 캘린더에 딱 들어맞는다고 가정해 봅시다. 그리고 두 사람이 합쳐서 의견 불일치를 숨기기에는 너무 적은 상태를 가지고 있다고 가정해 봅시다. 그러면 그 사람만이 샘플을 통과시킬 수 있습니다.

Identify.zero\_known Identify.lean 63

만약 우리가 아직 회복을 보지 못했지만 여전히 정확히 한 사람이 적합하다고 알고 있다면, k+4 상태 이하의 합성 카운트는 샘플에서 그 사람을 식별할 수 있게 해줍니다.

Recognition.fits Recognition.lean 16

두 후보자에게 같은 시스템에서 출발점을 알려주세요. 이제 3인 예에서 2개의 경로에 대한 결합된 경계를 사용할 수 있습니다.

Recognition.distinguishes Recognition.lean 25

서로 다른 두 개의 경로에서 정확히 한 사람이 전체 캘린더에 들어갑니다. 하지만 유한한 표본은 그 사람을 식별할 수 없습니다.

Recognition.sharp Recognition.lean 39

만약 우리가 정확히 한 사람이 전체 기록에 맞는다고 알고 있다면, 유한한 관찰에 의해 식별을 보장하는 정확한 상태는 우리가 이미 첫 번째 회복을 보았는지 여부에 달려 있습니다.

Recognition.demo\_small Recognition.lean 58

이 시연에서 모든 사람의 출발점으로부터의 경로는 최대 4개의 완전한 상태를 방문합니다.

Recognition.demo\_sample Recognition.lean 68

시위에 참여한 다른 두 사람 중 한 명만이 처음 두 날에는 아니요를, 세 번째 날부터 다섯 번째 날까지는 네라고 답합니다.

Recognition. demo\_identifies Recognition.lean 75

그 예에서, 첫 번째 사람과 두 번째 위치를 부여하면, 유한 샘플은 일치의 고유 한 유효 테이블을 결정합니다.

## 90

**이전 볼륨과 항목 8에 있는 원래 작업**

아래의 비교는 처음 두 권을 개별적으로 가져옵니다. 여기서는 이 책에 있는 단일 값의 연산을 이전 생성 시스템과 비교하고 이 연산만으로는 세 개의 이름을 정할 수 있는지 묻습니다.

Calibration.number Comparison.lean 14

두 책 모두 "정확히 세 사람"을 다르게 표현합니다. 각 부분을 확인하면 표현들이 동등하다는 것을 알 수 있습니다.

Calibration.generation Comparison.lean 23

이전 책에 있는 반사 및 생성 조건은 이 책의 교환 및 임의의 명칭 변경에 대한 요구 사항을 충족시키기 위해 그 커플링 작업을 수행하기에 충분합니다.

Calibration.all\_choices Comparison.lean 37

이 책에 있는 연산을 보고 시작점과 대응점으로 두 사람을 선택하세요. 우리는 이전 세대의 조건을 충족하는 시스템을 완성할 수 있습니다.

Calibration.forget\_origin Comparison.lean 50

한 명 이상의 사람과 함께, 이전 출발점과 반성을 한쪽으로 치우십시오. 나머지 작업에 대한 조건은 정확히 우리의 두 규칙입니다.

Calibration.built\_in Comparison.lean 60

이전 해석에는 정의에 따라 생성 조건이 포함됩니다. 새로운 규칙에 따라 자동으로 작동합니다.

Calibration.eight Comparison.lean 63

이전 책 의 8항 은 아버지, 예수 및 성령 이 구별 되어 있으며, 함께 언급 된 세 사람 모두 를 나타낸다고 말 한다.

Calibration.named\_points Comparison.lean 67

8 절 에 언급 된 역할 에 따라, 아버지 와 예수 에 대한 본래 의 작용 을 적용 하는 것 은 나머지 사람 을 준다.

Calibration.every\_eighth Comparison.lean 76

새로운 모델에서 어떤 두 사람이 아버지와 예수님과 일치하는지 명시하면 세 번째 일치와 전체 테이블은 독특합니다.

Calibration.no\_second Comparison.lean 82

아버지만 식별하고 두 개의 일치는 여전히 전체 작업을 보존합니다. 하나는 주어진 다른 사람을 예수님과 일치시키고 다른 하나는 그렇지 않습니다.

## 91

**항목 17의 일일 독서**

이전 모델의 사망일로부터의 인간의 삶을 기록하는 기둥을 비교해보세요. 그 해석은 이미 회복 후의 삶이 계속되어야 한다고 요구합니다.

Calibration.Days.clock Comparison.lean 100

죽은 날을 첫째 날로 셉니다. 세 번째 날부터 예를 가진 오래된 기록에 초기 예를 추가하여 새로운 패턴을 얻습니다.

Calibration. Days.projection Comparison.lean 115

이전 볼륨의 항목 17과 모든 31 개 항목의 모델 모두와 일치하는 열에서 초기 예를 추가하면 정확히 세 번째 날부터 시작되는 예 답변의 끊김없는 실행을 제공합니다.

Calibration. Days.admissible Comparison.lean 121

어떤 고정 테스트는 이전 모델의 달력 열과 0 일과 정확히 일치 할 수 있습니다. 2 일의 완전한 상태는 결코 반복되지 않습니다.

Calibration.Days.same\_law Comparison.lean 128

처음 두 날의 no가 가능하다고 가정하면 고정 규칙은 여전히 허용 된 모든 테스트를 항목 17의 달력에 맞게 강제 할 수 없습니다.

Calibration. Days.reversible\_needs\_infinity Comparison.lean 133

만약 한 단계가 결코 주들을 통합하지 않고 0일과 17번 항목을 포함하는 달력을 얻으면, 어떤 유한한 상한도 주들을 포함할 수 없습니다.

Calibration. Days.hidden\_state Comparison.lean 139

같은 규칙과 테스트에서 두 개의 스위치 설정은 동일한 이전 기록을 제공합니다. 하나는 모두 31개 항목을 충족하는 모델의 달력과 일치합니다. 다른 하나는 항목 17의 달력조차 실패합니다.

Calibration.Days.enough Comparison.lean 148

최대 4개의 상태에서, 샘플을 5일까지 전달하면 이 열과 일치하는 모든 31개의 항목의 모델을 얻을 수 있습니다.

Calibration. Days.insufficient Comparison.lean 152

세 번째와 네 번째 날에 켜진 네 위치 다이얼은 이전 항목 17의 전체 캘린더에 맞지 않습니다.

Calibration. Days.arbitrary\_length Comparison.lean 160

상태에 대한 제한이 없으므로 관찰된 '예' 응답의 유한한 연속은 두 개의 연속을 허용합니다. 하나는 기둥과 일치하고 하나는 일치하지 않습니다.

## 92

**아이덴티티와 캘린더를 비교함**

우리는 여전히 하나의 정체성과 하나의 달력 열을 비교합니다. 이전 모델은 31개 항목을 모두 충족합니다. 이 두 가지 특징과 일치하는 다른 데이터는 여전히 31개 모두에 대한 독립적인 근거가 필요합니다.

Calibration.Joint.dated Comparison.lean 182

이미 17번 항목에 해당하는 특정 이전 모델의 경우, 이 책의 달력 패턴은 0일부터 "예"와 사망 이후의 매일의 합의에 해당합니다.

Calibration. Joint.coordinate Comparison.lean 188

우리가 이전 달력 조건을 고정하면, 첫 번째 사람과 매일 읽기를 비교하는 것은 두 개의 위치를 일치시키기 위해 새로운 프로젝트의 조건과 동등합니다.

Calibration. Joint.identification Comparison.lean 195

이전 모델이 31개의 항목을 모두 충족하고 각 경로가 최대 4개의 상태를 방문한다면, 샘플을 통과하는 고유한 후보자는 해당 열을 사용하여 동일성을 일치시키는 한 가지 방법을 제공합니다.

Calibration. Joint.actual\_example Comparison.lean 201

우리가 실제로 집계한 초기 모델들 중 하나는 첫 번째 인물과 하나의 달력 열에 대한 우리의 시연과 일치합니다.

Calibration. Joint.same\_record Comparison.lean 210

선택된 후보자의 숨겨진 스위치를 변경합니다. 두 번째 날까지 모든 사람의 기록은 변하지 않습니다.

Calibration.Joint.detected Comparison.lean 222

이미 세 명 중 한 명이 첫 번째와 일치하는 경우, 다른 사람의 스위치를 켜면 이전 모델의 두 가지 정보와 고유한 일치를 얻을 수 있습니다.

Calibration.Joint.nobody Comparison.lean 236

스위치를 끄면, 사망 이후의 달력은 우리가 선택할 수 있는 모든 사람을 위해 이전 책의 항목 17을 실패합니다.

Calibration. Joint.all\_structure Comparison.lean 241

첫 번째 사람, 규칙, 테스트, 그리고 첫 이틀을 정해 두세요. 3일간의 차이로 한 쪽은 유일하게 일치하고 다른 쪽은 전혀 일치하지 않을 수 있습니다.

쪽 · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[몇 가지 전제와 기독교 교리](book-4-1.md#1)

[독서 가이드](README.md) · [함께 읽기 (5)](lessons.md) · [성경 구절 (66)](scripture.md) · [성경 질문 (265)](questions.md) · [전제 (144)](premises.md) · [결론 (49)](claims.md)
