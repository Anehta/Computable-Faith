# Credo · 3 · 存在的內在結構 · 81–92

[導讀](README.md) · [一同研讀 (5)](lessons.md) · [經文出處 (66)](scripture.md) · [經文問答 (265)](questions.md) · [前提 (144)](premises.md) · [結論 (49)](claims.md)

繁體中文 · [English](../en/book-3-3.md) · [简体中文](../zh-Hans/book-3-3.md) · [語言索引](../../LANGUAGES.md)

閱讀版沿用原書頁碼。圖示、公式和實驗請對照原版。

頁碼 · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[81](#81) · [82](#82) · [83](#83) · [84](#84) · [85](#85) · [86](#86) · [87](#87) · [88](#88) · [89](#89) · [90](#90) · [91](#91) · [92](#92)

## 81

**排除根本沒有的樣本**

足夠強的前提可能根本無法實現。這裡另外檢查至少有一臺機器能給出這些讀數。

Evidence.sample\_of\_pattern Evidence.lean 11

任何一張此後永遠肯定的完整日曆，截到任意有限長度也符合相應的觀察要求。

Evidence.possible Evidence.lean 14

若 k、m 都為正，樣本能出現的最低上限是 k 加上 m 與 2 中較小的數。

Evidence.useful Evidence.lean 28

樣本有實例並且足以保證永久恢復，要求上限至少為 k 加 2，且小於 k 加 m。

Evidence.least\_days Evidence.lean 33

已知上限 n 不低於 k 加 2，連續看 n 減 k 加 1 個肯定日恰好是最短保證。

Evidence.every\_cut Evidence.lean 48

無論連續看多少個肯定日，只要允許 k 加 m 個狀態，總還有能夠推翻保證的實例。

Evidence.four Evidence.lean 53

四個狀態下，兩日肯定和三日肯定兩組樣本都能發生，只有後一組能保證永久。

## 82

**能倒推的整數時鐘**

時鐘每一步加一。固定零點後，不許改動步進與起點就沒有別的自映射。讀數判據仍可改變。

Shift.reversible Shift.lean 16

在整數線上每步加一，不會合並狀態，並且每個位置都有來處。

Shift.forwards Shift.lean 19

從整數零點開始每天加一，第幾天就到達對應的整數。

Shift.unbounded Shift.lean 26

整數時鐘永遠經過新狀態，不可能給出有限的可達狀態數上限。

Shift.commutant Shift.lean 32

凡是保持整數時鐘步進的自映射，都等於把整條線平移固定的一段距離。

Shift.rigid Shift.lean 55

若還得保住整數零點，就連平移也只能留在原處，每個點都固定不動。

Shift.without\_origin Shift.lean 60

沒有指定起點時，若性質在每種保留步進的換名下都不變，任意兩點的答案都一樣。

Shift.template Shift.lean 70

整數時鐘和一個固定判據就能產生任意指定長度的中斷，隨後一直肯定。

Shift.alternative Shift.lean 77

另一個判據在無限的過去直到末箇中斷日都和前者相同，後來卻不再肯定。

Shift.any\_horizon Shift.lean 91

任意選定一個觀察截止日，總能改用一個在此之前完全一致、緊接著卻轉暗的判據。

Shift.unforced Shift.lean 103

固定整數時鐘與起點後，僅換判據就可以實現任意一張從零開始的日曆。

## 83

**看不見的起始信息**

同一個可逆步進和同一個固定判據。這次差別在起點還有一個未被前期讀數揭示的開關。

Hidden.orbit Hidden.lean 18

在含有開關的狀態裡，前進一步只改時刻，不會擅自改動開關。

Hidden.reversible Hidden.lean 20

即使把開關也算進完整狀態，這個步進仍然能逐步倒推。

Hidden.state\_at Hidden.lean 25

從某種開關位置起步，過了幾天就到達相應日期，開關的位置始終相同。

Hidden.twin Hidden.lean 33

兩種開關在過去直到最後一箇中斷日給出同樣讀數，以後一種持續肯定，另一種不再肯定。

Hidden.both\_gaps Hidden.lean 50

兩個起點都確實符合起初肯定、隨後中斷的記錄，不存在用矛盾前提取巧的問題。

Hidden.two\_outcomes Hidden.lean 54

同一條規律和同一個判據下，一個起點最終一直肯定，另一個連一次再肯定也沒有。

Hidden.same\_full\_state Hidden.lean 61

若兩個時刻的完整狀態真的一樣，往後走相同步數的每個讀數都相同。

Hidden.externally\_distinct Hidden.lean 67

不存在同時保留每日變化和讀數、又能把第一個起點送到第二個起點的轉寫。

## 84

**兩條軌跡的合計下限**

一條日曆如期永久恢復，另一條直到截止日讀數相同卻不永久符合。數兩條軌跡合計到過的不同狀態。

Diverge.mismatch Diverge.lean 16

同一臺機器的兩段記錄若開頭一樣，較早的中斷格不能和另一段後面的已見內部狀態混同，起始格也要另查下一格。

Diverge.bad\_segment Diverge.lean 34

最終會失敗的那條軌跡，在最後一個已知肯定日之前，從零開始經過的各格必須兩兩不同。

Diverge.aligned Diverge.lean 41

若兩種起點的狀態在對應時刻相遇，或壞軌跡提前接入好軌跡的持續段，就不可能如預計那樣分開。

Diverge.apart Diverge.lean 53

持續軌跡前 k 加 2 格的狀態，不能和另一條前 k 加 m 格里的狀態共用。

Diverge.cost Diverge.lean 63

把這兩批互不重疊的狀態相加，同一臺機器至少要容納兩倍 k 加 m 加 2 個狀態。

## 85

**同一臺機器能否裝下兩種未來**

同一條有終點的直線，兩個起點，共用同一套讀數。已見到至少一次恢復，是這裡的關鍵條件。

Common.offset Common.lean 17

讓兩臺指針走同一條直線，前面一支從第 k 加 m 格起步，走到最後一格便不再前進。

Common.persistent Common.lean 27

從前面的起點開始，正好先中斷 k 格，再一直肯定。

Common.early Common.lean 36

從後面的起點開始，只要已經觀察到至少一次恢復，讀數就能在整個樣本里和前者吻合。

Common.extinguished Common.lean 45

走到最後一個觀察日的下一格，後面的指針會再次報出否定。

Common.witness Common.lean 53

這兩個起點確實在同一套規律和讀數下出現了所要求的分歧。

Common.budget Common.lean 62

那條直線上有兩倍 k 加 m 加 2 個狀態，就足夠裝下兩條軌跡。

Common.sharp Common.lean 72

在見過恢復的前提下，共用機器能產生這種分歧，恰好要求至少兩倍 k 加 m 加 2 個狀態。

Common.against\_known Common.lean 78

若已知一個起點會一直肯定且合計狀態數低於分歧門檻，另一個通過樣本的起點也必須符合完整日曆。

Common.seven\_or\_eight Common.lean 85

兩日為否又見兩日為是時，共用七個狀態不足以容納這兩種未來，八個就可以。

## 86

**尚未見到一次恢復**

專門處理 m 等於零的情況。沒有用上一頁中要求 m 為正的構造強行替代。

Before.disjoint Before.lean 9

還沒看見恢復時，另一條軌跡最初兩格也不能與持續軌跡所需的前 k 加 2 格共用。

Before.cost Before.lean 32

把兩個起點合計，至少要有 k 加 4 個完整狀態才有這樣的歧義。

Before.on\_time Before.lean 62

在補做的例子裡，從零起步會按時到終點並停在那裡。

Before.waits Before.lean 72

另一支指針從第 k 加 2 格起步，第一步先到了專設的等待格。

Before.range Before.lean 77

若不放行，另一支指針從第一步起就一直停在等待格。

Before.later Before.lean 87

若放行，另一支指針會晚一步接到原來那條通往終點的路上。

Before.different Before.lean 98

兩種放行設置分別使第二支指針從此不再肯定，或比原定日期晚一天恢復。

Before.witness Before.lean 110

允許晚一天和允許不再恢復的兩種例子，都只要 k 加 4 個狀態就能產生分歧。

Before.zero\_boundary Before.lean 139

尚未見到恢復時，分歧有模型的精確下限就是 k 加 4。

Before.all\_lengths Before.lean 147

一次肯定也沒再見到時下限為 k 加 4，已經見到時下限改為兩倍 k 加 m 加 2。

## 87

**從此以後的全部讀數**

一臺機器有指定的起點、步進和判據。狀態可辨是指未來某一日能讀出不同的結果。

Observer.suffix Observer.lean 27

從走過 n 步的狀態重新開始記錄，讀到的就是原記錄從第 n 格起的那一段。

Observer.shift Observer.lean 32

從某個狀態走一步再開始讀，恰好刪去它原來記錄的第一格。

Observer.preserves Observer.lean 38

若一種轉寫保留步進和讀數，它也會保留每個狀態之後所有的讀數。

Observer.agreement Observer.lean 44

再把起點也對齊之後，轉寫前後的整張日曆完全相同。

Observer.route Observer.lean 48

保留起點和步進的轉寫，會把兩邊同一天所在的完整狀態對應起來。

Observer.one\_route Observer.lean 52

若每個狀態都能從起點到達，就至多有一種同時保住起點、步進和讀數的轉寫。

Observer.into\_reduced Observer.lean 58

兩邊狀態都可達且目標一側可用未來區分時，相同記錄給出唯一覆蓋整個目標系統的轉寫。

## 88

**怎樣去掉看不見的差別**

把每個狀態換成從那裡開始的整條未來記錄。不同記錄給出最少所需的可辨狀態，未必揭示所有內部狀態。

Minimal.reconstruction Minimal.lean 10

兩臺都已去掉多餘狀態的機器給出相同記錄，恰好等於存在唯一的完整結構配對。

Minimal.path Minimal.lean 34

用日曆的後續片段當狀態，走 n 步就得到從第 n 格開始的片段。

Minimal.actual Minimal.lean 44

用後續片段搭成的機器逐日讀出的日曆，恰好就是拿來搭機器的原日曆。

Minimal.reduced Minimal.lean 50

這些片段都能到達，任意兩個不同片段遲早有一格讀數不同。

Minimal.compress Minimal.lean 62

若原機器裡每個狀態都能到達，就有唯一辦法把它壓到只保留可辨片段的機器上。

Minimal.tails Minimal.lean 67

精簡機器的狀態數不超過 n，恰好要求前 n 加 1 個後續片段中有兩個相同。

Minimal.lower Minimal.lean 74

任何生成同一日曆的機器所能達到的狀態數上限，都不會低於精簡機器所需的數。

Minimal.exact\_memory Minimal.lean 79

想用至多 n 個狀態實現日曆，只需檢查按後續片段所造的標準機器能不能放下。

Minimal.price Minimal.lean 86

若連續中斷 k 格後永久恢復且 k 為正，精簡機器恰好需要 k 加 2 個狀態。

Minimal.invisible Minimal.lean 95

同一張日曆可以由有限臺階實現，也能由一生不停走出新位置的整數時鐘實現。

## 89

**日曆能提供哪個身份線索**

已經獨立確定第一個位置。要辨認第二位，需分清只看有限樣本和已知有人符合整張日曆這兩種檢驗。

Identify.source Identify.lean 14

若第一位的已知對照不能改變，第二個不同位置的來源必定是另一位合格者。

Identify.one\_match Identify.lean 19

兩邊各有三位且第一位已知時，整張對應表唯一與另外兩位中恰有一人合格等價。

Identify.detect Identify.lean 48

每條軌跡狀態數低於觀察門檻時，樣本中僅一人合格就等同於只有一張符合完整日曆的對應表。

Identify.known\_source Identify.lean 56

若已知只有一位符合完整日曆且兩人合計狀態不足以隱藏分歧，樣本也只能選中這一位。

Identify.zero\_known Identify.lean 63

若尚未觀察到恢復，在同樣已知唯一符合者時，合計低於 k 加 4 個狀態也能從樣本辨認它。

Recognition.fits Recognition.lean 16

給兩位候選安排同一系統裡的兩個起點，就能把兩條軌跡的共同上限用在三人例子裡。

Recognition.distinguishes Recognition.lean 25

在有分歧的軌跡對裡，恰有一人符合全部日曆，卻無法靠有限樣本唯一辨認。

Recognition.sharp Recognition.lean 39

已知恰有一名完整符合者時，有限觀察必能辨認他的準確上限，取決於是否已見過首次恢復。

Recognition.demo\_small Recognition.lean 58

具體演示裡，從任何一位的起點出發都至多經過四種完整狀態。

Recognition.demo\_sample Recognition.lean 68

演示裡，另外兩位中僅一位符合前兩日為否、第三日至第五日為是。

Recognition. demo\_identifies Recognition.lean 75

在該示例中，給定第一位和不同的第二個位置，有限樣本便能唯一確定整張合格對照表。

## 90

**上冊原有運算與第 8 項**

以下對照單獨導入前兩冊。這裡把本冊的單值運算與上冊生成系統比較，並檢查三個名字能否僅由運算確定。

Calibration.number Comparison.lean 14

新舊兩冊寫“恰好三位”所用的表達不同，逐項檢驗後兩者完全等價。

Calibration.generation Comparison.lean 23

上冊的反照和生成條件足以保證其中的配對運算滿足本冊的交換和任意換名要求。

Calibration.all\_choices Comparison.lean 37

本冊運算配上任意兩位不同的起點和對應者，都能補出符合上冊生成要求的系統。

Calibration.forget\_origin Comparison.lean 50

若不止一位，忘掉上冊的起點與反照後，剩餘運算滿足的條件恰好就是本冊這兩條。

Calibration.built\_in Comparison.lean 60

上冊的解釋結構在定義中已有生成條件，它所附帶的運算自動滿足新規則。

Calibration.eight Comparison.lean 63

從上冊第 8 項可讀出父、耶穌、聖靈互異並覆蓋所論的三位。

Calibration.named\_points Comparison.lean 67

在第 8 項給定的角色解釋下，原來的組合運算用於父和耶穌，得到剩下那一位。

Calibration.every\_eighth Comparison.lean 76

把新模型中兩位分別指定對應父和耶穌後，第三位的對應和整個配對錶就唯一。

Calibration.no\_second Comparison.lean 82

若只指定父，即使完整保留運算，另一位仍有對應耶穌和不對應耶穌兩種配法。

## 91

**第 17 項中的每日讀數**

只比上冊模型中從死亡日開始的那一列人的生命讀數。上冊的解釋已附帶恢復後持續的條件。

Calibration.Days.clock Comparison.lean 100

死亡當天算第一日，舊第三日起持續為真的記錄，加上初始肯定才是新樣式。

Calibration. Days.projection Comparison.lean 115

上冊第 17 項及 31 項模型能對上的這一列，加上初始肯定，恰好從第三日起持續肯定。

Calibration. Days.admissible Comparison.lean 121

某個固定讀法能帶著第零日對上舊模型的一列日曆，恰好要求第二日的完整狀態不再出現。

Calibration.Days.same\_law Comparison.lean 128

只要前兩日否定的記錄可行，固定規律仍不能迫使所有合格讀法都和第 17 項的日曆相符。

Calibration. Days.reversible\_needs\_infinity Comparison.lean 133

若一步不合並狀態，又讀出了含第零日和第 17 項的日曆，就不能有有限的狀態數上限。

Calibration. Days.hidden\_state Comparison.lean 139

同一規律和讀法下，過去完全相同的兩個開關位置，一個可與 31 項模型的日曆對齊，另一個連第 17 項的日曆也不符合。

Calibration.Days.enough Comparison.lean 148

至多四種狀態時，樣本通過到第五日就能找到一個 31 項模型與這一列記錄相符。

Calibration. Days.insufficient Comparison.lean 152

第三日和第四日都亮的四格轉盤，無法對上舊第 17 項的完整日曆。

Calibration. Days.arbitrary\_length Comparison.lean 160

沒有狀態上限時，任意多日的肯定記錄都有兩種延續，一種匹配那一列，另一種不匹配。

## 92

**把身份與日曆一起比**

仍然只比一處身份和一列日曆。舊模型滿足全部 31 項，不等於和它對上這兩處的其他資料也證明了全部 31 項。

Calibration.Joint.dated Comparison.lean 182

對一個已經滿足第 17 項的特定舊模型，本冊日曆樣式等於第零日為真且死後逐日吻合。

Calibration. Joint.coordinate Comparison.lean 188

固定舊模型的日曆條件後，同時比第一位和每日記錄，等價於新工程的兩位置匹配條件。

Calibration. Joint.identification Comparison.lean 195

若舊模型滿足 31 項且每條軌跡最多四種狀態，唯一符合樣本者恰好給出唯一的單列身份對照。

Calibration. Joint.actual\_example Comparison.lean 201

真實編譯的舊模型中確有一例，能和本冊演示在第一位與一列日曆上作唯一對照。

Calibration. Joint.same\_record Comparison.lean 210

改變指定候選的隱蔽開關，所有人直到第二日的記錄仍然相同。

Calibration.Joint.detected Comparison.lean 222

三人之一已對準第一位時，打開另一位的開關可以獲得唯一符合舊模型這兩項信息的對應。

Calibration.Joint.nobody Comparison.lean 236

關閉開關的系統裡，無論挑誰，所得死後日曆都無法對上上冊的第 17 項。

Calibration. Joint.all\_structure Comparison.lean 241

三人運算、第一位、規律、判據和前兩日都相同，第三日的差別能讓一邊唯一匹配，另邊無法匹配。

頁碼 · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[少量公理與教義](book-4-1.md#1)

[導讀](README.md) · [一同研讀 (5)](lessons.md) · [經文出處 (66)](scripture.md) · [經文問答 (265)](questions.md) · [前提 (144)](premises.md) · [結論 (49)](claims.md)
