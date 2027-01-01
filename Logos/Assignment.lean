import Logos.Binding
import Logos.Readings

/- Generated references and candidate models. See data/共同指称.txt. -/
namespace Logos.Joint
open Logic Readings

def bC01 : Binding := ⟨C01, [3, 125]⟩
def bC02 : Binding := ⟨C02, [126, 127, 128]⟩
def bC03 : Binding := ⟨C03, [129, 130, 131]⟩
def bC04 : Binding := ⟨C04, [132, 133, 134]⟩
def bC05 : Binding := ⟨C05, [135, 136, 137]⟩
def bC06 : Binding := ⟨C06, [138, 139, 140]⟩
def bC07 : Binding := ⟨C07, [141, 142, 143]⟩
def bC08 : Binding := ⟨C08, [144, 145, 146]⟩
def bV01 : Binding := ⟨V01, [750, 751, 752]⟩
def bV02 : Binding := ⟨V02, [753, 754, 755]⟩
def bV03 : Binding := ⟨V03, [756, 757, 758]⟩
def bV04 : Binding := ⟨V04, [759, 760, 761]⟩
def bV05 : Binding := ⟨V05, [762, 763, 764]⟩
def bV06 : Binding := ⟨V06, [765, 766, 767]⟩
def bV07 : Binding := ⟨V07, [768, 769, 770]⟩
def bV08 : Binding := ⟨V08, [771, 772, 773]⟩
def bV09 : Binding := ⟨V09, [774, 775, 776]⟩
def bV10 : Binding := ⟨V10, [777, 778, 779, 780]⟩
def bH01 : Binding := ⟨H01, [301, 302, 303]⟩
def bH02 : Binding := ⟨H02, [304, 305, 306]⟩
def bH03 : Binding := ⟨H03, [307, 308, 309]⟩
def bH04 : Binding := ⟨H04, [310, 311, 312]⟩
def bH05 : Binding := ⟨H05, [313, 314, 315]⟩
def bH06 : Binding := ⟨H06, [316, 317, 318]⟩
def bH07 : Binding := ⟨H07, [319, 320, 321]⟩
def bH08 : Binding := ⟨H08, [322, 323, 324]⟩
def bH09 : Binding := ⟨H09, [325, 326, 327]⟩
def bW01 : Binding := ⟨W01, [781, 782, 783]⟩
def bW02 : Binding := ⟨W02, [784, 785, 786]⟩
def bW03 : Binding := ⟨W03, [787, 788, 789, 790, 791]⟩
def bW04 : Binding := ⟨W04, [792, 793, 794, 795, 796]⟩
def bW05 : Binding := ⟨W05, [797, 798, 799, 800]⟩
def bW06 : Binding := ⟨W06, [801, 802, 803]⟩
def bW07 : Binding := ⟨W07, [804, 805, 806]⟩
def bP01 : Binding := ⟨P01, [580, 581, 582]⟩
def bP02 : Binding := ⟨P02, [583, 584, 585, 586]⟩
def bP03 : Binding := ⟨P03, [587, 588, 589]⟩
def bP04 : Binding := ⟨P04, [590, 591, 592]⟩
def bP05 : Binding := ⟨P05, [593, 594, 595]⟩
def bP06 : Binding := ⟨P06, [596, 597, 598]⟩
def bP07 : Binding := ⟨P07, [599, 600, 601]⟩
def bP08 : Binding := ⟨P08, [602, 603, 604]⟩
def bP09 : Binding := ⟨P09, [605, 606, 607]⟩
def bP10 : Binding := ⟨P10, [608, 609, 610]⟩
def bP11 : Binding := ⟨P11, [611, 612, 613]⟩
def bP12 : Binding := ⟨P12, [614, 615, 616]⟩
def bP13 : Binding := ⟨P13, [617, 618, 619]⟩
def bP14 : Binding := ⟨P14, [620, 621, 622, 623]⟩
def bP15 : Binding := ⟨P15, [624, 625, 626]⟩
def bT01 : Binding := ⟨T01, [714, 715, 716]⟩
def bT02 : Binding := ⟨T02, [717, 718, 719, 720]⟩
def bT03 : Binding := ⟨T03, [721, 722, 723, 724, 725]⟩
def bT04 : Binding := ⟨T04, [726, 727, 728]⟩
def bT05 : Binding := ⟨T05, [729, 730, 3]⟩
def bT06 : Binding := ⟨T06, [731, 732, 733]⟩
def bT07 : Binding := ⟨T07, [734, 735, 736]⟩
def bT08 : Binding := ⟨T08, [737, 738, 739]⟩
def bT09 : Binding := ⟨T09, [740, 741, 742]⟩
def bT10 : Binding := ⟨T10, [743, 744, 745, 746]⟩
def bT11 : Binding := ⟨T11, [747, 748, 749]⟩
def bM01 : Binding := ⟨M01, [478, 479, 480]⟩
def bM02 : Binding := ⟨M02, [481, 482, 483, 484, 485, 486]⟩
def bM03 : Binding := ⟨M03, [487, 488, 489, 490, 491, 492]⟩
def bM04 : Binding := ⟨M04, [493, 494, 495]⟩
def bM05 : Binding := ⟨M05, [496, 497, 498]⟩
def bM06 : Binding := ⟨M06, [499, 500, 501]⟩
def bM07 : Binding := ⟨M07, [502, 503, 504]⟩
def bM08 : Binding := ⟨M08, [505, 506, 507]⟩
def bM09 : Binding := ⟨M09, [508, 509, 510]⟩
def bM10 : Binding := ⟨M10, [511, 512, 513]⟩
def bM11 : Binding := ⟨M11, [514, 515, 516]⟩
def bM12 : Binding := ⟨M12, [517, 518, 519]⟩
def bM13 : Binding := ⟨M13, [520, 521, 522, 523, 524, 525]⟩
def bM14 : Binding := ⟨M14, [526, 527, 528]⟩
def bM15 : Binding := ⟨M15, [529, 530, 531, 532]⟩
def bK01 : Binding := ⟨K01, [386, 387, 388]⟩
def bK02 : Binding := ⟨K02, [389, 390, 391]⟩
def bK03 : Binding := ⟨K03, [392, 393, 394]⟩
def bK04 : Binding := ⟨K04, [395, 396, 397]⟩
def bK05 : Binding := ⟨K05, [398, 399, 400]⟩
def bK06 : Binding := ⟨K06, [401, 402, 403]⟩
def bK07 : Binding := ⟨K07, [404, 405, 406]⟩
def bK08 : Binding := ⟨K08, [407, 408]⟩
def bK09 : Binding := ⟨K09, [409, 410, 411]⟩
def bK10 : Binding := ⟨K10, [412, 413, 414]⟩
def bK11 : Binding := ⟨K11, [415, 416, 417]⟩
def bK12 : Binding := ⟨K12, [418, 419, 420]⟩
def bR01 : Binding := ⟨R01, [688, 689, 690]⟩
def bR02 : Binding := ⟨R02, [691, 692, 693]⟩
def bR03 : Binding := ⟨R03, [694, 695, 696]⟩
def bR04 : Binding := ⟨R04, [1, 0, 697]⟩
def bR05 : Binding := ⟨R05, [1, 0, 2, 698]⟩
def bR06 : Binding := ⟨R06, [0, 2]⟩
def bR07 : Binding := ⟨R07, [0, 699]⟩
def bR08 : Binding := ⟨R08, [700, 0, 701]⟩
def bR09 : Binding := ⟨R09, [702, 703, 0]⟩
def bR10 : Binding := ⟨R10, [704, 0, 705]⟩
def bR11 : Binding := ⟨R11, [706, 707, 708]⟩
def bR12 : Binding := ⟨R12, [0, 709, 710]⟩
def bR13 : Binding := ⟨R13, [711, 712, 713]⟩
def bG01 : Binding := ⟨G01, [4, 266, 5]⟩
def bG02 : Binding := ⟨G02, [4, 5, 267]⟩
def bG03 : Binding := ⟨G03, [268, 269, 270]⟩
def bG04 : Binding := ⟨G04, [271, 272, 273]⟩
def bG05 : Binding := ⟨G05, [274, 275, 276, 277]⟩
def bG06 : Binding := ⟨G06, [278, 279, 280]⟩
def bG07 : Binding := ⟨G07, [281, 282, 283]⟩
def bG08 : Binding := ⟨G08, [284, 285, 286]⟩
def bG09 : Binding := ⟨G09, [287, 288, 289]⟩
def bG10 : Binding := ⟨G10, [290, 291, 292]⟩
def bG11 : Binding := ⟨G11, [293, 294, 295]⟩
def bG12 : Binding := ⟨G12, [296, 297, 298]⟩
def bG13 : Binding := ⟨G13, [4, 299, 300]⟩
def bB01 : Binding := ⟨B01, [82, 83, 84]⟩
def bB02 : Binding := ⟨B02, [85, 86, 87]⟩
def bB03 : Binding := ⟨B03, [88, 89, 90]⟩
def bB04 : Binding := ⟨B04, [91, 92, 93]⟩
def bB05 : Binding := ⟨B05, [94, 95, 96]⟩
def bB06 : Binding := ⟨B06, [97, 98, 99]⟩
def bB07 : Binding := ⟨B07, [100, 101, 102, 103]⟩
def bB08 : Binding := ⟨B08, [104, 105, 106]⟩
def bB09 : Binding := ⟨B09, [107, 108, 109]⟩
def bB10 : Binding := ⟨B10, [110, 111, 112]⟩
def bB11 : Binding := ⟨B11, [113, 114, 115]⟩
def bB12 : Binding := ⟨B12, [116, 117, 118]⟩
def bB13 : Binding := ⟨B13, [119, 120, 121]⟩
def bB14 : Binding := ⟨B14, [122, 123, 124]⟩
def bE01 : Binding := ⟨E01, [6, 188, 189]⟩
def bE02 : Binding := ⟨E02, [6, 190, 191]⟩
def bE03 : Binding := ⟨E03, [6, 192, 193]⟩
def bE04 : Binding := ⟨E04, [6, 194, 195]⟩
def bE05 : Binding := ⟨E05, [196, 197, 198]⟩
def bE06 : Binding := ⟨E06, [199, 200, 201]⟩
def bE07 : Binding := ⟨E07, [202, 203, 204]⟩
def bE08 : Binding := ⟨E08, [205, 206, 207]⟩
def bE09 : Binding := ⟨E09, [208, 209, 210]⟩
def bE10 : Binding := ⟨E10, [211, 212, 213]⟩
def bE11 : Binding := ⟨E11, [214, 215, 216]⟩
def bE12 : Binding := ⟨E12, [217, 218, 219]⟩
def bE13 : Binding := ⟨E13, [220, 221, 222]⟩
def bE14 : Binding := ⟨E14, [223, 224, 225]⟩
def bN01 : Binding := ⟨N01, [533, 534, 535, 536]⟩
def bN02 : Binding := ⟨N02, [537, 538]⟩
def bN03 : Binding := ⟨N03, [539, 3, 540]⟩
def bN04 : Binding := ⟨N04, [541, 542, 543]⟩
def bN05 : Binding := ⟨N05, [544, 545, 546]⟩
def bN06 : Binding := ⟨N06, [547, 548, 549]⟩
def bN07 : Binding := ⟨N07, [550, 551, 552]⟩
def bN08 : Binding := ⟨N08, [553, 554, 555]⟩
def bN09 : Binding := ⟨N09, [556, 557, 558]⟩
def bN10 : Binding := ⟨N10, [559, 560, 561]⟩
def bN11 : Binding := ⟨N11, [562, 563, 564]⟩
def bN12 : Binding := ⟨N12, [565, 566, 567]⟩
def bN13 : Binding := ⟨N13, [568, 569, 570]⟩
def bN14 : Binding := ⟨N14, [571, 572, 573]⟩
def bN15 : Binding := ⟨N15, [574, 575, 576]⟩
def bN16 : Binding := ⟨N16, [577, 578, 579]⟩
def bD01 : Binding := ⟨D01, [147, 148, 149]⟩
def bD02 : Binding := ⟨D02, [150, 151, 152]⟩
def bD03 : Binding := ⟨D03, [153, 154, 155]⟩
def bD04 : Binding := ⟨D04, [156, 157]⟩
def bD05 : Binding := ⟨D05, [158, 159, 160]⟩
def bD06 : Binding := ⟨D06, [161, 162, 163]⟩
def bD07 : Binding := ⟨D07, [164, 165, 166]⟩
def bD08 : Binding := ⟨D08, [167, 168, 169]⟩
def bD09 : Binding := ⟨D09, [170, 171, 172]⟩
def bD10 : Binding := ⟨D10, [173, 174, 175]⟩
def bD11 : Binding := ⟨D11, [176, 177, 178]⟩
def bD12 : Binding := ⟨D12, [179, 180, 181]⟩
def bD13 : Binding := ⟨D13, [182, 183, 184]⟩
def bD14 : Binding := ⟨D14, [185, 186, 187]⟩
def bF01 : Binding := ⟨F01, [226, 227, 228]⟩
def bF02 : Binding := ⟨F02, [229, 230, 231]⟩
def bF03 : Binding := ⟨F03, [232, 233, 234]⟩
def bF04 : Binding := ⟨F04, [235, 236, 237, 238]⟩
def bF05 : Binding := ⟨F05, [239, 240, 241, 242]⟩
def bF06 : Binding := ⟨F06, [243, 244, 245, 246]⟩
def bF07 : Binding := ⟨F07, [247, 248, 249]⟩
def bF08 : Binding := ⟨F08, [250, 251, 252]⟩
def bF09 : Binding := ⟨F09, [253, 254, 255, 256]⟩
def bF10 : Binding := ⟨F10, [257, 258, 259]⟩
def bF11 : Binding := ⟨F11, [260, 261, 262]⟩
def bF12 : Binding := ⟨F12, [263, 264, 265]⟩
def bQ01 : Binding := ⟨Q01, [627, 628, 629]⟩
def bQ02 : Binding := ⟨Q02, [630, 631, 632]⟩
def bQ03 : Binding := ⟨Q03, [633, 634, 635]⟩
def bQ04 : Binding := ⟨Q04, [636, 637, 638]⟩
def bQ05 : Binding := ⟨Q05, [639, 640, 641]⟩
def bQ06 : Binding := ⟨Q06, [642, 643, 644]⟩
def bQ07 : Binding := ⟨Q07, [645, 646, 647]⟩
def bQ08 : Binding := ⟨Q08, [648, 649, 650]⟩
def bQ09 : Binding := ⟨Q09, [651, 652, 653]⟩
def bQ10 : Binding := ⟨Q10, [654, 655, 656]⟩
def bQ11 : Binding := ⟨Q11, [657, 658, 659]⟩
def bQ12 : Binding := ⟨Q12, [660, 661, 662]⟩
def bQ13 : Binding := ⟨Q13, [663, 664, 665, 666]⟩
def bQ14 : Binding := ⟨Q14, [667, 668, 669]⟩
def bQ15 : Binding := ⟨Q15, [670, 671, 672]⟩
def bQ16 : Binding := ⟨Q16, [673, 674, 675]⟩
def bQ17 : Binding := ⟨Q17, [676, 677, 678]⟩
def bQ18 : Binding := ⟨Q18, [679, 680, 681]⟩
def bQ19 : Binding := ⟨Q19, [682, 683, 684]⟩
def bQ20 : Binding := ⟨Q20, [685, 686, 687]⟩
def bJ01 : Binding := ⟨J01, [328, 329, 330]⟩
def bJ02 : Binding := ⟨J02, [331, 332, 333]⟩
def bJ03 : Binding := ⟨J03, [334, 335, 336, 337]⟩
def bJ04 : Binding := ⟨J04, [338, 339, 340, 341]⟩
def bJ05 : Binding := ⟨J05, [342, 343, 344, 345]⟩
def bJ06 : Binding := ⟨J06, [346, 347, 348]⟩
def bJ07 : Binding := ⟨J07, [349, 350, 351]⟩
def bJ08 : Binding := ⟨J08, [352, 353, 354]⟩
def bJ09 : Binding := ⟨J09, [355, 356, 357]⟩
def bJ10 : Binding := ⟨J10, [358, 359, 360]⟩
def bJ11 : Binding := ⟨J11, [361, 362, 363]⟩
def bJ12 : Binding := ⟨J12, [364, 365, 366]⟩
def bJ13 : Binding := ⟨J13, [367, 368, 369, 370]⟩
def bJ14 : Binding := ⟨J14, [371, 372, 373]⟩
def bJ15 : Binding := ⟨J15, [374, 375, 376]⟩
def bJ16 : Binding := ⟨J16, [377, 378, 379]⟩
def bJ17 : Binding := ⟨J17, [380, 381, 382]⟩
def bJ18 : Binding := ⟨J18, [383, 384, 385]⟩
def bL01 : Binding := ⟨L01, [421, 422, 423]⟩
def bL02 : Binding := ⟨L02, [424, 425, 426]⟩
def bL03 : Binding := ⟨L03, [427, 428, 429]⟩
def bL04 : Binding := ⟨L04, [430, 431, 432]⟩
def bL05 : Binding := ⟨L05, [433, 434, 435]⟩
def bL06 : Binding := ⟨L06, [436, 437, 438]⟩
def bL07 : Binding := ⟨L07, [439, 440, 441]⟩
def bL08 : Binding := ⟨L08, [442, 443, 444]⟩
def bL09 : Binding := ⟨L09, [445, 446, 447]⟩
def bL10 : Binding := ⟨L10, [448, 449, 450]⟩
def bL11 : Binding := ⟨L11, [451, 452, 453]⟩
def bL12 : Binding := ⟨L12, [454, 455, 456]⟩
def bL13 : Binding := ⟨L13, [457, 458, 459]⟩
def bL14 : Binding := ⟨L14, [460, 461, 462]⟩
def bL15 : Binding := ⟨L15, [463, 464, 465]⟩
def bL16 : Binding := ⟨L16, [466, 467, 468]⟩
def bL17 : Binding := ⟨L17, [469, 470, 471]⟩
def bL18 : Binding := ⟨L18, [472, 473, 474]⟩
def bL19 : Binding := ⟨L19, [475, 476, 477]⟩
def bA01 : Binding := ⟨A01, [7, 8, 9]⟩
def bA02 : Binding := ⟨A02, [10, 11, 12]⟩
def bA03 : Binding := ⟨A03, [13, 14, 15]⟩
def bA04 : Binding := ⟨A04, [16, 17, 18]⟩
def bA05 : Binding := ⟨A05, [19, 20, 21]⟩
def bA06 : Binding := ⟨A06, [22, 23, 24]⟩
def bA07 : Binding := ⟨A07, [25, 26, 27]⟩
def bA08 : Binding := ⟨A08, [28, 29, 30]⟩
def bA09 : Binding := ⟨A09, [31, 32, 33]⟩
def bA10 : Binding := ⟨A10, [34, 35, 36]⟩
def bA11 : Binding := ⟨A11, [37, 38, 39]⟩
def bA12 : Binding := ⟨A12, [40, 41, 42]⟩
def bA13 : Binding := ⟨A13, [43, 44, 45]⟩
def bA14 : Binding := ⟨A14, [46, 47, 48]⟩
def bA15 : Binding := ⟨A15, [49, 50, 51]⟩
def bA16 : Binding := ⟨A16, [52, 53, 54]⟩
def bA17 : Binding := ⟨A17, [55, 56, 57]⟩
def bA18 : Binding := ⟨A18, [58, 59, 60]⟩
def bA19 : Binding := ⟨A19, [61, 62, 63]⟩
def bA20 : Binding := ⟨A20, [64, 65, 66]⟩
def bA21 : Binding := ⟨A21, [67, 68, 69]⟩
def bA22 : Binding := ⟨A22, [70, 71, 72]⟩
def bA23 : Binding := ⟨A23, [73, 74, 75]⟩
def bA24 : Binding := ⟨A24, [76, 77, 78]⟩
def bA25 : Binding := ⟨A25, [79, 80, 81]⟩

