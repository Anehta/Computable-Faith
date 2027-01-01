import Basis.ReplyLimits
import Basis.Letters

/-! Words and proposed readings. Greek fragments are manual checks
of the Westcott-Hort lines at the references in the book. For the
four controls even a matching pair cannot pick out the question.
The documentary assumptions below must be supplied by a reader. -/
namespace Basis.ReplyTexts
open Letters Replies
set_option maxHeartbeats 14700000
set_option maxRecDepth 11000

def well := "妇人说：「我知道弥赛亚（就是那称为基督的）要来；他来了，必将一切的事都告诉我们。」" -- JHN 4:25
def respond := "耶稣说：「这和你说话的就是他！」" -- JHN 4:26
def asks := "「你们来看！有一个人将我素来所行的一切事都给我说出来了，莫非这就是基督吗？」" -- JHN 4:29
def heard := "便对妇人说：「现在我们信，不是因为你的话，是我们亲自听见了，知道这真是救世主。」" -- JHN 4:42
def mock := "因为有好些人作假见证告他，只是他们的见证各不相合。" -- MRK 14:56
def silent := "大祭司起来站在中间，问耶稣说：「你什么都不回答吗？这些人作见证告你的是什么呢？」" -- MRK 14:60
def court := "耶稣却不言语，一句也不回答。大祭司又问他说：「你是那当称颂者的儿子基督不是？」" -- MRK 14:61
def answer := "耶稣说：「我是。你们必看见人子坐在那权能者的右边，驾着天上的云降临。」" -- MRK 14:62
def heardBy := "你们已经听见他这僭妄的话了。你们的意见如何？」他们都定他该死的罪。" -- MRK 14:64
def oath := "耶稣却不言语。大祭司对他说：「我指着永生　神叫你起誓告诉我们，你是　神的儿子基督不是？」" -- MAT 26:63
def other := "耶稣对他说：「你说的是。然而，我告诉你们，后来你们要看见人子坐在那权能者的右边，驾着天上的云降临。」" -- MAT 26:64
def ifSo := "说：「你若是基督，就告诉我们。」耶稣说：「我若告诉你们，你们也不信；" -- LUK 22:67
def wouldNot := "我若问你们，你们也不回答。" -- LUK 22:68
def cloud := "从今以后，人子要坐在　神权能的右边。」" -- LUK 22:69
def sonQuestion := "他们都说：「这样，你是　神的儿子吗？」耶稣说：「你们所说的是。」" -- LUK 22:70
def beggar := "他的邻舍和那素常见他是讨饭的，就说：「这不是那从前坐着讨饭的人吗？」" -- JHN 9:8
def myself := "有人说：「是他」；又有人说：「不是，却是像他。」他自己说：「是我。」" -- JHN 9:9
def who := "耶稣知道将要临到自己的一切事，就出来对他们说：「你们找谁？」" -- JHN 18:4
def nazareth := "他们回答说：「找拿撒勒人耶稣。」耶稣说：「我就是！」卖他的犹大也同他们站在那里。" -- JHN 18:5
def afraid := "因为他们都看见了他，且甚惊慌。耶稣连忙对他们说：「你们放心！是我，不要怕！」" -- MRK 6:50
def pretend := "将来有好些人冒我的名来，说：『我是[基督]』，并且要迷惑许多人。" -- MRK 13:6
def supplied := "因为将来有好些人冒我的名来，说：『我是基督』，并且要迷惑许多人。" -- MAT 24:5
def falseOnes := "因为假基督、假先知将要起来，显神迹奇事，倘若能行，就把选民迷惑了。" -- MRK 13:22
def john := "他就明说，并不隐瞒，明说：「我不是基督。」" -- JHN 1:20
def alone := "「我若为自己作见证，我的见证就不真。" -- JHN 5:31
def someone := "另有一位给我作见证，我也知道他给我作的见证是真的。" -- JHN 5:32
def evidence := "但我有比约翰更大的见证；因为父交给我要我成就的事，就是我所做的事，这便见证我是父所差来的。" -- JHN 5:36
def objection := "法利赛人对他说：「你是为自己作见证，你的见证不真。」" -- JHN 8:13
def origin := "耶稣说：「我虽然为自己作见证，我的见证还是真的；因我知道我从哪里来，往哪里去；你们却不知道我从哪里来，往哪里去。" -- JHN 8:14
def two := "你们的律法上也记着说：『两个人的见证是真的。』" -- JHN 8:17
def also := "我是为自己作见证，还有差我来的父也是为我作见证。」" -- JHN 8:18
def direct := "犹太人围着他，说：「你叫我们犹疑不定到几时呢？你若是基督，就明明地告诉我们。」" -- JHN 10:24
def deeds := "耶稣回答说：「我已经告诉你们，你们不信。我奉我父之名所行的事可以为我作见证；" -- JHN 10:25

def before : Venue → String
  | .well => well
  | .court => court
def reply : Venue → String
  | .well => respond
  | .court => answer
