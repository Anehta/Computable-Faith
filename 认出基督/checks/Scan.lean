import Basis.Clues

open Basis.Letters Basis.Clues

def probes := [fragment,second,thrones,anointed,"要敌挡","你是我的爱子","所膏的",
  openingPhrase,comingPhrase,earlierPhrase,thronePhrase,orderPhrase,"锡安","受膏者",
  "耶稣是基督","给他起名叫耶稣","在我的右边","膏拿撒勒人耶稣",
  "基督","弥赛亚","受膏君","必看见主所立的基督","耶稣"]

def main (args : List String) : IO Unit := do
  let [path] := args | throw (IO.userError "Pass the path to the local TSV file")
  let data ← IO.FS.readFile path
  let mut seen := 0
  let mut last := ""
  for line in (data.splitOn "\n").drop 1 do
    if line.trim.isEmpty then continue
    let ref :: _ :: body :: _ := line.splitOn "\t" | throw (IO.userError line)
    let n := normal body
    if start body then IO.println ("三段同现\t" ++ ref)
    if has (last ++ body) thronePhrase && !has last thronePhrase && !has body thronePhrase then
      IO.println ("两节相邻\t" ++ ref)
    last := body
    seen := seen + 1
    for q in probes do
      if contains q.toList n then
        IO.println (q ++ "\t" ++ ref)
  IO.println ("rows\t" ++ toString seen)
