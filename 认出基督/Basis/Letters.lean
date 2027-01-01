import Std

/-! Literal evidence is distinct from interpretation. Only Han characters
in the chosen range are retained. Remove the *contents* of square brackets.
No punctuation, heading, verse number or footnote is used by has.
All literal strings are copied from the user's local cmn-cu89s TSV file. -/
namespace Basis.Letters

def strip : List Char → Bool → List Char
  | [], _ => []
  | c::cs, skip =>
    if c = '[' then strip cs true
    else if c = ']' then strip cs false
    else if !skip && decide (19968 ≤ c.toNat ∧ c.toNat ≤ 40959) then c :: strip cs false
    else strip cs skip

def normal (s : String) := strip s.toList false

def contains (word : List Char) : List Char → Bool
  | [] => word.isEmpty
  | c::cs => word.isPrefixOf (c::cs) || contains word cs

def has (s keyword : String) := contains keyword.toList (normal s)

def fragment := "你是我的儿子我今日生你"
def second := "我要作他的父他要作我的子"
def thrones := "你的宝座是永永远远的"
def anointed := "用喜乐油膏你"
def direct (s : String) :=
  has s "基督" || has s "弥赛亚" || has s "受膏" || has s "所膏"

def a2 := "世上的君王一齐起来， 臣宰一同商议， 要敌挡耶和华并他的受膏者，" -- PSA 2:2
def a6 := "说：我已经立我的君 在锡安—我的圣山上了。" -- PSA 2:6
def a7 := "[受膏者说]：我要传[圣]旨。 耶和华曾对我说：你是我的儿子， 我今日生你。" -- PSA 2:7
def speech := "神已经向我们这作儿女的应验，叫耶稣复活了。正如诗篇第二篇上记着说： 你是我的儿子， 我今日生你。" -- ACT 13:33
def opening := "所有的天使，　神从来对哪一个说： 你是我的儿子， 我今日生你？ 又指着哪一个说： 我要作他的父， 他要作我的子？" -- HEB 1:5
def named := "我们既然有一位已经升入高天尊荣的大祭司，就是　神的儿子耶稣，便当持定所承认的道。" -- HEB 4:14
def sam := "我要作他的父，他要作我的子；他若犯了罪，我必用人的杖责打他，用人的鞭责罚他。" -- 2SA 7:14
def parallel := "我要作他的父，他要作我的子；并不使我的慈爱离开他，像离开在你以前的扫罗一样。" -- 1CH 17:13

def priorWords := has a2 "他的受膏者" && has a6 "立我的君" && has a7 fragment
def actsWords := has speech "诗篇第二篇" && has speech fragment && has speech "耶稣"
def hebWords := has opening fragment && has named "神的儿子耶稣"

set_option maxRecDepth 8192
set_option maxHeartbeats 3500000

theorem without_heading :
    normal a7 = "我要传旨耶和华曾对我说你是我的儿子我今日生你".toList ∧
    has a7 "受膏者" = false := by decide

theorem earlier : priorWords = true := by decide
theorem laterActs : actsWords = true := by decide
theorem laterHebrews : hebWords = true := by decide

theorem no_title_in_application :
    [speech,opening,named].any direct = false ∧ [a2,a6,a7].any (has · "耶稣") = false := by
  decide

theorem not_always_one :
    has sam second = true ∧ has parallel second = true ∧ has opening second = true ∧
    normal sam ≠ normal parallel := by decide

end Basis.Letters
