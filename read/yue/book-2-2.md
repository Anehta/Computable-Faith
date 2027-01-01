# Credo · 2 · 單憑存在，可以認出基督嗎？ · 41–72

[讀書指南](README.md) · [一齊讀 (5)](lessons.md) · [聖經段落 (66)](scripture.md) · [聖經問答 (265)](questions.md) · [前提 (144)](premises.md) · [結論 (49)](claims.md)

粵語 · [English](../en/book-2-2.md) · [简体中文](../zh-Hans/book-2-2.md) · [語言索引](../../LANGUAGES.md)

> 呢份譯文有部分係機器翻譯，可能會有錯。 教人或者分享之前，請先對照原文。 用英文顯示嘅地方會有 EN 標記。

呢度沿用原書頁碼。圖解、公式同實驗，請對照返原版。

頁碼 · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72)

## 41

**「至少有幾個」點樣寫出嚟？**

先保證數得出指定件數，再將好多個小問題組合成一張按數目查答案嘅表。

Equality.fill\_depth Spectrum.lean 43

連續要求搵多幾件唔同對象，就會增加同樣咁多層量詞。

Equality.makes\_space Spectrum.lean 50

搵到若干個唔同對象，就知任何更短嘅名單都列唔晒佢哋。

Equality.fill\_correct Spectrum.lean 64

手上已有若干個互不相同嘅對象，仲可以搵到足夠多嘅新對象，啱啱等於總容量足夠。

Equality.atLeast\_correct Spectrum.lean 85

呢度寫嘅「至少有咁多」呢句，的確表達咗數量下限。

Equality.capacity Spectrum.lean 88

一間房座位數目固定，坐唔坐得落指定人數，啱啱就睇人數有冇超過座位數。

Equality.sharp Spectrum.lean 98

要驗「至少有下一件」，少一個就會答錯。一般情況下，檢查上限唔可以再降低。

Equality.word\_ok Spectrum.lean 109

將程式入面嘅「係」或者「唔係」寫成邏輯句子，答案唔變。

Equality.yes\_branch Spectrum.lean 112

條件成立嗰陣，睇第一個備選答案就夠。

Equality.no\_branch Spectrum.lean 117

條件唔成立嗰陣，睇第二個備選答案就夠。

## 42

**邊啲問題連問都問唔出？**

範圍淨係包括一階邏輯、相等同冇其他含義嘅變數。加咗名、顏色或者關係就要重新研究。

Equality.profile\_correct Spectrum.lean 126

將每種數量對應嘅答案編成逐級提問。數量超過設定上限之後，就一路沿用最後嗰格嘅答案。

Equality.profile\_depth Spectrum.lean 140

呢串按數量提問嘅問題，用到嘅嵌套深度唔超過預定上限。

Equality.sizes\_only Spectrum.lean 153

喺純相等語言裏面，每句冇留空位嘅句子都可以用數量門檻嘅組合代替，有限同無限範圍都適用。

Equality.spectra Spectrum.lean 165

由對象數目為零開始列出真假。純相等句表達得到嘅，啱啱就係去到某一項之後唔再改變嘅答卷。

Equality.formula\_fixed Spectrum.lean 189

淨係留一個位置等人指認，又冇額外嘅名或者關係嗰陣，整體改名唔會影響判斷。

Equality. formulas\_cannot\_name Spectrum.lean 193

如果呢種公式揀中咗唯一一個對象，原本就冇可能有兩個唔同對象。

Equality.no\_parity Spectrum.lean 197

冇一句固定嘅純相等句，可以對大小係任何正整數嘅範圍判斷數量係咪偶數。

Equality.nat\_room Spectrum.lean 205

無論指定幾多個位置，自然數裏面總有足夠多嘅唔同數。

Equality.no\_finiteness Spectrum.lean 209

凡係喺每一個有限非空範圍都成立嘅純相等句，喺全體自然數組成嘅無限範圍亦成立。

## 43

**眼前有，同埋度度都有**

「必然」一直都係相對於畀定嘅全部可能情形。唔可以自動將眼前嘅非空搬到所有情形度。

Possibility.unavoidable Possibility.lean 21

喺每樣嘢都要帶埋所需條件嘅情形裏面，嗰個情形有嘢存在，啱啱就等於共同源頭在場。

Possibility.necessary\_iff Possibility.lean 25

每個情形都跟依賴關係嗰陣，共同源頭次次都出現，啱啱就要求每種情形都非空。

Possibility. one\_necessary\_source Possibility.lean 30

喺共同源頭嘅三條網絡條件之上，再加每個世界非空、在場者所需嘅亦在場，就得到一位處處都喺度嘅唯一源頭。

Possibility. path\_characterization Possibility.lean 42

如果所有符合依賴關係嘅名單都係有甲必有乙，咁就啱啱表示沿住依賴關係可以由甲行到乙。

Possibility. robust\_necessity Possibility.lean 46

核對晒所有符合依賴關係嘅非空名單，得共同源頭係每份名單都缺唔得嘅。

Possibility. no\_modal\_shortcut Possibility.lean 59

就算眼前有嘢存在、圖裏面有唯一源頭，只要仲容許一份空名單，就冇處處都在場嘅對象。

Possibility.shifting Possibility.lean 69

甲乙輪流出現。次次都有人，但冇一個人次次都喺度。

Possibility. common\_by\_omission Possibility.lean 82

每份名單非空，可以同時篩走兩份名單各自缺席嘅人，又有一份有限名單，就一定至少有一個人從不缺席。

Possibility.endless\_loss Possibility.lean 106

不斷提高整數名單嘅起點。每份都非空，可以繼續篩，但每個整數遲早都會篩走。

Possibility. indistinguishable\_doubles Possibility.lean 114

就算跟足全部規定，亦可能有兩個人永遠一齊出現。淨憑常在唔可以話得一個。

## 44

**一齊在場，點解人數仲未定？**

名單可以篩到最細，淨係話我哋知留低嘅人次次都喺度。佢哋之間分唔分得開，仲要另查。

Presence.minimum Presence.lean 23

如果可以合併缺席，又有一份有限名單，就搵得到一份啱啱列齊所有常在者、冇其他人嘅名單。

Presence.iff\_minimum Presence.lean 49

有一份有限名單嗰陣，容許合併任何兩份缺席資料，啱啱等價於有一份名單只列晒所有常在者。

Presence.unique\_pattern Presence.lean 55

按名單嘅各項條件，至少有一個人常在。常在者嘅出場規律得一種。

Presence.unique\_bearer Presence.lean 61

再要求任何兩個唔同嘅人都可以畀某份名單分開，先保證常在者得一個。

Presence.joint\_room Presence.lean 72

喺「有一個可選對象，其餘一直在場」嘅例子，總可以同時保留兩份名單嘅缺席資料。

Presence.necessary\_room Presence.lean 80

呢個例子入面，除咗嗰個可以唔嚟嘅對象，其他每一位都從不缺席。

