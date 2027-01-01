import Basis.TextTests
import Basis.ReportAudit

/-! Open the earlier holdout here, and only here, for the new
declaration-dependent application. The older blind routes never import
this module. An extraction of letters is not a parsing of the narrative. -/
namespace Basis.Shepherds
open Letters
set_option maxHeartbeats 14500000
set_option maxRecDepth 12000

def johnNamed := "天使对他说：「撒迦利亚，不要害怕，因为你的祈祷已经被听见了。你的妻子伊利莎白要给你生一个儿子，你要给他起名叫约翰。" -- LUK 1:13
def source := "天使回答说：「我是站在　神面前的加百列，奉差而来对你说话，将这好信息报给你。" -- LUK 1:19
def when := "到了时候，这话必然应验；只因你不信，你必哑巴，不能说话，直到这事成就的日子。」" -- LUK 1:20
def birth := "伊利莎白的产期到了，就生了一个儿子。" -- LUK 1:57
def mother := "他母亲说：「不可！要叫他约翰。」" -- LUK 1:60
def tablet := "他要了一块写字的板，就写上，说：「他的名字是约翰。」他们便都希奇。" -- LUK 1:63
def city := "约瑟也从加利利的拿撒勒城上犹太去，到了大卫的城，名叫伯利恒，因他本是大卫一族一家的人，" -- LUK 2:4
def parents := "要和他所聘之妻马利亚一同报名上册。那时马利亚的身孕已经重了。" -- LUK 2:5
def term := "他们在那里的时候，马利亚的产期到了，" -- LUK 2:6
def firstborn := "就生了头胎的儿子，用布包起来，放在马槽里，因为客店里没有地方。" -- LUK 2:7
def guard := "在伯利恒之野地里有牧羊的人，夜间按着更次看守羊群。" -- LUK 2:8
def arrival := "有主的使者站在他们旁边，主的荣光四面照着他们；牧羊的人就甚惧怕。" -- LUK 2:9
def begin := "那天使对他们说：「不要惧怕！我报给你们大喜的信息，是关乎万民的；" -- LUK 2:10
def signal := "你们要看见一个婴孩，包着布，卧在[马]槽里，那就是记号了。」" -- LUK 2:12
def journey := "众天使离开他们，升天去了。牧羊的人彼此说：「我们往伯利恒去，看看所成的事，就是主所指示我们的。」" -- LUK 2:15
def found := "他们急忙去了，就寻见马利亚和约瑟，又有那婴孩卧在[马]槽里；" -- LUK 2:16
def repeated := "既然看见，就把天使论这孩子的话传开了。" -- LUK 2:17
def audience := "凡听见的，就诧异牧羊之人对他们所说的话。" -- LUK 2:18
def memory := "马利亚却把这一切的事存在心里，反复思想。" -- LUK 2:19
def returning := "牧羊的人回去了，因所听见所看见的一切事，正如[天使]向他们所说的，就归荣耀与　神，赞美他。" -- LUK 2:20
def eighth := "满了八天，就给孩子行割礼，与他起名叫耶稣；这就是没有成胎以前，天使所起的名。" -- LUK 2:21
def promise := "盼望那无谎言的　神在万古之先所应许的永生，" -- TIT 1:2
def steadfast := "神非人，必不致说谎， 也非人子，必不致后悔。 他说话岂不照着行呢？ 他发言岂不要成就呢？" -- NUM 23:19
def oath := "借这两件不更改的事，　神决不能说谎，好叫我们这逃往避难所、持定摆在我们前头指望的人可以大得勉励。" -- HEB 6:18
def knows := "我们的心若责备我们，　神比我们的心大，一切事没有不知道的。" -- 1JN 3:20
def warning := "老先知对他说：「我也是先知，和你一样。有天使奉耶和华的命对我说：『你去把他带回你的家，叫他吃饭喝水。』」这都是老先知诓哄他。" -- 1KI 13:18
def permitted := "耶和华问他说：『你用何法呢？』他说：『我去，要在他众先知口中作谎言的灵。』耶和华说：『这样，你必能引诱他，你去如此行吧！』" -- 1KI 22:22
def prophets := "现在耶和华使谎言的灵入了你这些先知的口，并且耶和华已经命定降祸与你。」" -- 1KI 22:23
def even := "但无论是我们，是天上来的使者，若传福音给你们，与我们所传给你们的不同，他就应当被咒诅。" -- GAL 1:8
def denied := "先知托耶和华的名说话，所说的若不成就，也无效验，这就是耶和华所未曾吩咐的，是那先知擅自说的，你不要怕他。」" -- DEU 18:22

abbrev title := TextTests.givenTitle
def lines := [city,parents,term,firstborn,guard,arrival,begin,title,signal,
  journey,found,repeated,audience,memory,returning,eighth]

