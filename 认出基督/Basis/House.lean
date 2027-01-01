import Basis.Citations

/-! This comparison uses a second poem without identifying two different
mentions of Zion. The two Old Testament copies are deliberately counted
as a single parallel, not as independent confirmation of an event. -/
namespace Basis.House
open Letters
def song := "耶和华赐极大的救恩给他[所立]的王， 施慈爱给他的受膏者， 就是给大卫和他的后裔， 直到永远！" -- 2SA 22:51
def echo := "耶和华赐极大的救恩给他[所立]的王， 施慈爱给他的受膏者， 就是给大卫和他的后裔，直到永远。" -- PSA 18:50
def gift := "你寿数满足、与你列祖同睡的时候，我必使你的后裔接续你的位；我也必坚定他的国。" -- 2SA 7:12
def house := "你的家和你的国必在我面前永远坚立。你的国位也必坚定，直到永远。』」" -- 2SA 7:16
def king := "所罗门坐他父亲大卫的位，他的国甚是坚固。" -- 1KI 2:12
def oil := "祭司撒督就从帐幕中取了盛膏油的角来，用膏膏所罗门。人就吹角，众民都说：「愿所罗门王万岁！」" -- 1KI 1:39
def message := "到了第六个月，天使加百列奉　神的差遣往加利利的一座城去（这城名叫拿撒勒），" -- LUK 1:26
def maid := "到一个童女那里，是已经许配大卫家的一个人，名叫约瑟。童女的名字叫马利亚；" -- LUK 1:27
def warrant := "因为，出于　神的话，没有一句不带能力的。」" -- LUK 1:37

def later := [message,maid,Clues.birthName,Clues.descend,Citations.foreverHouse,
  Clues.question,Clues.angel,warrant,Citations.namedChild]

def older : Prop := normal song = normal echo ∧ has song "他的受膏者" ∧
  has song "就是给大卫和他的后裔" ∧ has gift "你的后裔接续你的位" ∧
  has house "你的家和你的国" ∧ has house "你的国位也必坚定直到永远" ∧
  has king "所罗门坐他父亲大卫的位" ∧ has oil "用膏膏所罗门"

def wording : Prop := later.any (fun s => has s "基督" || has s "弥赛亚" || has s "膏") = false ∧
  has message "天使加百列奉神的差遣" ∧ has maid "童女的名字叫马利亚" ∧
  has Clues.birthName "怀孕生子可以给他起名叫耶稣" ∧
  has Citations.namedChild "给孩子行割礼与他起名叫耶稣" ∧
  has Clues.descend "主神要把他祖大卫的位给他" ∧
  has Citations.foreverHouse "他要作雅各家的王直到永远" ∧
  has Citations.foreverHouse "他的国也没有穷尽"

set_option maxRecDepth 15000
set_option maxHeartbeats 7000000
theorem song_checked : older := by unfold older; decide
theorem wording_checked : wording := by unfold wording; decide

end Basis.House
