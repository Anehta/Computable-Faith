# Credo · 2 · 從存在到基督？ · 41–72

[導讀](README.md) · [一同研讀 (5)](lessons.md) · [經文出處 (66)](scripture.md) · [經文問答 (265)](questions.md) · [前提 (144)](premises.md) · [結論 (49)](claims.md)

繁體中文 · [English](../en/book-2-2.md) · [简体中文](../zh-Hans/book-2-2.md) · [語言索引](../../LANGUAGES.md)

閱讀版沿用原書頁碼。圖示、公式和實驗請對照原版。

頁碼 · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72)

## 41

**“至少有幾個”怎樣寫出來**

先保證能數出指定件數，再把許多個小問題組合成一張按數目查答案的表。

Equality.fill\_depth Spectrum.lean 43

連續要求多找幾件不同對象，會增加同樣多層量詞。

Equality.makes\_space Spectrum.lean 50

已經找出若干不同對象，就知道任何更短的名單都無法列全它們。

Equality.fill\_correct Spectrum.lean 64

若手上已有若干互不相同的對象，還能再找出足夠多的新對象，恰好等於總容量足夠。

Equality.atLeast\_correct Spectrum.lean 85

這裡寫出的“至少有這麼多”這句話，確實表達了數量下限。

Equality.capacity Spectrum.lean 88

一個有固定數目座位的房間能否坐下指定人數，恰好取決於人數是否超過座位數。

Equality.sharp Spectrum.lean 98

要檢驗“至少有下一件”，少一個就會答錯。一般情況下，檢查上限不能再降。

Equality.word\_ok Spectrum.lean 109

把程序裡的“是”或“否”寫成邏輯句子，答案保留不變。

Equality.yes\_branch Spectrum.lean 112

條件成立時，看第一個備選答案就夠了。

Equality.no\_branch Spectrum.lean 117

條件不成立時，看第二個備選答案就夠了。

## 42

**哪些問題連問也問不出來**

範圍只包括一階邏輯、相等和沒有其他含義的變量。引入名字、顏色或關係就要重新研究。

Equality.profile\_correct Spectrum.lean 126

把每種數量對應的答案編成逐級提問。數量超過設定上限時，最後一格的答案就一直沿用。

Equality.profile\_depth Spectrum.lean 140

這串按數量提問的問題，所用的嵌套深度不超過預定上限。

Equality.sizes\_only Spectrum.lean 153

在純相等語言中，每個不留空位的句子都能用數量門檻的組合代替，有限或無限範圍都適用。

Equality.spectra Spectrum.lean 165

按對象數從零起列出真假。能由純相等句表達的，恰好是到某一項之後不再改變的答卷。

Equality.formula\_fixed Spectrum.lean 189

只留一個待指認的位置，又沒有額外名字或關係時，整體換名不會影響判斷。

Equality. formulas\_cannot\_name Spectrum.lean 193

如果一條這樣的公式選中了唯一一個對象，原來就不可能有兩個不同對象。

Equality.no\_parity Spectrum.lean 197

沒有一個固定的純相等句，能對所有正整數大小的範圍判斷數量是否為偶數。

Equality.nat\_room Spectrum.lean 205

不管指定多少個位置，自然數中總有足夠多的不同數。

Equality.no\_finiteness Spectrum.lean 209

凡是對每一個有限非空範圍都成立的純相等句，對所有自然數組成的無限範圍也成立。

## 43

**眼前有和處處都有**

“必然”始終相對於給定的全部可能情形。不能把眼前的非空自動搬到所有情形裡。

Possibility.unavoidable Possibility.lean 21

在每個事物都必須帶上它所需條件的情形裡，該情形有東西恰好意味著共同源頭在場。

Possibility.necessary\_iff Possibility.lean 25

在依賴都受尊重時，共同源頭出現在每一種情形，恰好需要每種情形都非空。

Possibility. one\_necessary\_source Possibility.lean 30

把共同源頭的三條網絡條件加上每個世界非空、在場者所需的也在場，就能得到一位每處都在的唯一源頭。

Possibility. path\_characterization Possibility.lean 42

如果所有遵守依賴關係的名單，只要有甲就必有乙，那恰好說明沿依賴能從甲走到乙。

Possibility. robust\_necessity Possibility.lean 46

檢查所有符合依賴關係的非空名單時，只有共同源頭是每份名單都不能少的。

Possibility. no\_modal\_shortcut Possibility.lean 59

即使眼前有東西、圖中有唯一源頭，若還允許一份空名單，也沒有每處都在的對象。

Possibility.shifting Possibility.lean 69

甲乙輪流出現。每次都有人，卻沒有一個人每次都在。

Possibility. common\_by\_omission Possibility.lean 82

每份名單非空，可同時去掉兩份名單各自缺席的人，且有一份有限名單，就必有至少一人從不缺席。

Possibility.endless\_loss Possibility.lean 106

不斷提高整數名單的起點。每份都非空，能繼續篩，但每個整數遲早會被篩掉。

Possibility. indistinguishable\_doubles Possibility.lean 114

所有規定都滿足時，也可能有兩個人永遠一起出現，不能僅憑常在就說只有一個。

## 44

**共同在場，人數為何仍不確定**

名單可以篩到最小，只說明留下的人每次都在。他們之間能否互相分開，還要另查。

Presence.minimum Presence.lean 23

如果能合併缺席並有一份有限名單，可以找到一份恰好只列了全部常在者的名單。

Presence.iff\_minimum Presence.lean 49

有一份有限名單時，允許合併任意兩份缺席信息，恰好等價於有一份只列所有常在者的名單。

Presence.unique\_pattern Presence.lean 55

在各項名單條件下，至少一人常在。常在者的出場規律只有一種。

Presence.unique\_bearer Presence.lean 61

再要求任何不同兩人都能被某份名單分開，常在者才被保證只有一人。

Presence.joint\_room Presence.lean 72

在“有一個可選對象，其餘始終在場”的例子裡，總能同時保留兩份名單的缺席信息。

Presence.necessary\_room Presence.lean 80

在這個例子裡，除了那個可以不來的對象，其他每一位都從不缺席。

Presence.mem\_enum Presence.lean 92

生成的有限編號名單，確實把每個編號都列了進去。