Presence.mem\_enum Presence.lean 92

生成嘅有限編號名單，的確將每個編號都列咗入去。

Presence.any\_size Presence.lean 103

想啱啱有幾多人一直在場，任何正整數都做得到。就算名單有變化，出場規律仍然可以得一種。

## 45

**一條依賴關係點連成一條路？**

呢度沿箭嘴由結果追到條件。終止、分岔會合同連通，三項分別解決唔同問題。

Path.one Dependence.lean 20

直接依賴一步，都係一條依賴路徑。

Path.append Dependence.lean 22

先追得到甲，再由甲追到乙，兩段接埋就去到乙。

Path.along Dependence.lean 27

一項性質如果每經過一條邊都保留得到，就可以沿住成條有限路徑傳到另一端。

Ground.pinned Dependence.lean 56

一個冇前提條件嘅點，由佢再向前追都只可以停喺自己度。

Ground.bound Dependence.lean 61

如果每種倒追都會停，就可以由任何一個位置追到某個唔再有前提嘅點。

Ground.normal Dependence.lean 72

如果倒追一定停、每次分岔仲會合到，由同一個出發點追得到嘅最終起點得一個。

Ground.transport Dependence.lean 90

如果倒追一定停而且分岔可合，唔理箭嘴方向時連得埋嘅任何兩處，都會追到同一個最終起點。

Ground.one\_source Dependence.lean 100

非空、倒追一定停、分岔可合、全圖連通，四項夾埋保證有唯一共同源頭。

Forks.without\_contact Forks.lean 11

保留終止同分岔會合，容許兩個孤立點，就可以冇共同源頭。

Forks.without\_join Forks.lean 28

保留連通同終止，畀一項同時需要兩項互不相干嘅條件，亦可以冇共同源頭。

## 46

**有源頭就一定唔可以無窮倒追？**

最終行得到同一處，同埋無論行邊條路最終都會停低，兩樣要分清。

Ground.near\_forward Dependence.lean 106

原本順箭嘴行得通嘅路，擦走方向之後仍然行得通。

Ground.near\_backward Dependence.lean 111

原本順箭嘴行得通嘅路，擦走方向之後亦可以掉轉行。

Ground.conditions Dependence.lean 116

有共同源頭就冇完全隔絕嘅孤島，任何一處分岔都可以喺源頭會合。

Ground.exact Dependence.lean 122

喺非空而且倒追一定停嘅網絡入面，有唯一共同源頭同「連通而且每次分岔都會合到」一樣強。

Ground.unique\_primitive Dependence.lean 126

已經有一個唔再需要前提嘅共同源頭嗰陣，圖裏面就冇第二個獨立起點。

Ground.rank Dependence.lean 129

如果每向前追一步，用自然數標出嘅層級都嚴格下降，追溯一定會停。

Forks.without\_stop Forks.lean 51

每個數都依賴更大嘅數。幅圖連通，分岔可合，但係點追都追唔到起點。

Forks. termination\_not\_required Forks.lean 76

每一步都可以直去零，亦可以一直行向更大嘅數。咁仍然有唯一共同源頭，但亦有唔會停嘅路線。

## 47

**喺記錄查到啲乜？**

「查得到」淨係要求有一種對應方法。冇話任何人已經學識呢個方法，亦冇話決定得到結果。

Info.readable\_iff Information.lean 35

如果兩種情況產生同一訊號嗰陣，一道問題嘅答案從來唔變，就可以淨係睇訊號查出答案。調返轉都成立。

Info.complete\_iff Information.lean 45

訊號足以回答所有關於試驗嘅是非題，當且僅當唔同試驗總會畀出唔同訊號。

Info.propagate Information.lean 54

有唯一共同源頭、倒追會停、下游由輸入決定，就可以由源頭相同一路推出全網紀錄相同。

Info.source\_criterion Information.lean 63

喺上述確定性網絡入面，源頭足以分辨所有試驗，當且僅當全網紀錄合埋分得到佢哋。

Info.first\_difference Information.lean 71

如果全網真係有變化，而且下游由輸入決定，得源頭可以喺所有直接輸入唔變嘅時候出現變化。

Info.frozen Information.lean 83

如果下游由輸入決定，倒追又會停，固定共同源頭就會連成個網絡都固定埋。

Info.powers Information.lean 87

訊號分得開所有情形嗰陣，可以將訊號定成每個可能值，就可以實現任何可達情形嘅描述。調返轉亦成立。

Info.signal\_not\_control Information.lean 96

同一個顯示器分得開兩種情況。一個開關兩種都轉得到，另一個淨係轉到一種。睇得出唔保證做得到。

Info.internal\_limit Information.lean 106

如果每種狀態只准用嚟代表一個問題，至少有一條關於狀態嘅是非題呢套代碼列唔到。

Info.two\_laws Information.lean 118

兩點之間一條單向依賴，就可以同時滿足終止、分岔可合同連通。

Info.need\_local\_law Information.lean 129

容許下游自己變嗰陣，就算源頭一直唔變，所有紀錄合埋仍然可以分得開兩種情形。

## 48

**兩個人名點樣連埋一齊？**

先要求啲線索冇矛盾。每條同一人紀錄都可以調返轉用，亦可以沿住條鏈一步步傳落去。

Names.rev Names.lean 25

沿住同一人嘅線索由甲行到乙，反過嚟都得。

Names.trans Names.lean 30

甲同乙沿同一人線索連得埋，乙又同丙連得埋，甲亦同丙連得埋。

Names.same Names.lean 32

如果每一條同一人線索都可信，沿住一串咁嘅線搵到嘅仍然係同一個人。

Names.conflict Names.lean 40

兩團稱呼之間有一條可靠嘅唔同人紀錄，兩邊嘅人就唔可以相同。

Names.card Names.lean 48

兩個稱呼沿同一人線連得埋，啱啱就等於佢哋各自連得到嘅稱呼名單相同。

Names.faithful Names.lean 55

如果冇衝突，就可以將每團連住嘅稱呼各自分畀一個唔同嘅人，滿足所有線索。

Names.consistent Names.lean 59

將所有稱呼分到畀具體嘅人，啱啱要求冇一對講明唔同人嘅稱呼又畀同一人線連埋。

Names.equality Names.lean 65

唔限制可用人數、線索又相容嗰陣，淨係沿同一人線行得通嘅兩個稱呼，先一定指同一個人。

## 49

**幾時排除到另一個人？**

先問兩個稱呼可唔可以合埋。再睇網絡入面相似嘅問題，繞唔過某個人，係咪亦排除咗其他成功嘅隊伍？

Names.fuse Names.lean 71

將乙嘅編號改成甲嘅編號之後，甲同乙就得到同一個編號。

Names.changed Names.lean 73

淨係合併兩組編號，原本唔同而家相同嘅編號只可以來自呢兩組。

