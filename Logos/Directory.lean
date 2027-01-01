import Logos.Event

/- Generated from the same case list as the local arguments. Human-readable
codes are related to bindings by this table. All slots for open targets
are checked against Joint.targets and the actual syntax of each goal. -/
namespace Logos.Directory
open Joint
set_option maxRecDepth 8192
set_option maxHeartbeats 5000000

structure Entry where
  code : String
  binding : Binding
  slot : Option Nat

def front : List Entry := [
  Entry.mk "R06" bR06 (none), Entry.mk "R07" bR07 (some 699), Entry.mk "R08" bR08 (none), Entry.mk "R10" bR10 (none)]

def tail : List Entry := [
  Entry.mk "W04" bW04 (some 794), Entry.mk "C01" bC01 (none), Entry.mk "C02" bC02 (none), Entry.mk "C03" bC03 (none),
  Entry.mk "C04" bC04 (none), Entry.mk "C05" bC05 (some 137), Entry.mk "C06" bC06 (none), Entry.mk "C07" bC07 (none),
  Entry.mk "C08" bC08 (some 146), Entry.mk "V01" bV01 (none), Entry.mk "V02" bV02 (none), Entry.mk "V03" bV03 (none),
  Entry.mk "V04" bV04 (none), Entry.mk "V05" bV05 (none), Entry.mk "V06" bV06 (none), Entry.mk "V07" bV07 (none),
  Entry.mk "V08" bV08 (none), Entry.mk "V09" bV09 (some 776), Entry.mk "V10" bV10 (none), Entry.mk "H01" bH01 (none),
  Entry.mk "H02" bH02 (none), Entry.mk "H03" bH03 (none), Entry.mk "H04" bH04 (none), Entry.mk "H05" bH05 (none),
  Entry.mk "H06" bH06 (none), Entry.mk "H07" bH07 (none), Entry.mk "H08" bH08 (none), Entry.mk "H09" bH09 (some 327),
  Entry.mk "W01" bW01 (none), Entry.mk "W02" bW02 (none), Entry.mk "W03" bW03 (none), Entry.mk "W05" bW05 (none),
  Entry.mk "W06" bW06 (none), Entry.mk "W07" bW07 (none), Entry.mk "P01" bP01 (none), Entry.mk "P02" bP02 (none),
  Entry.mk "P03" bP03 (none), Entry.mk "P04" bP04 (none), Entry.mk "P05" bP05 (none), Entry.mk "P06" bP06 (none),
  Entry.mk "P07" bP07 (none), Entry.mk "P08" bP08 (none), Entry.mk "P09" bP09 (none), Entry.mk "P10" bP10 (some 610),
  Entry.mk "P11" bP11 (none), Entry.mk "P12" bP12 (none), Entry.mk "P13" bP13 (none), Entry.mk "P14" bP14 (none),
  Entry.mk "P15" bP15 (none), Entry.mk "T01" bT01 (some 716), Entry.mk "T02" bT02 (none), Entry.mk "T03" bT03 (none),
  Entry.mk "T04" bT04 (none), Entry.mk "T05" bT05 (some 3), Entry.mk "T06" bT06 (none), Entry.mk "T07" bT07 (some 736),
  Entry.mk "T08" bT08 (none), Entry.mk "T09" bT09 (none), Entry.mk "T10" bT10 (none), Entry.mk "T11" bT11 (none),
  Entry.mk "M01" bM01 (none), Entry.mk "M02" bM02 (none), Entry.mk "M03" bM03 (none), Entry.mk "M04" bM04 (some 495),
  Entry.mk "M05" bM05 (none), Entry.mk "M06" bM06 (none), Entry.mk "M07" bM07 (none), Entry.mk "M08" bM08 (none),
  Entry.mk "M09" bM09 (none), Entry.mk "M10" bM10 (none), Entry.mk "M11" bM11 (none), Entry.mk "M12" bM12 (none),
  Entry.mk "M13" bM13 (none), Entry.mk "M14" bM14 (none), Entry.mk "M15" bM15 (none), Entry.mk "K01" bK01 (none),
  Entry.mk "K02" bK02 (none), Entry.mk "K03" bK03 (none), Entry.mk "K04" bK04 (none), Entry.mk "K05" bK05 (none),
  Entry.mk "K06" bK06 (none), Entry.mk "K07" bK07 (none), Entry.mk "K08" bK08 (some 408), Entry.mk "K09" bK09 (none),
  Entry.mk "K10" bK10 (none), Entry.mk "K11" bK11 (none), Entry.mk "K12" bK12 (none), Entry.mk "R01" bR01 (none),
  Entry.mk "R02" bR02 (none), Entry.mk "R03" bR03 (none), Entry.mk "R04" bR04 (none), Entry.mk "R05" bR05 (none),
  Entry.mk "R09" bR09 (some 0), Entry.mk "R11" bR11 (none), Entry.mk "R12" bR12 (none), Entry.mk "R13" bR13 (some 713),
  Entry.mk "G01" bG01 (none), Entry.mk "G02" bG02 (none), Entry.mk "G03" bG03 (none), Entry.mk "G04" bG04 (none),
  Entry.mk "G05" bG05 (none), Entry.mk "G06" bG06 (none), Entry.mk "G07" bG07 (none), Entry.mk "G08" bG08 (none),
  Entry.mk "G09" bG09 (none), Entry.mk "G10" bG10 (none), Entry.mk "G11" bG11 (none), Entry.mk "G12" bG12 (some 298),
  Entry.mk "G13" bG13 (none), Entry.mk "B01" bB01 (none), Entry.mk "B02" bB02 (none), Entry.mk "B03" bB03 (none),
  Entry.mk "B04" bB04 (some 93), Entry.mk "B05" bB05 (none), Entry.mk "B06" bB06 (none), Entry.mk "B07" bB07 (none),
  Entry.mk "B08" bB08 (none), Entry.mk "B09" bB09 (none), Entry.mk "B10" bB10 (none), Entry.mk "B11" bB11 (some 115),
  Entry.mk "B12" bB12 (none), Entry.mk "B13" bB13 (none), Entry.mk "B14" bB14 (none), Entry.mk "E01" bE01 (none),
  Entry.mk "E02" bE02 (none), Entry.mk "E03" bE03 (none), Entry.mk "E04" bE04 (none), Entry.mk "E05" bE05 (none),
  Entry.mk "E06" bE06 (none), Entry.mk "E07" bE07 (none), Entry.mk "E08" bE08 (none), Entry.mk "E09" bE09 (none),
  Entry.mk "E10" bE10 (none), Entry.mk "E11" bE11 (none), Entry.mk "E12" bE12 (none), Entry.mk "E13" bE13 (none),
  Entry.mk "E14" bE14 (none), Entry.mk "N01" bN01 (none), Entry.mk "N02" bN02 (some 538), Entry.mk "N03" bN03 (none),
  Entry.mk "N04" bN04 (some 543), Entry.mk "N05" bN05 (none), Entry.mk "N06" bN06 (none), Entry.mk "N07" bN07 (none),
  Entry.mk "N08" bN08 (none), Entry.mk "N09" bN09 (none), Entry.mk "N10" bN10 (none), Entry.mk "N11" bN11 (some 564),
  Entry.mk "N12" bN12 (none), Entry.mk "N13" bN13 (none), Entry.mk "N14" bN14 (none), Entry.mk "N15" bN15 (none),
  Entry.mk "N16" bN16 (none), Entry.mk "D01" bD01 (none), Entry.mk "D02" bD02 (none), Entry.mk "D03" bD03 (none),
  Entry.mk "D04" bD04 (some 157), Entry.mk "D05" bD05 (none), Entry.mk "D06" bD06 (none), Entry.mk "D07" bD07 (none),
  Entry.mk "D08" bD08 (none), Entry.mk "D09" bD09 (none), Entry.mk "D10" bD10 (some 175), Entry.mk "D11" bD11 (none),
  Entry.mk "D12" bD12 (none), Entry.mk "D13" bD13 (some 184), Entry.mk "D14" bD14 (none), Entry.mk "F01" bF01 (none),
  Entry.mk "F02" bF02 (none), Entry.mk "F03" bF03 (some 234), Entry.mk "F04" bF04 (none), Entry.mk "F05" bF05 (none),
  Entry.mk "F06" bF06 (none), Entry.mk "F07" bF07 (none), Entry.mk "F08" bF08 (none), Entry.mk "F09" bF09 (none),
  Entry.mk "F10" bF10 (some 259), Entry.mk "F11" bF11 (none), Entry.mk "F12" bF12 (none), Entry.mk "Q01" bQ01 (none),
  Entry.mk "Q02" bQ02 (none), Entry.mk "Q03" bQ03 (none), Entry.mk "Q04" bQ04 (none), Entry.mk "Q05" bQ05 (none),
  Entry.mk "Q06" bQ06 (none), Entry.mk "Q07" bQ07 (none), Entry.mk "Q08" bQ08 (none), Entry.mk "Q09" bQ09 (none),
  Entry.mk "Q10" bQ10 (none), Entry.mk "Q11" bQ11 (none), Entry.mk "Q12" bQ12 (none), Entry.mk "Q13" bQ13 (none),
  Entry.mk "Q14" bQ14 (none), Entry.mk "Q15" bQ15 (none), Entry.mk "Q16" bQ16 (some 675), Entry.mk "Q17" bQ17 (none),
  Entry.mk "Q18" bQ18 (none), Entry.mk "Q19" bQ19 (none), Entry.mk "Q20" bQ20 (some 687), Entry.mk "J01" bJ01 (none),
  Entry.mk "J02" bJ02 (none), Entry.mk "J03" bJ03 (none), Entry.mk "J04" bJ04 (none), Entry.mk "J05" bJ05 (none),
  Entry.mk "J06" bJ06 (some 348), Entry.mk "J07" bJ07 (none), Entry.mk "J08" bJ08 (none), Entry.mk "J09" bJ09 (none),
  Entry.mk "J10" bJ10 (none), Entry.mk "J11" bJ11 (some 363), Entry.mk "J12" bJ12 (none), Entry.mk "J13" bJ13 (none),
  Entry.mk "J14" bJ14 (none), Entry.mk "J15" bJ15 (none), Entry.mk "J16" bJ16 (none), Entry.mk "J17" bJ17 (some 382),
  Entry.mk "J18" bJ18 (none), Entry.mk "L01" bL01 (none), Entry.mk "L02" bL02 (none), Entry.mk "L03" bL03 (some 429),
  Entry.mk "L04" bL04 (none), Entry.mk "L05" bL05 (none), Entry.mk "L06" bL06 (none), Entry.mk "L07" bL07 (none),
  Entry.mk "L08" bL08 (none), Entry.mk "L09" bL09 (none), Entry.mk "L10" bL10 (none), Entry.mk "L11" bL11 (none),
  Entry.mk "L12" bL12 (none), Entry.mk "L13" bL13 (none), Entry.mk "L14" bL14 (none), Entry.mk "L15" bL15 (none),
  Entry.mk "L16" bL16 (none), Entry.mk "L17" bL17 (none), Entry.mk "L18" bL18 (none), Entry.mk "L19" bL19 (none),
  Entry.mk "A01" bA01 (none), Entry.mk "A02" bA02 (none), Entry.mk "A03" bA03 (none), Entry.mk "A04" bA04 (none),
  Entry.mk "A05" bA05 (none), Entry.mk "A06" bA06 (some 24), Entry.mk "A07" bA07 (none), Entry.mk "A08" bA08 (none),
  Entry.mk "A09" bA09 (none), Entry.mk "A10" bA10 (none), Entry.mk "A11" bA11 (none), Entry.mk "A12" bA12 (none),
  Entry.mk "A13" bA13 (none), Entry.mk "A14" bA14 (none), Entry.mk "A15" bA15 (some 51), Entry.mk "A16" bA16 (none),
  Entry.mk "A17" bA17 (none), Entry.mk "A18" bA18 (some 60), Entry.mk "A19" bA19 (none), Entry.mk "A20" bA20 (none),
  Entry.mk "A21" bA21 (none), Entry.mk "A22" bA22 (none), Entry.mk "A23" bA23 (none), Entry.mk "A24" bA24 (none),
  Entry.mk "A25" bA25 (none)]