theorem masks :
    lines.filter (fun t => has t "基督") = [title] ∧
    lines.filter (fun t => has t "耶稣") = [eighth] ∧
    lines.any (fun t => has t "耶稣" && has t "基督") = false ∧
    has title "救主就是主基督" = true := by decide

theorem scene : has city "名叫伯利恒" = true ∧ has parents "马利亚" = true ∧
    has term "马利亚的产期到了" = true ∧ has firstborn "用布包起来放在马槽里" = true ∧
    has guard "牧羊的人" = true ∧ has arrival "有主的使者" = true ∧ has begin "那天使对他们说" = true ∧
    has signal "婴孩包着布卧在槽里" = true ∧ has journey "往伯利恒去" = true := by decide

theorem foundWord : has found "寻见马利亚和约瑟" = true ∧ has found "那婴孩卧在槽里" = true ∧
    has found "包着布" = false ∧ has repeated "天使论这孩子的话" = true ∧
    has audience "牧羊之人" = true ∧ has memory "马利亚" = true ∧ has returning "所听见所看见" = true ∧
    has eighth "与他起名叫耶稣" = true ∧ has eighth "没有成胎以前" = true := by decide

theorem positiveCase : has johnNamed "伊利莎白要给你生一个儿子" = true ∧
    has johnNamed "给他起名叫约翰" = true ∧ has source "加百列奉差而来" = true ∧
    has when "必然应验" = true ∧ has birth "生了一个儿子" = true ∧
    has mother "要叫他约翰" = true ∧ has tablet "他的名字是约翰" = true := by decide

theorem scope : has warning "有天使奉耶和华的命对我说" = true ∧ has warning "诓哄他" = true ∧
    has permitted "作谎言的灵" = true ∧ has prophets "谎言的灵" = true ∧
    has even "天上来的使者" = true ∧ has denied "若不成就" = true := by decide

theorem conditions : has promise "无谎言的神" = true ∧ has steadfast "必不致说谎" = true ∧
    has oath "神决不能说谎" = true ∧ has knows "一切事没有不知道的" = true := by decide

def mention (s : String) := if has s "基督" then "基督" else ""

variable (w : Bethlehem.Archive)

def aligns :=
  (has repeated "天使论这孩子的话" = true → w.r.repeated = w.r.first) ∧
  (has found "那婴孩卧在槽里" = true → has repeated "论这孩子" = true →
    w.r.about w.r.repeated = w.r.found) ∧
  (has eighth "给孩子行割礼" = true → w.r.found = w.r.eighth) ∧
  (has eighth "与他起名叫耶稣" = true → w.r.eighth = Bethlehem.x w)

theorem refer (a : aligns w) : Bethlehem.accepts w Bethlehem.names := by
  intro i h
  simp only [Bethlehem.names,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl
  · exact a.1 foundWord.2.2.2.1
  · exact a.2.1 foundWord.2.1 (by decide)
  · exact a.2.2.1 (by decide)
  · exact a.2.2.2 (by decide)

theorem replace (a : aligns w) :
    Bethlehem.attributed (Bethlehem.x w) (Bethlehem.redact w.r) ↔ False := by
  exact iff_false_intro (Bethlehem.concealed _ _ _ (refer _ a)).2

theorem reading (a : aligns w) (v : w.r.term w.r.first = mention title) :
    Bethlehem.text w := by
  have g : mention title = "基督" := by decide
  exact ⟨v.trans g,Bethlehem.referent _ _ _ (refer w a)⟩

theorem fromTestimony (a : aligns w) (v : w.r.term w.r.first = mention title)
    (trust : ∀ k ∈ Bethlehem.source, k ≠ Bethlehem.Test.word → Bethlehem.marked w k) :
    Named.named w.h := by
  apply Bethlehem.namedHere w
  intro k m
  rcases List.mem_append.mp m with p|p
  · by_cases e : k = .word
    · subst k; exact (reading w a v).1
    exact trust k p e
  exact refer w a k p

theorem notHistory :
    ∃ w, aligns w ∧ w.r.term w.r.first = mention title ∧ (Bethlehem.civil w).a.Full ∧
      Bethlehem.text w ∧ ¬Named.named w.h := by
  refine ⟨Bethlehem.noTitle,⟨fun _ => rfl,fun _ _ => rfl,fun _ => rfl,fun _ => rfl⟩,
    ?_,Bethlehem.all31 (fun _ => False) (Bethlehem.ideal Appointment.son (Bethlehem.near True)),?_,fun h => h⟩
  · exact (by decide : "基督" = mention title)
  exact ⟨rfl,rfl⟩

end Basis.Shepherds