Names.can\_merge Names.lean 82

如果兩團之間冇任何唔同人嘅線索，將佢哋合埋當同一個人仍然符合所有已知條件。

Names.inequality Names.lean 92

線索相容嗰陣，兩個稱呼一定指唔同人，當且僅當兩團之間至少有一條唔同人嘅線索。

Names.undecided Names.lean 98

如果既冇同一人嘅鏈，亦冇唔同人嘅證據，就可以構造一份同一人嘅安排，同一份唔同人嘅安排。

Names.elimination Names.lean 104

如果名單真係列齊所有人，而且其他候選人都已經排除，就可以鎖定剩低嗰位。

Network.aligns Network.lean 10

喺試驗路網裏面，決定守唔守得住所有路線嘅人，正正就係通往所有公開終端都一定要經過嗰個人。

Network.one Network.lean 24

將兩個終端都標做人之後，仍然得一位共同必經人。

Network.both\_teams Network.lean 36

共同必經人一個人就守得住全部路線。其他人守住兩個終端都可以成功。

Network.weaker Network.lean 44

有唯一共同必經人，分成兩隊之後都可能兩邊一齊成功。所以兩種條件強度唔同。

## 50

**沿住路線行，邊啲位置唔可以漏？**

畀一串位置畫出一個准許通行嘅範圍。喺裏面行得通，就可以研究邊啲位置係條條路都需要嘅。

Route.start Routes.lean 19

一個准許通行嘅區域裏面行得完某條路，佢就一定包括起點。

Route.last Routes.lean 24

可以喺准許嘅區域裏面行完全程，終點都一定喺裏面。

Route.relax Routes.lean 29

放寬准許通行嘅範圍，原本行得嘅路仍然行得。

Route.prepend Routes.lean 34

喺一條路前面補多一步，再將新起點加落准許範圍，就接得成一條更長嘅路。

Route.append Routes.lean 38

兩段路喺同一個准許範圍內首尾相接，合埋都喺嗰個範圍之內。

Route.plain Routes.lean 43

攞走沿途位置嘅限制，原本行得通嘅路線當然仍然行得通。

Route.paths Routes.lean 48

只要有路，准許所有位置通行嗰陣就行得通。

Route.tails Routes.lean 53

行緊一條合格路線嗰陣，由沿途每一處出發，都可以繼續行到原本嘅終點。

Route.trim Routes.lean 58

刪走由更早嘅出發地根本去唔到嘅位置，唔會破壞經過而家個起點嘅呢一段路。

RouteOrder.closed Routes.lean 71

如果一步一步倒追一定會停，改成每次跨過至少一步亦唔可以無限倒追。

RouteOrder.lower\_of\_ne Routes.lean 80

如果由甲追得到同佢唔同嘅乙，呢條路至少行咗一步。

RouteOrder.no\_loop Routes.lean 85

如果所有倒追都會停，就冇可能行咗幾步又返到原位。

## 51

**點樣畀必經點排先後？**

由收件處向源頭追。如果乙回溯嗰陣一定要經過丙，咁丙就比乙更近源頭，或者兩者相同。

RouteOrder.antisym Routes.lean 89

如果所有倒追都會停，甲追到乙、乙亦追到甲，就只可能係同一個位置。

RouteOrder.minimal Routes.lean 95

倒追會停嗰陣，求其揀一批非空嘅候選位置，當中總有一個再向前都追唔到其他候選。

RouteOrder.self Routes.lean 108

由某點出發嘅每條路都包括佢自己。

RouteOrder.endpt Routes.lean 109

所有通往指定終點嘅路線都包括嗰個終點。

RouteOrder.transfer Routes.lean 111

如果某個必經點唔係出發點，無論第一步點行，行完仍然繞唔過佢。

RouteOrder.below Routes.lean 114

只要去到源頭，就一定去得到必經點。

RouteOrder.comesAfter Routes.lean 117

去源頭一定經甲，由甲去源頭一定經乙，咁原本條路都一定經乙。

RouteOrder.if\_children Routes.lean 120

仲未去到源頭嗰陣，如果第一步無論點揀都繞唔過某點，而家就已經繞唔過佢。

RouteOrder.compare Routes.lean 127

由同一個位置去源頭嘅必經點有先後之分，求其揀兩個，至少有一個係由另一個去源頭嗰陣繞唔過嘅。

RouteOrder.nearest Routes.lean 142

喺一批非空嘅共同必經點裏面，揀得出最接近源頭嗰位，其餘各位去源頭都繞唔過佢。

## 52

**兩兩見面，幾時會有一個共同嘅人？**

淨係計預先標做人嘅位置。兩條路可以經過同一部機器，完全冇共同經手人。

Bottleneck.flip Bottleneck.lean 25

如果甲乙兩端都有同一個繞唔過嘅位置，調轉兩端都一樣。

Bottleneck.backwards Bottleneck.lean 29

兩條路嘅標記互不重疊，調轉先後仍然冇重疊。

Bottleneck.consolidate Bottleneck.lean 35

如果呢邊可以揀嘅每個上一步都同對面有共同必經人，當中就搵得到一個兩邊而家都繞唔過嘅人。

Bottleneck.advance Bottleneck.lean 48

如果雙方而家冇共同必經人，未到源頭嗰邊至少可以向前行一步，仍然保持呢一點。

Bottleneck.lift Bottleneck.lean 55

已經搵到兩條人員唔重疊嘅路，要補嗰個位置又唔會同另一條路上嘅人重疊，就可以放心補上呢一步。

Bottleneck.base Bottleneck.lean 63

一端已經係源頭，雙方又冇共同必經人嗰陣，可以直接揀出兩條經手人互不重疊嘅路。

Bottleneck.disjoint\_routes Bottleneck.lean 70

倒追會停嗰陣，如果雙方冇共同繞唔過嘅人，就搵得到兩條人員完全錯開嘅完整路線。

Bottleneck.pair\_iff Bottleneck.lean 92

由兩個收件點各揀任何一條回溯路線都有人重疊，啱啱就表示有同一個人兩邊都繞唔過。

Bottleneck.common Bottleneck.lean 113

有源頭、有收件點、倒追一定會停嗰陣，如果任何兩條完整路線都有人重疊，就有唯一一位最接近源頭嘅共同經手人。

Bottleneck.from\_gate Bottleneck.lean 130

一旦有個人條條路線都要經過，求其揀兩條路線當然都遇到佢。

Bottleneck.criterion Bottleneck.lean 133

按畀定嘅路網條件，查任何兩條路啲人有冇重疊，等價於查有冇唯一一位最接近源頭嘅共同經手人。

Bottleneck.failure Bottleneck.lean 139

如果網絡裏面搵唔到一個所有路線都繞唔過嘅人，就揀得到兩條經手人完全唔重疊嘅路。

## 53

**由收到嘅差別追到發送嗰邊**