Presence.any\_size Presence.lean 103

想讓恰好幾個人始終在場，任何正整數都能實現。即使名單有變化，出場規律仍可只有一種。

## 45

**一條依賴怎樣連成一條路**

這裡沿箭頭從結果追向條件。終止、分叉會合與連通三項分別解決不同問題。

Path.one Dependence.lean 20

一步直接依賴也是一條依賴路徑。

Path.append Dependence.lean 22

先能追到甲，再從甲追到乙，兩段接起來就能到乙。

Path.along Dependence.lean 27

一項性質如果每經過一條邊都能保留，就能沿整條有限路徑傳到另一端。

Ground.pinned Dependence.lean 56

一個沒有前提條件的點，從它再向前追只能停在自己。

Ground.bound Dependence.lean 61

如果每一種倒追都會終止，就能從任一位置追到某個不再有前提的點。

Ground.normal Dependence.lean 72

如果倒追必停、每次分叉還能會合，同一個出發點能追到的最終起點只有一個。

Ground.transport Dependence.lean 90

若倒追必停且分叉可合，忽略箭頭後相連的任意兩處都會追到同一個最終起點。

Ground.one\_source Dependence.lean 100

非空、倒追必停、分叉可合、全圖連通這四項合起來保證唯一共同源頭。

Forks.without\_contact Forks.lean 11

保留終止和分叉會合，允許兩個孤立點，就可以沒有共同源頭。

Forks.without\_join Forks.lean 28

保留連通和終止，讓一項同時需要兩項互不相關的條件，也可以沒有共同源頭。

## 46

**有源頭就一定沒有無窮倒追嗎**

要區分終究能走到同一處，和不管走哪條路都終究會停下。

Ground.near\_forward Dependence.lean 106

原先能沿箭頭走通的路，擦掉方向以後仍可通行。

Ground.near\_backward Dependence.lean 111

原先能沿箭頭走通的路，擦掉方向以後也能反著走。

Ground.conditions Dependence.lean 116

有共同源頭就沒有徹底隔絕的孤島，任意一處分叉也都能在源頭會合。

Ground.exact Dependence.lean 122

在非空且倒追必停的網絡裡，有唯一共同源頭與“連通且每次分叉能會合”一樣強。

Ground.unique\_primitive Dependence.lean 126

已經有一個不再需要前提的共同源頭時，圖中沒有第二個獨立的起點。

Ground.rank Dependence.lean 129

若往前追一步，自然數標出的層級就嚴格下降，追溯必然終止。

Forks.without\_stop Forks.lean 51

每個數都依賴更大的數。圖連通，分叉能合，卻永遠追不到起點。

Forks. termination\_not\_required Forks.lean 76

允許每一步直接走向零，也允許一直走向更大的數。仍有唯一共同源頭，卻存在不停的路線。

## 47

**能從記錄查到什麼**

“能查到”只要求有一種對應方法。沒有說任何人已學會這種方法，也沒有說可以決定結果。

Info.readable\_iff Information.lean 35

若兩個情況產生同一信號時，一個問題的答案從不改變，就能只看信號查出答案。反過來也成立。

Info.complete\_iff Information.lean 45

信號足以回答所有關於試驗的是非題，當且僅當不同試驗總給出不同的信號。

Info.propagate Information.lean 54

有唯一共同源頭、倒追會停、下游由輸入決定，就能從源頭相同一路推出全網記錄相同。

Info.source\_criterion Information.lean 63

在上述確定性網絡中，源頭足以區分所有試驗，當且僅當全網記錄合起來能區分它們。

Info.first\_difference Information.lean 71

若全網確實有變化，且下游由輸入決定，只有源頭能在所有直接輸入不變時出現變化。

Info.frozen Information.lean 83

若下游由輸入決定且倒追會停，固定共同源頭會把全網也固定住。

Info.powers Information.lean 87

當信號能區分所有情形時，能把信號設成每種可能值，就能實現任一可達情形描述。反過來也成立。

Info.signal\_not\_control Information.lean 96

同一個顯示器分得清兩種情況。一臺開關都能切到，另一臺只能切到一種。看得出並不保證能做到。

Info.internal\_limit Information.lean 106

若每種狀態只准充當一個問題的代碼，至少有一個關於狀態的是非題沒被這套代碼列到。

Info.two\_laws Information.lean 118

兩個點之間一條單向依賴，就能同時滿足終止、分叉可合和連通。

Info.need\_local\_law Information.lean 129

允許下游自己改變時，源頭一直不變，所有記錄合在一起依然能區分兩種情形。

## 48

**兩個人名怎樣連到一起**

先要求線索不矛盾。每條同人記錄都能反過來使用，沿著鏈條也能一步步傳下去。

Names.rev Names.lean 25

沿著同一人的線索從甲能到乙，反過來也可以。

Names.trans Names.lean 30

甲和乙能沿同一人線索相連，乙又和丙相連，甲也和丙相連。

Names.same Names.lean 32

若每一條同人線索都可信，沿一串這樣的線找到的仍是同一人。

Names.conflict Names.lean 40

兩團稱呼之間有一條可靠的不同人記錄，兩邊的人就不能相同。

Names.card Names.lean 48

兩個稱呼能沿同人線相連，恰好等於它們各自能連到的稱呼名單相同。

Names.faithful Names.lean 55

如果沒有衝突，就可以把每團相連的稱呼各分給一個不同的人，滿足所有線索。

Names.consistent Names.lean 59

能夠把所有稱呼分給具體的人，恰好要求沒有一對被明說不同的稱呼又被同人線連上。

Names.equality Names.lean 65

不限制可用人數且線索相容時，只有沿同人線可以走通的兩個稱呼，才一定指向同一個人。

## 49

**什麼時候能排除另一個人**

先問兩個稱呼可否合併。再看網絡裡的相似問題，某人不可繞過，是否也排除了別的成功隊伍？

Names.fuse Names.lean 71

把乙的編號改成甲的編號後，甲和乙得到同一個編號。

Names.changed Names.lean 73

只合並兩組編號，原來不同而現在相同的編號只能來自這兩組。

Names.can\_merge Names.lean 82

若兩團之間沒有任何不同人的線索，把它們合為同一人仍滿足所有已知條件。