def entries := front ++ tail

def labels : List (Nat × String) := [
  (137,"C05"), (146,"C08"), (776,"V09"), (327,"H09"), (794,"W04"),
  (610,"P10"), (716,"T01"), (3,"T05"), (736,"T07"), (495,"M04"),
  (408,"K08"), (699,"R07"), (0,"R09"), (713,"R13"), (298,"G12"),
  (93,"B04"), (115,"B11"), (538,"N02"), (543,"N04"), (564,"N11"),
  (157,"D04"), (175,"D10"), (184,"D13"), (234,"F03"), (259,"F10"),
  (675,"Q16"), (687,"Q20"), (348,"J06"), (363,"J11"), (382,"J17"),
  (429,"L03"), (24,"A06"), (51,"A15"), (60,"A18")]

def code (n : Nat) :=
  ((labels.find? (fun x => x.1 == n)).map Prod.snd).getD ""

theorem aligned : entries.map Entry.binding = census enabled ∧
    tail.map Entry.binding = regular ∧ labels.map Prod.fst = targets :=
  ⟨rfl,rfl,rfl⟩

theorem sizes :
    entries.length = 265 ∧
    (tail.filter (fun e => e.slot.isNone)).length = 228 ∧
    (entries.filter (fun e => e.slot.isSome)).length = 34 :=
  ⟨rfl,rfl,rfl⟩

end Logos.Directory