將所有接收者嘅訊息放埋一齊。如果輸入決定輸出，輸出唔同就可以倒查到上游有一處分別。

Transmission.trace\_change Transmission.lean 22

喺下游由輸入決定嘅網絡裏面，如果收件處紀錄有分別，就可以沿一條處處有分別嘅路倒追到源頭。

Transmission. carries\_difference Transmission.lean 40

下游分得清兩次試驗嗰陣，每一個必經崗位嘅紀錄亦一定要分得清呢兩次試驗。

Transmission.clarity Transmission.lean 46

如果收件紀錄分得清所有情況，任何共同必經崗位嘅紀錄都足以分清全部情況。

Transmission.source\_clear Transmission.lean 54

如果收件紀錄分得清所有情況，源頭嘅紀錄亦足以分清全部情況。

Transmission.read\_together Transmission.lean 58

喺指定條件下，源頭同共同崗位可以憑紀錄答同一批關於試驗嘅是非題。

Transmission.source Transmission.lean 91

喺完整網絡條件下，有唯一一個共同源頭。佢喺每種情形都出現，紀錄足以分清所有試驗。

Transmission.channel Transmission.lean 97

對呢種源頭，有唯一一個最接近佢嘅共同人員崗位。呢個崗位同源頭位置唔同，但係分得開嘅試驗一樣多。

Transmission.combined Transmission.lean 104

將兩條推論放喺同一個網絡入面，可以同時確定唯一共同源頭同最接近佢嘅共同經手崗位。

Transmission.no\_visibility Transmission.lean 111

如果下游紀錄分唔清所有試驗，就會有例子係源頭分得清、必經崗位就分唔清。

## 54

**無限咁多人點樣合併名單？**

先討論一個一般嘅數學方法。每次加一個人，再容許合併任何一串互相包含嘅名單。

Chain.le\_self Chain.lean 26

一份名單上面嘅人當然全部喺份名單裏面。

Chain.antisym Chain.lean 28

兩份名單互相包含，列出嘅就係同一班人。

Chain.trans Chain.lean 31

甲名單嘅人全部喺乙裏面，乙名單嘅人全部喺丙裏面，咁甲名單嘅人亦全部喺丙裏面。

Chain.member Chain.lean 34

將幾份名單嘅人合埋，每份原本嘅名單都包含喺總名單裏面。

Chain.extend Chain.lean 50

加多一個揀中嘅人，唔會刪走名單上原本嘅人。

Chain.compareWith Chain.lean 52

同一個符合逐步加入條件嘅階段比較，其他階段一係唔大過佢，一係已經包含佢嘅下一步。

Chain.tight Chain.lean 72

按指定方法形成嘅每個階段，都符合逐步加入嘅條件。

Chain.tower Chain.lean 102

按指定方法逐步擴大嘅名單可以互相比較，任何兩份入面一定有一份包含另一份。

Chain.top Chain.lean 108

每次仲有漏咗嘅人，就揀一個新人，再容許合併一層套一層嘅名單，最後就覆蓋得到所有人。

Chain.induction Chain.lean 120

一項性質喺空名單成立，加任何一個人仲成立，合併一層套一層嘅名單又成立，咁全體名單都有呢項性質。

## 55

**三條表決要求合埋有幾強？**

三條要求係多一票唔會壞事、全體反轉投票結果都反轉，同埋方表逐行同逐欄匯總得到同一答案。

Selection.endpoints Selection.lean 31

如果多一票唔會壞事，全體反轉投票又會令結果反轉，冇人贊成就失敗，全部人贊成就通過。

Selection.exclusive Selection.lean 36

按呢兩條要求，兩隊互不重疊嘅人唔可以各自單獨令議案通過。

Selection.no\_split Selection.lean 40

三條表決規則都成立嗰陣，兩隊單獨過唔到關嘅人，夾埋都過唔到關。

Selection.chain\_limit Selection.lean 68

一串互相包含嘅隊伍，無論幾長，如果隊隊都過唔到關，三條規則保證夾埋仍然過唔到。

Selection.single Selection.lean 86

就算有無限咁多人參加，只要符合三條規則，都有一個人可以單靠自己一票令議案通過。

Selection.individual Selection.lean 95

如果多一票唔會壞事，全體反轉投票會令結果反轉，有一個人單獨就過到嘅話，冇佢就一定過唔到。

Selection.identity Selection.lean 106

如果總結果永遠跟住甲投嘅票，又永遠跟住乙投嘅票，甲乙就係同一個人。

Selection.exactly\_one Selection.lean 109

三條規則一齊保證有唯一一位決定者，總答案一直同佢個人嘅答案相同。

Selection.point\_laws Selection.lean 114

事先定好一位決定者，用佢嘅答案做總答案，的確符合三條規則。

Selection.as\_point Selection.lean 117

如果一條規則喺任何投票都總係同某個人嘅答案相同，佢同直接讀取嗰一票就係同一個函數。

Selection.characterization Selection.lean 122

三條表決要求夾埋，同「總係有而且淨有一個人嘅票決定結果」一樣強。

Selection.no\_anonymous Selection.lean 132

如果有兩個唔同嘅人，就唔可以一面滿足呢三條要求，一面堅持單獨交換任何兩個人嘅票都唔會改變總結果。

## 56

**少一條規則，結果可以點變？**

先用幾個小例子查三條條件，再分開問「所有人一齊得到幫助」同「每個人各自得到幫助」。

Choices.more\_mono Choices.lean 19

三個人按多數表決已經通過，加多一張贊成票唔會令佢失敗。

Choices.more\_dual Choices.lean 25

三人表決將每個人嘅票都反轉，多數決嘅結果亦跟住反轉。

Choices.table\_result Choices.lean 33

同一張三人方表，先逐行按多數匯總會通過，先逐欄按多數匯總就失敗。

Choices.without\_exchange Choices.lean 36

三人多數決符合頭兩條要求。少咗行列交換呢條，整體結果唔一定由一個人決定。

Choices.without\_dual Choices.lean 46

只要有一個人贊成就通過。呢個做法符合單調同行列交換，但唔保證反轉啲票結果就反轉，所以亦唔一定要聽某一個人。

Choices.without\_mono Choices.lean 62

永遠攞某一票嘅反面，可以反轉、可以交換次序，但係唔符合多一票唔會壞事，結果亦冇照抄任何一個人嘅票。

Choices.common Choices.lean 82

如果全體成功嘅規則符合三項要求，每個受益者又都冇兩隊互不相交嘅成功隊伍，就搵得到同一個人決定各人嘅成功。

Choices. joint\_can\_hide\_backups Choices.lean 99

即使全體一齊成功淨係睇某個人，個別受益者仍然可能另有幫手。所以「全體」同「每個」要分開查。

## 57

**條條路都遇到邊個？**

一隊人成功，意思係無論行邊一條完整路線，都一定遇到隊裏面至少一個人。

Cuts.increasing Cuts.lean 23