Names.inequality Names.lean 92

線索相容時，兩個稱呼一定指不同人，當且僅當兩團之間至少有一條不同人的線索。

Names.undecided Names.lean 98

如果既沒有同人鏈也沒有不同人的證據，就可以構造一份同人安排和一份不同人安排。

Names.elimination Names.lean 104

若名單確實列全了所有人，而且其他所有候選都已排除，就能鎖定剩下的那個人。

Network.aligns Network.lean 10

在試驗路網裡，決定能否守住全部路線的人，正是所有公開終端都必須經過的那個人。

Network.one Network.lean 24

把兩個終端也標作人以後，仍然只有一位共同必經人。

Network.both\_teams Network.lean 36

共同必經人可以獨自守住全部路線。其餘人守住兩個終端也能成功。

Network.weaker Network.lean 44

有唯一共同必經人，也可能分成兩支隊伍後兩邊都成功。因此兩種條件的強度不同。

## 50

**沿路線走，哪些位置不能丟**

給一串位置畫一個允許通行的範圍。能在其中走通，就能研究哪些位置是每條路都需要的。

Route.start Routes.lean 19

一個允許區域裡能走完某條路，它就得包含起點。

Route.last Routes.lean 24

能在允許區域裡走完全程，終點也必須在其中。

Route.relax Routes.lean 29

放寬允許通行的範圍，原來可走的路仍然可走。

Route.prepend Routes.lean 34

給一條路補上前面的一步，再把新起點加進允許範圍，就能接成一條更長的路。

Route.append Routes.lean 38

兩段路在同一允許範圍裡首尾相接，合起來也在該範圍裡。

Route.plain Routes.lean 43

去掉對沿途位置的限制，原來走通的路線當然仍然通。

Route.paths Routes.lean 48

只要有路，允許一切位置通行時就能走通。

Route.tails Routes.lean 53

走在一條合格路線上時，從沿途每一處出發都能繼續走到原終點。

Route.trim Routes.lean 58

刪掉從更早的出發地根本到不了的位置，不會破壞經過當前起點的這段路。

RouteOrder.closed Routes.lean 71

如果一步一步倒追一定會停，改成每次跨過至少一步也不能無限倒追。

RouteOrder.lower\_of\_ne Routes.lean 80

若能從甲追到不同的乙，這條路至少走了一步。

RouteOrder.no\_loop Routes.lean 85

若所有倒追都會停，就不能走了若干步又回到原地。

## 51

**怎樣給必經點排出先後**

從收件處往源頭追。如果丙是乙回溯時必經的一處，那麼丙比乙更接近源頭，或兩者相同。

RouteOrder.antisym Routes.lean 89

若所有倒追都會停，甲能追到乙、乙也能追到甲，只可能是同一個位置。

RouteOrder.minimal Routes.lean 95

倒追會停時，任取一批非空的候選位置，其中總有一個往前再也追不到其他候選。

RouteOrder.self Routes.lean 108

從某點出發的每一條路都包含它自己。

RouteOrder.endpt Routes.lean 109

所有通往指定終點的路線都包含該終點。

RouteOrder.transfer Routes.lean 111

如果某個必經點並非出發點，走完任意第一步之後它仍然繞不過。

RouteOrder.below Routes.lean 114

只要源頭可達，必經點也一定可以到達。

RouteOrder.comesAfter Routes.lean 117

要到源頭必經甲，從甲到源頭必經乙，於是原先的路也必經乙。

RouteOrder.if\_children Routes.lean 120

還沒到源頭時，如果無論第一步選哪一條都繞不開某點，現在就已經繞不開它。

RouteOrder.compare Routes.lean 127

同一組從一個位置到源頭的必經點有先後關係，至少有一個在另一個通往源頭的路上繞不過去。

RouteOrder.nearest Routes.lean 142

一批非空的共同必經點中，能選出最靠源頭的一位，其餘各位通向源頭也繞不開它。

## 52

**兩兩碰面，何時會有共同一人**

只計算預先標作人的位置。路可以經過同一臺機器，同時完全沒有共同經手人。

Bottleneck.flip Bottleneck.lean 25

若甲乙兩端都有同一個繞不過的位置，調換兩端仍然如此。

Bottleneck.backwards Bottleneck.lean 29

兩條路的標記互不重疊，交換先後仍然互不重疊。

Bottleneck.consolidate Bottleneck.lean 35

若這邊可選的每個前一步都和對面有共同必經人，就能從中找出兩邊目前就都繞不過的同一人。

Bottleneck.advance Bottleneck.lean 48

如果現在雙方沒有共同必經人，尚未到源頭的一邊至少能向前走一步而保持這一點。

Bottleneck.lift Bottleneck.lean 55

已找到兩條人員不重合的路，且要補的那個位置不會和另一條路上的人相撞，就能安全補上這一步。

Bottleneck.base Bottleneck.lean 63

一端已經是源頭而雙方又沒有共同必經人時，可以直接選出經手人互不重合的兩條路。

Bottleneck.disjoint\_routes Bottleneck.lean 70

倒追會停時，若雙方沒有共同繞不過的人，就能找到人員完全錯開的兩條完整路線。

Bottleneck.pair\_iff Bottleneck.lean 92

兩處收件點之間任意兩條回溯路線都有人重合，恰好說明存在兩邊都繞不過的同一個人。

Bottleneck.common Bottleneck.lean 113

有源頭、有收件點、倒追必停時，任意兩條完整路線都有人重合，就有唯一一位最靠源頭的共同經手人。

Bottleneck.from\_gate Bottleneck.lean 130

一旦有一位每條路線都得經過的人，任取兩條路線當然都能遇到他。

Bottleneck.criterion Bottleneck.lean 133

在給定路網條件下，檢查任意兩路的人員是否重合，與檢查有沒有唯一一位最靠源頭的共同經手人等價。

Bottleneck.failure Bottleneck.lean 139

若網絡裡找不到任何一位所有路線都繞不過的人，就能挑出兩條經手人完全不重合的路。

## 53

**從收到的差別追到發送處**

把所有接收者的消息放在一起。如果輸入決定輸出，輸出不同就能反查到上游的一個差別。

Transmission.trace\_change Transmission.lean 22

