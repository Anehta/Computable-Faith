# Credo · 3 · 存在嘅內在結構 · 81–92

[讀書指南](README.md) · [一齊讀 (5)](lessons.md) · [聖經段落 (66)](scripture.md) · [聖經問答 (265)](questions.md) · [前提 (144)](premises.md) · [結論 (49)](claims.md)

粵語 · [English](../en/book-3-3.md) · [简体中文](../zh-Hans/book-3-3.md) · [語言索引](../../LANGUAGES.md)

> 呢份譯文有部分係機器翻譯，可能會有錯。 教人或者分享之前，請先對照原文。 用英文顯示嘅地方會有 EN 標記。

呢度沿用原書頁碼。圖解、公式同實驗，請對照返原版。

頁碼 · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[81](#81) · [82](#82) · [83](#83) · [84](#84) · [85](#85) · [86](#86) · [87](#87) · [88](#88) · [89](#89) · [90](#90) · [91](#91) · [92](#92)

## 81

**排除根本冇嘅樣本**

夠強嘅前提可能根本實現唔到。呢度另外查咗至少有一部機畀得出呢啲讀數。

Evidence.sample\_of\_pattern Evidence.lean 11

任何一張之後永遠肯定嘅完整日曆，截到任何有限長度都符合相應嘅觀察要求。

Evidence.possible Evidence.lean 14

如果 k、m 都係正數，樣本出現得到嘅最低上限，就係 k 加上 m 同 2 之中較細嗰個數。

Evidence.useful Evidence.lean 28

樣本有實例又足以保證永久恢復，要求上限至少係 k 加 2，而且細過 k 加 m。

Evidence.least\_days Evidence.lean 33

已知上限 n 唔低過 k 加 2，連續睇 n 減 k 加 1 個肯定日，啱啱係最短保證。

Evidence.every\_cut Evidence.lean 48

無論連續睇幾多個肯定日，只要容許 k 加 m 個狀態，始終仲有實例推翻得到保證。

Evidence.four Evidence.lean 53

四個狀態之下，兩日肯定同三日肯定兩組樣本都出現得到，得後面嗰組可以保證永久。

## 82

**可以倒推嘅整數鐘**

時鐘每步加一。固定零點之後，如果唔准改步進同起點，就冇其他自映射。讀數判準仍然可以改。

Shift.reversible Shift.lean 16

喺整數線上面每步加一，唔會合併狀態，而且每個位置都有來處。

Shift.forwards Shift.lean 19

由整數零點開始每日加一，去到第幾日就到達相應嘅整數。

Shift.unbounded Shift.lean 26

整數時鐘永遠經過新狀態，冇可能畀出有限嘅可達狀態數上限。

Shift.commutant Shift.lean 32

凡係保留整數時鐘步進嘅自映射，都等於將成條線平移一段固定距離。

Shift.rigid Shift.lean 55

如果仲要保住整數零點，就連平移都只可以留喺原位，每一點都固定唔郁。

Shift.without\_origin Shift.lean 60

冇指定起點嗰陣，如果一種性質喺每種保留步進嘅改名下都唔變，任何兩點嘅答案都一樣。

Shift.template Shift.lean 70

用整數時鐘同一個固定判準，就可以產生任何指定長度嘅中斷，之後一直肯定。

Shift.alternative Shift.lean 77

另一個判準由無限遠嘅過去直到最後一個中斷日都同前者一樣，後來就唔再肯定。

Shift.any\_horizon Shift.lean 91

求其揀定一個觀察截止日，總可以改用一個去到嗰日都完全一致、跟住即刻轉暗嘅判準。

Shift.unforced Shift.lean 103

固定整數時鐘同起點之後，淨係換判準就可以實現任何一張由零開始嘅日曆。

## 83

**睇唔到嘅起始資料**

同一個可逆步進、同一個固定判準。今次嘅分別係起點仲有一個早期讀數冇顯示出嚟嘅掣。

Hidden.orbit Hidden.lean 18

喺有開關嘅狀態裏面，行前一步淨係改時刻，唔會擅自改動個掣。

Hidden.reversible Hidden.lean 20

就算將開關都計入完整狀態，呢個步進仍然可以逐步倒推。

Hidden.state\_at Hidden.lean 25

由某個開關位置起步，過咗幾日就到相應日期，個掣嘅位置由頭到尾都一樣。

Hidden.twin Hidden.lean 33

兩種開關設定由過去到最後一個中斷日都畀出同樣讀數，之後一種持續肯定，另一種唔再肯定。

Hidden.both\_gaps Hidden.lean 50

兩個起點的確都符合最初肯定、跟住中斷嘅紀錄，冇靠矛盾前提取巧。

Hidden.two\_outcomes Hidden.lean 54

同一條規律同一個判準之下，一個起點最終一直肯定，另一個連再肯定一次都冇。

Hidden.same\_full\_state Hidden.lean 61

如果兩個時刻嘅完整狀態真係一樣，之後行同樣咁多步，每個讀數都會相同。

Hidden.externally\_distinct Hidden.lean 67

冇一種轉寫可以一齊保留每日變化同讀數，又可以將第一個起點送到第二個起點。

## 84

**兩條軌跡加埋嘅下限**

一張日曆如期永久恢復，另一張去到截止日讀數都相同，但係唔會永久符合。數吓兩條軌跡合埋到過幾多個唔同狀態。

Diverge.mismatch Diverge.lean 16

同一部機器嘅兩段紀錄如果開頭一樣，較早嘅中斷格就唔可以同另一段後來見過嘅內部狀態混埋。起始格亦要另外查下一格。

Diverge.bad\_segment Diverge.lean 34

最後會失敗嗰條軌跡，喺最後一個已知肯定日之前，由零起經過嘅每一格都一定互不相同。

Diverge.aligned Diverge.lean 41

如果兩種起點嘅狀態喺對應時刻相遇，或者失敗嗰條軌跡提早接入成功嗰條嘅持續段，就冇可能按預期分開。

Diverge.apart Diverge.lean 53

持續嗰條軌跡頭 k 加 2 格嘅狀態，唔可以同另一條頭 k 加 m 格裏面嘅狀態共用。

Diverge.cost Diverge.lean 63

將兩批唔重疊嘅狀態加埋，同一部機至少要容納到兩倍 k 加 m 加 2 個狀態。

## 85

**同一部機可唔可以容納兩種將來？**

同一條有終點嘅直線，兩個起點，共用同一套讀數。至少見過一次恢復，係呢度嘅關鍵條件。

Common.offset Common.lean 17

畀兩支指針行同一條直線，前面嗰支由第 k 加 m 格起步，去到最後一格就唔再行前。

Common.persistent Common.lean 27

由前面個起點開始，啱啱先中斷 k 格，之後一路肯定。

Common.early Common.lean 36

由後面個起點開始，只要已經觀察到至少一次恢復，成個樣本嘅讀數就可以同前者吻合。

Common.extinguished Common.lean 45

行到最後一個觀察日嘅下一格，後面支指針會再次報出否定。

Common.witness Common.lean 53

呢兩個起點的確喺同一套規律同讀數之下出現咗要求嘅分歧。

Common.budget Common.lean 62

嗰條直線有兩倍 k 加 m 加 2 個狀態，就夠裝得落兩條軌跡。

Common.sharp Common.lean 72

已經見過恢復嘅前提下，共用機器可以產生呢種分歧，正正要求至少兩倍 k 加 m 加 2 個狀態。

Common.against\_known Common.lean 78

如果已知一個起點會一直肯定，而且合計狀態數低過分歧門檻，另一個通過樣本嘅起點都一定要符合完整日曆。

Common.seven\_or\_eight Common.lean 85

兩日答唔係、再見兩日答係嗰陣，共用七個狀態容納唔到兩種將來，八個就得。

## 86

**仲未見過一次恢復**

呢度專門處理 m 等於零嘅情況，冇硬套上一頁要求 m 為正嘅構造。

Before.disjoint Before.lean 9

仲未見到恢復嗰陣，另一條軌跡最初兩格都唔可以同持續軌跡所需嘅頭 k 加 2 格共用。

Before.cost Before.lean 32

兩個起點夾埋，至少要有 k 加 4 個完整狀態先有咁嘅歧義。

Before.on\_time Before.lean 62

喺補做嘅例子，由零起步會準時去到終點，跟住停喺嗰度。

Before.waits Before.lean 72

另一支指針由第 k 加 2 格起步，第一步先去到特登設嘅等候格。

Before.range Before.lean 77

如果唔放行，另一支指針由第一步開始就一直停喺等候格。

Before.later Before.lean 87

如果放行，另一支指針會遲一步接返上原本嗰條去終點嘅路。

Before.different Before.lean 98

兩種放行設定分別令第二支指針由此唔再肯定，或者比原定日期遲一日恢復。

Before.witness Before.lean 110

容許遲一日同容許唔再恢復呢兩種例子，都淨係要 k 加 4 個狀態就產生到分歧。

Before.zero\_boundary Before.lean 139

仲未見到恢復嗰陣，分歧有模型嘅精確下限就係 k 加 4。

Before.all\_lengths Before.lean 147

一次肯定都未再見到嗰陣，下限係 k 加 4。已經見到嗰陣，下限改為兩倍 k 加 m 加 2。

## 87

**由此之後嘅全部讀數**

一部機器有指定嘅起點、步進同判準。狀態分得開，即係將來有一日讀得到唔同嘅結果。

Observer.suffix Observer.lean 27

由行咗 n 步嘅狀態重新開始記錄，讀到嘅就係原紀錄由第 n 格起嗰段。

Observer.shift Observer.lean 32

由某個狀態行一步先開始讀，就啱啱刪走佢原本紀錄嘅第一格。

Observer.preserves Observer.lean 38

如果一種轉寫保留步進同讀數，佢亦會保留每個狀態之後嘅所有讀數。

Observer.agreement Observer.lean 44

連起點都對齊埋之後，轉寫前後成張日曆完全一樣。

Observer.route Observer.lean 48

保留起點同步進嘅轉寫，會將兩邊同一日所在嘅完整狀態對應起嚟。

Observer.one\_route Observer.lean 52

如果每個狀態都可以由起點去到，就最多得一種轉寫同時保住起點、步進同讀數。

Observer.into\_reduced Observer.lean 58

如果兩邊嘅狀態都去得到，目標嗰邊又可以靠將來分辨，咁相同紀錄就畀出唯一覆蓋成個目標系統嘅轉寫。

## 88

**點樣消除睇唔到嘅差別？**

將每個狀態換成由嗰度開始嘅成段將來紀錄。唔同紀錄畀出最少需要嘅可辨狀態，未必揭示晒所有內部狀態。

Minimal.reconstruction Minimal.lean 10

兩部都刪走咗多餘狀態嘅機器畀出相同紀錄，正正等於有唯一嘅完整結構配對。

Minimal.path Minimal.lean 34

用日曆嘅後續片段當狀態，行 n 步就得到由第 n 格開始嘅片段。

Minimal.actual Minimal.lean 44

用後續片段砌成嘅機器逐日讀出嚟嘅日曆，正正就係用嚟砌機嗰張原本嘅日曆。

Minimal.reduced Minimal.lean 50

呢啲片段全部去得到，任何兩個唔同片段遲早有一格讀數唔同。

Minimal.compress Minimal.lean 62

如果原本部機器每個狀態都去得到，就有唯一方法將佢壓縮到淨係保留可辨片段嘅機器上面。

Minimal.tails Minimal.lean 67

精簡機器嘅狀態數唔超過 n，啱啱要求頭 n 加 1 個後續片段裏面有兩個相同。

Minimal.lower Minimal.lean 74

任何產生同一張日曆嘅機器，佢嘅可達狀態數上限都唔會低過精簡機器所需嘅數。

Minimal.exact\_memory Minimal.lean 79

想用最多 n 個狀態實現一張日曆，淨係要查用後續片段造出嚟嘅標準機器裝唔裝得落。

Minimal.price Minimal.lean 86

如果連續中斷 k 格之後永久恢復，而且 k 係正數，精簡機器就啱啱要 k 加 2 個狀態。

Minimal.invisible Minimal.lean 95

同一張日曆可以用有限級台階實現，亦可以用一世不停行去新位置嘅整數時鐘實現。

## 89

**日曆可以提供邊條身份線索？**

已經獨立確定第一個位置。要認出第二位，要分清淨係睇有限樣本，同埋已知有人符合成張日曆呢兩種檢驗。

Identify.source Identify.lean 14

如果第一位嘅已知對照唔可以改，第二個唔同位置嘅來源就一定係另一位合格者。

Identify.one\_match Identify.lean 19

兩邊各有三位而且第一位已知嗰陣，成張對應表唯一，同另外兩位裏面啱啱有一人合格等價。

Identify.detect Identify.lean 48

每條軌跡嘅狀態數低過觀察門檻嗰陣，樣本入面得一人合格，就等於得一張符合完整日曆嘅對應表。

Identify.known\_source Identify.lean 56

如果已知得一位符合完整日曆，兩人合計狀態又唔夠隱藏分歧，樣本亦只可以揀中呢一位。

Identify.zero\_known Identify.lean 63

仲未觀察到恢復嗰陣，同樣已知得一位符合者，如果合計低過 k 加 4 個狀態，都可以由樣本認出佢。

Recognition.fits Recognition.lean 16

畀兩位候選者安排同一個系統裏面嘅兩個起點，就可以將兩條軌跡嘅共同上限用喺三人例子度。

Recognition.distinguishes Recognition.lean 25

喺一對有分歧嘅軌跡裏面，啱啱有一個人符合成張日曆，但係冇辦法淨靠有限樣本唯一認出佢。

Recognition.sharp Recognition.lean 39

已知啱啱有一位完全符合嗰陣，有限觀察一定認得到佢嘅準確上限，要睇有冇見過首次恢復。

Recognition.demo\_small Recognition.lean 58

具體示範裏面，由任何一位嘅起點出發，都最多經過四種完整狀態。

Recognition.demo\_sample Recognition.lean 68

示範裏面，另外兩位得一位符合頭兩日答唔係、第三日到第五日答係。

Recognition. demo\_identifies Recognition.lean 75

喺呢個例子，畀定第一位同另一個唔同嘅第二位置，有限樣本就可以唯一確定成張合格對照表。

## 90

**上冊原有嘅運算同第 8 項**

以下對照會單獨匯入頭兩冊。呢度將本冊嘅單值運算同上冊嘅生成系統比較，再查三個名可唔可以淨係由運算確定。

Calibration.number Comparison.lean 14

新舊兩冊寫「啱啱三位」用嘅講法唔同，逐項查過，兩者完全等價。

Calibration.generation Comparison.lean 23

上冊嘅反照同生成條件足以保證裏面嘅配對運算符合呢冊嘅交換同任意改名要求。

Calibration.all\_choices Comparison.lean 37

呢冊運算配上任何兩位互不相同嘅起點同對應者，都補得出一個符合上冊生成要求嘅系統。

Calibration.forget\_origin Comparison.lean 50

如果唔止一位，唔計上冊嘅起點同反照之後，剩低嘅運算符合嘅條件啱啱就係本冊呢兩條。

Calibration.built\_in Comparison.lean 60

上冊嘅解釋結構喺定義入面已經有生成條件，附帶嘅運算自動符合新規則。

Calibration.eight Comparison.lean 63

由上冊第 8 項讀得出，父、耶穌、聖靈互不相同，涵蓋所講嘅三位。

Calibration.named\_points Comparison.lean 67

按第 8 項畀定嘅角色解釋，將原本嘅組合運算用喺父同耶穌上面，就得到剩低嗰一位。

Calibration.every\_eighth Comparison.lean 76

指定新模型當中兩位分別對應父同耶穌之後，第三位嘅對應同成張配對表就唯一。

Calibration.no\_second Comparison.lean 82

如果淨係指定父，就算保留晒運算，另一位仍然有對應耶穌同唔對應耶穌兩種配法。

## 91

**第 17 項入面每日嘅讀數**

只比較上冊模型由死亡日開始嗰欄按人性嘅生命讀數。上冊嘅解釋已經附帶恢復後持續嘅條件。

Calibration.Days.clock Comparison.lean 100

死亡嗰日計第一日，舊模型由第三日起一直為真嘅紀錄，加埋最初嘅肯定先係新式樣。

Calibration. Days.projection Comparison.lean 115

同上冊第 17 項同 31 項模型對得上嘅呢一欄，加埋最初肯定，就啱啱由第三日起一直肯定。

Calibration. Days.admissible Comparison.lean 121

有一種固定讀法可以連第零日一齊對上舊模型嘅一欄日曆，啱啱要求第二日嘅完整狀態唔再出現。

Calibration.Days.same\_law Comparison.lean 128

只要頭兩日否定嘅紀錄可行，固定規律仍然迫唔到所有合格讀法都同第 17 項嘅日曆相符。

Calibration. Days.reversible\_needs\_infinity Comparison.lean 133

如果行一步唔合併狀態，又讀出一張包括第零日同第 17 項嘅日曆，就唔可以有有限嘅狀態數上限。

Calibration. Days.hidden\_state Comparison.lean 139

同一規律同讀法之下，過去紀錄完全一樣嘅兩個開關位置，一個同 31 項模型嘅日曆對得齊，另一個連第 17 項嘅日曆都唔符合。

Calibration.Days.enough Comparison.lean 148

最多得四種狀態嗰陣，樣本通過到第五日，就搵得到一個 31 項模型同呢欄紀錄相符。

Calibration. Days.insufficient Comparison.lean 152

第三日同第四日都着燈嘅四格轉盤，對唔上舊第 17 項嘅完整日曆。

Calibration. Days.arbitrary\_length Comparison.lean 160

冇狀態上限嗰陣，任意咁多日嘅肯定紀錄都有兩種延續，一種對得上嗰欄，另一種對唔上。

## 92

**將身份同日曆一齊比較**

仍然只比一處身分同一欄日曆。舊模型滿足全部 31 項，唔等於同佢對得上呢兩處嘅其他資料亦證明咗全部 31 項。

Calibration.Joint.dated Comparison.lean 182

對一個已經符合第 17 項嘅指定舊模型，本冊日曆式樣就等於第零日為真，而且死後逐日吻合。

Calibration. Joint.coordinate Comparison.lean 188

固定舊模型嘅日曆條件之後，同時比較第一位同每日紀錄，等價於新工程嘅兩個位置配對條件。

Calibration. Joint.identification Comparison.lean 195

如果舊模型滿足 31 項，而且每條軌跡最多四種狀態，唯一符合樣本嗰位正正就畀出唯一嘅單欄身分對照。

Calibration. Joint.actual\_example Comparison.lean 201

實際編譯過嘅舊模型入面，的確有一個例子可以同本冊示範喺第一位同一欄日曆上作唯一對照。

Calibration. Joint.same\_record Comparison.lean 210

改變指定候選者收埋嘅掣，所有人直到第二日嘅紀錄仍然相同。

Calibration.Joint.detected Comparison.lean 222

三個人當中一位已經對準第一位嗰陣，打開另一位嘅掣，就可以得到唯一符合舊模型呢兩項資料嘅對應。

Calibration.Joint.nobody Comparison.lean 236

喺閂咗掣嘅系統入面，無論揀邊個，死後日曆都對唔上上冊第 17 項。

Calibration. Joint.all\_structure Comparison.lean 241

三人運算、第一位、規律、判準同頭兩日都一樣，第三日嘅分別就可以令一邊有唯一配法，另一邊配唔到。

頁碼 · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[少量前提同基督教教義](book-4-1.md#1)

[讀書指南](README.md) · [一齊讀 (5)](lessons.md) · [聖經段落 (66)](scripture.md) · [聖經問答 (265)](questions.md) · [前提 (144)](premises.md) · [結論 (49)](claims.md)