def introPhrase : Venue → String
  | .well => "这和你说话的就是他"
  | .court => "我是"

theorem both (v : Venue) :
    has (before v) (term v) = true ∧ has (reply v) (term v) = false ∧
    has (reply v) "基督" = false ∧ has (reply v) "耶稣说" = true ∧
    has (reply v) (introPhrase v) = true := by cases v <;> decide

theorem question :
    has well "弥赛亚就是那称为基督的" = true ∧ has asks "莫非这就是基督吗" = true ∧
    has heard "我们亲自听见了" = true ∧ has heard "救世主" = true ∧
    has mock "作假见证" = true ∧ has silent "问耶稣" = true ∧
    has court "一句也不回答" = true ∧ has court "大祭司又问" = true ∧
    has court "儿子基督不是" = true ∧ has heardBy "你们已经听见" = true := by decide

theorem separateAccounts :
    has oath "神的儿子基督不是" = true ∧ has other "你说的是" = true ∧
    has ifSo "你若是基督" = true ∧ has ifSo "我若告诉" = true ∧
    has wouldNot "你们也不回答" = true ∧ has cloud "人子" = true ∧
    has sonQuestion "你是神的儿子吗" = true ∧ has sonQuestion "你们所说的是" = true ∧
    has sonQuestion "基督" = false := by decide

theorem checks :
    has beggar "讨饭的人" = true ∧ has myself "他自己说是我" = true ∧
    has who "你们找谁" = true ∧ has nazareth "拿撒勒人耶稣" = true ∧
    has afraid "是我不要怕" = true ∧ has pretend "我是基督" = false ∧
    has supplied "我是基督" = true ∧ has falseOnes "假基督" = true ∧
    has john "我不是基督" = true := by decide

theorem challenge :
    has alone "我若为自己作见证" = true ∧ has alone "不真" = true ∧
    has someone "另有一位给我作见证" = true ∧ has evidence "我所做的事" = true ∧
    has objection "你是为自己作见证" = true ∧ has origin "我虽然为自己作见证" = true ∧
    has origin "我的见证还是真的" = true ∧ has two "两个人的见证" = true ∧
    has also "父也是为我作见证" = true ∧ has direct "你若是基督" = true ∧
    has deeds "所行的事可以为我作见证" = true := by decide

def lower : String → String
  | "Ἐγώ" => "ἐγώ"
  | s => s

-- Jn 4:26, Mk 14:62, Jn 9:9, Jn 18:5, Mk 6:50, Mk 13:6
def forms := [["Ἐγώ","εἰμι"],["Ἐγώ","εἰμι"],["Ἐγώ","εἰμι"],
  ["Ἐγώ","εἰμι"],["ἐγώ","εἰμι"],["Ἐγώ","εἰμι"]]

theorem repeated :
    forms.map (fun row => row.map lower) = List.replicate 6 ["ἐγώ","εἰμι"] := by decide

theorem noLookup (read : List String → Topic) :
    ¬ (read (forms[1]!.map lower) = .messiah ∧
       read (forms[2]!.map lower) = .ordinary) := by
  rintro ⟨a,b⟩
  exact Topic.noConfusion (a.symm.trans b)

variable (w : Inquiry) (v : Venue)

def interpretation :=
  (has (before v) (term v) = true → w.d.vocabulary (some v) (term v)) ∧
  (w.d.meaning (some v) (term v) = .messiah) ∧
  (w.d.responds (some v) = some v) ∧
  (has (reply v) (introPhrase v) = true → w.d.affirms (some v)) ∧
  (has (reply v) "耶稣说" = true → w.d.speaker (some v) = x w)

theorem document (a : interpretation w v) (m : uptake w.d) :
    receives (x w) (named w) w.d (reading v) := by
  obtain ⟨t,_,_,n,g⟩ := both v
  intro i e
  simp only [reading,writing,List.map_cons,List.map_nil,List.mem_cons,List.not_mem_nil,or_false] at e
  rcases e with rfl|rfl|rfl|rfl|rfl|rfl
  · exact m
  · exact a.1 t
  · exact a.2.1
  · exact a.2.2.1
  · exact a.2.2.2.1 g
  exact a.2.2.2.2 n

theorem ascribed (a : interpretation w v) (m : uptake w.d) : reported w v :=
  story _ _ _ _ (document w v a m)

theorem spoken (a : interpretation w v) (m : uptake w.d)
    (g : ∀ j ∈ later, look w (.atPlace v j)) : said w v := by
  apply speech (x w) (named w) w.d v
  intro k h
  rcases List.mem_append.mp h with i|i
  · exact document w v a m k i
  obtain ⟨j,b,rfl⟩ := List.mem_map.mp i
  exact g j b

theorem conditional (a : interpretation w v) (m : uptake w.d)
    (g : ∀ j ∈ later, look w (.atPlace v j))
    (s : sincere (x w) w.d) (t : discerns (named w) w.d) :
    Named.named w.a.h :=
  bySpeaker _ _ _ _ (spoken w v a m g) s t

end Basis.ReplyTexts