在下游由輸入決定的網絡裡，收件處記錄有差別，就能沿一條處處有差別的路倒追到源頭。

Transmission. carries\_difference Transmission.lean 40

下游能區分兩次試驗時，每一個必經崗位的記錄也必須能夠區分這兩次試驗。

Transmission.clarity Transmission.lean 46

若收件記錄可以分清所有情況，任何共同必經崗位的記錄都足以區分全部情況。

Transmission.source\_clear Transmission.lean 54

若收件記錄可以分清所有情況，源頭的記錄也足以分清全部情況。

Transmission.read\_together Transmission.lean 58

在給定條件下，源頭和共同崗位能據記錄回答同一批關於試驗的是非題。

Transmission.source Transmission.lean 91

在完整網絡條件下，有唯一一個共同源頭，它在每種情形裡都出現，記錄足以區分所有試驗。

Transmission.channel Transmission.lean 97

對於這樣的源頭，存在唯一一個最靠近它的共同人員崗位。這個崗位和源頭是不同位置，能分清的試驗卻一樣多。

Transmission.combined Transmission.lean 104

把兩條推導放到同一網絡裡，可以同時確定唯一共同源頭和最靠近它的共同經手崗位。

Transmission.no\_visibility Transmission.lean 111

若下游記錄不能分清所有試驗，源頭能分清、必經崗位卻分不清的例子就會出現。

## 54

**無限多個人怎樣合併名單**

先討論一項一般的數學辦法。每次添一人，再允許匯合任意一串相互包含的名單。

Chain.le\_self Chain.lean 26

一份名單上的人當然都在它自己裡面。

Chain.antisym Chain.lean 28

兩份名單相互包含，它們列出的是同一批人。

Chain.trans Chain.lean 31

甲名單的人都在乙裡，乙名單的人都在丙裡，那麼甲名單的人也都在丙裡。

Chain.member Chain.lean 34

把若干名單中的人合起來，每一份原名單都包含在總名單裡。

Chain.extend Chain.lean 50

再添一個選中的人，不會刪掉名單上原有的人。

Chain.compareWith Chain.lean 52

與一個符合逐步加入條件的階段比較，其他階段要麼不比它大，要麼已經包含它的下一步。

Chain.tight Chain.lean 72

按指定辦法形成的各個階段都符合逐步加入的條件。

Chain.tower Chain.lean 102

按指定辦法逐步擴大的名單互相可比較，任意兩份必有一份包含另一份。

Chain.top Chain.lean 108

每次還有漏掉的人就選一個新的人，再允許把彼此嵌套的名單合併，最終能夠覆蓋全部人。

Chain.induction Chain.lean 120

一項性質對空名單成立，添任一人仍成立，合併嵌套的名單也成立，那麼全體名單也有這項性質。

## 55

**三條表決要求合起來多強**

三條要求是多一票不壞事、全體翻票則結果翻轉，以及方表按行按列彙總得到同一答案。

Selection.endpoints Selection.lean 31

若多一票不壞事，全部翻票又翻轉結果，沒人贊成就失敗，全體贊成就通過。

Selection.exclusive Selection.lean 36

在這兩條要求下，兩支互不重合的隊伍不能各自單獨讓議案通過。

Selection.no\_split Selection.lean 40

三條表決規則都成立時，兩支單獨不過關的隊伍，合起來也不過關。

Selection.chain\_limit Selection.lean 68

任意長的一串彼此包含的隊伍如果都過不了關，三條規則保證它們合起來仍過不了。

Selection.single Selection.lean 86

哪怕參加人數無限，滿足三條規則時也有一個人能單憑自己的一票讓議案通過。

Selection.individual Selection.lean 95

多一票不壞事且全體翻票會翻轉結果時，若一個人單獨就能通過，那麼沒有他就一定通不過。

Selection.identity Selection.lean 106

如果總結果永遠跟著甲投的票，也永遠跟著乙投的票，甲乙就是同一個人。

Selection.exactly\_one Selection.lean 109

三條規則共同保證唯一一位決定者，總答案始終和他個人的答案相同。

Selection.point\_laws Selection.lean 114

事先固定一位決定者，讓他的答案成為總答案，確實符合三條規則。

Selection.as\_point Selection.lean 117

一項規則若在任何投票中都總與某個人的答案一樣，它和直接讀取那一票是同一個函數。

Selection.characterization Selection.lean 122

三條表決要求合起來與“總有且只有一人的票決定結果”一樣強。

Selection.no\_anonymous Selection.lean 132

如果有兩個不同的人，不能既滿足這三條要求，又堅持單獨交換任意兩人的票不會改變總結果。

## 56

**少一條規則，結果可以怎樣變**

先用幾個小例子檢查三條條件，再分開問“所有人一起得到幫助”和“每個人各自得到幫助”。

Choices.more\_mono Choices.lean 19

三人多數決已經通過，再多一張贊成票不會讓它失敗。

Choices.more\_dual Choices.lean 25

三人表決把每一個人的票都翻過來，多數決的結果也跟著翻轉。

Choices.table\_result Choices.lean 33

同一張三人方表，先按行多數彙總會通過，先按列多數彙總卻失敗。

Choices.without\_exchange Choices.lean 36

三人多數決遵守前兩條要求。少了行列交換要求，整體結果不必由一個人決定。

Choices.without\_dual Choices.lean 46

只要有一人贊成就通過。它符合單調和行列交換，卻不保證翻票會翻轉，因而也不必聽某一個人。

Choices.without\_mono Choices.lean 62

總取某一票的反面，能翻轉、能交換順序，卻不滿足多一票不壞事，結果也沒有照抄任何一人的票。

Choices.common Choices.lean 82

若全體成功的規則滿足三項要求，且每個受益者都沒有兩支互不相交的成功隊伍，就能找到同一個人決定各人的成功。

Choices. joint\_can\_hide\_backups Choices.lean 99

即使全體都成功只看某一人，單個受益者仍可能另有幫手。所以“全體”和“每個”要分開查。

## 57

**每條路都能遇到誰**

一支隊伍成功，意思是隨便走哪一條完整路線，總能遇見隊中至少一人。

Cuts.increasing Cuts.lean 23

一支隊伍已經能守住所有傳遞路線時，再添人手也能守住。

Cuts.presence Cuts.lean 28