def ordinary : List Binding := [
  bC01, bC02, bC03, bC04, bC05, bC06, bC07, bC08,
  bV01, bV02, bV03, bV04, bV05, bV06, bV07, bV08,
  bV09, bV10, bH01, bH02, bH03, bH04, bH05, bH06,
  bH07, bH08, bH09, bW01, bW02, bW03, bW05, bW06,
  bW07, bP01, bP02, bP03, bP04, bP05, bP06, bP07,
  bP08, bP09, bP10, bP11, bP12, bP13, bP14, bP15,
  bT01, bT02, bT03, bT04, bT05, bT06, bT07, bT08,
  bT09, bT10, bT11, bM01, bM02, bM03, bM04, bM05,
  bM06, bM07, bM08, bM09, bM10, bM11, bM12, bM13,
  bM14, bM15, bK01, bK02, bK03, bK04, bK05, bK06,
  bK07, bK08, bK09, bK10, bK11, bK12, bR01, bR02,
  bR03, bR04, bR05, bR09, bR11, bR12, bR13, bG01,
  bG02, bG03, bG04, bG05, bG06, bG07, bG08, bG09,
  bG10, bG11, bG12, bG13, bB01, bB02, bB03, bB04,
  bB05, bB06, bB07, bB08, bB09, bB10, bB11, bB12,
  bB13, bB14, bE01, bE02, bE03, bE04, bE05, bE06,
  bE07, bE08, bE09, bE10, bE11, bE12, bE13, bE14,
  bN01, bN02, bN03, bN04, bN05, bN06, bN07, bN08,
  bN09, bN10, bN11, bN12, bN13, bN14, bN15, bN16,
  bD01, bD02, bD03, bD04, bD05, bD06, bD07, bD08,
  bD09, bD10, bD11, bD12, bD13, bD14, bF01, bF02,
  bF03, bF04, bF05, bF06, bF07, bF08, bF09, bF10,
  bF11, bF12, bQ01, bQ02, bQ03, bQ04, bQ05, bQ06,
  bQ07, bQ08, bQ09, bQ10, bQ11, bQ12, bQ13, bQ14,
  bQ15, bQ16, bQ17, bQ18, bQ19, bQ20, bJ01, bJ02,
  bJ03, bJ04, bJ05, bJ06, bJ07, bJ08, bJ09, bJ10,
  bJ11, bJ12, bJ13, bJ14, bJ15, bJ16, bJ17, bJ18,
  bL01, bL02, bL03, bL04, bL05, bL06, bL07, bL08,
  bL09, bL10, bL11, bL12, bL13, bL14, bL15, bL16,
  bL17, bL18, bL19, bA01, bA02, bA03, bA04, bA05,
  bA06, bA07, bA08, bA09, bA10, bA11, bA12, bA13,
  bA14, bA15, bA16, bA17, bA18, bA19, bA20, bA21,
  bA22, bA23, bA24, bA25]