一隊人已經守得住全部傳遞路線嗰陣，再加人手都守得住。

Cuts.presence Cuts.lean 28

有收件點又去到源頭嗰陣，某人自己守得住每條路，啱啱等於佢係共同必經人。

Cuts.all\_or\_none Cuts.lean 40

只要一隊守唔住，剩低嘅人就一定守得住。呢條要求同任何兩條路都有人重疊等價。

Cuts.sole Cuts.lean 61

除咗指定嗰個人，其他人全部聯手都守唔住，啱啱就表示有一條路唔會遇到任何其他經手人。

Cuts.exact\_person Cuts.lean 76

所有隊伍成唔成功淨係睇某個人有冇參加，啱啱要求條條路都遇到佢，而且至少有一條路得佢一個經手人。

Cuts.dual\_point Cuts.lean 89

喺倒追會停嘅有根路網裏面，每次分隊啱啱得一邊成功，當且僅當有一個人人都繞唔過、而且有一條路淨係經佢嘅人。

Cuts.coincide Cuts.lean 103

對呢類守路規則，只要每次分隊啱啱得一邊成功，三條表決要求就已經全部成立。

Cuts.no\_second Cuts.lean 111

如果每次分隊啱啱得一邊成功，就冇可能有兩個唔同嘅人各自單獨守得住全部路線。

## 58

**有能力幫人，同願意幫人**

一張券有兩種用法。先講清楚能力同成本，再比較唔同計分方法會點揀。

Gift.singles Gift.lean 23

如果計分唔理任何人嘅名，任何兩種得一個人受益嘅結果都應該同分。

Gift.strict\_iff Gift.lean 31

如果單人受益同分、幫多一個人總係更好，另一種安排嚴格好過得一個人受益，當且僅當有至少兩個人受益。

Gift.capacity Gift.lean 57

符合表決條件、各人又冇獨立後備隊伍嗰陣，有唯一一位參加者，自己就可以令全體成功，而且所有成功隊伍都需要佢。

Gift.outcome Gift.lean 74

如果關鍵參加者自己一個就可以令所有人受益，而佢選擇放棄自己嗰份，實際受益嘅就啱啱係其餘嘅人。

Gift.offered Gift.lean 78

按呢啲能力同計分前提，可以將自己嗰份好處轉畀人嘅關鍵人得一個。要嚴格更好，至少要有另外兩個人受益。

Gift.still\_more Gift.lean 90

畀指定嘅人額外加分，都可以保留「原本受益嘅一個都唔少，再加多一個就更好」呢條要求。

Gift.reversal Gift.lean 101

喺同樣兩種換領方法之下，淨係畀自己嗰份額外加權就足以反轉偏好，同時仍然歡迎多一個人受益。

Roster.sample Roster.lean 10

名單有足夠多嘅唔同對象，就可以幫指定數量嘅編號各配一個唔同對象。

Roster.expand Roster.lean 25

如果甲裏面每個人都可以對應到乙裏面唔同嘅人，乙容納到嘅唔同人數至少同甲一樣多。

Roster.capacity\_of Roster.lean 29

如果所有人都可以喺有限座位裏面各佔唔同嘅位，就有一個準確人數，啱啱列得出咁多人，但係再多一位就唔得。

Roster.finite\_score Roster.lean 41

任何有限人數都有一種計分法，唔睇名，而且原本嘅人繼續受益嗰陣，幫多一個人就更好。

Roster.test\_case Roster.lean 81

三個人嘅換領能力相同，兩種都歡迎多一個人受益嘅評價方法，仍然可以對應唔應該交券有相反評價。

## 59

**分開消息嘅時間同生命嘅時間**

兩次試驗過去嘅輸入一樣，之後嘅答案唔同。另要求必經崗位只可以由本人活住嗰陣發言。

History.view\_iff History.lean 54

截至某一刻嘅兩段紀錄完全相同，即係每個唔遲過嗰一刻嘅時刻，紀錄都一樣。

History.causal History.lean 62

如果任何時刻之前嘅結果都由截至嗰個時候嘅輸入決定，成段結果亦由成段輸入決定。

History.lost\_signal History.lean 68

喺只准本人活住嗰陣發言嘅崗位，承擔者冇生命嗰刻唔會發出訊息。

History.silent History.lean 74

如果舊紀錄一致，之後成段時間承擔者都冇生命，又冇人代發，咁兩次試驗喺呢個崗位嘅紀錄仍然一致。

History.living\_window History.lean 85

如果舊輸入相同，新答案有別，而分別一定經過一個只可以由活人親自發言嘅崗位，嗰個人中間至少有一刻活住。

History.actual\_again History.lean 94

將已經確認嘅死亡同同一個人後來活住嘅時刻連起嚟，就可以得到死後曾經再活呢段時間關係。

History.same\_bearer History.lean 101

喺完整網絡條件下，知道同一位必經者真係死過，又有符合本人發言限制嘅新回應，就推得到佢喺限定期內再活過。

History.next\_slot History.lean 110

如果得到嘅時間範圍淨係剩低緊接住嗰格，所講嘅生命活動就發生喺呢格。

History.fresh\_origin History.lean 117

喺下游唔可以無故改變亦唔可以預知將來嘅網絡裏面，新答案嘅分別一定對應到源頭後來出現嘅新分別。

## 60

**將預錄同即時回答做成實驗**

終端淨係接駁到某一個傳話崗位。改接線未必改變輸出，所以淨係睇紀錄都有可能搵錯必經者。

Relay.src Relay.lean 34

喺傳話試驗嘅接線入面，每個位置都追得返去同一個唔再依賴其他地方嘅源頭。

Relay.graph Relay.lean 43

呢組接線符合追溯會停、分岔可合、全圖連通三條條件。

Relay.gate Relay.lean 52

接咗去終端嗰位傳話人，喺每條完整路線都繞唔過。

Relay.short Relay.lean 63

每個終端都寫得出一條淨係用終端、接咗線嘅人同源頭三處嘅完整路線。

Relay.unique\_gate Relay.lean 69

沿最短嗰條路線核對，除咗接咗線嘅人，就唔會再有另一位所有路線都繞唔過嘅經手人。

Relay.first Relay.lean 77

呢位傳話人就係最接近源頭嘅共同經手人。

Relay.signal Relay.lean 91

喺指定時刻發一個訊號，就可以靠訊號紀錄分辨兩種輸入值。

Relay.echo Relay.lean 96

如果接收唔早過發出，兩次發送紀錄截至某一刻冇分別，延遲送達嘅紀錄亦唔會提早出現分別。

Relay.causalPast Relay.lean 106

如果發送唔遲過接收，呢套傳話試驗就冇用到當時仲未產生嘅輸入。

Relay.laws Relay.lean 117

跟先發送、後接收或者同時發生嘅次序，傳話試驗的確符合列出嘅全部網絡條件。

## 61

**時間差點樣改變判斷？**