有收件點和可達源頭時，某人能獨自守住每條路，恰好等於他是共同必經人。

Cuts.all\_or\_none Cuts.lean 40

只要一隊守不住，餘下的人就一定守得住。這條要求與任意兩條路都有人重合等價。

Cuts.sole Cuts.lean 61

除了指定人以外的所有人聯合都守不住，恰好意味著有一條路不遇到任何其他經手人。

Cuts.exact\_person Cuts.lean 76

所有隊伍的成敗只看某人是否參加，恰好要求每條路都遇到他，並且至少有一條路只有他這一位經手人。

Cuts.dual\_point Cuts.lean 89

在倒追會停的有根路網中，每次分隊恰好有一邊成功，當且僅當有一個人人繞不開且有一條路僅經過他的人。

Cuts.coincide Cuts.lean 103

對這類守路規則，只要每次分隊恰好一邊成功，三條表決要求就已經全部成立。

Cuts.no\_second Cuts.lean 111

若每次分隊恰好一邊成功，不可能有兩個不同的人能各自獨守全部路線。

## 58

**能幫人和願意幫人**

一張券有兩種用法。先把能力和成本說清楚，再比較不同打分辦法的選擇。

Gift.singles Gift.lean 23

若打分不在乎任何人的姓名，任何兩種僅有一人受益的結果就應同分。

Gift.strict\_iff Gift.lean 31

若單人受益同分、再幫一人總更好，另一種安排嚴格勝過只有一人受益，當且僅當至少有兩人受益。

Gift.capacity Gift.lean 57

滿足表決條件且各人沒有獨立後備隊伍時，有唯一一位單獨能帶來全體成功、而所有成功團隊都需要的參與者。

Gift.outcome Gift.lean 74

若關鍵參與者能單獨讓所有人受益，而他選擇放棄自己那份，那麼實際受益者恰好是其餘人。

Gift.offered Gift.lean 78

在這些能力和打分前提下，能把自己的好處轉給他人的那位關鍵人唯一。嚴格更好的門檻是另有至少兩人受益。

Gift.still\_more Gift.lean 90

給指定人額外加分，也可以保留“原來的受益者一個不少，再增加一個就更好”的要求。

Gift.reversal Gift.lean 101

在同樣的兩種兌換方式下，只給自己額外加權就能讓偏好倒轉，而且仍然歡迎多一人受益。

Roster.sample Roster.lean 10

名單有足夠多不同對象，就能給指定數量的編號各配一個不同對象。

Roster.expand Roster.lean 25

若甲裡的每個人都能對應到乙裡不同的人，乙能容納的不同人數至少和甲一樣多。

Roster.capacity\_of Roster.lean 29

若所有人都能各佔一個不同的有限座位，就有個精確人數，剛好能列出這麼多人卻不能再多一位。

Roster.finite\_score Roster.lean 41

任意有限人數下，都有一種評分法，不看姓名，而且原來的人仍受益時多幫到一人就更好。

Roster.test\_case Roster.lean 81

三個人同樣的兌換能力，兩種都歡迎多一人受益的評價法，仍能對該不該交券作出相反評價。

## 59

**把消息時間和生命時間分開**

兩個試驗之間，過去的輸入一樣，之後的答案不同。另要求必經崗位只能由本人活著時發言。

History.view\_iff History.lean 54

截至某時刻的兩段記錄完全相同，就是說每一個不晚於它的時刻都記錄相同。

History.causal History.lean 62

若任何時刻之前的結果都由截至那時的輸入決定，整段結果也由整段輸入決定。

History.lost\_signal History.lean 68

在只准本人活著時發言的崗位，承擔者沒有生命的那一刻不會發出消息。

History.silent History.lean 74

如果舊記錄一致、此後整段時間承擔者都沒有生命，而且沒有代發，那麼兩次試驗在此崗位上的記錄仍然一致。

History.living\_window History.lean 85

若舊輸入相同而新回答有別，且差別必經一個只能由活人親自發言的崗位，那麼該崗位的人中間至少有一刻活著。

History.actual\_again History.lean 94

把已經確認的死亡與同一個人後來活著的時刻連起來，就能得到死後曾經再活這段時間關係。

History.same\_bearer History.lean 101

在完整網絡條件下，已知同一位必經者確實死過，又有符合本人發言約束的新回應，就能推出他在限定期內再度活過。

History.next\_slot History.lean 110

若得到的時間範圍只剩緊接著的一格，所說的生命活動就發生在這一格。

History.fresh\_origin History.lean 117

在下游不能無故改變也不能預知未來的網絡裡，新的回答差別必須對應源頭後來出現的新差別。

## 60

**把預錄和即時回答做成試驗**

終端只接到某個傳話崗位。改變接線未必會改變輸出，所以看記錄也可能找錯必經者。

Relay.src Relay.lean 34

在傳話試驗的接線上，每個位置都能回溯到同一個不再依賴別處的源頭。

Relay.graph Relay.lean 43

這組接線滿足追溯會停、分叉能合、全圖連通三條條件。

Relay.gate Relay.lean 52

被接到終端的那位傳話者，在每條完整路線裡都繞不過。

Relay.short Relay.lean 63

對每個終端，都能寫出只用終端、已接線的人和源頭三處的完整路線。

Relay.unique\_gate Relay.lean 69

沿最短那條路線核對，除了已接線的人，不會再有另一位所有路線都繞不過的經手人。

Relay.first Relay.lean 77

這位傳話者就是最靠源頭的共同經手人。

Relay.signal Relay.lean 91

在指定時刻發一個信號，兩種輸入值就能由信號記錄分辨。

Relay.echo Relay.lean 96

接收不早於發出時，兩次發送記錄截至某時沒有差別，延遲送達的記錄也不會提前產生差別。

Relay.causalPast Relay.lean 106

發送不晚於接收時，這套傳話試驗沒有使用當時尚未產生的輸入。

Relay.laws Relay.lean 117

按先發送、後接收或同時發生的順序，傳話試驗確實滿足所列的全部網絡條件。

## 61

**時間差怎樣改變判斷**

本組把生前記作第 0 格，死亡記作第 1 格，比較第 2 格才收到消息的不同解釋。

Relay.original Relay.lean 128