def regular : List Binding := bW04 :: ordinary

def special (s : Switches) : List Binding := [
  useAt bR06 1 s.faith,
  useAt bR07 0 s.asserted,
  useAt bR08 0 s.firstfruits,
  useAt bR10 1 s.reliable]

def census (s : Switches) := special s ++ regular
def Compatible (s : Switches) := jointly (census s)
def Risen (v : Meaning) := v 0
def affirm : Nat := 773150574001009644306505308557001720338702542215326802450317794506188721271511591175279592520874884750941682108307422315709243996531024256847775943838193452319166222908867062190289017663317218959732087633227936731354722010408616596108673253331
def alternate : Nat := 773150574001009644306505308559515407782654971205099590490599135992238589904785715383387333507428855129176399606174990711732896577661118743089922109627802613505722808179959266673814285224489571471572593095588778049653692728924635858781909778388

/-- The public evidence includes the empty tomb report, report to the
disciples, Paul's transmitted report, and its three summary components. -/
def Evidence (v : Meaning) := v 702 ∧ v 703 ∧ v 704 ∧ v 550 ∧ v 551 ∧ v 552

set_option maxRecDepth 8192 in
theorem census_size (s : Switches) : (census s).length = 265 := by rfl

set_option maxHeartbeats 4000000 in
set_option maxRecDepth 8192 in
theorem joint_model : Compatible enabled (mask affirm) :=
  bindings_sound _ _ (by decide)