呢組將生前記做第 0 格，死亡記做第 1 格，比較第 2 格先收到訊息嘅唔同解釋。

Relay.original Relay.lean 128

試驗源頭喺每種情況都出現，亦可以靠紀錄分清所有情況。

Relay.channel Relay.lean 131

試驗入面嘅必經崗位同源頭位置唔同，同時又傳遞咗足以分清所有情況嘅資訊。

Relay.chosen\_iff Relay.lean 135

某人係我哋要搵嘅第一位必經者，當且僅當接線實際經過佢。

Relay.timing Relay.lean 141

呢套試驗要產生新回應，一定要喺原本嘅截止點之後先發送，亦要喺新期限之前或者當時收到。做到呢兩點亦就夠。

Relay.involved Relay.lean 170

試驗入面所有人員崗位都喺同一刻輸出，所以淨係准活人發言，啱啱就等於所有呢啲人喺發送嗰陣都活住。

Cases.died Cases.lean 26

兩份試驗日曆裏面嘅指定人都曾經活過，第一日已經死咗。

Cases.recovered Cases.lean 30

喺呢兩份日曆，指定人會唔會再活住，啱啱由之後恢唔恢復嗰個掣決定。

Cases.still Cases.lean 39

冇恢復嗰份日曆裏面，指定人由第一日起一直冇生命。

Cases.old Cases.lean 57

預先錄好嘅方案既容許後來再活，亦容許一直冇再活。兩種情況都符合實驗條件。

Cases.newTrial Cases.lean 62

當時先產生新答案而且本人恢復咗嘅方案，亦的確滿足到完整試驗條件。

Cases.late\_but\_old Cases.lean 67

預先錄好再寄送嘅例子，無論等幾耐都唔符合「舊紀錄相同，後來答案分開」嘅新問題條件。

## 62

**一早揀好嘅劇本點樣運作？**

最初發出一個編號，自動系統按編號揀出要送嘅答案。呢個構造容許任意查表，冇要求現實裏面行得通。

Archive.coding Archive.lean 38

幫每條公開紀錄加上統一嘅格式標記，仍然分得出原本邊啲內容相同。

Archive.key\_read Archive.lean 42

每次試驗用自己嘅編號，讀一次呢個編號就分得開唔同試驗。

Archive.read Archive.lean 47

如果公開紀錄原本冇重複，加上統一發佈格式之後仍然冇重複。

Archive.key\_iff Archive.lean 51

喺呢個構造裏面，兩次唔同試驗喺源頭或者關鍵崗位嘅紀錄，只會喺發出編號之前保持相同。

Archive.causal\_iff Archive.lean 67

成套紀錄可以準時發佈又唔提早用將來嘅資料，啱啱要求唔同試驗喺編號到達之前冇唔同輸出。

Archive.laws Archive.lean 89

唔同試驗有唔同紀錄，編號到達之前又冇分歧嗰陣，構造出嚟嘅系統就符合傳遞網絡嘅全部要求。

Archive.role Archive.lean 99

預先編排嘅系統仍然有合規嘅共同源頭，同埋傳遞晒全部分辨資訊嘅必經崗位。

Archive.active Archive.lean 105

喺呢個構造裏面，只要所有人交付編號嗰陣活住，之後自動發佈就唔違反本人只喺活住嗰陣先發言嘅限制。

Archive.fresh\_iff Archive.lean 112

如果跟時間次序，新分別出現，當且僅當編號喺原截止點之後發出，而且公開紀錄喺新期限之內有分別。

## 63

**公開記錄要幾長先夠？**

如果冇獨立限制幾時揀劇本，就算原封不動保留所有公開訊息，都寫得出兩種相反嘅生命結局。

Archive.recordable Archive.lean 147

畀定每種試驗唔同嘅公開紀錄，如果一開始就可以分配編號，後來有冇恢復都可以照樣送出呢啲紀錄。

Archive.no\_public\_test Archive.lean 155

無論公開紀錄幾長，只要容許預先揀劇本，仍然可以有兩張相反嘅生命日曆。兩張都通過網絡檢查。

Archive.compatible\_live Archive.lean 163

有啲遲啲先分開嘅紀錄，亦可以由後來恢復咗嘅人當時回答，同時符合真正新回應嘅條件。

Archive.remove\_duplicates Archive.lean 171

將完全重複嘅公開紀錄合併成一種輸出，每次原本嘅試驗仍然搵得返自己成段紀錄。

Archive.nobody Archive.lean 184

喺一個具體嘅二人故事裏面，一個人死後冇恢復，另一個人一直活住，所以冇人死後再活。

Archive.stronger\_target Archive.lean 194

只要容許預先編排，一套紀錄就算經過指定嘅個人路線，都保證唔到任何要求有人死後再活嘅更強主張。

Archive.existence\_only Archive.lean 202

只要一項完整主張至少要求有人死後再活，就唔可能喺每一種非空範圍同所有生命日曆裏面都單憑非空本身推出。

Archive.both\_signs Archive.lean 209

喺同一個非空範圍，可以安排有人死後再活，亦可以安排冇任何人死後再活。

Archive.all\_logs Archive.lean 217

容許預先揀劇本又唔限制查表能力嗰陣，每組公開紀錄都容許相反嘅生命結局，重複紀錄都處理得到。

## 64

**同一條消息可以排除啲乜？**

固定公開紀錄同固定所有位置嘅完整紀錄，係兩種唔同嘅檢查。兩者都未必確定到後來嘅生命狀態。

Cases.fresh Cases.lean 70

即場回答嘅例子符合舊紀錄完全相同、第二日出現唔同新回應嘅要求。

Cases.same\_visible\_history Cases.lean 73

一早錄好同當時先答可以用同一套接線，所有公開終端喺所有時刻嘅紀錄完全相同。

Cases.output\_is\_sensitive Cases.lean 79

就算答案可以準確反映兩種唔同輸入，都有可能係預先錄好嘅。

Cases.both Cases.lean 86

固定人名、路線同全網訊息，仍然有一張後來活住、一張從來冇再活嘅生命日曆。

Cases.even\_identified Cases.lean 94

就算進一步規定源頭位置同傳話崗位都由同一個人負責，預先錄好嘅例子仍然容許兩種相反嘅生命結局。

Cases.strong\_independence Cases.lean 100

呢啲結構條件全部加埋已經確認嘅死亡，仍然唔夠保證後來活過，亦唔夠保證後來一直冇活過。

Cases.stronger Cases.lean 108

如果一項更強嘅主張一定要包括指定人死後再活，上面實驗嘅共同條件亦唔夠保證呢項更強嘅主張。

Cases.from\_existence Cases.lean 113

喺呢個具體模型，連更強嘅實驗條件都推唔出嗰類主張，就更加唔可以單靠非空推出。

Cases.next\_life Cases.lean 120

知道崗位只准嗰個人親自發言，第一日佢已經死咗，第二日又出現真正嘅新回應，就確定到佢第二日活住。