試驗源頭在每種情況都出現，並能憑記錄區分所有情況。

Relay.channel Relay.lean 131

試驗裡的必經崗位既與源頭處在不同位置，又傳遞了足以區分所有情況的信息。

Relay.chosen\_iff Relay.lean 135

某人是所求的第一位必經者，當且僅當接線實際上經過他。

Relay.timing Relay.lean 141

在這套試驗中，要產生新回應，必須在原截止點之後才發送，並且在新期限前或當時收到。這樣做也足夠。

Relay.involved Relay.lean 170

由於試驗中各個人員崗位都在同一時刻輸出，只能活人發言的要求恰好等於所有這些人在發送時都活著。

Cases.died Cases.lean 26

兩份試驗日曆裡的指定人都曾經活過、第一日已死。

Cases.recovered Cases.lean 30

這兩份日曆中，指定人會不會再度活著，恰好由以後是否恢復的開關決定。

Cases.still Cases.lean 39

在沒有恢復的那份日曆裡，指定人從第一日起一直沒有生命。

Cases.old Cases.lean 57

提前錄好的方案既容許後來再活，也容許始終不再活。兩種情況都符合實驗條件。

Cases.newTrial Cases.lean 62

當時才產生新回答並且本人恢復的方案也確實能滿足完整試驗條件。

Cases.late\_but\_old Cases.lean 67

提前錄好再寄送的例子無論等多久都不符合“舊記錄相同而後來答案分開”的新問題條件。

## 62

**提前選好的劇本怎樣運作**

在最初發一個編號，自動系統按編號選出要送的回答。這種構造允許任意查表，並不要求現實中可行。

Archive.coding Archive.lean 38

給每一條公開記錄加上統一的格式標記，仍能分辨原先哪些內容相同。

Archive.key\_read Archive.lean 42

每個試驗用自己的編號，讀一次這個編號就能區分不同試驗。

Archive.read Archive.lean 47

若公開記錄本來就不重複，給它們套上統一發布格式後依然不重複。

Archive.key\_iff Archive.lean 51

在這個構造裡，兩個不同試驗在源頭或關鍵崗位的記錄只會在發出編號之前保持相同。

Archive.causal\_iff Archive.lean 67

整套記錄可以按時發佈且不提前使用未來信息，恰好需要不同試驗在編號到達前沒有不同輸出。

Archive.laws Archive.lean 89

當不同試驗有不同記錄，且編號到達前沒有分歧，所構造的系統滿足傳遞網絡的全部要求。

Archive.role Archive.lean 99

預編排系統仍然有合法的共同源頭和傳遞全部區分信息的必經崗位。

Archive.active Archive.lean 105

在這個構造裡，只要所有人在交付編號時活著，以後的自動發佈就不違反本人只在活著時才發言的限制。

Archive.fresh\_iff Archive.lean 112

若遵守時間順序，新差別出現當且僅當編號在原截止點之後發出且公開記錄在新期限以內有差別。

## 63

**公開記錄有多長才夠**

如果沒有獨立限制挑選劇本的時刻，即使把所有公開消息原樣保留，也可以寫出兩種相反的生命結局。

Archive.recordable Archive.lean 147

給定每種試驗不同的公開記錄，若允許一開始就分配編號，後來有無恢復都能原樣送出這些記錄。

Archive.no\_public\_test Archive.lean 155

任意長的公開記錄，只要允許預先選劇本，仍可有兩種相反的生命日曆。它們都通過網絡檢查。

Archive.compatible\_live Archive.lean 163

某些延後才分開的記錄，也可以由後來恢復的人在當時回答，並且滿足真正的新回應條件。

Archive.remove\_duplicates Archive.lean 171

把完全重複的公開記錄合併為一種輸出，每個原試驗仍能找回自己的整段記錄。

Archive.nobody Archive.lean 184

在一個具體的兩人故事中，一人死後沒有恢復，另一人一直活著，所以沒有任何人死後再活。

Archive.stronger\_target Archive.lean 194

只要容許預編排，一套記錄即使經過指定的個人路線，也不能保證任何要求有人死後再活的更強主張。

Archive.existence\_only Archive.lean 202

只要一個完整主張至少要求有人死後再活，就不可能在每一種非空範圍和所有生命日曆裡都由非空本身推出。

Archive.both\_signs Archive.lean 209

在同一非空範圍裡，可以安排有人死後再活，也可以安排沒有任何人死後再活。

Archive.all\_logs Archive.lean 217

允許預先選劇本且不限制查表能力時，每一組公開記錄都允許相反的生命結局，重複記錄也能處理。

## 64

**同一條消息能排除什麼**

把公開記錄固定和把所有位置的完整記錄固定是不同檢查。兩者都未必能確定後來的生命狀態。

Cases.fresh Cases.lean 70

現場回答的例子符合舊記錄完全相同、第二日出現不同新回應的要求。

Cases.same\_visible\_history Cases.lean 73

早已錄好和當時才回答可以用同一接線，所有公開終端在所有時刻的記錄完全相同。

Cases.output\_is\_sensitive Cases.lean 79

即使回答能準確反映兩種不同輸入，也有可能是提前錄好的。

Cases.both Cases.lean 86

把人名、路線和全網消息固定下來，仍然存在一種後來活著和一種從未再活的生命日曆。

Cases.even\_identified Cases.lean 94

即使進一步規定源頭位置和傳話崗位由同一人承擔，提前錄好的例子仍允許兩種相反的生命結局。

Cases.strong\_independence Cases.lean 100

所有這些結構條件加上已經確認的死亡，仍不足以保證後來活過，也不足以保證後來一直未活。

Cases.stronger Cases.lean 108

若一項更強的主張必須包含指定人死後再活，那麼上述實驗的公共條件也不足以保證這項更強主張。

Cases.from\_existence Cases.lean 113

在這個具體模型裡，連更強的實驗條件都不足以推出的那類主張，更不能只靠非空來推出。

Cases.next\_life Cases.lean 120

已知崗位只能由該人親自發言、第一日他已死，並且第二日出現真正新回應，就能確定他第二日活著。

## 65

**哪天首次活著**

程序代答、同一人擔任兩個角色、同樣的記錄換接線都可單獨試驗。日期還需要上下兩端的依據。