set_option maxHeartbeats 4000000 in
set_option maxRecDepth 8192 in
theorem alternate_model : Compatible withheld (mask alternate) :=
  bindings_sound _ _ (by decide)

theorem same_witnesses : Evidence (mask affirm) ∧ Evidence (mask alternate) ∧
    Risen (mask affirm) ∧ ¬ Risen (mask alternate) := by
  unfold Evidence Risen mask; decide

def questions : List (Binding × Nat) := [
  (bC05, 137),
  (bC08, 146),
  (bV09, 776),
  (bH09, 327),
  (bW04, 794),
  (bP10, 610),
  (bT01, 716),
  (bT05, 3),
  (bT07, 736),
  (bM04, 495),
  (bK08, 408),
  (bR07, 699),
  (bR09, 0),
  (bR13, 713),
  (bG12, 298),
  (bB04, 93),
  (bB11, 115),
  (bN02, 538),
  (bN04, 543),
  (bN11, 564),
  (bD04, 157),
  (bD10, 175),
  (bD13, 184),
  (bF03, 234),
  (bF10, 259),
  (bQ16, 675),
  (bQ20, 687),
  (bJ06, 348),
  (bJ11, 363),
  (bJ17, 382),
  (bL03, 429),
  (bA06, 24),
  (bA15, 51),
  (bA18, 60)]
def targets : List Nat := questions.map Prod.snd
def editable : Nat := 807455270176176482844818625457983656955591844695500185724084544038946102999492943027950055096056878415514255821540808815709657732609692266196446448351819979557409217847889740681908730484378617269670739981865360140278651535721238947369582592
def wisdomSlots : Nat := 807454872731544853501857052782652311372998078092942003797984344393301384266978883660798430574289777394651668860923556460244347075303516865200250146961936450894335488144275200438888386184633729557023107422705018208720364020163165234476875776
def wisdomAnswer : Nat := 794

end Logos.Joint
