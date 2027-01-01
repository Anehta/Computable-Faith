# Credo · 3 · Ang panloob na kayarian ng pag-iral · 41–80

[Gabay sa pagbabasa](README.md) · [Sabay tayong magbasa (5)](lessons.md) · [Mga talata sa Bibliya (66)](scripture.md) · [Mga tanong sa Bibliya (265)](questions.md) · [Mga palagay (144)](premises.md) · [Mga konklusyon (49)](claims.md)

Filipino · Tagalog · [English](../en/book-3-2.md) · [简体中文](../zh-Hans/book-3-2.md) · [Index ng wika](../../LANGUAGES.md)

> May mga bahaging isinalin ng makina sa burador na ito at maaaring may mali. Ihambing muna sa orihinal bago ito ituro o ibahagi. Ang mga bahagi sa Ingles ay may markang EN.

Pareho ang mga bilang ng pahina rito at sa orihinal. Tingnan sa orihinal ang mga diagram, pormula at eksperimento.

Mga pahina · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72) · [73](#73) · [74](#74) · [75](#75) · [76](#76) · [77](#77) · [78](#78) · [79](#79) · [80](#80)

## 41

**Gaano kalaki ang maaaring maging isang solong makina?**

Ngayon ang tanong ay mas mahigpit kaysa sa dial halimbawa. Ang parehong hinaharap ay dapat gumamit ng isang makina na may parehong mga hakbang, ilaw at talahanayan ng mga estado. Ang panimulang punto lamang ang maaaring magkaiba.

Tawagin ang landas na may permanenteng ilaw pagkatapos ng k madilim na mga puwang A. Pagkatapos ng parehong pagkagambala, ang B ay nananatiling ilaw para sa m mga puwang ngunit madilim sa kalaunan. Parehong positibo ang k at m. Bilangin ang magkakaibang estado na pinupuntahan ng dalawang landas nang magkasama.

Narito ang dalawang sagot na "hindi" na sinundan ng dalawang sagot na "oo". Ang A ay nangangailangan ng di-kukulangin sa apat na estado. Ang B ay nangangailangan ng apat pang puwang na hindi niya maibahagi sa A. Ang pagkakapareho ng kulay ay nagpapakita lamang na ang mga pagbasa sa araw ay sumasang-ayon.

**Bakit kaya kakaunti lang ang slots na pwede nilang ibahagi?**

Ang A ay may k plus 2 iba't ibang estado mula sa slot zero hanggang sa unang pagbabalik ng liwanag. Kailangan ni B ng k plus m pa mula sa puwang na zero sa puwang bago ang huling nakitang liwanag. Kahit na ang panimulang estado ay hindi maaaring ulitin nang maaga. Kung hindi man ang madilim na puwang pagkatapos ng pagsisimula ay mahuhulog sa loob ng liwanag na kahabaan.

Ang dalawang hanay ay hindi rin maaaring mag-overlap. Ang iba't ibang madilim na puwang ay iba't ibang distansya mula sa unang liwanag. Ang pagsisimula ng liwanag ay sinusundan ng kadiliman samantalang ang pangmatagalang liwanag ay hindi kailanman. Kung ang dalawang landas ay magkakatagpo nang sabay-sabay, ang kanilang kinabukasan ay magkakasundo magpakailanman at ang B ay hindi na kailanman magiging madilim muli.

Idagdag ang dalawang hanay ng mga slot na hindi namin maaaring muling magamit. Ito ay nagbibigay ng minimum na bilang ng estado para sa isang makina upang mapaunlakan ang parehong mga landas.

<code dir="ltr">Mababang hangganan = (k + 2) + (k + m) = 2k + m + 2</code>

Sa k at m parehong 2 tayo ay makakakuha ng 8. Ang naunang resulta ng 4 ay para sa isang solong landas. Dito ay binibilang natin ang parehong mga landas sa isang sistema na may dalawang posibleng mga panimulang punto.

## 42

**Subukan ang isang tuwid na linya ng walong mga cell**

Sapat ba ang walong estado? Ihanda ang mga ito sa isang linya mula sa kaliwa tungo sa kanan. Lumipat ng isang puwesto sa kanan kung maaari at manatili sa dulong dulo kapag naabot mo na ito.

Nagsisimula ang A sa 4 at B sa 0. Ang pagbabasa sa ilalim ng bawat slot ay naayos. Ang A ay unang umabot sa dulo. B ay dadaan sa isa pang kahabaan ng kadiliman.

| Araw | Sero | Isa | Dalawa | Tatlong | Apat | Lima |
| --- | --- | --- | --- | --- | --- | --- |
| Posisyon ng A | 4 | 5 | 6 | 7 | 7 | 7 |
| Posisyon ng B | 0 | 1 | 2 | 3 | 4 | 5 |
| Liwanag para sa A | Nakasindi | Patay ang ilaw | Patay ang ilaw | Nakasindi | Nakasindi | Nakasindi |
| Liwanag para sa B | Nakasindi | Patay ang ilaw | Patay ang ilaw | Nakasindi | Nakasindi | Patay ang ilaw |

**Kung saan naiiba ang dalawang pointer**

Ang A ay mananatiling nasa dulo mula sa ikatlong araw. Sa ikaapat na araw, umabot ang B sa panimulang punto ng A, nakaliwanag pa rin. Pagkaraan ng isang hakbang, nakarating si B sa unang madilim na puwang ni A. B ay sa kalaunan ay titigil din sa isang liwanag na puwang, ngunit ang isang madilim na araw na iyon ay nagpapatunay na hindi na kailanman madilim muli mula sa pangatlong araw.

Pagkatapos ng dalawang sagot na hindi at dalawang sagot na oo, ang sagot ba ay mananatiling oo magpakailanman? Upang payagan ang dalawang panimulang punto sa isang makina na hindi sumasang-ayon, pitong estado ang kulang at walong ay sapat na.

<code dir="ltr">Ilimitahan ang dalawang landas na magkasama sa 7 estado at ang di-pagkakasundo ay imposible. Hayaan 8 at maaari naming isulat ang isang kumpletong talahanayan.</code>

## 43

**Ang kaso ng hangganan na nagkamali kami**

Paano kung i-set natin sa zero ang bilang ng mga araw na may liwanag? Kailangan nating gawin ang higit pa sa pagbabago ng pormula. Ito ang eksaktong lugar kung saan ang aming unang tuwid na linya ay nabigo.

Sa huling disenyo B umabot sa As panimulang punto sa huling napansin na araw ng liwanag. Subalit kung ang aming mga pagmamasid ay tumitigil sa ikalawang araw, wala kaming nakitang liwanag pagkatapos ng pagkagambala. Ang pagkuha ng B sa A's lit starting point sa araw na iyon ay magbibigay ng maling pagbabasa para sa huling madilim na puwang.

**Magdagdag ng dalawang estado**

Ang isang still ay dumadaan sa apat na estado, isang liwanag, dalawang madilim na puwang at isang permanenteng liwanag. Bigyan ang B ng hiwalay na liwanag sa pagsisimula at isang madilim na puwang ng paghihintay. Si B ay pumasok doon sa unang araw at maaaring manatili roon sa ikalawang araw. Iwanan ang B roon magpakailanman at ang liwanag ay hindi na babalik. Sa isa pang bersyon ang B ay pumapasok sa unang madilim na puwang ni A sa ikalawang araw at gumaling ng isang araw na mas maaga kaysa sa A.

| Huling obserbasyon | Lit pagbabasa nakikita pagkatapos ng pagbawi | Minimum na kabuuan na nagpapahintulot sa dalawang pagpapatuloy |
| --- | --- | --- |
| Pangalawang araw | 0 | 6 mga estado |
| Ikatlong Araw | 1 | 7 mga estado |
| Ika-apat na araw | 2 | 8 mga estado |

Hanggang sa maobserbahan ang pagbawi, hindi maaaring ibahagi ni B ang unang dalawang posisyon nito sa pinakamababang hanay na kailangan ni A. Sapat na ang dalawang karagdagang posisyon.

<code dir="ltr">Kapag m = 0, ang ilalim na hangganan ay k + 4. Gamitin lamang ang 2k + m + 2 kapag ang m ay mas malaki sa 0.</code>

Kung ang k ay katumbas ng 2, kahit na ang maling pormula ay nagbibigay ng 6. Subukan ang tatlong-araw na pag-iwas at ang lumang pormula ay nagbibigay ng 8 samantalang ang bagong konstruksiyon ay nangangailangan lamang ng 7. Ang tamang sagot sa isang halimbawa ay nangangailangan pa rin ng katibayan.

## 44

**Ano ang maaari naming muling itayo mula sa isang kumpletong talaarawan?**

Ipagpalagay na mayroon tayong talaan mula sa unang araw, na umabot nang walang hanggan sa hinaharap. Maaari ba nating kilalanin ngayon ang kumpletong kalagayan sa likod ng bawat araw?

Para sa bawat araw gupitin ang araw na iyon at ang buong talaan na sumusunod. Kung ang dalawang naturang stretches ay tumutugma mula sa simula hanggang sa katapusan, walang pagsubok na batay sa mga pagbabasa sa hinaharap ng ilaw na ito ay maaaring makilala ang dalawang sandaling iyon. Bilangin ang mga ito bilang isang kapansin-pansin na estado.

Basahin ang parehong kalendaryo mula sa iba't ibang posisyon. Ang unang apat na natatanging pagpapatuloy ay naiiba sa isa't isa. Pagkatapos nito ay nakikita lamang natin ang parehong walang-katapusang liwanag.

**Gumawa ng isang makina mula sa talaarawan**

Tratuhin ang bawat natatanging pagpapatuloy bilang isang estado. Basahin ang ilaw mula sa unang entry at gumawa ng isang hakbang sa pamamagitan ng pag-drop ng entry na iyon. Magsimula sa buong talaarawan. Ang makina ay nagbibigay sa amin ng mga orihinal na pagbabasa araw-araw. Ang bawat estado ay maaabot at ang anumang dalawang magkakaibang estado sa huli ay nagbibigay ng iba't ibang mga pagbabasa.

Alisin ang di-maabot na mga estado mula sa parehong mga makina at pagsamahin ang mga estado na hindi natin makikilala. Ang parehong kumpletong talaan ay nagbibigay ng isang natatanging pagkakapareho ng lahat ng kanilang mga kalagayan.

<code dir="ltr">Magkapareho kumpletong mga kalendaryo ⇔ Ang dalawang pinababang mga makina ay naiiba lamang sa pamamagitan ng muling pagngangalang</code>

Ang nakatago na panloob na mga pagkakaiba ay maaaring manatili. Ang pinakamaliit na makina na may ilaw mula sa ikatlong araw ay may eksakto na apat na estado. Ang integer na orasan ay nagbibigay ng parehong kalendaryo na may walang hanggan na maraming mga estado.

## 45

**Pagkilala sa pangalawang tao mula sa isang may hangganang talaan**

Pagsamahin ang dalawang argumento. Mayroon kaming tatlong kandidato. Ang malayang impormasyon ay nakilala na ang una. Maaari bang ang isang hanay ng mga talaan ay mag-iwan lamang ng isang paraan upang tumugma sa iba pang dalawa?

**Subukan ang isang halimbawa**

Ipagpalagay na ang bawat tao ay bumibisita sa karamihan ng apat na kumpletong estado. Ang pangalawang papel ay nangangailangan ng ilaw sa slot zero, dalawang madilim na slot sa isang hilera at permanenteng ilaw pagkatapos nito. Mayroon lamang kaming mga may hangganang pagbabasa sa ibaba.

| Kandidato | Sero | Isa | Dalawa | Tatlong | Apat | Lima |
| --- | --- | --- | --- | --- | --- | --- |
| B | Nakasindi | Patay ang ilaw | Patay ang ilaw | Nakasindi | Nakasindi | Nakasindi |
| C | Nakasindi | Nakasindi | Nakasindi | Nakasindi | Nakasindi | Nakasindi |

Ang B ay nagsisimula sa zero sa isang apat na posisyon na counter. Ang C ay nagsisimula sa dulo sa kanan. Ang rekord ni B ay tumutupad sa limitasyong nasa pahina 37. Ang mga sample at ang itaas na hangganan ay nagpapahiwatig na ang B ay mananatiling nakaliwanag, kaya hindi natin kailangang ipagpalagay ito nang maaga. Nababaluktot si C sa unang araw. Kaya si B ang tanging kandidato para sa ikalawang posisyon.

Ipagpalagay na ang limitasyon ng estado sa bawat landas ay mas mababa sa kabuuan ng madilim na mga araw at maliwanag na mga araw na nakita natin mula noon. Ang eksaktong isang tao na pumasa sa limitadong pagsubok ay katumbas ng isang natatanging ganap na tugma ng mga tungkulin at mga kalendaryo.

<code dir="ltr">Ang unang tao ay kilala at ang pangalawa ay natukoy ⇒ Ang pangatlo ay natukoy din</code>

**Panatilihin ang isang hiwalay na tanong sa paningin**

Kung alam na natin ang eksaktong isang tao na naaangkop sa buong kalendaryo, maaari nating gamitin ang hangganan sa dalawang landas nang magkasama upang tanungin kung ang isang limitadong talaan ay nakikilala ang taong iyon. Hindi natin magagamit ang argumentong iyon upang mapatunayan na ang sinuman ay naaangkop. Ang halimbawa sa itaas ay gumagana nang walang pag-aakala na ang isang tao ay angkop.

Ang hakbang na ito ay tumutukoy sa isang kandidato na nakakatugon sa mga tinukoy na kundisyon. Kailangan pa rin natin ng mga dahilan kung bakit inilalarawan ng kalendaryo na ito si Kristo at ebidensiya para sa isang limitasyon sa mga estado sa aktwal na kasaysayan.

## 46

**Paghahambing sa item 8 ng nakaraang dami**

Ngayon lamang namin buksan ang mas maaga code. Ang mga numero ay nagmula sa pag-aaral ng mga pag-angkin na nakikilala sa proyektong ito. Dito natin ihahambing lamang ang istrakturang tatlong tao sa item 8. Ang buong kredo ay mangangailangan ng marami pang iba.

Ang nakaraang tomo ay nagsisimula sa isang punto, isang pagmumuni-muni na nagbabalik sa iyo sa pinagmulan mo nang ilapat ito nang dalawang beses, at isang operasyon sa mga pares. Ang bawat miyembro ay dapat na maabot mula sa panimulang punto ng mga operasyon na ito. Dito ay nakuha namin ang isang talahanayan nang independiyenteng sa pamamagitan ng nangangailangan na ang pagkakasunud-sunod ay walang pagkakaiba at na ang pagbabago ng pangalan ay gumagana nang pare-pareho.

**Hanggang saan natin maiuugnay ang dalawang panimulang punto?**

Ang mga patakaran para sa pagbuo ng istraktura sa nakaraang dami ay nagpapahiwatig na ang pagpapares ng operasyon nito ay nakakatugon sa aming mga kinakailangan dito. Sa kabaligtaran, ibinigay ang talahanayan sa dami na ito, pumili ng anumang dalawang magkakaibang mga miyembro bilang panimulang punto at ang kanyang pagmuni-muni. Pagkatapos ay maaari naming tapusin ang bahaging ito ng mas maagang istraktura. Mayroon pa rin tayong pagpipilian ng panimulang punto.

| Ano ang kinabibilangan ng item 8? | Ano ang magagawa ng bagong patunay |
| --- | --- |
| Ang Ama, si Jesus at ang Banal na Espiritu ay magkakaiba at magkasama ang tatlo | Tanggapin ang naunang item at maaari naming dalhin ang tatlo bilang isang grupo. Kapag binanggit namin ang alinmang dalawang tao sa talahanayan, ang natitirang isa ay nakatakda na. |
| Tatlong persona ang nagbabahagi ng iisang kakanyahan | Ang isang ibinahaging talaan ng mga paglitaw ay hindi lamang maipaliliwanag ang essence. Hindi pa natin alam ang hakbang na ito. |
| Ang pangangailangan at kasakdalan ng diwa na ito | Ginagamit din ng mga ito ang mga naunang pagbabasa ng pangangailangan at pagiging perpekto. Ang bagong operasyon lamang ang nag-iiwan sa kanila ng bukas. |

Kahit na tumugma kami sa A sa Ama, ang B at C ay maaaring makipagpalitan ng mga lugar habang pinapanatili ang buong talahanayan. Ang pagpapakahulugan sa resulta ng isang pagpapares bilang pinagmulan ng isang tao ay nagdaragdag ng isang kahulugan na wala sa talahanayan.

## 47

**Aling haligi ang ikukumpara natin para sa item 17?**

Ang Panginoon ay bumangon sa ikatlong araw ay isang pagsisisi na may isang paksa, isang kaganapan at isang oras. Para sa isang tumpak na paghahambing, kunin lamang ang isang haligi mula sa lumang modelo, ang talaan kung ang taong iyon ay nabuhay ayon sa kaniyang likas na pagkatao.

**Ano ang hinihiling ng naunang modelo?**

Sa mas maagang salaysay ang tao ay patay na sa araw ng kamatayan. Kung buhay sa anumang susunod na araw, ang tao ay buhay din sa susunod na araw. Ilapat ang panuntunang iyon nang paulit-ulit upang maabot ang bawat susunod na araw. Ang panuntunang ito ng pagpapatuloy ay nasa mas maagang modelo na.

Sa pagbasa na iyon ang item 17 ay naglalagay sa unang pagbabalik ng dalawang slot pagkatapos ng araw ng kamatayan. Sinuri ng Book II na ang mga pagbasa mula sa araw ng kamatayan ay hindi, hindi, oo, oo ...

| Oras sa bagong proyekto | Katumbas na posisyon sa naunang proyekto | Pagbabasa upang ihambing |
| --- | --- | --- |
| Kahon bilang sero | Unang talaan bago ang araw ng kamatayan | Ang bagong proyekto ay nangangailangan din ng isang paunang oo |
| Mga slot ng isa at dalawa | Araw ng kamatayan at kinabukasan | Hindi, hindi |
| Mula sa slot tatlo pasulong | Dalawang araw pagkatapos ng araw ng kamatayan at pagkatapos nito | Laging oo |

Magsuplay ng isang oo sa slot zero. Ang pagtutugma ng isang kalendaryo na nakakatugon sa mas maagang item 17 ay pagkatapos ay katumbas ng buong pattern ng librong ito ng dalawang araw ng hindi na sinusundan ng oo magpakailanman.

<code dir="ltr">⇔ Isang unang oo at isang pang-araw-araw na pagkakatugma sa ilang kalendaryo na tumutugon sa naunang item</code>

Ang mas maagang modelo ay mayroon ding isang halimbawa kung saan ang lahat ng 31 mga item ay humahawak. Ang kaukulang haligi nito ay tumutugma sa slot sa pamamagitan ng slot din. Ang paghahambing ay sumasaklaw lamang sa isang haligi at nagbibigay sa amin ng walang pinagmulan ng iba pang tatlumpung mga item mula sa haligi na iyon.

## 48

**Pag-aayos ng bilang ng mga tao, ang kanilang mga pagkakakilanlan at ang kalendaryo nang magkasama**

Paano kung ilagay natin ang mas maaga na istraktura nang magkasama hangga't maaari? Gusto na sa wakas ay pilitin ang isang konklusyon? Bigyan ang diskarte na ito ng isang patas na pagkakataon sa pamamagitan ng pagbibigay nito ng maraming kanais-nais na mga kondisyon.

Dalhin ang anumang grupo na nakakatugon sa mga kinakailangan sa pag-pairing. Tukuyin ang dalawang magkakaibang miyembro A at B. Mayroon na tayong tatlong tao ngayon. I-match ang A sa unang tao sa lumang modelo. Ang lahat ay sumusunod sa parehong patakaran ng reversible para sa oras at ang parehong pagsubok para sa buhay. Ayusin ang pagbabasa ng lahat sa pamamagitan ng araw dalawa.

**Iwanan lamang ang isang nakatagong pagkakaiba**

Baguhin lamang ang paunang switch ng B sa pagitan ng dalawang kaso. Ang pagkakaiba sa switch na iyon ay unang lumilitaw sa talaan sa ikatlong araw.

Sa kaso kung ang mga huling pagbasa ng B ay maaaring maging totoo, mayroong isang modelo na nakakatugon sa lahat ng 31 na naunang mga item na may isang natatanging tugma sa unang pagkakakilanlan at sa haligi ng kalendaryo. Baguhin ang panimulang estado at walang sinuman ang muling mabubuhay. Anuman ang paraan ng pagbibigay natin ng pangalan sa mga tao, walang katugmang kalendaryo na tumutugma sa item 17.

Kahit na sa parehong operasyon ng tatlong tao, isang ibinahaging pagkakakilanlan, isang nakapirming panuntunan at pagsubok, at ang parehong mga obserbasyon hanggang ngayon, higit sa isang resulta sa ikatlong araw ay posible pa rin.

<code dir="ltr">Ang isang panig ay katumbas ng mas lumang modelo. Sa kabilang panig walang pagpili ng mga pangalan ang maaaring kumpletuhin ang tugma.</code>

Ang mga halimbawang ito ay hinahamon lamang ang pag-angkin na ang nakalistang mga premise ay pumipilit sa konklusyon. Kung ang independiyenteng katibayan ay tumutukoy sa paunang pagkakaiba o mga patakaran sa labas ng isang pagpapatuloy, dapat tayong mag-isip muli kasama ang katibayan na kasama.

## 49

**Tinatanggal ba nito si Kristo?**

Kung ang isang argumento ay hindi makapagpapakita na nangyari ang isang bagay, ang argumentong iyon ay hindi makakapagsabi sa atin na hindi ito nangyari.

**Bumalik sa pinakamahihina na panimulang punto**

Ang ibinibigay lamang natin sa simula ay na may isang bagay na umiiral. Ang isang mundo na may isang puntos lamang ay kwalipikado. Kahit na magdagdag tayo ng isang pang-araw-araw na hakbang, ang tanging posibleng kumpletong kalagayan ay ang parehong isa araw-araw. Sa isang nakatakdang pagsubok, ang mundong ito ay hindi maaaring magbigay sa atin ng mabuhay muna at patay mamaya.

Payagan ang mga mundo na may maraming mga bagay at oras at mayroon kaming dalawang pagpapatuloy sa pahina 48 muli. Parehong may mga bagay at matugunan ang maraming mga mas malakas na mga kondisyon masyadong. Ang mga kontra-halimbawa na ito ay nagpapakita na ang pagkakaroon ng isang bagay lamang ay hindi maaaring mag-settle ng haligi na iyon ng makasaysayang kalendaryo.

**Aling mga inference ang tinanggal namin?**

| Hakbang na nabigo | Bakit ito nabigo |
| --- | --- |
| May isang bagay na umiiral, kaya may isang partikular na Panginoon | Wala tayong natatanging dahilan upang makilala ang isang partikular na tao mula sa isang bagay. |
| Sila magbahagi ng parehong kinakailangang mga katangian, kaya may lamang ng isang | Anumang bilang ng mga tao ay maaaring ibahagi ang parehong talaan. |
| May tatlo, kaya nakilala natin ang Ama, ang Anak at ang Banal na Espiritu | Ni hindi namin binigyang-kahulugan ang operasyon bilang kakanyahan ni hindi namin tinanggihan ang isang palitan ng mga pagkakakilanlan. |
| Buhay sa loob ng ilang araw, kaya buhay magpakailanman mula ngayon | Kakulangan namin ng isang independiyenteng dahilan upang ibukod ang isa pang pagkagambala mamaya. |

Maaaring isaalang-alang ng matematika ang karagdagang ebidensiya. Kapag ang katibayan ay may kinalaman sa sinabi ng isang tao, kung sino ang kanilang nakita o kung ang mga talaan ay independiyenteng, kailangan nating sabihin kung paano namin nakuha at sinuri ito. Hayaan nating bukas ang mga bagay na iyon hanggang sa panahong iyon.

## 50

**Gaano kalayo ang dinala sa atin ng tatlong aklat?**

Ang pinaka-kapaki-pakinabang na pagbabago dito ay upang gumawa ng tatlong magkakahiwalay na mga katanungan na maaari naming subukan. Posible ba ang isang bagay? Dapat ba itong hawakan sa bawat kaso? Natukoy ba natin ang isang partikular na tao?

| yugto | Ano ang sinuri namin | Paano basahin ang bilang |
| --- | --- | --- |
| Ang unang aklat | Pagbabahagi ng tubig, patotoo, mga argumento mula sa Kasulatan at isang karaniwang pagbabasa. Ang 31 na napili na mga konklusyon ay maaaring magkasama sa isang naunang modelo. | 1 421 pinangalanan na mga resulta, kasali na ang 265 argumento mula sa Kasulatan. |
| Aklat II | Simulan muli sa isang di-walang laman na domain. Ano ang matutukoy natin nang walang mga pangalan? Paano natin idadagdag ang oras at pagkakakilanlan nang hiwalay? | 317 mga resulta sa independiyenteng proyekto at 20 mga paghahambing sa mga aklat. |
| Aklat III | Kunin muli ang mga bagay mula sa lahat ng mga operasyon sa matematika. Pag-aralan kung sino ang maaaring magkaroon ng lahat ng mga pag-aari, kung ano ang nangangailangan ng tatlong tao, mga obserbasyon na may hangganan at kung paano makukumpara ang mga pagkakakilanlan. | 314 mga resulta sa independiyenteng proyekto at 26 mga paghahambing sa mga aklat. |

**Bakit lumalaban sa pagdaragdag ng lahat ng mga numero bilang isang sukatan ng tagumpay?**

Ang ilang mga patunay suriin kabaligtaran direksyon ng parehong pahayag. Ang ilan ay nagbibigay ng counterexamples. Ang iba ay suriin lamang ang isang pagkalkula ng mga petsa. Ang muling paggamit ng isang mas maagang teorama sa isang bagong paghahambing ay nagbibigay sa amin ng walang pangalawang piraso ng independiyenteng makasaysayang katibayan.

Kung tayo ay humingi ng isang kumpletong doktrina na nagmula lamang sa pag-iral ng hindi bababa sa isang bagay nang hindi ipinapalagay ang anumang doktrinang Kristiyano, ang bagong bilang at ang kumulatibong bilang ay parehong mananatiling zero.

<code dir="ltr">Ang Aklat III ay nagpapaliwanag ng 340 resulta nang isa-isa. Kumpletong mga doktrina na nagmumula sa pag-iral ng isang bagay lamang · 0.</code>

Upang suriin ang isang partikular na pagbabago, buksan ang file ng pag-unlad ng pananaliksik sa root folder. Ang mga numero mula sa pahina 6 pataas ay sumusunod sa rekord na iyon. Ang mga entry 18 at 19 ay nagbibigay ng isang kongkretong halimbawa ng isang pagkukulang at ang pag-aayos nito.

## 51

**Ano ba talaga ang sinuri ng Lean 4?**

Upang maiwasan ang mga lumang file na magbigay ng suporta sa isang bagong argumento, una naming pinagsama-sama ang volume three nang nag-iisa sa isang walang laman na direktoryo. Pagkatapos lamang ay gumawa kami ng isang hiwalay na kapaligiran para sa unang dalawang volume at i-compile ang file na kumpara sa kanila.

**Tatlong pagsisiyasat na may iba't ibang mga trabaho**

- I-replay ang mga patunay. Ang Lean 4.14.0 kernel ay muling naglaro ng 616 na ligtas na mga deklarasyon sa standalone na proyekto at 32 sa paghahambing sa buong mga libro. Wala sa dalawang bahagi ang nagdagdag ng isang lohikal na axiom. Kasama sa mga deklarasyon ang mga kahulugan at sumusuporta sa mga resulta, kaya mas marami ang mga ito kaysa sa mga nakasulat sa kamay na mga teorama.

- Subukan kung ang mga error ay nahuli. Kami ay supplying 18 sadyang maling mga hatol, kabilang ang isang petsa shifted sa pamamagitan ng isang slot. Lahat ay tinanggihan. Ang kanilang mga naayos na bersyon ay lahat ng pumasa.

- Pagkalkula ng mga halimbawa nang nakapag-iisa. Ang isa pang programa ay nakalista ang mga maliliit na talahanayan nang paisa-isa. Sinundan nito ang mga estado sa unang pag-ulit bago magpasya sa mga pagbabasa sa paglaon at sinuri din ang 900 na mga konstruksiyon ng iba't ibang haba.

| Ano ang nakalista namin | Saklaw na sakop | Bilangin |
| --- | --- | --- |
| Di-walang laman na hanay ng mga posibleng sitwasyon | Isang hanggang apat na bagay, na may isang tao sa bawat eksena | 32,902 |
| Mga talahanayan kung saan ang pagpapalitan ng mga input ay pinapanatili ang resulta | Isang hanggang apat na mga bagay, nakalista muna at pagkatapos ay sinubukan para sa pag-renaming | 1,049,314 |
| Mga kumbinasyon ng mga hakbang, mga panimulang punto at mga pagbasa | Isa hanggang limang estado, na may 3 413 mga patakaran para sa pagkuha ng isang hakbang | 517,066 |

Hindi namin idinagdag ang mga lohikal na aksioma at umaasa pa rin kami sa mga lohikal na pundasyon ng Lean. Ang checklist ay nagpapakita ng mga standard na dependency tulad ng propositional extensionality, classic choice at quotient types. Kailangan nating magpasya para sa ating sarili kung aling kalendaryo ang tumutugma sa tunay na kasaysayan.

Sa nakalimbag, ang bawat pahina ay naglalahad ng mga kaugnay na teorema sa paanan. Sa elektronikong aklat, pumili ng isang pangalan para sa paliwanag nito. Ang offline reader ay nagbibigay din ng orihinal na kondisyon, patunay at linya sa source file.

## 52

**Anong tanong ang dapat nating sundin sa susunod?**

Kung totoong nangyari ito, anong obserbasyon ang naiiba sa makikita natin kung hindi ito nangyari? Ang tanong na iyon ay nagpapalapit sa atin sa huling hakbang kaysa sa pagdaragdag ng higit pang mga perpektong katangian sa ating mga pagpapalagay.

**Baguhin ang tatlong mga puwang sa mga katanungan na maaari naming ayusin sa katibayan**

Sino ang taong iyon? Sa sandaling alam na natin ang una, ang iba pang dalawa ay maaari pa ring makipagpalitan ng lugar. Anong impormasyon ang magiging kasinungalingan kung gagawin nila ito? Anumang bagay na nananatiling pareho ay hindi maaaring makilala ang ikalawang tao. Sa susunod na pagkakataon maaari tayong magsimula sa isang talahanayan ng mga independently checkable na mga pahiwatig sa pagkakakilanlan.

Ano ang gumagawa sa isang tao na maging iisang tao? Ang dalawang magkapareho na sagot ay maaaring magmula sa isang tao o sa isang sumasagot para sa kanila. Ang hiwalay na katawan, alaala, pagkakakilanlan at patotoo upang makita kung anong uri ng pagpapatuloy ang ipinakita natin. Ang naunang aklat ay nagbigay ng isang salungat na halimbawa na may kinalaman sa isang kapalit.

Bakit ang buhay ay hindi na kailanman mapigil muli? Ang aklat na ito ay nagbibigay ng sapat na matibay na limitasyon sa bilang ng mga estado. Kung wala tayong dahilan upang maniwala na ang katotohanan ay tumutugon dito, hanapin ang isa pang batas na nagbubukod sa isang karagdagang pagkagambala. Pagkatapos ay suriin kung ang batas na iyon ay paulit-ulit lamang na "hindi na mamamatay muli".

**Panatilihin ang parehong pamantayan sa susunod**

Tuwing subukan natin ang isang bagong kondisyon, isulat kung saan ito nanggagaling. Pagkatapos ay gumawa ng dalawang kaso na katulad hangga't maaari. Kung panatilihin nila ang kundisyon at ibibigay ang kabaligtaran na mga konklusyon, i-save ang counterexample. Kung isasawalang-bahala natin ito, suriin na ang hindi bababa sa isang kaso ay nananatiling posible.

Ang pagiging seryoso sa pananampalataya ay nagsisimula sa paggawa ng tamang hakbang na ito. Ano ang sumusunod mula sa aming mga pasilidad? Saan natin kailangang magtiwala sa isang saksi? Ano pa ang hindi pa nalalaman?

<code dir="ltr">Ang pag-ikot na ito ay nagtatapos sa mga kondisyon sa istraktura at katibayan. Ang pagkilala sa aktwal na tao ay nangangailangan pa rin ng mga independiyenteng batayan.</code>

Ang isang indeks sa simpleng wika ay nagsisimula sa susunod na pahina. Kung ikaw ay dumating para sa pagtatalo, maaari mong isara ang libro dito.

## 53

**Ano ang sinasabi sa atin ng bawat katibayan?**

Ang bawat teorama ay may isang pangungusap na paliwanag sa Tsino. Upang suriin ang isa, tingnan dito sa ilalim ng paksa nito. Ang pagpili ng pangalan ng Ingles sa paanan ng isang pahina ay dadalhin ka rin nang direkta sa paliwanag nito.

- [Pag-iwan ng lahat ng hindi nagbabago at pag-reset ng lahat · 54](book-3-2.md#54)

- [Paano basahin ang isang table ng operasyon · 55](book-3-2.md#55)

- [Muling pagtatayo ng mundo kasama ang bawat pagkilos · 56](book-3-2.md#56)

- [Maaari bang ituro ng isang ugnayan sa isang direksyon? · 57](book-3-2.md#57)

- [Pagbabago ng pangalan lamang at arbitraryong mga pagbabagong-anyo · 58](book-3-2.md#58)

- [Ang pagkakaroon ng bawat ari-arian na hindi maiiwasan · 59](book-3-2.md#59)

- [Isang may hangganan na listahan at isang walang katapusang threshold · 60](book-3-2.md#60)

- [Nakikita ang parehong kulay at nakikilala ang parehong tao · 61](book-3-2.md#61)

- [Ang kundisyon para hindi kailanman mag-absent · 62](book-3-2.md#62)

- [Ang gastos ng pagsubok para sa isang karaniwang pag-asa · 63](book-3-2.md#63)

- [Bakit ang dalawang input ay nagpapahiwatig ng ikatlong tao? · 64](book-3-2.md#64)

- [Pagtatrabaho sa likuran mula sa tatlong tao hanggang sa isang operasyon · 65](book-3-2.md#65)

- [Paano kung maibabalik natin ang listahan? · 66](book-3-2.md#66)

- [Maaari ba nating ibigay ang mga pangalan ng tatlong tao? · 67](book-3-2.md#67)

- [Pag-aalaga sa ating sarili at pag-aalaga sa lahat · 68](book-3-2.md#68)

- [Anumang bilang ng mga taong naglalabas ng mga paanyaya · 69](book-3-2.md#69)

- [Pagsasama ng mga sagot ng lahat · 70](book-3-2.md#70)

- [Naghahanap ng isang tao sa mga sagot · 71](book-3-2.md#71)

- [Transkripsyon at panloob na pagnumero · 72](book-3-2.md#72)

- [Pag-record ng bawat pagkilos · 73](book-3-2.md#73)

- [Anumang bilang ng mga araw sa isang nakapirming bilis · 74](book-3-2.md#74)

- [Pagpapaunlad ng oras ng isang hakbang sa isang pagkakataon · 75](book-3-2.md#75)

- [Lumilitaw muli at nawawala muli · 76](book-3-2.md#76)

- [Ang estado sa huling araw ng pagkagambala · 77](book-3-2.md#77)

- [Pagbibilang ng mga kumpletong estado · 78](book-3-2.md#78)

- [Ano ang maaaring sabihin sa amin ng isang may hangganan na sample tungkol sa hinaharap? · 79](book-3-2.md#79)

- [Isang umiikot na dial at isang counter na humihinto · 80](book-3-2.md#80)

- [Pag-iwas sa mga imposibleng sample · 81](book-3-3.md#81)

- [Isang orasan ng integer na maaari nating i-run backward · 82](book-3-3.md#82)

- [Nakatagong impormasyon sa simula · 83](book-3-3.md#83)

- [Isang mas mababang hangganan sa dalawang mga landas na pinagsama · 84](book-3-3.md#84)

- [Maaari bang ang iisang makina ay tumanggap ng dalawang kinabukasan? · 85](book-3-3.md#85)

- [Kapag wala pa tayong nakikitang isang solong pagbawi · 86](book-3-3.md#86)

- [Ang bawat pagbabasa mula ngayon · 87](book-3-3.md#87)

- [Paano natin maaalis ang mga pagkakaiba na hindi natin nakikita? · 88](book-3-3.md#88)

- [Anong pahiwatig ng pagkakakilanlan ang maibibigay sa atin ng kalendaryo? · 89](book-3-3.md#89)

- [Ang orihinal na operasyon sa nakaraang tomo at item 8 · 90](book-3-3.md#90)

- [Ang pang-araw-araw na mga pagbasa sa item 17 · 91](book-3-3.md#91)

- [Paghahambing ng pagkakakilanlan at kalendaryo nang magkasama · 92](book-3-3.md#92)

Ang bawat entry ng sanggunian sums up ang punto ng isang patunay sa isang pangungusap. Minsan kailangan mong basahin ito kasama ang mga kundisyon sa tuktok ng pahina. Para sa buong premise at source code, buksan ang seksyon ng patunay ng offline na mambabasa. Ang numero sa tabi ng isang filename ay ang linya sa source code.

## 54

**Pag-iwan ng lahat ng hindi nagbabago at pag-reset ng lahat**

Hayaan ang bawat matematiko function mula sa isang set sa kanyang sarili. Ang unang tatlong resulta ay nagpapaliwanag ng dalawang-daan na pagkakapareho. Pagkatapos ay tinatanong natin kung aling mga operasyon ang makikilala natin sa paraan lamang ng pagsasama nila sa pagkakasunud-sunod.

Iso.injective Change.lean 31

Ang muling pagngalan na maaari nating bawiin sa parehong direksyon ay hindi kailanman nagbibigay ng magkakaibang mga bagay ng parehong pangalan.

Iso.onto Change.lean 35

Bawat bagong pangalan ay may lumang pangalan na katumbas nito. Walang pangalan ang naiwan nang walang may-ari.

Iso.same Change.lean 39

Kung ang dalawang reverse matches ay sumasang-ayon sa bawat punto na papunta sa unahan, dapat silang sumasang-ayon na papunta rin sa likuran.

Change.identity\_only Change.lean 61

Ang eksaktong isang operasyon ay hindi nagbabago sa resulta kapag inilagay bago o pagkatapos ng anumang operasyon.

Change.center Change.lean 65

Sa lahat ng mga function mula sa isang hanay hanggang sa sarili nito, ang pagkakakilanlan lamang ang maaaring makipagpalitan ng mga lugar sa bawat operasyon sa isang pagkakasunud-sunod.

Change.erases Change.lean 73

Ang pagpapadala ng bawat input sa parehong lugar ay nagwawakas ng epekto ng anumang ginawa sa nakaraang hakbang.

Change.represented Change.lean 75

Para sa isang operasyon na nag-aalis ng anumang naunang hakbang, isang input ay nagsasabi sa amin ang bawat output.

Change.reset\_inj Change.lean 78

Ang pagpapadala ng lahat ng bagay sa isang patutunguhan at ang pagpapadala ng lahat ng mga bagay sa ibang patutunguhan ay nagdudulot ng dalawang magkakaibang operasyon.

## 55

**Paano basahin ang isang table ng operasyon**

Ang paglalapat ng isang operasyon pagkatapos ng isa pa ay tinatawag na komposisyon. Dito dapat nating makilala ang isang walang laman na daigdig mula sa isang daigdig na naglalaman ng hindi bababa sa isang bagay.

Change.points Change.lean 80

Hangga't may isang bagay, ang bawat operasyon na ganap na nag-aalis ng nakaraang hakbang ay tumutugma sa isang natatanging patutunguhan.

Change.composition Change.lean 88

Ipadala ang lahat sa A, pagkatapos ay magsagawa ng operasyon. Ang destinasyon ay kung saan ipinapadala ng operasyon na iyon si A.

Change.determined Change.lean 90

Kung ang dalawang operasyon ay sumasang-ayon pagkatapos ng bawat reset, ang mga ito ay parehong operasyon.

Change.closed Change.lean 99

Sa isang nonempty mundo ang mga reset ay bumubuo ng isang nonempty grupo ng mga operasyon. Ang paglalagay ng anumang operasyon bago o pagkatapos ng isang reset ay nagbibigay pa rin ng isang reset.

Change.least Change.lean 105

Bawat nonempty set ng mga operasyon na mananatiling sarado sa ilalim ng pagdaragdag ng anumang operasyon bago o pagkatapos ng mga miyembro nito ay naglalaman ng lahat ng mga reset.

Change.exceptional Change.lean 112

Sa isang walang laman na daigdig kahit na ang operasyon ng pagkakakilanlan ay nagwawakas sa bawat nauna na hakbang, subalit hindi natin masusumpungan ang ating patutunguhan.

Change.collision Change.lean 117

Ang isang walang laman na mundo at isang mundo na may isang bagay lamang ay may katumbas na mga talahanayan ng mga operasyon, ngunit ang kanilang mga bagay ay hindi maaaring mag-pair ng isa sa isa.

## 56

**Muling pagtatayo ng mundo kasama ang bawat pagkilos**

Ang dalawang talahanayan ay dapat na tumugma sa entry sa pamamagitan ng entry at mapanatili ang komposisyon. Ang pagiging natatangi ay may kinalaman sa partikular na ibinigay na tugma sa pagitan ng mga talahanayan.

Recover.reverse Recover.lean 15

Kung pinananatili ng pagtutugma ng mga talahanayan ng operasyon ang magkasunod na pagsasagawa, pinananatili rin ito ng pabalik na pagtutugma.

Recover.carries Recover.lean 22

Ang isang operasyon na nag-aalis ng anumang nakaraang hakbang sa isang talahanayan ay pinapanatili ang kakayahang ito sa tumutugma na talahanayan.

Recover.transports Recover.lean 30

I-translate ang isang reset sa iba pang talahanayan at subukan ang anumang input upang basahin ang bagong patutunguhan nito.

Recover.decoder\_left Recover.lean 34

I-translate ang destinasyon ng isang reset sa iba pang talahanayan at pabalik. Nabawi namin ang orihinal na bagay.

Recover.acts Recover.lean 44

Ang pagkakapantay-pantay na nakuha namin mula sa mga reset ay sumasang-ayon pa sa kung ano ang ginagawa ng bawat operasyon sa bawat bagay.

Recover.unique Recover.lean 50

Kung ang dalawang paraan ng pag-pair ng mga bagay ay parehong nagpapaliwanag ng parehong tugma sa pagitan ng mga talahanayan ng operasyon, ang dalawang pag-pair ay dapat na magkasama.

Recover.reconstruction Recover.lean 59

Kapag ang magkabilang panig ay walang laman, ang bawat pagsasama ng mga operasyon na nag-iingat ng komposisyon ay nagmumula sa eksaktong isang pagsasama ng mga bagay.

Recover.lifting Recover.lean 70

Binigyan ng isang pagsasama ng mga bagay, isalin pabalik sa lumang pangalan, gawin ang operasyon at isalin pasulong. Ito ang tumutukoy na talahanayan ng mga operasyon.

Recover.forced Recover.lean 78

Sa sandaling matugunan natin kung paano gumaganap ang bawat operasyon sa bawat bagay, ang pagsasalin sa pagitan ng mga talahanayan ay nakatakda.

Recover. exact\_correspondence Recover.lean 86

Para sa dalawang di-walang laman na mundo ang ibinigay na pagsasalin ng mga operasyon ay pinapanatili ang komposisyon nang eksakto kapag ito ay nagmumula sa isang natatanging pagngangalang muli ng mga bagay.

## 57

**Maaari bang ituro ng isang ugnayan sa isang direksyon?**

Kinakailangan ang ugnayan upang manatili nang hindi nagbabago sa ilalim ng bawat isa-sa-isang pagbabago ng pangalan. Dito wala tayong nakapirming panimulang punto na dapat manatili sa lugar.

Symmetry.swap Symmetry.lean 8

Piliin ang anumang dalawang bagay. Maaari naming palitan lamang ang kanilang mga pangalan at panatilihin ang lahat ng iba pang mga pangalan sa lugar.

Symmetry.pair Symmetry.lean 23

Dalhin ang anumang dalawang iniutos pares, ang bawat naglalaman ng mga natatanging mga bagay. Maaari naming sabay-sabay na tumugma sa una sa una at pangalawa sa pangalawa.

Symmetry.equal\_cases Symmetry.lean 40

Ang isang relasyon na hindi nababago sa pamamagitan ng pagbabago ng pangalan ay nagbibigay ng parehong sagot sa tuwing ihahambing natin ang isang bagay sa sarili nito.

Symmetry.distinct\_cases Symmetry.lean 45

Sa ilalim ng parehong panuntunan, sa tuwing ang dalawang dulo ay magkakaiba tayo ay makakakuha ng parehong sagot anuman ang pares na ating piliin.

Symmetry.classification Symmetry.lean 50

Ang isang binary na ugnayan na hindi nabago sa pamamagitan ng muling pagngangalang ay may eksakto na apat na posibleng anyo. Maaari itong tumagal para sa walang mga pares, para sa mga pantay na pares, para sa mga natatanging pares o para sa lahat ng mga pares.

Symmetry.mirror Symmetry.lean 80

Para sa isang binary na ugnayan na independiyenteng ng mga pangalan, ang pagbalik ng pagkakasunud-sunod ng dalawang bagay ay pinapanatili ang katotohanan ng ugnayan.

Symmetry.no\_strict Symmetry.lean 84

Ipagpalagay na ang isang ugnayan ay hindi kailanman maaaring mapanatili sa likuran kapag ito ay mapanatili sa unahan. Kung ang bawat pagbabago ng pangalan ay nagpapanatili nito, ito'y walang katatagan.

Symmetry.no\_favorite Symmetry.lean 88

Ang isang bagay ay nananatili sa lugar sa ilalim ng bawat pagbabago ng pangalan nang eksakto kapag ang bawat bagay ay katumbas nito.

## 58

**Pagbabago ng pangalan lamang at arbitraryong mga pagbabagong-anyo**

Ang unang apat na resulta ay may kinalaman sa pagbabago ng pangalan sa loob ng isang daigdig. Ang susunod na apat ay nangangailangan din ng kasunduan kapag gumagawa tayo ng mga listahan at pinagsasama ang mga tao sa alinman sa pagkakasunud-sunod, kahit na sa mga grupo ng iba't ibang laki.

Intrinsic.table\_bound Intrinsic.lean 15

Kahit na maaari nating konsultahin ang buong talahanayan ng mga operasyon, apat lamang na uri ng ugnayan sa pagitan ng mga destinasyon ng pag-reset ang nananatili kapag ang mga pangalan sa talahanayan ay hindi nakakakuha ng kagustuhan.

Intrinsic.choices Intrinsic.lean 25

Ang isang function mula sa isang hanay sa kanyang sarili na iginagalang ang bawat pagngangalang muli ay iniiwan ang lahat ng bagay sa lugar o ipinapadala ang bawat bagay sa natatanging iba.

Intrinsic.two\_only Intrinsic.lean 47

Kung ang bawat bagay ay may eksaktong isang patutunguhan na naiiba sa sarili nito, kung gayon mula sa anumang punto ang buong hanay ay binubuo ng puntong iyon at ng kasosyo nito.

Intrinsic.flip\_example Intrinsic.lean 54

Ang pag-reverse ng true at false commutes sa bawat muling pagngangalang ngunit hindi kailangang mag-commute sa bawat function mula sa set hanggang sa sarili nito.

Pick.impartial Pick.lean 13

Pinapayagan ang anumang rearrangement ng input posisyon din at ang tanging mga listahan na natitira ay ang walang laman na listahan, lahat ng mga pangalan o lahat ng tao sa grupo.

Pick.projection Pick.lean 34

Sa bawat nonempty na grupo, ang pagpili ng eksaktong isang tao sa isang paraan na iginagalang ang bawat pagsasama ay katumbas ng pagkopya sa isang partikular na nakatakdang posisyon.

Pick.no\_slot Pick.lean 60

Kung ang resulta ay dapat na natatangi, lahat ng mga posisyon ay pantay at ang panuntunan ay katugma sa pagsasama, maaaring mayroong isang input posisyon lamang.

Pick.unpointed Pick.lean 67

Nang walang input posisyon sa lahat, walang ganitong paraan ng pagpili ng isang tao ay gumagana para sa lahat ng mga nonempty grupo.

## 59

**Ang pagkakaroon ng bawat ari-arian na hindi maiiwasan**

Ang “hindi maiiwasan” ay nangangahulugan lamang na sa bawat eksena ang isang bagay ay may ari-arian. Maaari naming subukan ang bawat pag-aari, kahit na isa na patakaran sa labas ng isang partikular na kandidato.

Bearer.excludes Bearer.lean 23

Sa isang tao sa bawat eksena, "maari tayong makahanap ng ibang tao" ay nabigo kapag may eksena na kasama lamang ang taong ito.

Bearer.characterization Bearer.lean 36

Ang isang bagay ay may lahat ng mga katangian na ang isang tao sa bawat eksena ay may kung at lamang kung may eksena kung saan ito lamang ay naroroon.

Bearer.fixed\_iff Bearer.lean 43

Ang pagiging laging naroroon at ang pagkakaroon ng lahat ng hindi maiiwasan na katangian ay eksakto na nangangailangan na ang tao ay lumitaw sa bawat eksena at lumitaw na nag-iisa sa hindi bababa sa isa.

Bearer.one Bearer.lean 47

Kapag ang isang tao ay laging naroroon at may lahat ng di-maiiwasang katangian, ang sinumang iba pang tao na laging naroroon ay dapat na siyang taong iyon.

Bearer.unique Bearer.lean 51

Ang pagkakaroon ng eksaktong isa sa gayong tao ay katumbas ng isang tao na hindi kailanman nawawala at maaaring lumitaw na nag-iisa sa isang eksena.

Bearer.interchange Bearer.lean 59

Maaari nating pagsamahin ang anumang koleksyon ng mga hindi maiiwasan na katangian sa bawat eksena nang eksakto kapag ang bawat eksena ay naglalaman ng isang tao na maaaring lumitaw nang nag-iisa.

Bearer.conjunction Bearer.lean 69

Kung maaari nating pagsamahin ang anumang bilang ng mga hindi maiiwasan na katangian nang sabay-sabay, tiyak na maaari nating pagsamahin anumang dalawa.

Bearer.uniform Bearer.lean 74

Ang pagkakaroon ng isang natatanging constant bearer ay katumbas ng pagkakaroon ng isang bagay na ang mga katangian ay eksakto ang hindi maiiwasan na mga katangian.

## 60

**Isang may hangganan na listahan at isang walang katapusang threshold**

Ang isang eksena ay maaaring magkaroon ng maraming bagay. Ang tanong ay kung ang isang bagay sa bawat eksena ay maaaring matugunan ang buong listahan nang sabay-sabay.

Conjunction.finite\_list Conjunction.lean 10

Kung ang bawat eksena ay nonempty at maaari nating pagsamahin ang anumang dalawang hindi maiiwasan na mga katangian, maaari rin naming pagsamahin ang anumang limitadong listahan.

Conjunction.finite\_scene Conjunction.lean 29

Sa isang eksena na may limitadong bilang ng mga kandidato, ang kakayahang pagsamahin ang mga katangian sa pares ay nagbibigay-daan sa amin upang mahanap ang isang kandidato doon na may lahat ng mga katangian nang sabay-sabay.

Conjunction. finite\_equivalence Conjunction.lean 53

Kung ang bawat eksena ay may natatapos, hindi walang laman na cast, ang pagsasama ng anumang dalawang katangian ay katumbas ng pagsasama ng anumang bilang ng mga ito.

Conjunction.filled Conjunction.lean 67

Pinapayagan lamang ng counterexample ang mga eksena na naglalaman ng arbitraryong malalaking natural na numero. Lahat ng gayong tanawin ay tunay na walang laman.

Conjunction.eventually Conjunction.lean 72

Sa halimbawang ito isang ari-arian ay pag-aari ng isang tao sa bawat eksena eksakto kapag ang bawat bilang sa kabila ng ilang threshold ay mayroon ito.

Conjunction.jointly Conjunction.lean 89

Puwede nating i-clear ang dalawang threshold nang sabay-sabay, kaya't anumang dalawang mga katangian ay maaaring matugunan nang sabay.

Conjunction.none\_all Conjunction.lean 95

Para sa bawat bilang ng kandidato ay may isang threshold ito ay nabigo upang i-clear na ang isang tao ay palaging clear.

Conjunction.finite\_only Conjunction.lean 101

Ang panuntunan para sa pagsasama ng dalawang katangian ay maaaring mapanatili kahit na ang pagsasama ng lahat ng mga katangian ay nabigo.

## 61

**Nakikita ang parehong kulay at nakikilala ang parehong tao**

Kung ang mga katanungan ay nakasalalay lamang sa kulay ng badge, ang bawat isa na naroroon ay maaaring magbigay lamang ng isang uri ng pagbabasa. Sa susunod na bahagi ng pahinang ito ay pinapayagan namin ang lahat ng mga hindi walang laman na listahan.

Resolution.image Resolution.lean 14

Sa isang nakikita lamang na pagbasa, ang isang tanong tungkol sa pagbasa na iyon ay nagbibigay ng parehong resulta na tinatanong ito sa bagay na gumawa ng pagbasa.

Resolution.class\_only Resolution.lean 24

Ang pagkakaroon ng lahat ng nakikitang hindi maiiwasan na mga katangian ay katumbas ng pagkakaroon ng isang eksena kung saan ang lahat ng naroroon ay nagbibigay ng parehong pagbabasa sa bagay na ito.

Resolution.recovers Resolution.lean 39

Kung ang mga pagbabasa ay nakikilala ang alinmang dalawang indibidwal, ang mga pagsubok na batay sa mga pagbabasa ay kasing lakas ng mga direktang pagsubok sa mga indibidwal.

Resolution.blurred Resolution.lean 49

Dalawang tao ang palaging lumilitaw nang magkasama na may mga badge ng parehong kulay. Parehong kwalipikado sa pamamagitan ng kulay, gayon pa man wala sa dalawa ang lahat ng mga hindi maiiwasang katangian ng mga indibidwal.

Resolution.bare Resolution.lean 64

Pinapayagan ang bawat di-bakas na listahan. Ang isang tao sa bawat listahan na may ari-arian ay nangangahulugang lahat ay may ari-arian.

Resolution.everybody Resolution.lean 74

Kapag ang lahat ng mga hindi walang laman na listahan ay pinapayagan, ang bawat bagay ay may bawat hindi maiiwasan na ari-arian.

Resolution. unavoidable\_person Resolution.lean 76

Kapag pinapayagan ang lahat ng mga listahan na hindi walang laman, ang isang tao ay hindi kailanman wala nang eksakto kapag walang iba pa.

Resolution.no\_name Resolution.lean 85

Dahil sa hindi bababa sa isang eksena upang suriin, ang isang pag-aari na hindi binago sa pamamagitan ng bawat pagbabago ng pangalan na mayroon ang isang tao sa bawat eksena ay dapat na pag-aari ng lahat.

## 62

**Ang kundisyon para hindi kailanman mag-absent**

Dito ang A ay nakasalalay sa B ay nangangahulugan lamang na ang B ay naroroon tuwing naroroon ang A. Kapag ang hanay ng mga paglitaw ay tumataas nang mahigpit, ang bagong tao ay lumilitaw sa hindi bababa sa isang dagdag na eksena.

Support.chain Support.lean 19

Kung ang A ay hindi maaaring maging naroroon nang walang B, at ang B ay hindi maaaring maging naroon nang walang C, kung gayon ang A ay hindi maaaring naroroon nang walang C.

Support.profiles Support.lean 22

Ang dalawang tao ay nakasalalay sa isa't isa para sa kanilang mga hitsura nang eksakto kapag ang kanilang mga talaan ay sumasang-ayon sa eksena sa eksena.

Support.ground Support.lean 29

May isang tao sa bawat eksena, ang mga taong nakasalalay sa bawat isa ay tiyak na mga naroroon sa bawat eksena.

Support.prevailing Support.lean 36

Kung ang bawat pares ay may isang ibinahaging dependency, ang mga tao na ang mga hanay ng mga hitsura ay hindi maaaring pinalaki ay eksaktong mga nakasalalay sa lahat.

Support.climb\_from Support.lean 44

Kung ang hanay ng mga hitsura ng bawat bagay ay maaaring mapalawak nang mahigpit, maaari tayong magsimula sa anumang bagay at bumuo ng isang walang-katapusang pag-akyat na kadena.

Support.either Support.lean 50

Dahil sa isang ibinahaging pag-asa para sa bawat pares, alinman sa isang tao ay hindi kailanman nawawala ang isang tanawin o maaari naming magsimula sa piniling bagay at palawakin ang hanay ng mga hitsura magpakailanman.

Support.criterion Support.lean 62

Dahil sa isang kandidato, walang walang laman na mga eksena at walang walang hanggan na pagpapalawak, ang isang tao ay laging naroroon nang eksakto kapag ang bawat mag-asawa ay may ibinahaging pag-asa.

Support.one\_profile Support.lean 73

Sa sandaling ang isang tao ay laging naroroon, mayroon lamang isang huwaran ng mga hitsura na ibinabahagi ng lahat ng gayong mga tao.

Support.individuals Support.lean 80

Dahil sa isang tao na laging naroroon, ang pagiging natatangi ay nangangailangan din na magkapareho ang alinmang dalawang miyembro ng pangkat na iyon.

Support.collapse Support.lean 89

Ipagpalagay na ang isang tao ay hindi kailanman nawawalan ng isang eksena. Ang kanilang presensya ay ginagarantiyahan ang presensya ng lahat nang eksakto kapag ang lahat ay laging naroroon.

## 63

**Ang gastos ng pagsubok para sa isang karaniwang pag-asa**

Ang unang dalawang resulta ay nagtatanong kung aling mga listahan ay mapanatili ang lahat ng mga dependency. Pagkatapos ay nagbibigay kami ng mga kontra halimbawa at bumuo ng isang modelo kung saan ang anumang bilang ng mga tao ay nagbabahagi ng isang talaan ng mga hitsura.

Scenes.generated Scenes.lean 13

Ang mga bagong listahan na nag-iingat ng bawat panuntunan ng anyo kung naroroon si A, naroroon si B ay eksakto ang mga ginawa sa pamamagitan ng pagkuha ng mga karaniwang miyembro ng mga hanay ng mga eksena at pagkatapos ay pagsasamahin ang mga pangkat na nagreresulta.

Scenes.robust Scenes.lean 25

Sa pamamagitan ng isang tao sa bawat eksena, ang sinumang laging naroroon ay lumilitaw din sa bawat bagong listahan na hindi walang laman na pinapanatili ang orihinal na mga dependensya.

Scenes.unbounded Scenes.lean 34

Sa bawat eksena hayaan ang mga numero sa itaas ng threshold nito ay lumitaw. Ang bawat pares ay may isang ibinahaging dependency, gayon pa man ang mga hanay ng mga hitsura ay maaaring lumago magpakailanman at walang sinuman ang palaging naroroon.

Scenes.separated Scenes.lean 49

Hayaan ang dalawang tao na lumitaw na mag-isa. Ang walang-katapusang paglago ay imposible, gayunman ay walang pinagsamang pag-asa.

Scenes.common Scenes.lean 63

Piliin ang anumang grupo ng mga tao na walang laman at panatilihing naroroon sila sa buong panahon. Magdagdag ng isang paminsan-minsan na bisita. Ang dalawang karagdagang kundisyon ay nananatili pa rin.

Scenes.exact\_copies Scenes.lean 83

Sa mga halimbawang ito ang mga taong laging naroroon ay tumutugma sa napili na grupo na isa sa isa, anuman ang grupo na iyon.

## 64

**Bakit ang dalawang input ay nagpapahiwatig ng ikatlong tao?**

Ibalik ang isang tao mula sa parehong pangkat sa bawat oras. Ang pagpapalitan ng mga input ay nagpapanatili ng sagot at muling pag-rename ng lahat ng isa sa isa ay muling nag-rename ng sagot nang naaayon. Ang operasyon singles out walang sinuman nang maaga.

Pairing.neither Pairing.lean 22

Kung ang pagkakasunud-sunod at mga pangalan ay hindi nagbibigay ng pakinabang sa ilalim ng panuntunan, ang pagpapalit ng dalawang magkakaibang mga input ay nagpapakita na ang alinman sa mga input ay hindi maaaring maging sagot.

Pairing.no\_fourth Pairing.lean 34

Kung ang sagot ay nasa labas ng dalawang input, ang bawat kandidato sa labas nila ay dapat na katumbas ng sagot na iyon.

Pairing.trio Pairing.lean 41

Dalawang natatanging mga input kasama ang output ay nakalista na ang buong grupo na nakakatugon sa mga patakaran.

Pairing.size Pairing.lean 50

Binigyan ng dalawang natatanging mga bagay at isang operasyon na iginagalang swapping at renaming sa ganitong paraan, may eksaktong tatlong mga bagay.

Pairing.diagonal Pairing.lean 54

Ipasok ang parehong bagay nang dalawang beses at ang tanging posibleng resulta ay ang bagay mismo.

Pairing.value Pairing.lean 61

Para sa pantay na mga input ibalik ang input. Para sa natatanging mga input ibalik ang isang tao na natitira.

Pairing.determined Pairing.lean 66

Sa parehong grupo sa pinakamaraming isang single-valued operasyon ay maaaring matugunan ang parehong mga pangangailangan.

Pairing.recovers Pairing.lean 74

Ipares ang isang input sa unang sagot at kami mabawi ang iba pang orihinal na input.

Pairing.nonassoc Pairing.lean 81

Sa higit sa isang tao, ang pagbabago ng mga parentehes sa isang pagkakasunud-sunod ng mga operasyon ay maaaring baguhin ang sagot sa pamamagitan ng pagbabago kung aling pares ang una nating gamitin.

Pairing.no\_anchor Pairing.lean 89

Kahit na ang pagbabago ng pangalan ay dapat na mapanatili ang kumpletong talahanayan ng mga operasyon, maaari pa rin nating ilipat ang sinumang tao na ating pinangalanan nang maaga.

## 65

**Pagtatrabaho sa likuran mula sa tatlong tao hanggang sa isang operasyon**

Ngayon ay gumana nang pabalik-balik. Sa higit sa isang tao, ang pangangailangan ng operasyong ito na umiiral ay lohikal na katumbas ng pangangailangan ng tatlong tao.

Cardinal.transport Cardinal.lean 9

Kung ang tatlong magkakaibang tao ang bumubuo sa buong grupo, ginagawa pa rin nila ito pagkatapos ng anumang one-to-one na pagbabago ng pangalan.

Cardinal.any\_pair Cardinal.lean 19

Dahil sa isang grupo ng eksaktong tatlo, pumili ng anumang dalawang natatanging tao. Maaari naming laging ibigay ang pangatlo.

Cardinal.answer Cardinal.lean 25

Sa tatlong tao ang panuntunan ibalik ang input kung ang dalawa ay sumasang-ayon, kung hindi ibalik ang natitirang tao ay laging may natatanging sagot.

Cardinal.construct Cardinal.lean 38

Ang isang grupo ng eksakto na tatlo ay laging nagpapahintulot sa isang natatanging operasyon na hindi sinusunod ang pagkakasunud-sunod at hindi nagbibigay ng kagustuhan sa mga pangalan.

Cardinal.exact\_three Cardinal.lean 59

Sa sandaling may higit sa isang tao, ang pag-iral ng gayong operasyon ay katumbas ng eksaktong tatlong tao.

Cardinal.unrestricted Cardinal.lean 62

Isama kahit na ang walang laman na grupo. Ang isang natatanging operasyon ng ganitong uri ay umiiral nang eksakto kapag may isang miyembro o eksakto na tatlo.

Cardinal.few\_names Cardinal.lean 74

Gamitin ang blank, no at yes upang bumuo ng isang halimbawa na may eksaktong tatlong mga posibilidad.

Cardinal.not\_two Cardinal.lean 78

Walang single-valued na operasyon sa isang grupo ng dalawa lamang ang nakakatugon sa parehong mga kinakailangan.

Cardinal.independent Cardinal.lean 85

Sa pamamagitan ng dalawang tao maaari nating matugunan ang alinman sa mga kahilingan nang hiwalay, subalit walang isang operasyon ang nagtatagumpay sa dalawa.

Cardinal.actual\_model Cardinal.lean 89

Ang isang kongkretong modelo ay may ibinahaging mga dependensya, walang walang-hanggang paglago, tatlong tao na laging naroroon at isang pambihirang operasyon ng ganitong uri.

Cardinal.single\_profile Cardinal.lean 100

Kung higit sa isang tao ang laging naroroon at ang operasyon ay umiiral, nakukuha natin ang isang pattern ng mga paglitaw na may tatlong tao na nagbabahagi nito. Ang mga tao ay nananatiling natatangi.

## 66

**Paano kung maibabalik natin ang listahan?**

Ang isang listahan ay maaaring may kasamang ilang tao. Panatilihin ang mga kinakailangan para sa arbitrary muling pagngangalang at swapping ang dalawang inputs. Sa wakas kakailanganin natin ang isang solong pagpipilian muli.

Options.inclusive Options.lean 14

Kung maaari nating ilista ang parehong mga input bilang sagot, hindi natin maibibigay ang pag-ibig sa alinman sa mga pangalan o pagkakasunud-sunod sa isang pangkat ng anumang laki.

Options.inputs Options.lean 19

Para sa isang naibigay na pares, ang isang listahan na nirerespeto ang mga swap at muling pagngangalang ay dapat isama ang parehong mga input o wala.

Options.outsiders Options.lean 25

Para sa parehong input pares, ang listahan ay dapat ding isama alinman sa lahat ng iba pang mga tao o wala sa kanila.

Options.four Options.lean 31

Samakatuwid ang bawat pares ay nagpapahintulot lamang sa apat na anyo ng listahan, walang sinuman, ang dalawang input, lahat ng iba o lahat.

Options.single Options.lean 57

Kung ang makatarungang listahan para sa bawat input pares ay may eksaktong isang tao, maaari naming mabawi ang isang solong-mahalaga na operasyon na nakakatugon sa parehong mga patakaran.

Options.no\_input\_only Options.lean 66

Sa higit sa isang tao, ang operasyon ay hindi laging pumili ng sagot mula sa dalawang inputs.

Options.no\_enlarging Options.lean 71

Kung mayroon nang ilang mga tao at ang operasyon na ito ng solong pagpipilian ay posible, ang pagdaragdag ng isang bagong bagay ay ginagawang imposible ang parehong mga kinakailangan.

## 67

**Maaari ba nating ibigay ang mga pangalan ng tatlong tao?**

Ang pagkaalam kung sino ang tatakbo sa bawat isa sa dalawang tungkulin ay higit pa sa pagkilala lamang sa una nang maaga. Ang operasyon sa mga pares ay hindi maaaring magbigay ng ikalawang pagkakakilanlan nang mag-isa.

Names.labels Names.lean 13

Maaari naming i-match ang isang naka-order na listahan ng tatlong tao isa-sa-isa na may tatlong natatanging mga simbolo.

Names.match\_three Names.lean 35

Dahil sa isang kumpletong naka-order na listahan ng tatlo sa bawat panig, may isang paraan lamang upang i-pair ang mga ito entry sa pamamagitan ng entry sa pagkakasunud-sunod.

Names.two\_anchors Names.lean 45

Sa sandaling ang dalawang natatanging pangalan sa bawat isa sa dalawang grupo ng tatlo ay nagkatugma, ang pangatlong pangalan at ang buong talahanayan ng pagkakatugma ay nakatakda.

Names.one\_anchor Names.lean 59

Kung ang unang pangalan lamang ang tumutugma, mayroon tayong dalawang iba't ibang paraan upang matugunan ang iba pa.

Names.operation\_natural Names.lean 67

Anumang one-to-one pairing sa pagitan ng mga grupo na nakakatugon sa mga patakaran ay awtomatikong pinapanatili ang operasyon.

Names.order\_matters Names.lean 75

Kahit na kapag ang operasyon ay dapat na mapanatili, ang pag-aayos ng unang tao ay nag-iiwan ng dalawang pairing na hindi sumasang-ayon sa pangalawa.

## 68

**Pag-aalaga sa ating sarili at pag-aalaga sa lahat**

Ang aming dagdag na kundisyon ay nangangailangan ng parehong resulta kung i-group namin ang mga tao bago gumawa ng isang listahan o gumawa ng listahan muna at pagkatapos ay pagsamahin ang mga grupo. Ang pagpasok sa listahan ay isang halimbawa ng isang kaugnayan.

Scope.renames Scope.lean 20

Kung ang paggawa ng mga talaan ay sumasang-ayon sa bawat paraan ng pagsasama ng mga grupo, ang simpleng pagbabago ng mga pangalan ay pinapanatili rin ang panuntunan.

Scope.test Scope.lean 25

Ilagay ang taong isasaalang-alang sa isang grupo na nag-iisa at ang lahat ng iba sa isa pa. Sinusubok nito ang pagiging kasapi sa listahan gamit ang dalawang grupo lamang.

Scope.other Scope.lean 38

Kapag ang taong isinasaalang-alang ay naiiba sa gumagawa ng listahan, ang bawat grupo ay nagbibigay ng parehong hatol na gaya ng isang pagsubok sa dalawang tao.

Scope.two\_to\_one Scope.lean 43

Kung ang isa pang tao ay maaaring mapili, ang pagsasama ng taong iyon sa isa na gumagawa ng listahan ay dapat maglagay ng kanilang sariling grupo sa listahan.

Scope.self Scope.lean 54

Ang halimbawa ng dalawang tao ay nagsasabi sa atin kung ang isang tao ay isasama ang kanilang sarili. Kahit na ang isang grupo ng isang tao ay sumusunod sa parehong hatol.

Scope.universal Scope.lean 70

Kung ang mga listahan ay laging sumasang-ayon pagkatapos ng pagsasama, ang pagpili ng isa pang tao kahit isang beses ay pinipilit ang panuntunan na piliin ang lahat sa bawat grupo.

Scope.classification Scope.lean 78

Talagang tatlong uri ng panuntunan ang gumagana sa ilalim ng bawat pagsasama. Piliin ang walang sinuman, piliin lamang ang sarili o piliin ang lahat.

Scope.selfish Scope.lean 100

Ang paglista lamang sa sarili ay pumasa sa bawat pagsubok sa pag-uuri-uriin at nag-iiwan pa rin ng isang tao sa isang pangkat ng dalawa.

Scope.others\_fail Scope.lean 104

Ang paglista lamang ng iba pang mga tao ay hindi nagbibigay ng kagustuhan sa mga pangalan, gayon pa man ang pagsasama-sama ng mga pangalan ay maaaring baguhin kung aling mga grupo ang napili.

## 69

**Anumang bilang ng mga taong naglalabas ng mga paanyaya**

Maaaring walang hangganan ang mga posisyon ng input o wala. Ang isang tao ay maaaring sakupin ang ilang. Kahit na kapag ang bilang ng mga tao ay nagbabago, ang mga listahan ay dapat na magkatugma bago at pagkatapos ng pag-uuri-uriin.

Lists.unnamed Lists.lean 20

Kumuha ng dalawang bagay na walang input pangalan. Kung ang isa ay napili, gayon din ang isa.

Lists.extra\_copies Lists.lean 29

Sa pagsubok na may hiwalay na label sa bawat posisyon, kung ang isang dagdag na bagay ay napili, anumang bilang ng mga dagdag na bagay ay lahat ay napili.

Lists.generic Lists.lean 40

Upang suriin kung aling posisyon ng input ang na-copy, ang isang di-pinangalanang tao para sa paghahambing ay gumagana rin na gaya ng anumang numero.

Lists.formula Lists.lean 58

Maaari naming muling itayo ang listahan mula sa dalawang katotohanan. Kasama ba natin ang isang taong walang pangalan? Aling mga posisyon ng input ang kinopya namin?

Lists.classification Lists.lean 78

Ang isang paraan ng paglilista ng mga tao na gumagana sa bawat grouping alinman ay palaging pumili ng lahat o kopya lamang ng isang nakapirming hanay ng mga posisyon.

Lists.no\_accidental\_extra Lists.lean 96

Ang panuntunan ay pumili ng isang taong hindi kailanman pinangalanang sa hindi bababa sa isang kaso kung kailan ito laging pumili ng lahat.

Lists.unique\_positions Lists.lean 107

Kung ang panuntunan ay laging kumopya ng isang nakapirming hanay ng mga posisyon ng input, maaari nating makilala ang hanay na iyon nang natatangi.

## 70

**Pagsasama ng mga sagot ng lahat**

Ang pag-uulit ng isang ulat ng parehong uri ay nag-iiwan ng desisyon na hindi nagbabago. Ang isang oo-o-hindi na boto ay dapat ding igalang ang nagkakaisang kasunduan sa isang nonempty na pangkat.

Judgment.range\_test Judgment.lean 13

Ang isang hatol ay hindi pinapansin ang paulit-ulit na mga ulat nang eksakto kung ito ay nakasalalay lamang sa kung aling mga natatanging ulat ang nagaganap.

Judgment.mixed Judgment.lean 40

Sa tuwing ang ilan ay bumoto ng oo at ang iba naman ay hindi, ang pagsasama ay paulit-ulit na nagpapababa ng kaso sa isang oo at isang hindi.

Judgment.signs Judgment.lean 54

Ang pagpasa ng pinagkasunduan na pag-apruba at pagtanggi sa pinagkasunduan na oposisyon ay inilalagay na ang threshold sa isang lugar sa pagitan ng isang oo at lahat ng nagsasabing oo.

Judgment.classification Judgment.lean 68

Kung isang oo at isang hindi ang pumasa, sapat na ang isang oo. Kung sila ay natalo, lamang ng isang unanimous oo pumasa.

Judgment.alternatives Judgment.lean 85

Sa lahat ng nonempty na grupo ang dalawang kundisyon ay nag-iiwan lamang ng dalawang paraan ng pagpapasiya.

Judgment.some\_rule Judgment.lean 92

Ang pagpasa sa tuwing sasabihin ng sinuman na oo ay iginagalang ang parehong pagkakaisa at pagsasama-sama ng mga paulit-ulit. Isang boto ang bawat paraan ng pagpasa.

Judgment.all\_rule Judgment.lean 103

Ang kahilingan sa lahat na sabihin na oo ay nakakatugon din sa dalawang kahilingan. Isang boto sa bawat panig ang nawawala.

Judgment. reversal\_impossible Judgment.lean 114

Hindi natin mapipilit ang pangkalahatang sagot na baligtad kapag ang lahat ng mga indibidwal na sagot ay baligtad at sa parehong oras ay malayang pagsasamahin ang paulit-ulit na mga ulat.

## 71

**Naghahanap ng isang tao sa mga sagot**

Dito pinapayagan namin ang anumang totoo-o-maling tanong tungkol sa isang bagay. Sa “May hawak ba ng hindi bababa sa isa?”ang listahan ng mga alternatibo ay maaaring magkaroon ng anumang haba.

Answer.order Answer.lean 18

Ang pare-pareho na mga sagot sa bawat "at least one" na tanong ay nangangailangan ng pagtanggap sa anumang sumusunod mula sa isang claim na tinatanggap natin.

Answer.pinpoint Answer.lean 33

Tanggapin ang “ito ay A” at igalang ang pagtanggi at implikasyon. Ang bawat sagot pagkatapos ay sumasang-ayon sa pagtatanong nang direkta tungkol sa mga katangian ng A.

Answer.identifiable Answer.lean 43

Kung ang isang kumpletong hanay ng mga sagot ay kumakatawan sa A at B, dapat na pareho silang bagay.

Answer.exact\_point Answer.lean 46

Sa ilalim ng mga patakaran para sa pagtanggi at implikasyon, ang isang oo sa ilang katanungan na nagngangalang isang tao lamang ay katumbas ng natatanging pagkilala sa indibidwal na kinakatawan.

Answer.coverage Answer.lean 54

Ang pagkakapantay-pantay sa pagtanggi at arbitraryong "at least one" na mga katanungan ay pinipilit ang isang oo sa hindi bababa sa isang katanungan tungkol sa isang solong indibidwal.

Answer.representation Answer.lean 64

Ang pagtugon sa dalawang mga kinakailangang ito sa mga sagot ay katumbas ng pagkakaroon ng eksaktong isang bagay na ang mga katangian ay sumasang-ayon sa bawat sagot.

Answer.no\_privilege Answer.lean 75

Kung kailangan din natin ang bawat pagbabago ng pangalan upang mapanatili ang mga sagot na ito, dapat may eksaktong isang bagay. Totoo rin ang pabaligtad na pahayag.

Answer.diagonal Answer.lean 89

Magtalaga ng bawat bagay lamang ng isang oo-o-hindi tanong. Tanungin ang bawat tanong ng sarili nitong bagay at i-reverse ang sagot. Nagbibigay ito ng isang tanong na nawawala sa listahan.

## 72

**Transkripsyon at panloob na pagnumero**

Ang unang apat na resulta ay nagpapalawak ng mga sagot na oo o hindi sa arbitraryong mga pagbasa. Susunod na pitong check kung gaano karaming mga katanungan maaari naming magkasya sa isang talahanayan na nagbibigay sa bawat bagay ng isang katanungan numero.

Readout.recode\_iff Readout.lean 13

Ang isang paraan ng pag-relay ng mga pagbasa ay iginagalang ang lahat ng mga kasunod na pag-convert nang eksakto kapag ang bawat tumatanggap na punto ay laging kumukuha ng halaga nito mula sa isang nakapirming mapagkukunan.

Readout.reports Readout.lean 26

Ang isang paraan ng pagpapadala ng mga sagot na oo o hindi ay nirerespeto ang pagtanggi at ang bawat at least one tanong ay eksakto kapag ito ay nagmumula sa isang natatanging talahanayan ng mga mapagkukunan.

Readout.extend Readout.lean 39

Ang gayong panuntunan para sa mga sagot na oo o hindi ay nag-iisa lamang sa isang panuntunan para sa lahat ng uri ng mga pagbabasa na nirerespeto ang pag-convert.

Readout.reverse\_comp Readout.lean 63

Ang isang ulat ay napupunta mula sa A hanggang B at pagkatapos ay sa C. Upang masubaybayan ang pagbabasa pabalik sa pinagmulan nito, magsimula sa C, bumalik sa pamamagitan ng B at tapusin sa A.

Inside.fixed Inside.lean 13

Tanungin ang bawat tanong ng sariling bagay at baguhin ang mga sagot sa pamamagitan ng parehong panuntunan. Kung ang nagreresultang tanong ay nasa talahanayan din, ang panuntunan ay dapat na mag-iwan ng hindi bababa sa isang sagot.

Inside.smaller Inside.lean 18

Kung ang isang panuntunan ay nagbabago sa bawat sagot, ang tanong na binuo namin mula sa sariling mga entry ng talahanayan gamit ang panuntunan na iyon ay dapat na nawawala.

Inside.two\_answers Inside.lean 24

Sa dalawang natatanging posibleng sagot, ang isang numero ng tanong sa bawat bagay ay hindi maaaring saklawin ang bawat tanong.

Inside.capacity Inside.lean 35

Dahil sa mga bagay na maaari nating i-numero, ang isang panloob na talahanayan ng ganitong uri ay maaaring ilista ang lahat ng mga tanong nang eksakto kapag ang lahat ng posibleng mga sagot ay magkapareho.

Inside.cannot\_close Inside.lean 44

Ipagpalagay na ang isang panloob na talahanayan listahan ng bawat tanong sa isang klase sarado sa ilalim ng negation. Ang tanong na ginawa sa pamamagitan ng pagtatanong sa bawat entry tungkol sa sarili nitong numero ay hindi rin maaaring kabilang sa klase na iyon.

Inside.self\_allowed Inside.lean 53

Ang bawat isa ay maaaring magtanong “Ako ba ito?” Ang kahirapan ay nagmumula sa pagsubok na magkasya ang bawat posibleng tanong sa talahanayan.

Inside.outside Inside.lean 56

Hayaan na ang mga tanong mismo ay magsilbing panlabas na mga label at ang bawat tanong ay may label.

## 73

**Pag-record ng bawat pagkilos**

Ang panuntunan ay dapat na mailapat sa bawat sistema na may panimulang punto at mga pagkilos. Ang isang pagsasalin na nagpapanatili ng mga pagkilos ay dapat mapanatili ang resulta. Sa code ang pinakabagong pagkilos napupunta sa harap ng listahan.

Word.commutes Word.lean 25

Kung ang isang salin ay pinapanatili ang ginagawa ng bawat pagkilos, ang pagsasalin pagkatapos ng anumang pagkakasunud-sunod ng mga pagkilos ay nagbibigay din ng katumbas na resulta.

Word.universal Word.lean 31

Ipadala ang walang laman na talaan sa panimulang punto at igalang ang bawat pagkilos. Ito ay natatangi na tumutukoy kung paano isalin ang bawat pagkakasunod-sunod sa isang estado.

Word.remembers Word.lean 39

Sa makina na nagrerekord lamang ng mga pagkilos, ang pagsunod sa anumang pagkakasunud-sunod mula sa isang walang laman na rekord ay nag-iiwan ng mismong pagkakasunud-sunod na iyon sa file.

Word.read Word.lean 44

Kung ang isang karaniwang pamamaraan ay nagsasagawa lamang ng isang pagkakasunud-sunod ng pagkilos, ang pagsubok nito nang isang beses sa recorder ay nagpapakita ng pagkakasunud-sunod.

Word.action Word.lean 47

Ang isang panuntunan na nirerespeto ang bawat pagsasalin na nag-iingat ng mga pagkilos ay katumbas ng pagsasagawa ng isang natatanging nakatakda na may hangganan na pagkakasunod-sunod ng mga pagkilos.

Word.every\_word Word.lean 58

Ang bawat may hangganan pagkakasunod-sunod naayos nang maaga talagang gumagana pare-pareho sa buong machine.

Word.rename Word.lean 64

Baguhin ang pangalan ng mga pagkilos sa recorder at ang nagreresultang pagkakasunud-sunod ay sumusunod sa pagbabago ng pangalan ng entry sa pamamagitan ng entry.

Word.only\_silence Word.lean 69

Sa hindi bababa sa dalawang uri ng pagkilos, isang pangkaraniwang panuntunan na iginagalang ang mga pagsasalin at pabor din sa walang pangalan ng pagkilos ay maaaring magsagawa lamang ng walang laman na pagkakasunud-sunod.

Word.no\_labels Word.lean 82

Kapag walang anumang uri ng pagkilos, ang matibay na pamamaraan ay basta iniiwan tayo sa panimulang punto.

## 74

**Anumang bilang ng mga araw sa isang nakapirming bilis**

Ang unang limang resulta ay nagtatanong kung ang isang paraan ng pagpili ng oras ay maaaring gumana sa lahat ng dako. Ang susunod na limang ay mag-aayos ng isang makina at isang panimulang punto. Ang mga pagbasa ay nakasalalay lamang sa kumpletong estado, ngunit maaari naming baguhin ang pagsubok.

Policy.clock Policy.lean 13

Subukan ang isang orasan na umabilang ng mga natural na bilang minsan. Ipinakikita nito ang natatanging nakatakdang bilang ng mga hakbang para sa anumang panuntunan na nirerespeto ang lahat ng mga salin na nagpapanatili ng mga hakbang.

Policy.all\_numbers Policy.lean 23

Bawat nakatakda nonnegative buong bilang ng mga hakbang ay nakakatugon sa consistency kinakailangan na ito.

Policy.not\_forced Policy.lean 27

Pangalanan ang anumang bilang ng mga hakbang. Ang isa pang pare-pareho na panuntunan ay maaaring kumuha ng iba't ibang bilang ng mga hakbang.

Policy.double Policy.lean 36

Lumipat mula sa pagdaragdag ng isa sa pagdaragdag ng dalawa. Ang pagsisimula sa zero at paggawa ng parehong bilang ng mga hakbang ngayon ay nagbibigay ng doble ng resulta.

Policy.neutral\_pace Policy.lean 43

Kahit na ang pagsasama ng dalawang hakbang sa isa ay dapat na mapanatili ang resulta ng parehong panuntunan na ito, maaari lamang itong ibalik ang panimulang punto.

Trace.test Trace.lean 20

Ang isang nakapirming pagsubok ay maaaring makabuo ng isang kumpletong talaan kung at kung ang bawat pagbisita sa isang naibigay na kumpletong estado ay nagbibigay ng parehong sagot.

Trace.unrestricted Trace.lean 30

Ang isang landas ay maaaring suportahan ang anumang talaan ng mga pagbabasa nang eksakto kapag bumisita ito sa iba't ibang kumpletong estado bawat araw.

Trace.single Trace.lean 43

Dahil sa panuntunan at landas, ang naunang mga obserbasyon ay nagtatakda ng isang pagbasa nang eksakto kapag naobserbahan na natin ang estado para sa araw na iyon.

Trace.future Trace.lean 63

Matapos obserbahan sa pamamagitan ng slot k, alam natin ang lahat ng mga pagbabasa nang eksakto kapag ang susunod na slot ay bumalik sa isang kumpletong estado na nakita natin dati.

Trace.reachable\_known Trace.lean 79

Ang dalawang pagsubok ay gumagawa ng parehong kumpletong talaan nang eksakto kapag sumasang-ayon sila sa bawat estado na talagang dinalaw.

## 75

**Pagpapaunlad ng oras ng isang hakbang sa isang pagkakataon**

Magagamit natin ang parehong panuntunan nang paulit-ulit. Ang pag-uulit ay nangangahulugan na ang isang kumpletong kalagayan ay nangyayari muli. Ang pagbabalik sa simula ay nangangahulugan na ang estado ay ang isa sa slot zero.

Step.add Step.lean 17

Gawin mo ang isang hakbang at saka ang isa pa. Dumating tayo sa parehong punto na gaya ng kanilang pinagsamang bilang ng mga hakbang mula sa simula.

Step.move Step.lean 22

Mula sa dalawang magkapareho na kumpletong estado, ang pagkuha ng parehong bilang ng karagdagang mga hakbang ay nagbibigay pa rin ng magkapareho na mga resulta.

Step.push Step.lean 26

Ang isang salin na nag-iingat ng isang hakbang ay nag-iingat din ng resulta ng anumang bilang ng sunud-sunod na mga hakbang mula sa simula.

Step.count Step.lean 32

Magsimula sa zero at magdagdag ng isa sa bawat pagkakataon. Ang pagbasa ay katumbas ng bilang ng mga hakbang na ginawa.

Step.injective Step.lean 37

Kung ang isang hakbang ay hindi kailanman pinagsasama ang magkakaibang mga kalagayan, walang limitadong bilang ng mga hakbang na pinagsasama din ang mga ito.

Step.forward Step.lean 42

Kung ang isang kumpletong estado ay nag-uulit, ang bawat estado na maabot mamaya sa kahabaan ng landas na iyon ay nag-uulit din.

Step.no\_early\_repeat Step.lean 50

Kung ang estado sa slot k ay hindi kailanman babalik, ni ang slot na iyon ni ang anumang mas naunang slot ay maaaring magkaroon ng estado nito sa susunod.

Step.cycle Step.lean 58

Kapag ang isang hakbang ay hindi kailanman nagsasama ng mga estado, ang isang pag-uulit kahit saan sa landas ay katumbas ng pagbabalik ng panimulang estado.

Step.far Step.lean 68

Kung ang panimulang estado ay babalik nang isang beses, babalik ito muli sa kabila ng anumang deadline na ating itinakda.

Step.rare Step.lean 77

Kapag ang isang hakbang ay hindi kailanman nagsasama ng mga estado, ang estado sa isang napiling oras na hindi kailanman babalik ay nangangahulugang eksakto na ang buong landas ay walang mga pag-uulit.

## 76

**Lumilitaw muli at nawawala muli**

Magsimula sa oo, pagkatapos ay hindi mula sa slot 1 hanggang sa slot k. Sa tuwing ang isang resulta ay nangangailangan ng talaan upang maging posible, panatilihing malinaw ang kondisyong iyon.

Again.earliest Again.lean 24

Sa isang paunang oo at k walang mga sagot sa isang hilera, walang isa sa mga k slots ay maaaring magkaroon ng panimulang estado.

Again.minimal Again.lean 31

Hangga't ang panimulang estado ay nananatiling malayo sa panahon ng pagkagambala, ang pagsasabi ng oo lamang sa panimulang estado ay nagbubunga ng talaan.

Again.admissible Again.lean 33

Ang isang paunang oo na sinusundan ng k walang mga sagot ay posible nang eksakto kapag ang makina ay iniiwasan ang panimulang estado sa panahong iyon.

Again.at\_time Again.lean 38

Dahil sa record na iyon, ang bawat pinapayagan na pagsubok ay nagsasabi ng oo sa isang partikular na oras na eksakto kapag ang makina ay bumalik sa panimulang estado pagkatapos.

Again.infinitely Again.lean 47

Kung ang panimulang estado ay nagbibigay ng isang oo at muling nangyayari, magkakaroon ito ng isang susunod na oo kahit gaano katagal tayo maghintay.

Again.weak Again.lean 52

Dahil sa isang posibleng record ng pagkagambala, ang bawat pinahihintulutang pagsubok ay dapat na magsabi ng oo muli nang eksakto kapag ang panimulang estado ay bumalik.

Again.often\_iff Again.lean 60

Sa ilalim ng parehong premisa, ang mga kundisyon na nagsasanggalang sa isa pang oo ay nagsasanggalang din sa isang susunod na oo sa kabila ng anumang deadline.

Again.after\_loss Again.lean 65

Bawat pagsubok na nagsisimula sa oo at hindi nagbibigay ng isang hakbang mamaya ay dapat na sabihin na oo muli nang eksakto kapag ang panimulang estado ay bumalik.

Again.relapse Again.lean 75

Kung ang pagkagambala ay tumatagal ng hindi bababa sa isang slot at ang panimulang estado ay bumalik, walang mga sagot ay bumalik sa bawat deadline.

Again.incompatible Again.lean 85

Kung ang isang hindi ay maaaring mangyari sa kabila ng bawat takdang panahon, walang panahon kung saan ang sagot ay mananatiling oo magpakailanman.

Again.no\_law Again.lean 90

Ang isang panuntunan at isang posibleng pagkagambala ng positibong haba lamang ay hindi mapipilit ang bawat nakatakdang pagsubok na sa wakas ay magsabi ng oo magpakailanman.

Again.split Again.lean 97

Ang lahat ng pinapayagan na mga pagsubok ay paulit-ulit na nagsasabi ng oo nang hindi nananatiling oo o ang ilang pinapayagan na mga pagsusuri ay hindi kailanman nagsasabi ng oo muli.

## 77

**Ang estado sa huling araw ng pagkagambala**

Basahin ang hindi mula sa slot 1 hanggang sa slot k at oo magpakailanman pagkatapos nito. Para sa positibong k ang estado sa huling wala ay tumutukoy kung ang pagbabasa na ito ay posible.

Restoration.unpack Restoration.lean 14

Ang isang kalendaryo na nagsisimula sa oo, humihinto sa loob ng ilang puwang at pagkatapos ay nananatiling oo ay may parehong pagkagambala at pangwakas na pagpapatuloy.

Restoration.forbid Restoration.lean 21

Kung ang isang permanenteng oo ay kasunod ng pagkagambala, ang kumpletong kalagayan ng huling puwang nito ay hindi na maibabalik.

Restoration.optimistic Restoration.lean 32

Kung ang huling estado na iyon ay hindi kailanman bumalik, ibukod ang lahat ng mga estado na binisita sa panahon ng pagkagambala. Pagkatapos ay ang bawat slot mula sa susunod na isa pasulong ay nagbibigay ng oo.

Restoration.pessimistic Restoration.lean 44

Sa ilalim ng parehong kondisyon, ang pagpapahintulot lamang sa simula ng estado na bilangin bilang oo ay nagbibigay ng isang kalendaryo na may isang oo lamang sa slot zero.

Restoration.criterion Restoration.lean 54

Pagkatapos ng hindi bababa sa isang magkakasunod na hindi, permanenteng pagbawi sa tinukoy na araw ay posible nang eksakto kapag ang pangwakas na estado ng pagkagambala ay hindi na muling nangyayari.

Restoration.eventual Restoration.lean 60

Kung ang ilang pagbabasa ay sa wakas ay tuluyang mabawi nang permanente pagkatapos ng pagkagambala, may isang pagbabasa na tuluyang mabawi nang matapos ang pagkagambala.

Restoration.alternatives Restoration.lean 67

Sa tuwing posible ang permanenteng pagbawi, pinapayagan din ng parehong panuntunan ang isa pang pagbabasa na hindi kailanman nagsasabing oo muli pagkatapos ng pagkagambala.

Restoration. never\_compelled Restoration.lean 76

Dahil sa isang posibleng pagkagambala, ang panuntunan lamang ay hindi maaaring gumawa ng bawat pagbabasa na mabawi nang permanente kaagad pagkatapos.

Restoration.all\_lengths Restoration.lean 81

Kung ang isang hakbang ay hindi kailanman nagsasama ng mga estado at ang isang talaan ng permanenteng pagbawi pagkatapos ng isang positibong pagkagambala ay posible, kung gayon ang bawat talaan ay posible.

Restoration.shorter Restoration.lean 85

Kung ang permanenteng pagbawi ay posible pagkatapos ng mas mahabang paghihiwalay, ang iba't ibang pagbabasa ay maaaring magdulot din ng mas maikling paghihiwalay.

Restoration.boundary Restoration.lean 89

Sa isang pagkagambala ng haba na zero, ang iisang punto na hindi gumagalaw ay maaaring magbigay ng isang permanenteng oo. Hindi na natin kailangan ang huling estado upang manatiling malayo.

## 78

**Pagbibilang ng mga kumpletong estado**

Bilangin lamang ang mga natatanging estado na talagang maaabot mula sa piniling panimulang punto. Ang magkapareho na mga pagbasa ay maaaring dumating mula sa iba't ibang estado sa iba't ibang araw.

Size.count\_bound Size.lean 14

Ang isang listahan na naglalaman ng isang pagkakasunod-sunod ng mga natatanging estado ay dapat na hindi bababa sa haba ng pagkakasunod-sunod na iyon.

Size.segment Size.lean 28

Kung ang mga estado sa isang kahabaan ng isang landas ay lahat ng natatangi, ang anumang itaas na hangganan sa bilang para sa buong landas ay dapat na hindi bababa sa haba ng kahabaan na iyon.

Size.grow Size.lean 35

Ang wastong itaas na hangganan sa bilang ng estado ay mananatiling wastong hangga't pinalaki natin ito.

Size.collision Size.lean 39

Kung sa karamihan n estado ay maaabot, hindi bababa sa dalawang mga puwang mula sa zero hanggang sa n ay mayroon nang ibinahaging estado.

Size.forced\_cycle Size.lean 47

Sa isang limitadong bilang ng mga maaaring maabot na estado at walang pagsasama sa isang hakbang, ang panimulang estado ay dapat na muling mangyari.

Size.two\_signs Size.lean 51

Sa gayong sistemang may hangganan, sa sandaling ang isang oo ay lumiliko sa isang hindi, ang parehong mga pagbasa ay paulit-ulit sa kabila ng anumang hinaharap na petsa.

Size.minimum Size.lean 57

Permanenteng pagbawi pagkatapos ng isang pagkagambala ng k magkakasunod na mga puwang ay tumatagal ng hindi bababa sa k plus 2 kumpletong estado.

Size.merging Size.lean 61

Kung ang isang limitadong bilang ng mga maaaring maabot na estado ay gumagawa ng permanenteng pagbawi, ang function ng hakbang ay hindi maaaring isa sa isa sa buong espasyo ng estado.

Size.autonomous\_cover Size.lean 68

Kung ulitin ng slot j ang isang naunang estado, walang bagong estado ang lilitaw pagkatapos nito. Nakikita natin sa karamihan j estado sa lahat.

Size.exact\_cap Size.lean 81

Ang isang hangganan ng n ay sumasaklaw sa lahat ng maabot na estado kung at kung ang ilang estado ay paulit-ulit na sa unang n plus 1 na mga puwang.

## 79

**Ano ang maaaring sabihin sa amin ng isang may hangganan na sample tungkol sa hinaharap?**

Hayaan k bilangin ang magkakasunod na mga sagot na walang at m ang magkakasunod na sagot na oo na nakita natin pagkatapos. Maliban na lamang kung sinasabi natin ang kabaligtaran, nakita na natin ang hindi bababa sa isang oo pagkatapos ng pagkagambala.

Window.from\_forever Window.lean 15

Kung ang unang sagot ay oo at ang bawat slot pagkatapos ng pagkagambala ay oo, ang buong kalendaryo ay nakakatugon sa target na pattern.

Window.across Window.lean 27

Kapag nakita na natin ang isang pagbawi, ang kumpletong estado sa anumang puwang ng pagkagambala ay naiiba mula sa bawat susunod na estado sa sample.

Window.loop Window.lean 42

Kung ang isang kumpletong estado ay paulit-ulit sa pagtakbo ng mga sagot na oo pagkatapos ng pagbawi, ang sagot ay mananatiling oo magpakailanman.

Window.cost Window.lean 58

Matapos ang k na magkakasunod na hindi sagot na sinundan ng m na magkakasunod na sagot na oo, ang isang susunod na hindi ay nangangailangan ng hindi bababa sa k plus m na kumpletong estado.

Window.guarantee Window.lean 66

Dahil sa isang positibong bahagi ng napansin na pagbawi, ang isang itaas na hangganan na mahigpit na mas mababa sa k plus m ay garantiya ng permanenteng pagbawi.

Window.universal Window.lean 70

Ang mahigpit na hindi pagkakapantay-pantay na ito ay gumagana para sa bawat makina na tinukoy namin. Hindi namin kailangan ng wiring diagram para sa anumang partikular na makina.

Window.three\_observations Window.lean 73

Sa apat na estado, dalawang araw na walang sinundan ng oo mula sa ikatlong araw hanggang sa ikalimang araw ay garantiya ng oo magpakailanman.

## 80

**Isang umiikot na dial at isang counter na humihinto**

Ang isang halimbawa ay pumupunta sa madilim muli pagkatapos lamang ng sample na nagtatapos. Ang iba ay nananatiling lit pagkatapos. Ipinapakita nila ang mga limitasyon para sa kung gaano katagal ang kailangan nating panoorin at kung gaano karaming mga estado ang kailangan namin upang makabuo ng talaan.

Wheel.position Wheel.lean 14

Ang dial ay umuusad ng isang posisyon sa bawat pagkakataon. Ibahagi ang kabuuang bilang ng mga hakbang sa bilang ng mga posisyon at ang natitirang bahagi ay nagsasabi sa atin kung nasaan tayo.

Wheel.wheel\_size Wheel.lean 21

Ang isang dial na may positibong bilang ng mga posisyon ay dumadalaw sa lahat ng ito. Ang anumang bound na sumasaklaw dito ay dapat na hindi bababa sa bilang ng mga posisyon.

Wheel.sample Wheel.lean 32

Ang isang dial na may k plus m na posisyon lamang ay maaaring magbigay ng isang paunang oo, pagkatapos k walang mga sagot na sinundan ng m mga sagot na oo.

Wheel.fails\_next Wheel.lean 48

Sa susunod na araw pagkatapos ng huling kilala na oo ang dial na ito ay babalik sa hindi.

Wheel.sharp Wheel.lean 54

Para sa positibong k at m, tinitiyak ng sample na oo mula noon para sa lahat ng pinapayagan na mga makina nang eksakto kapag ang itaas na hangganan ay mas mababa sa k plus m.

Wheel.stops Wheel.lean 64

Ang iba't ibang counter ay sumusulong ng isang posisyon sa isang pagkakataon at tumitigil magpakailanman sa posisyon na k plus 1.

Wheel.lasts Wheel.lean 71

Ang stop counter na ito ay gumagawa ng buong talaan ng eksaktong k dark slots na sinusundan ng oo magpakailanman.

Wheel.hold\_size Wheel.lean 78

Ang pagsisimula sa zero at paghinto sa dulo ay tumatagal lamang ng k plus 2 estado para sa buong landas.

Wheel.attainable Wheel.lean 81

Sa hindi bababa sa isang madilim na puwang, mayroong isang halimbawa ng permanenteng pagbawi nang eksakto kapag pinapayagan natin ang hindi bababa sa k plus 2 na estado.

Wheel.twin Wheel.lean 88

Ang dial at ang stop counter ay sumasang-ayon sa bawat slot hanggang sa katapusan ng mga obserbasyon. Sa susunod na puwang, ang isa'y nagdilim at ang isa'y nananatiling nakaliwanag.

Wheel.threshold Wheel.lean 104

Sa isang limitasyon ng apat na estado, oo sa mga araw na tatlo at apat na bumagsak ng maikli. Ang pagkakita ng oo sa pamamagitan ng araw na lima ay sapat na.

Mga pahina · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[Susunod · 81](book-3-3.md#81)

[Gabay sa pagbabasa](README.md) · [Sabay tayong magbasa (5)](lessons.md) · [Mga talata sa Bibliya (66)](scripture.md) · [Mga tanong sa Bibliya (265)](questions.md) · [Mga palagay (144)](premises.md) · [Mga konklusyon (49)](claims.md)