Cases.realized Cases.lean 128

上述條件推理有一個真實可寫出的數學例子，前提沒有彼此衝突。

Cases.machine Cases.lean 131

若允許機器在本人死後代發，連確實是後來才給出的新回應，也不能保證本人後來活著。

Cases.no\_identification Cases.lean 139

同樣的完整試驗、死亡和後來新回應，可以讓源頭和崗位由同一人承擔，也可以由不同人承擔。

Cases. same\_records\_different\_gate Cases.lean 148

保留所有位置的消息記錄，只改變接線，所有路線都必須經過的人就能變成另一個人。

Calendar.unique\_time Calendar.lean 19

同一次死亡之後，不會有兩個不同日期都是首次恢復的日期。

Calendar.interval Calendar.lean 22

要證明某日是首次恢復，必須排除之前的空檔已經活過，並確認到該日為止已經活過。兩項合起來也夠用。

Calendar.third\_iff Calendar.lean 34

受死日算第一日時，第三日首次恢復恰好意味著第二日未活、第三日已活。

Calendar.date Calendar.lean 48

若確定早於期限的日子都沒有生命，到期又驗證了本人必經的一次新回答，就能確定第一次恢復的日子。

Calendar.inclusive Calendar.lean 56

把死亡、第二日未活、第三日內的新回應和本人限制放進同一網絡，就能得到第三日首次恢復且此後曾活過。

## 66

**一次新回答能限定到哪一天**

讓回答不變，只更換生命日曆。再找出哪些格子必須寫“活著”，哪些可以空著。

Calendar.dies Calendar.lean 73

構造的日曆無論如何選擇晚於第一日的恢復時間，第一日都符合已死的定義。

Calendar.when Calendar.lean 76

按指定日期開始持續恢復的日曆，首次恢復的日期確實就是指定日期。

Calendar.test\_at Calendar.lean 84

只要恢復不晚於發送、發送不晚於接收，就能在這一類實驗裡同時滿足死亡、本人發言及傳遞條件。

Calendar.any\_time Calendar.lean 91

保持同一次新回答和全部發送數據不變，第一日之後直到回答日的任何一天都能作為首次恢復日。

Calendar.fixed\_data Calendar.lean 98

同樣的第三日回答，既能配上第二日已經恢復，也能配上第三日才恢復的時間表。

Calendar.actual\_third Calendar.lean 106

一個具體例子同時滿足第一日死亡、第二日未活、第三日有新回答並首次恢復，說明條件可以一起成立。

Coverage.sound Coverage.lean 26

“本人活著才能發言”恰好要求把每個本人確實發出內容的時刻列入活著的時刻。

Coverage.range Coverage.lean 31

給定已知活著的時刻和允許活著的範圍，合格日曆恰好填在兩條界線之間，還須保留所有本人發言的日子。

Coverage.extremes Coverage.lean 38

只要條件有解，把生命日子填到最低限或最高限，兩種填法都合格。

Coverage.complete Coverage.lean 47

無論提出多少個指定日期，要檢查它們在所有合格日曆裡是否都成立，只需檢查最低和最高兩種填法。

## 67

**活動記錄能延伸到多遠**

把每格都問一次，和問過很多次，甚至問過無限多次，分開比較。

Coverage.forced Coverage.lean 57

沒有別的生命規律時，某日一定活著，恰好來自原有的生命記錄或已確認的本人發言。

Coverage.excluded Coverage.lean 61

在約束相容時，某日必定沒有生命，恰好等於允許的生命範圍本來就排除了那天。

Coverage.after\_iff Coverage.lean 65

要保證在某天之後至少又活過一次，至少要有往後的一天被記錄或本人發言強制為活著。

Coverage.finite\_limit Coverage.lean 74

若獨立保證和本人輸出只到某個有限日期為止，總能在更遠處補一格沒有生命，不能保證永久持續。

Sequence.earlier Sequence.lean 15

若兩次試驗的舊記錄一直相同，當然也能把舊記錄的檢查點往前移，後面的回答差別仍然在。

Sequence.forever Sequence.lean 21

死亡、隔天沒有生命、本人必經以及從第三日起每天都有真正新回答，足以逐日推出第三日起持續活著。

Sequence.past Sequence.lean 46

每種試驗只在指定時刻發一次信號的系統，可以全程只用當時已取得的信息。

Sequence.laws Sequence.lean 53

若各試驗的信號時刻互不相同，這套單信號安排就滿足網絡要求。

Sequence.base Sequence.lean 67

即便每次試驗只有一個信號，也可以同時具備共同源頭和傳遞完整信息的必經崗位。

## 68

**一直有回答與生命持續**

從第三日起逐日檢查能給出最強的時間保證。確認由誰承擔，還得結合兩次有重合的權限記錄。

Sequence.voice Sequence.lean 74

這組試驗嚴格符合本人發言要求，當且僅當每個發言者在所有可能發言的時刻都活著。

Sequence.ask Sequence.lean 84

把信號較早的一次試驗同更晚的一次比較，可以在前一次發信的時刻驗出新差別。

Sequence.repeated Sequence.lean 100

把試驗安排成從第三日起每天各有一種發信的可能，就能逐日檢驗新回答。

Sequence.achieved Sequence.lean 106

給出了滿足全部網絡條件、第一日死亡、第二日未活、從第三日起每天可檢驗新回答的具體例子。

Sequence.intermittence Sequence.lean 120

第三、五、七日這樣無限多次有符合要求的新回答，仍可以讓中間某一天沒有生命。

Identification.utterance Identification.lean 20

在只差一格的試驗裡，若舊記錄全同而新回答不同，必經崗位至少在一種試驗中於該格真正發出了內容。

Identification. earlier\_source Identification.lean 38

在給定的確定性網絡裡，核對全網舊記錄相同，和僅核對共同源頭的舊記錄相同等價。

Identification.listed Identification.lean 46

如果只有在名單裡的人有資格發出消息，必經崗位在新回應的那一格必須由名單中的人承擔。

Identification.identify Identification.lean 54

兩個時段各有新回應，同一崗位始終由同一人承擔，兩份資格名單隻有一個可能共同人選，就能認出他。

## 69

**怎樣從兩次試驗認出乙**