## 65

**邊日第一次活着？**

程式代答、同一個人擔任兩個角色、保留紀錄換接線，都可以獨立試驗。日期仲需要上限同下限嘅根據。

Cases.realized Cases.lean 128

上面嘅條件推論有一個真係寫得出嚟嘅數學例子，啲前提冇互相衝突。

Cases.machine Cases.lean 131

如果容許機器喺本人死後代發，連的確係後來先畀出嘅新回應，都保證唔到本人後來活住。

Cases.no\_identification Cases.lean 139

同樣嘅完整試驗、死亡同後來嘅新回應，可以由同一個人負責源頭同崗位，亦可以由唔同人負責。

Cases. same\_records\_different\_gate Cases.lean 148

保留晒所有位置嘅訊息紀錄，淨係改接線，所有路線都要經過嘅人就可以變做另一個人。

Calendar.unique\_time Calendar.lean 19

同一次死亡之後，唔會有兩個唔同日子都係首次恢復嘅日子。

Calendar.interval Calendar.lean 22

要證明某一日係首次恢復，一定要排除之前空檔已經活過，又要確認到嗰日為止已經活過。兩項加埋亦就夠。

Calendar.third\_iff Calendar.lean 34

受死嗰日計第一日，第三日首次恢復啱啱就係第二日未活、第三日已活。

Calendar.date Calendar.lean 48

如果確定期限之前嘅日子都冇生命，到期又驗到一次必須經本人嘅新回答，就確定到第一次恢復嘅日子。

Calendar.inclusive Calendar.lean 56

將死亡、第二日未活、第三日內嘅新回應同本人限制放喺同一個網絡，就得到第三日首次恢復同埋死後曾經再活。

## 66

**一次新嘅回答可以限定到邊一日？**

保持答案唔變，淨係換生命日曆。再搵出邊啲格一定要寫「活住」，邊啲可以留空。

Calendar.dies Calendar.lean 73

構造出嚟嘅日曆，無論點揀遲過第一日嘅恢復時間，第一日都符合已死嘅定義。

Calendar.when Calendar.lean 76

由指定日子開始持續恢復嘅日曆，首次恢復嘅日子的確就係指定嗰日。

Calendar.test\_at Calendar.lean 84

只要恢復唔遲過發送、發送唔遲過接收，就可以喺呢類實驗同時滿足死亡、本人發言同傳遞條件。

Calendar.any\_time Calendar.lean 91

保留同一次新回答同全部發送資料唔變，第一日之後直至回答嗰日，任何一日都可以係首次恢復日。

Calendar.fixed\_data Calendar.lean 98

同樣係第三日嘅回答，可以配第二日已經恢復，亦可以配第三日先恢復嘅時間表。

Calendar.actual\_third Calendar.lean 106

一個具體例子同時滿足第一日死亡、第二日未活、第三日有新回答兼且首次恢復，講明啲條件可以一齊成立。

Coverage.sound Coverage.lean 26

「本人活住先可以發言」啱啱要求將本人真係發出內容嘅每個時刻都列入活住嘅時刻。

Coverage.range Coverage.lean 31

畀定已知活住嘅時刻同容許活住嘅範圍，合格日曆啱啱填喺兩條界線之間，仲要保留所有本人發言嘅日子。

Coverage.extremes Coverage.lean 38

只要條件有解，將活住嘅日子填到最低限或者最高限，兩種填法都合格。

Coverage.complete Coverage.lean 47

無論提出幾多個指定日子，要查佢哋喺所有合格日曆裏面係咪都成立，淨係要查最低同最高兩種填法。

## 67

**活動記錄可以伸延幾遠？**

每格都問一次，同埋問過好多次、甚至問過無限咁多次，要分開比較。

Coverage.forced Coverage.lean 57

冇其他生命規律嗰陣，某日一定活住，啱啱就係因為原有嘅生命紀錄或者已確認嘅本人發言。

Coverage.excluded Coverage.lean 61

限制相容嗰陣，某日一定冇生命，啱啱等於容許活住嘅範圍原本就排除咗嗰日。

Coverage.after\_iff Coverage.lean 65

要保證某日之後至少又活過一次，至少要有後來一日，因為紀錄或者本人發言而一定要填「活住」。

Coverage.finite\_limit Coverage.lean 74

如果獨立保證同本人輸出只去到某個有限日期，總可以喺更遠處補一格冇生命，保證唔到永久持續。

Sequence.earlier Sequence.lean 15

如果兩次試驗嘅舊紀錄一直相同，當然亦可以將舊紀錄嘅檢查點向前移，後面答案嘅分別仍然喺度。

Sequence.forever Sequence.lean 21

死亡、隔日冇生命、必經本人，同埋由第三日起日日都有真正嘅新回答，足以逐日推出由第三日起一直活住。

Sequence.past Sequence.lean 46

每種試驗淨係喺指定時刻發一次訊號嘅系統，全程可以只用當時已經攞到嘅資料。

Sequence.laws Sequence.lean 53

如果各次試驗嘅訊號時刻互不相同，呢套單訊號安排就滿足網絡要求。

Sequence.base Sequence.lean 67

即使每次試驗得一個訊號，亦可以同時有共同源頭同傳遞完整資訊嘅必經崗位。

## 68

**一路有回答同生命持續**

由第三日起逐日檢查，可以畀出最強嘅時間保證。確認由邊個負責，仲要配合兩次有重疊嘅權限紀錄。

Sequence.voice Sequence.lean 74

呢組試驗嚴格符合本人發言要求，當且僅當每個發言者喺所有可能發言嘅時刻都活住。

Sequence.ask Sequence.lean 84

將較早發訊號嗰次試驗同更遲嗰次比較，可以喺前一次發訊號嗰刻驗出新分別。

Sequence.repeated Sequence.lean 100

將試驗安排成由第三日起，日日各有一種發訊號嘅可能，就可以逐日檢驗新回答。

Sequence.achieved Sequence.lean 106

呢個具體例子符合全部網絡條件，第一日死亡、第二日未活，由第三日起日日都驗得到新回答。

Sequence.intermittence Sequence.lean 120

第三、五、七日咁隔日有符合要求嘅新回答，就算有無限咁多次，中間某一日都仍然可以冇生命。

Identification.utterance Identification.lean 20

兩次試驗淨係隔一格，如果舊紀錄全部相同而新答案唔同，必經崗位至少喺其中一次試驗嗰格真係發出咗內容。

Identification. earlier\_source Identification.lean 38

喺指定嘅確定性網絡，核對全網舊紀錄相同，同淨係核對共同源頭嘅舊紀錄相同等價。

Identification.listed Identification.lean 46

如果淨係名單上嘅人有資格發訊息，必經崗位喺新回應嗰格就一定要由名單入面嘅人負責。

Identification.identify Identification.lean 54