在找人的一般推理之後，固定三名候選人逐項檢查。名單僅說明誰有資格，仍須另外認定誰在行動。

Identification.named\_date Identification.lean 63

從網絡和兩次回應找出共同崗位及承擔者。另有已確認的死亡、第二日未活和本人限制，才能推出第三日首次恢復。

Identification. named\_series Identification.lean 81

再要求從第三日起每格都能檢驗新回應，就能對兩份名單識別出的同一人推出持續生命。

Lists.overlap Lists.lean 38

能同時出現在兩個時段資格表中的人，只能是乙。

Lists.not\_single Lists.lean 41

兩份名單分別都有兩個不同的合格者，任何一張單獨拿出來都沒有點名唯一人選。

Lists.past Lists.lean 46

三人試驗在任何時間都沒有使用未來才到達的信息。

Lists.laws Lists.lean 56

這張具體的三人接線圖確實滿足全部傳遞條件。

Lists.pin Lists.lean 69

這個具體設備裡，只要某個人員崗位發出信號，查接線就能確定是乙所在的崗位和當次預定的時刻。

Lists.access Lists.lean 79

該設備的每一次本人輸出都符合對應時刻的資格要求。

Lists.personal Lists.lean 84

固定由乙承擔時，設備裡每一次人員輸出都發生在對應人活著的時候。

Lists.before Lists.lean 89

例子裡乙先前活過，第一日已經死亡，第二日仍沒有生命。

## 70

**輪班反例與上冊的時間定義**

先驗證三人的具體例子，再把生命日曆與上冊相對照。對照項單獨讀入上冊的解釋。

Lists.repeated Lists.lean 92

從第三日起，每一格都存在兩種從此前相同到後來分開的測試。

Lists.realized Lists.lean 110

實際構造的例子能找到唯一的首個必經崗位，確定承擔者是乙，並推出他的第三日首次恢復和第四日仍有生命。

Lists.continued Lists.lean 116

同一份三人實驗還滿足逐日繼續測試的條件，因而可推出第三日起持續有生命。

Lists.relay Lists.lean 124

改成甲和丙輪班，每條消息仍由一名活著且有資格的人發出，乙卻可以始終沒有恢復生命。

Comparison.exact17 Comparison.lean 28

在上冊已經規定的解釋下，第 17 項恰好等價於按人性在第三日首次恢復生命。

Comparison.transport17 Comparison.lean 36

明確對齊人物和受死日後，上冊第 17 項與新日曆裡的第三日首次恢復可以相互推出。

Comparison.pattern17 Comparison.lean 41

上冊已有生命持續的規定，所以一旦滿足第 17 項，死後每一天的狀態都隨之確定。

Comparison.projection Comparison.lean 56

只比較受死日起的生命日曆時，能對上上冊第 17 項的日曆，也能對上上冊某個全部 31 項都成立的例子。這個結論只涉及這一欄。

Comparison.instantiates Comparison.lean 68

第三日起持續活著的例子，在時間欄上能夠匹配上冊一個滿足全部 31 項的模型。

## 71

**與上冊第 17 項的對照**

只核對受死起的生命日曆。上冊其餘條件仍須另外給出。

Comparison.never Comparison.lean 73

始終未恢復的那份日曆，無法匹配上冊第 17 項。

Comparison.old\_independent Comparison.lean 77

同一份預錄消息及同一個人可以配上兩張日曆，一張與上冊全例的時間欄匹配，另一張連第 17 項也對不上。

Comparison. fresh\_independent Comparison.lean 87

新回答和死後確實恢復都已確定時，仍然可能首次日期不同，一張日曆滿足舊模型所需時間條件，另一張不滿足。

Comparison.alternative Comparison.lean 102

若已把人物和時間對好，另外查明第二日未活及第三日的本人新回應，便能在原有解釋下推出第 17 項。

Comparison.nonvacuous Comparison.lean 111

確實存在一組合格數據同時滿足剛才的額外要求，不會因為條件相互矛盾才得到結論。

Comparison.complete\_time Comparison.lean 121

在逐日新回答等要求下，得到的日曆可以匹配上冊某個完整模型，只是其他欄仍由上冊的例子提供。

Comparison.gaps\_matter Comparison.lean 132

隔日回答的日曆即便第三日首次恢復，也無法滿足上冊規定的持續性，所以不能匹配第 17 項的完整解釋。

Comparison.read\_day Comparison.lean 143

任意指定起算日和人物，只要對應關係確實成立，就能在兩份日曆之間核對首次恢復的說法。

## 72

**回到最初的非空前提**

在任意非空範圍裡，若其他數學條件不限制生命日曆，就能構造兩種相反的填寫方式。

Comparison.named\_route Comparison.lean 150

不先指定哪個崗位起決定作用。用網絡、兩張資格表和新回應推出承擔者與第三日首次恢復，另需把他獨立對應到上冊的人物。

Comparison.three\_people Comparison.lean 161

三人的例子能給出一張與上冊第 17 項匹配的日曆。這是時間欄匹配，未把實驗中的人認定為歷史上的耶穌。

Comparison.no\_name\_rescues Comparison.lean 171

在沒有任何人死亡後再活的例子裡，即使事後自由挑選名字和日期，也找不到匹配的第 17 項。

Comparison.necessary\_part Comparison.lean 186

若某人的死亡與生命日曆能對應一個上冊完整模型，它當然也能對應其中的第 17 項。

Comparison.arbitrary\_name Comparison.lean 197

給定任何候選人，都能讓兩張日曆截至第二日完全相同。此後其中一張匹配上冊全例的時間欄，另一張對誰都不匹配第 17 項。

Comparison.free\_background Comparison.lean 216

任何額外背景只要有非空實例且沒有限制怎樣填寫生命日曆，就仍然允許上述兩種相反的補法。

Comparison. from\_bare\_existence Comparison.lean 224

僅憑非空，既不能保證有人經歷第 17 項所需的死亡與恢復，也不能否定存在與上冊全例的日曆相容的安排。

頁碼 · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[存在的內在結構](book-3-1.md#1)

[導讀](README.md) · [一同研讀 (5)](lessons.md) · [經文出處 (66)](scripture.md) · [經文問答 (265)](questions.md) · [前提 (144)](premises.md) · [結論 (49)](claims.md)