兩個時段各有新回應，同一崗位一直由同一個人負責，兩份資格名單得一個可能嘅共同人選，就可以認出佢。

## 69

**點樣靠兩次試驗認出乙？**

講完搵人嘅一般推論，再固定三名候選人逐項查。名單只講邊個有資格，仲要另行認定邊個有行動。

Identification.named\_date Identification.lean 63

由網絡同兩次回應搵出共同崗位同承擔者。另有已確認嘅死亡、第二日未活同本人限制，先推得到第三日首次恢復。

Identification. named\_series Identification.lean 81

再要求由第三日起每一格都驗得到新回應，就可以對兩份名單認出嘅同一個人推出生命持續。

Lists.overlap Lists.lean 38

兩個時段嘅資格表都可以出現嘅人，只可以係乙。

Lists.not\_single Lists.lean 41

兩份名單分別都有兩個唔同嘅合格者，任何一張單獨攞出嚟都冇指明唯一人選。

Lists.past Lists.lean 46

三人試驗喺任何時間都冇用到將來先收到嘅資料。

Lists.laws Lists.lean 56

呢張具體嘅三人接線圖的確符合所有傳遞條件。

Lists.pin Lists.lean 69

呢部具體設備裏面，只要有人員崗位發出訊號，查接線就確定到係乙所在嘅崗位同嗰次預定嘅時刻。

Lists.access Lists.lean 79

呢部設備嘅每次本人輸出都符合對應時刻嘅資格要求。

Lists.personal Lists.lean 84

固定由乙負責嗰陣，設備裏面每次人員輸出都發生喺相應嘅人活住嗰陣。

Lists.before Lists.lean 89

例子入面乙之前活過，第一日已經死咗，第二日仍然冇生命。

## 70

**輪班反例同上冊嘅時間定義**

先驗證三個人嘅具體例子，再將生命日曆同上冊對照。對照項會單獨讀入上冊嘅解釋。

Lists.repeated Lists.lean 92

由第三日起，每一格都有兩種之前相同、後來分開嘅測試。

Lists.realized Lists.lean 110

實際構造出嚟嘅例子搵得到唯一嘅首個必經崗位，確定負責嘅人係乙，仲推得出佢第三日首次恢復、第四日仍然有生命。

Lists.continued Lists.lean 116

同一份三人實驗仲符合逐日繼續測試嘅條件，所以推得出由第三日起一直有生命。

Lists.relay Lists.lean 124

改做甲同丙輪更，每條訊息仍然由一個活住又有資格嘅人發出，乙就可以一直冇恢復生命。

Comparison.exact17 Comparison.lean 28

按上冊已經規定嘅解釋，第 17 項啱啱等價於按人性喺第三日首次恢復生命。

Comparison.transport17 Comparison.lean 36

講明點樣對齊人物同受死日之後，上冊第 17 項同新日曆裏面嘅第三日首次恢復可以互相推出。

Comparison.pattern17 Comparison.lean 41

上冊已經規定生命要持續，所以一符合第 17 項，死後每一日嘅狀態都跟住確定。

Comparison.projection Comparison.lean 56

淨係比較由受死日起計嘅生命日曆嗰陣，對得上上冊第 17 項嘅日曆，亦對得上上冊某個全部 31 項都成立嘅例子。呢個結論只涉及呢一欄。

Comparison.instantiates Comparison.lean 68

由第三日起一直活住嘅例子，喺時間欄對得上上冊一個滿足全部 31 項嘅模型。

## 71

**同上冊第 17 項對照**

淨係核對由受死起計嘅生命日曆。上冊其他條件仍然要另外畀出。

Comparison.never Comparison.lean 73

一直冇恢復嗰份日曆，對唔上上冊第 17 項。

Comparison.old\_independent Comparison.lean 77

同一份預錄訊息同同一個人可以配兩張日曆，一張對得上上冊完整例子嘅時間欄，另一張連第 17 項都對唔上。

Comparison. fresh\_independent Comparison.lean 87

就算已經確定有新回答同死後真係恢復咗，首次日期仍然可以唔同。一張日曆符合舊模型所需嘅時間條件，另一張唔符合。

Comparison.alternative Comparison.lean 102

如果人物同時間都對好咗，另外查明第二日未活同第三日有本人新回應，就可以按原有解釋推出第 17 項。

Comparison.nonvacuous Comparison.lean 111

的確有一組合格資料同時滿足頭先嘅額外要求，得出結論嘅原因唔係條件互相矛盾。

Comparison.complete\_time Comparison.lean 121

喺逐日有新回答等要求下，所得日曆可以對上上冊某個完整模型，其他欄仍然由上冊嘅例子提供。

Comparison.gaps\_matter Comparison.lean 132

隔日回答嗰張日曆，就算第三日首次恢復，亦滿足唔到上冊規定嘅持續性，所以對唔上第 17 項嘅完整解釋。

Comparison.read\_day Comparison.lean 143

求其指定起算日同人物，只要對應關係真係成立，就可以喺兩份日曆之間核對首次恢復嘅講法。

## 72

**返到最初嘅非空前提**

喺任何非空範圍裏面，如果其他數學條件唔限制生命日曆，就可以構造出兩種相反嘅填法。

Comparison.named\_route Comparison.lean 150

唔預先指定邊個崗位起決定作用。用網絡、兩張資格表同新回應推出承擔者同第三日首次恢復，仲要將佢獨立對應到上冊嘅人物。

Comparison.three\_people Comparison.lean 161

三人例子畀得出一張對得上上冊第 17 項嘅日曆。對得上嘅係時間欄，冇將實驗入面嗰個人認定做歷史上嘅耶穌。

Comparison.no\_name\_rescues Comparison.lean 171

喺冇人死後再活嘅例子裏面，就算事後任揀名同日子，都搵唔到一個對得上第 17 項嘅安排。

Comparison.necessary\_part Comparison.lean 186

如果某人嘅死亡同生命日曆對得上上冊一個完整模型，當然亦對得上當中嘅第 17 項。

Comparison.arbitrary\_name Comparison.lean 197

畀定任何候選人，都可以令兩張日曆截至第二日完全相同。之後一張對得上上冊完整例子嘅時間欄，另一張就揀邊個都對唔上第 17 項。

Comparison.free\_background Comparison.lean 216

任何額外背景只要有非空例子，亦冇限制生命日曆點填，就仍然容許上面兩種相反嘅補法。

Comparison. from\_bare\_existence Comparison.lean 224

單靠非空，既保證唔到有人經歷第 17 項所需嘅死亡同恢復，亦否定唔到有安排同上冊完整例子嘅日曆相容。

頁碼 · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[存在嘅內在結構](book-3-1.md#1)

[讀書指南](README.md) · [一齊讀 (5)](lessons.md) · [聖經段落 (66)](scripture.md) · [聖經問答 (265)](questions.md) · [前提 (144)](premises.md) · [結論 (49)](claims.md)
