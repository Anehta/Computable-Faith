# Credo · 2 · Dari kewujudan kepada Kristus? · 41–72

[Panduan membaca](README.md) · [Baca bersama-sama (5)](lessons.md) · [Bahagian-bahagian Bible (66)](scripture.md) · [Soalan-soalan Alkitab (265)](questions.md) · [Apa yang kita anggap (144)](premises.md) · [Apa yang boleh kita simpulkan (49)](claims.md)

Bahasa Melayu · [English](../en/book-2-2.md) · [简体中文](../zh-Hans/book-2-2.md) · [Indeks Bahasa](../../LANGUAGES.md)

> Teks ini diterjemahkan oleh komputer dan mungkin mengandungi kesilapan. Bandingkan terjemahan ini dengan yang asal sebelum anda mengajar daripadanya. Teks Bahasa Inggeris muncul di mana terjemahan hilang.

Edisi bacaan ini mengikut nombor halaman asal. Periksa halaman asal untuk diagram, formula dan eksperimen.

Halaman · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72)

## 41

**Bagaimana kita boleh katakan "sekurang-kurangnya sebanyak ini"?**

Pertama pastikan kita boleh mengira jumlah objek yang diperlukan. Kemudian gabungkan soalan-soalan kecil ke dalam jadual jawapan mengikut nombor.

Equality.fill\_depth Spectrum.lean 43

Meminta secara berturut-turut untuk objek yang lebih jelas menambah bilangan kuantifikator terbungkus yang sama.

Equality.makes\_space Spectrum.lean 50

Sebaik sahaja kita menemui sejumlah objek yang berbeza, tiada senarai yang lebih pendek dapat memuat semua.

Equality.fill\_correct Spectrum.lean 64

Memandangkan beberapa objek yang berbeza di tangan, kita boleh mencari jumlah yang diperlukan yang segar tepat apabila kapasiti keseluruhan mencukupi.

Equality.atLeast\_correct Spectrum.lean 85

Ayat yang kita tulis untuk "sekurang-kurangnya banyak ini" benar-benar menyatakan had bawah pada kiraan.

Equality.capacity Spectrum.lean 88

Bilik dengan jumlah tempat duduk yang tetap boleh menempatkan sekumpulan tepat apabila orang tidak lebih banyak daripada tempat duduk.

Equality.sharp Spectrum.lean 98

Untuk menguji sama ada terdapat sekurang-kurangnya satu objek lagi, berhenti satu pendek memberikan jawapan yang salah. Secara umum kita tidak boleh menurunkan batas pada cek.

Equality.word\_ok Spectrum.lean 109

Menulis program ya atau tidak sebagai ayat logik mengekalkan jawapannya.

Equality.yes\_branch Spectrum.lean 112

Apabila keadaan berlaku, kita hanya memerlukan jawapan pertama dari dua jawapan.

Equality.no\_branch Spectrum.lean 117

Apabila keadaan gagal, kita hanya perlu jawapan kedua.

## 42

**Soalan-soalan apa yang melebihi bahasa itu sendiri?**

Kita hanya menggunakan logik peringkat pertama, kesamaan dan pembolehubah tanpa makna lanjut. Menambah nama, warna atau hubungan memerlukan kajian baru.

Equality.profile\_correct Spectrum.lean 126

Ubah jawapan untuk setiap kiraan menjadi satu siri soalan. Untuk setiap kiraan melebihi had yang dipilih, gunakan jawapan terakhir lagi.

Equality.profile\_depth Spectrum.lean 140

Soalan mengenai kiraan kekal dalam had yang dipilih pada bersarang.

Equality.sizes\_only Spectrum.lean 153

Dalam bahasa dengan kesamaan sahaja, setiap ayat tanpa pembolehubah terbuka boleh digantikan dengan gabungan ambang pada kiraan. Ini berfungsi dalam domain terhingga dan tak terhingga.

Equality.spectra Spectrum.lean 165

Senaraikan nilai kebenaran untuk setiap saiz bermula pada sifar. Kalimat yang hanya menggunakan kesamaan menyatakan senarai yang akhirnya berhenti berubah.

Equality.formula\_fixed Spectrum.lean 189

Dengan hanya satu tempat yang tersisa untuk mengenal pasti objek dan tiada nama tambahan atau hubungan, penamaan semula segala-galanya mengekalkan penghakiman.

Equality. formulas\_cannot\_name Spectrum.lean 193

Jika formula jenis ini memilih tepat satu objek, tidak boleh ada dua objek yang berbeza untuk bermula.

Equality.no\_parity Spectrum.lean 197

Tiada satu ayat yang hanya menggunakan persamaan boleh menguji sama ada saiznya adalah genap untuk setiap saiz positif yang terhingga.

Equality.nat\_room Spectrum.lean 205

Walau berapa banyak tempat yang kita tentukan, terdapat cukup bilangan asli yang berbeza untuk mengisi mereka.

Equality.no\_finiteness Spectrum.lean 209

Sebarang ayat yang menggunakan kesamaan sahaja yang berlaku dalam setiap domain tak kosong yang terhingga juga berlaku dalam domain tak terhingga semua nombor asli.

## 43

**Berada di sini dan di mana-mana**

Keperluan sentiasa berkaitan dengan kemungkinan yang kita terima. Menemui sesuatu di sini tidak memberi kita hak untuk menganggap setiap kes adalah bukan kosong.

Possibility.unavoidable Possibility.lean 21

Apabila setiap perkara mesti datang dengan segala yang diperlukan, kes itu tidak kosong apabila sumber umum hadir.

Possibility.necessary\_iff Possibility.lean 25

Apabila semua pergantungan dihormati, sumber biasa hadir dalam setiap kes tepat apabila setiap kes tidak kosong.

Possibility. one\_necessary\_source Possibility.lean 30

Gabungkan tiga peraturan untuk sumber yang sama dengan dua syarat pada setiap dunia. Setiap dunia adalah nonempty dan mengandungi apa sahaja yang ahli-ahli yang diperlukan. Maka satu sumber yang unik hadir di mana-mana.

Possibility. path\_characterization Possibility.lean 42

Setiap senarai yang menghormati ketergantungan dan termasuk A mesti termasuk B tepat apabila kita boleh mengikuti ketergantungan dari A ke B.

Possibility. robust\_necessity Possibility.lean 46

Di antara semua senarai yang tidak kosong yang menghormati ketergantungan, sumber biasa sahaja yang diperlukan untuk setiap senarai.

Possibility. no\_modal\_shortcut Possibility.lean 59

Walaupun ada sesuatu di sini dan sumber unik dalam rajah, membenarkan satu senarai kosong mengecualikan apa-apa yang hadir di mana-mana.

Possibility.shifting Possibility.lean 69

A dan B bergilir. Seseorang sentiasa hadir, namun tidak ada yang hadir setiap masa.

Possibility. common\_by\_omission Possibility.lean 82

Katakan tiada senarai kosong, kita boleh menggabungkan ketiadaan dari mana-mana dua senarai, dan satu senarai adalah terhingga. Sekurang-kurangnya satu orang tidak pernah tidak hadir.

Possibility.endless\_loss Possibility.lean 106

Teruskan menaikkan titik permulaan senarai nombor bulat. Setiap senarai tidak kosong dan kita boleh terus menyempitkannya. Akhirnya setiap nombor bulat jatuh keluar.

Possibility. indistinguishable\_doubles Possibility.lean 114

Dua orang boleh selalu muncul bersama walaupun semua peraturan berlaku. Kehadiran yang berterusan sahaja meninggalkan keunikan terbuka.

## 44

**Jika orang hadir bersama-sama, mengapa jumlah mereka masih tidak pasti?**

Memperkecil senarai sejauh mungkin hanya menunjukkan bahawa semua orang yang ditinggalkan sentiasa hadir. Kita masih perlu bertanya sama ada ada dua boleh diceritakan berasingan.

Presence.minimum Presence.lean 23

Jika kita boleh menggabungkan ketiadaan dan mempunyai satu senarai yang terhad, beberapa senarai mengandungi tepat orang yang sentiasa hadir.

Presence.iff\_minimum Presence.lean 49

Memandangkan satu senarai yang terhingga, kita boleh menggabungkan mana-mana dua set ketiadaan tepat apabila senarai wujud yang mengandungi semua dan hanya orang yang sentiasa hadir.

Presence.unique\_pattern Presence.lean 55

Syarat-syarat dalam senarai memastikan sekurang-kurangnya satu orang sentiasa hadir. Semua orang seperti itu mempunyai satu corak penampilan.

Presence.unique\_bearer Presence.lean 61

Memerlukan senarai yang memisahkan setiap pasangan orang yang berbeza memberi kita jaminan lebih lanjut bahawa hanya satu orang yang selalu hadir.

Presence.joint\_room Presence.lean 72

Dalam contoh di mana satu orang adalah pilihan dan semua orang lain sentiasa hadir, kita boleh mengekalkan ketiadaan dari dua senarai sekaligus.

Presence.necessary\_room Presence.lean 80

Dalam contoh ini semua orang kecuali orang pilihan sentiasa hadir.

Presence.mem\_enum Presence.lean 92

Senarai nombor yang kita hasilkan sebenarnya termasuk setiap nombor dalam julat yang ditentukan.

Presence.any\_size Presence.lean 103

Mana-mana nombor bulat positif boleh menjadi bilangan tepat orang yang sentiasa hadir. Walaupun senarai berbeza, orang-orang itu boleh berkongsi satu corak penampilan.

## 45

**Bagaimana pergantungan individu membentuk laluan?**

Di sini kita mengikuti anak panah dari hasil kembali ke keadaan. Menamatkan setiap laluan, menyambung semula cawangan dan menghubungkan rajah masing-masing menangani masalah yang berbeza.

Path.one Dependence.lean 20

Satu pergantungan langsung adalah sudah satu laluan pergantungan.

Path.append Dependence.lean 22

Jika anda boleh mencapai A dan kemudian pergi dari A ke B, menggabungkan dua laluan membawa anda ke B.

Path.along Dependence.lean 27

Harta yang dipelihara di sepanjang setiap tepi dipelihara sepanjang jalan ke hujung lain dari mana-mana laluan yang terhad.

Ground.pinned Dependence.lean 56

Menelusuri kembali dari titik tanpa prasyarat membawa kita hanya ke titik itu sendiri.

Ground.bound Dependence.lean 61

Jika setiap pencarian ke belakang berakhir, kita boleh mendapatkan dari mana-mana titik untuk satu tanpa prasyarat lebih lanjut.

Ground.normal Dependence.lean 72

Jika setiap pencarian ke belakang berakhir dan setiap garpu boleh bersatu semula, kita hanya mencapai satu titik permulaan akhir dari tempat yang diberikan.

Ground.transport Dependence.lean 90

Jika setiap pencarian ke belakang berakhir dan cawangan boleh bersatu semula, dua titik yang disambungkan apabila kita mengabaikan arah anak panah membawa kembali ke titik permulaan yang sama.

Ground.one\_source Dependence.lean 100

Rangkaian yang tidak kosong, penamatan setiap carian ke belakang, cawangan yang boleh bergabung semula dan rajah yang disambungkan bersama menjamin sumber umum yang unik.

Forks.without\_contact Forks.lean 11

Simpan pengakhiran dan peraturan untuk garpu tetapi biarkan dua titik terpencil. Kita boleh kehilangan sumber yang sama.

Forks.without\_join Forks.lean 28

Simpan hubungan dan penamatan tetapi biarkan satu perkara bergantung pada dua keadaan yang tidak berkaitan. Sekali lagi kita boleh kehilangan sumber yang sama.

## 46

**Adakah mempunyai sumber mengecualikan mengesan kembali selamanya?**

Mampu mencapai tempat yang sama akhirnya berbeza dengan mempunyai setiap jalan berakhir.

Ground.near\_forward Dependence.lean 106

Setiap laluan yang kita boleh ikuti sepanjang anak panah tetap terbuka selepas kita memadamkan arah.

Ground.near\_backward Dependence.lean 111

Hapus arahan dan kita juga boleh mengikuti laluan sepanjang anak panah terbalik.

Ground.conditions Dependence.lean 116

Dengan sumber yang sama tidak ada bahagian yang terpencil. Cabang setiap garpu boleh bertemu di sumber.

Ground.exact Dependence.lean 122

Dalam rangkaian yang tidak kosong di mana setiap carian ke belakang berakhir, mempunyai sumber umum yang unik adalah sama dengan disambungkan dengan setiap garpu yang dapat bergabung semula.

Ground.unique\_primitive Dependence.lean 126

Apabila kita mempunyai sumber yang sama tanpa prasyarat, tidak ada titik permulaan kedua yang bebas dalam rajah.

Ground.rank Dependence.lean 129

Jika tahap yang ditandai dengan nombor asli secara ketat menurun dengan setiap langkah ke belakang, pencarian mesti berakhir.

Forks.without\_stop Forks.lean 51

Setiap nombor bergantung pada yang lebih besar. Diagram ini berhubung dan cawangan boleh bertemu, namun kita tidak pernah mencapai titik permulaan.

Forks. termination\_not\_required Forks.lean 76

Pada setiap langkah kita boleh pergi terus ke sifar atau terus pergi ke nombor yang lebih besar. Masih ada sumber yang unik, namun beberapa jalan tidak pernah berakhir.

## 47

**Apa yang boleh kita pelajari dari rekod-rekod itu?**

Untuk dapat mencari jawapan hanya memerlukan surat. Ia meninggalkan terbuka sama ada sesiapa telah belajar untuk menggunakannya atau boleh mengawal hasilnya.

Info.readable\_iff Information.lean 35

Kita boleh mencari jawapan dari isyarat sahaja tepat apabila jawapannya sama dalam mana-mana dua situasi yang memberikan isyarat itu.

Info.complete\_iff Information.lean 45

Isyarat menjawab setiap soalan ya atau tidak mengenai percubaan jika dan hanya jika percubaan yang berbeza selalu memberikan isyarat yang berbeza.

Info.propagate Information.lean 54

Katakan ada satu sumber yang sama, setiap pencarian ke belakang berakhir dan input menentukan hasil hilir. Rekod yang sama pada sumber kemudian memberikan rekod yang sama di seluruh rangkaian.

Info.source\_criterion Information.lean 63

Dalam rangkaian deterministik ini sumber boleh membezakan semua percubaan dengan tepat apabila rekod seluruh rangkaian bersama-sama dapat membezakan mereka.

Info.first\_difference Information.lean 71

Jika rangkaian berubah dan input menentukan hasil hilir, hanya sumber yang boleh berubah manakala semua input langsungnya tetap tetap.

Info.frozen Information.lean 83

Apabila input menentukan hasil hilir dan setiap pencarian ke belakang berakhir, menetapkan sumber biasa menetapkan keseluruhan rangkaian.

Info.powers Information.lean 87

Jika isyarat membezakan setiap kes, dapat menetapkannya kepada sebarang nilai yang mungkin sama dengan dapat merealisasikan apa-apa deskripsi yang boleh dicapai dari kes.

Info.signal\_not\_control Information.lean 96

Paparan yang sama membezakan dua situasi. Satu pengawal boleh memilih kedua-duanya dan yang lain boleh memilih satu sahaja. Melihat perbezaan tidak memberi jaminan kawalan.

Info.internal\_limit Information.lean 106

Jika setiap negeri boleh mengkodkan hanya satu soalan, sekurang-kurangnya satu soalan ya atau tidak mengenai negeri akan hilang dari senarai.

Info.two\_laws Information.lean 118

Dua titik dengan satu kebergantungan satu arah memenuhi ketiga-tiga syarat. Jalan berakhir, cawangan boleh bersatu semula dan rajah disambungkan.

Info.need\_local\_law Information.lean 129

Biarkan titik hilir berubah dengan sendirinya. Sumber boleh tetap tetap sementara rekod gabungan masih memberitahu dua kes yang berbeza.

## 48

**Bagaimana kita boleh menghubungkan dua nama?**

Pertama memerlukan petunjuk yang konsisten. Baca setiap pautan orang yang sama ke arah mana-mana dan ikuti pautan satu demi satu sepanjang rantaian.

Names.rev Names.lean 25

Jika rantaian petunjuk orang yang sama membawa dari A ke B, ia juga membawa dari B ke A.

Names.trans Names.lean 30

Jika bukti menghubungkan A dengan B sebagai orang yang sama, dan juga menghubungkan B dengan C dengan cara itu, ia menghubungkan A dengan C.

Names.same Names.lean 32

Jika setiap petunjuk orang yang sama boleh dipercayai, rantaian petunjuk ini masih mengenal pasti satu orang.

Names.conflict Names.lean 40

Jika rekod yang boleh dipercayai mengatakan nama dari dua kumpulan yang berbeza merujuk kepada orang yang berbeza, orang-orang dalam kumpulan itu mestilah berbeza.

Names.card Names.lean 48

Dua nama dihubungkan oleh pautan orang yang sama tepat apabila senarai nama yang dapat dicapai dari masing-masing adalah sama.

Names.faithful Names.lean 55

Tanpa konflik, kita boleh menetapkan orang yang berbeza untuk setiap kumpulan nama yang berkaitan dan memenuhi semua petunjuk.

Names.consistent Names.lean 59

Menugaskan semua nama kepada orang adalah mungkin tepat apabila tiada pasangan secara eksplisit dipanggil berbeza juga dihubungkan oleh pautan orang yang sama.

Names.equality Names.lean 65

Dengan petunjuk yang konsisten dan tiada had pada bilangan orang, dua nama mesti merujuk kepada orang yang sama hanya jika rantaian petunjuk orang yang sama menghubungkan mereka.

## 49

**Bila kita boleh menolak orang lain?**

Bolehkah kita menggabungkan dua nama? Bandingkan soalan yang sama dalam rangkaian. Jika semua orang perlu melalui satu orang, adakah itu mengecualikan pasukan yang lain yang berjaya?

Names.fuse Names.lean 71

Apabila kita menggantikan nombor B dengan A, kedua-duanya mempunyai nombor yang sama.

Names.changed Names.lean 73

Apabila kita menggabungkan dua kumpulan nombor, setiap nombor yang berbeza sebelum ini yang menjadi sama mesti datang dari kedua-dua kumpulan itu.

Names.can\_merge Names.lean 82

Jika tiada petunjuk yang mengatakan bahawa kedua-dua kumpulan menamakan orang yang berbeza, memperlakukan mereka sebagai satu orang masih sesuai dengan setiap keadaan yang diketahui.

Names.inequality Names.lean 92

Dengan petunjuk yang konsisten, dua nama mesti merujuk kepada orang yang berbeza jika dan hanya jika sekurang-kurangnya satu petunjuk antara dua kumpulan mengatakan orang-orang itu berbeza.

Names.undecided Names.lean 98

Tanpa rantai orang yang sama atau bukti orang yang berbeza, kita boleh mengatur satu kes dengan satu orang dan yang lain dengan dua orang.

Names.elimination Names.lean 104

Jika senarai itu benar-benar termasuk semua orang dan kita telah menolak semua calon lain, kita boleh mengenal pasti yang tinggal.

Network.aligns Network.lean 10

Dalam rangkaian ujian, orang yang memutuskan sama ada pasukan meliputi semua laluan adalah orang yang setiap laluan ke terminal awam mesti melalui.

Network.one Network.lean 24

Tandakan kedua-dua terminal sebagai orang juga. Masih ada satu orang yang perlu dilalui oleh semua orang.

Network.both\_teams Network.lean 36

Satu orang sahaja boleh menampung semua laluan. Yang lain juga boleh berjaya dengan meliputi kedua-dua terminal.

Network.weaker Network.lean 44

Walaupun hanya ada satu orang di setiap laluan, kedua-dua pasukan dalam satu bahagian boleh berjaya. Kedua-dua keperluan berbeza dalam kekuatan.

## 50

**Titik mana yang mesti dilalui setiap laluan?**

Tentukan titik mana yang boleh kita gunakan di sepanjang jalan. Jika jalan melalui rantau itu wujud, kita boleh mengkaji mana titik yang diperlukan setiap laluan.

Route.start Routes.lean 19

Kawasan yang membolehkan laluan lengkap mesti termasuk titik permulaan.

Route.last Routes.lean 24

Wilayah yang membolehkan laluan lengkap juga mesti merangkumi destinasi.

Route.relax Routes.lean 29

Luaskan kawasan ini dan setiap laluan yang dibuka sebelum ini akan tetap terbuka.

Route.prepend Routes.lean 34

Tambah satu langkah di bahagian depan dan sertakan titik permulaan baru di rantau ini untuk membuat laluan yang lebih lama.

Route.append Routes.lean 38

Dua laluan yang bertemu hujung ke hujung di rantau yang sama juga membentuk jalan di rantau itu.

Route.plain Routes.lean 43

Lepaskan sekatan pada titik-titik di sepanjang jalan dan setiap laluan yang dibuka sebelumnya tetap terbuka.

Route.paths Routes.lean 48

Jika jalan itu wujud, kita boleh mengikutinya bila setiap titik dibenarkan.

Route.tails Routes.lean 53

Dari setiap titik sepanjang laluan yang dibenarkan kita boleh terus ke destinasi asalnya.

Route.trim Routes.lean 58

Menghapuskan titik-titik yang tidak dapat dicapai dari tempat permulaan sebelumnya mengekalkan bahagian laluan ini melalui titik permulaan semasa.

RouteOrder.closed Routes.lean 71

Jika mengesan kembali satu langkah pada satu masa mesti berakhir, mengesan kembali sekurang-kurangnya satu langkah pada satu masa tidak boleh terus selamanya sama ada.

RouteOrder.lower\_of\_ne Routes.lean 80

Untuk pergi dari A ke titik B yang berbeza memerlukan sekurang-kurangnya satu langkah.

RouteOrder.no\_loop Routes.lean 85

Jika setiap pencarian ke belakang berakhir, tiada bilangan langkah positif yang boleh membawa kita kembali ke tempat yang sama.

## 51

**Dalam apa urutan kita perlu melalui titik-titik itu?**

Melacak mesej dari penerima kembali ke sumber. Jika setiap laluan kembali dari B melalui C, maka C adalah lebih dekat kepada sumber daripada B atau B sendiri.

RouteOrder.antisym Routes.lean 89

Anggaplah setiap pencarian ke belakang mesti berhenti. Jika kita boleh mengesan A kembali ke B dan B kembali ke A, mereka mesti berada di kedudukan yang sama.

RouteOrder.minimal Routes.lean 95

Apabila setiap carian ke belakang berakhir, mana-mana set calon titik yang tidak kosong mempunyai sekurang-kurangnya satu dari mana kita boleh mengesan kembali kepada calon lain.

RouteOrder.self Routes.lean 108

Setiap laluan bermula pada satu titik termasuk titik itu.

RouteOrder.endpt Routes.lean 109

Semua laluan ke destinasi tertentu termasuk destinasi itu.

RouteOrder.transfer Routes.lean 111

Jika titik yang diperlukan adalah berbeza dari titik permulaan, ia tetap tidak dapat dielakkan selepas mana-mana langkah pertama.

RouteOrder.below Routes.lean 114

Jika kita boleh mencapai sumber, kita juga boleh mencapai setiap titik yang terletak di semua jalan untuk itu.

RouteOrder.comesAfter Routes.lean 117

Setiap laluan ke sumber melalui A. Setiap laluan dari A ke sumber melalui B. Jadi laluan asal mesti melalui B juga.

RouteOrder.if\_children Routes.lean 120

Sebelum kita sampai ke sumber, jika titik tidak dapat dielakkan selepas setiap langkah pertama yang mungkin, ia sudah tidak dapat dielakkan.

RouteOrder.compare Routes.lean 127

Titik-titik di setiap laluan dari tempat tertentu ke sumber mempunyai perintah. Sekurang-kurangnya satu daripada dua terletak di setiap laluan dari yang lain ke sumber.

RouteOrder.nearest Routes.lean 142

Dari mana-mana kumpulan yang tidak kosong dari titik-titik yang tidak dapat dielakkan yang dikongsi kita boleh memilih yang paling dekat dengan sumber. Semua yang lain mesti melalui itu untuk mencapai sumber.

## 52

**Bilakah pertemuan berpasangan menunjukkan bahawa satu orang hadir sepanjang?**

Kira hanya kedudukan yang terlebih dahulu ditandai sebagai manusia. Dua laluan boleh melalui mesin yang sama tanpa melalui seorang pun pengendali yang sama.

Bottleneck.flip Bottleneck.lean 25

Jika laluan dari A dan B berkongsi titik yang tidak dapat dielakkan, menukar A dan B mengekalkan fakta itu.

Bottleneck.backwards Bottleneck.lean 29

Jika tanda pada dua laluan tidak bertindih, menukar laluan meninggalkan mereka tidak bersambung.

Bottleneck.consolidate Bottleneck.lean 35

Anggaplah setiap langkah ke belakang yang mungkin di sisi ini berkongsi orang yang tidak dapat dielakkan dengan pihak lain. Kita boleh cari satu orang yang kedua-dua pihak mesti sudah melalui.

Bottleneck.advance Bottleneck.lean 48

Jika kedua-dua pihak tidak mempunyai orang yang tidak dapat dielakkan, pihak yang masih kurang sumber boleh mengambil sekurang-kurangnya satu langkah ke belakang dan menyimpan harta itu.

Bottleneck.lift Bottleneck.lean 55

Katakanlah dua laluan berkongsi tiada orang. Jika titik yang kita mahu menambah berkongsi tiada orang dengan laluan lain, kita boleh dengan selamat menambah langkah itu.

Bottleneck.base Bottleneck.lean 63

Apabila satu hujung sudah menjadi sumber dan kedua-dua pihak tidak berkongsi orang yang tidak dapat dielakkan, kita boleh secara langsung memilih dua laluan yang tidak berkongsi orang.

Bottleneck.disjoint\_routes Bottleneck.lean 70

Jika setiap pencarian ke belakang berakhir, dua pihak tanpa orang yang tidak dapat dielakkan mempunyai laluan lengkap yang tidak berkongsi orang sama sekali.

Bottleneck.pair\_iff Bottleneck.lean 92

Setiap pasangan laluan yang dilacak dari kedua-dua penerima berkongsi seseorang tepat apabila ada satu orang kedua-dua pihak tidak boleh mengelakkan.

Bottleneck.common Bottleneck.lean 113

Memandangkan sumber dan penerima, anggap setiap pencarian ke belakang berakhir dan setiap pasangan laluan lengkap berkongsi seseorang. Antara orang-orang di setiap laluan, tepat satu adalah yang paling dekat dengan sumber.

Bottleneck.from\_gate Bottleneck.lean 130

Jika satu orang berada di setiap laluan, mana-mana dua laluan tentu akan bertemu orang itu.

Bottleneck.criterion Bottleneck.lean 133

Di bawah keadaan rangkaian kami, menguji sama ada setiap pasangan laluan berkongsi orang adalah sama dengan menguji untuk utusan biasa yang unik yang paling dekat dengan sumber.

Bottleneck.failure Bottleneck.lean 139

Jika tiada orang di setiap laluan melalui rangkaian, kita boleh memilih dua laluan yang tidak berkongsi orang.

## 53

**Menelusuri perbezaan dalam apa yang kita terima kembali kepada pengirim**

Letakkan semua mesej penerima bersama. Jika input menentukan output, perbezaan dalam output membawa kembali kepada perbezaan di hulu.

Transmission.trace\_change Transmission.lean 22

Dalam rangkaian di mana input menentukan hasil hilir, rekod yang berbeza di penerima membolehkan kita mengesan jalan perbezaan sepanjang jalan kembali ke sumber.

Transmission. carries\_difference Transmission.lean 40

Jika rekod kebawah membezakan dua percubaan, rekod di setiap pos yang tidak dapat dielakkan mesti membezakan mereka juga.

Transmission.clarity Transmission.lean 46

Jika rekod yang diterima membezakan semua kes, rekod di mana-mana pos yang biasa untuk setiap laluan juga membezakan mereka semua.

Transmission.source\_clear Transmission.lean 54

Jika rekod yang diterima membezakan semua kes, rekod di sumber juga membezakan mereka semua.

Transmission.read\_together Transmission.lean 58

Di bawah keadaan ini sumber dan pos yang dikongsi boleh menjawab soalan ya atau tidak yang sama mengenai percubaan dari rekod mereka.

Transmission.source Transmission.lean 91

Di bawah keadaan rangkaian penuh terdapat satu sumber umum yang unik. Ia hadir dalam setiap kes dan rekodnya membezakan semua perbicaraan.

Transmission.channel Transmission.lean 97

Untuk sumber seperti itu ada tepat satu pos manusia yang paling dekat dengan setiap laluan. Ia menduduki tempat yang berbeza dari sumber dan membezakan hanya sebagai banyak percubaan.

Transmission.combined Transmission.lean 104

Membawa kedua-dua hujah ke dalam satu rangkaian mengenal pasti kedua-dua sumber biasa yang unik dan pos bersama yang paling dekat dengannya.

Transmission.no\_visibility Transmission.lean 111

Jika rekod hilir gagal membezakan semua percubaan, kita boleh memberikan contoh di mana sumber membezakan percubaan yang tidak dapat dielakkan oleh pos.

## 54

**Menggabungkan senarai dari banyak orang**

Mulakan dengan kaedah matematik umum. Tambah satu orang pada satu masa dan biarkan rantaian senarai bersarang digabungkan.

Chain.le\_self Chain.lean 26

Semua orang dalam senarai adalah milik senarai itu.

Chain.antisym Chain.lean 28

Jika setiap dua senarai mengandungi yang lain, mereka menyenaraikan orang yang sama.

Chain.trans Chain.lean 31

Semua orang dalam senarai A ada dalam senarai B. Semua orang dalam senarai B ada dalam senarai C. Jadi semua orang dalam senarai A ada di senarai C.

Chain.member Chain.lean 34

Gabungkan orang dari beberapa senarai dan setiap senarai asal terkandung dalam gabungan.

Chain.extend Chain.lean 50

Menambah orang yang dipilih akan mengekalkan semua orang yang sudah ada dalam senarai.

Chain.compareWith Chain.lean 52

Bandingkan mana-mana peringkat dengan peringkat yang memenuhi peraturan untuk menambah satu orang pada satu masa. Tahap lain sama ada sesuai di dalamnya atau sudah mengandungi langkah seterusnya.

Chain.tight Chain.lean 72

Setiap peringkat yang kita bina sesuai dengan peraturan untuk menambah satu orang pada satu masa.

Chain.tower Chain.lean 102

Senarai yang ditanam dengan cara yang ditentukan boleh dibandingkan. Dari dua, satu mesti mengandungi yang lain.

Chain.top Chain.lean 108

Pilih seseorang yang baru apabila ada yang hilang dan membenarkan senarai bersarang digabungkan. Kita boleh memasukkan semua orang.

Chain.induction Chain.lean 120

Katakanlah sifat memegang untuk senarai kosong, bertahan menambah mana-mana orang dan bertahan menggabungkan senarai bersarang. Jadi ia berlaku untuk senarai semua orang.

## 55

**Berapa banyak tiga peraturan mengundi menyiratkan bersama-sama?**

Lebih banyak undi ya tidak boleh menyakiti. Mengubah setiap undi akan mengubah keputusan. Mengira baris pertama dan lajur pertama memberikan jawapan yang sama pada setiap jadual persegi.

Selection.endpoints Selection.lean 31

Jika lebih banyak undi ya tidak boleh menyakiti dan membalikkan semua undi membalikkan hasil, penolakan sebulat suara kalah dan kelulusan sebulat suara menang.

Selection.exclusive Selection.lean 36

Di bawah kedua-dua peraturan ini, dua pasukan yang tidak mempunyai ahli bersama tidak boleh membawa cadangan itu sendiri.

Selection.no\_split Selection.lean 40

Apabila ketiga-tiga peraturan pengundian berlaku, dua pasukan yang kalah secara berasingan juga kalah bersama.

Selection.chain\_limit Selection.lean 68

Ambil rantai pasukan yang kalah berselang dari mana-mana panjang. Ketiga-tiga peraturan itu menjamin bahawa walaupun pasukan gabungan kalah.

Selection.single Selection.lean 86

Walaupun dengan jumlah pengundi yang tidak terhingga, tiga peraturan memastikan bahawa seseorang boleh membawa cadangan dengan satu undi.

Selection.individual Selection.lean 95

Anggaplah lebih banyak undi ya tidak boleh menyakiti dan membalikkan setiap undi membalikkan hasilnya. Jika seseorang boleh menang sendirian, cadangan itu mesti kalah tanpa orang itu.

Selection.identity Selection.lean 106

Jika hasil setiap undi selalu sepadan dengan undi A dan undi B, A dan B mestilah orang yang sama.

Selection.exactly\_one Selection.lean 109

Bersama-sama tiga peraturan memberikan undi yang menentukan unik. Hasilnya sentiasa sepadan dengan jawapan orang itu.

Selection.point\_laws Selection.lean 114

Memilih satu pengundi yang menentukan terlebih dahulu dan mengambil jawapan orang itu sebagai hasilnya benar-benar memenuhi ketiga-tiga peraturan.

Selection.as\_point Selection.lean 117

Jika peraturan bersetuju dengan satu orang undi dalam setiap undi, ia adalah fungsi yang sama seperti membaca undi itu secara langsung.

Selection.characterization Selection.lean 122

Ketiga-tiga syarat pengundian bersama-sama adalah sama dengan mempunyai tepat satu pengundi yang undi sentiasa menentukan hasilnya.

Selection.no\_anonymous Selection.lean 132

Dengan dua orang yang berbeza, kita tidak boleh menjaga ketiga-tiga syarat dan juga menegaskan bahawa menukar dua undi tidak pernah mengubah hasilnya.

## 56

**Apa yang boleh berubah jika kita membuang satu peraturan?**

Periksa tiga syarat pada contoh kecil. Kemudian tanya secara berasingan tentang membantu semua orang bersama-sama dan membantu setiap orang secara individu.

Choices.more\_mono Choices.lean 19

Apabila majoriti tiga sudah meluluskan, satu lagi undi ya tidak boleh menyebabkan kerugian.

Choices.more\_dual Choices.lean 25

Balikkan ketiga-tiga undi dan hasil majoriti terbalik juga.

Choices.table\_result Choices.lean 33

Di meja persegi tiga orang yang sama, yang mengambil majoriti baris pertama menang dan mengambil majoriti lajur pertama kalah.

Choices.without\_exchange Choices.lean 36

Pengundian majoriti antara tiga memenuhi dua peraturan pertama. Tanpa peraturan baris dan lajur, satu orang tidak perlu memutuskan hasilnya.

Choices.without\_dual Choices.lean 46

Biar satu undi ya cukup. Lebih banyak undi ya tidak boleh menyakiti dan baris dan lajur bersetuju, tetapi membalikkan semua undi mungkin mengekalkan keputusan yang tidak berubah. Tiada pengundi yang perlu memutuskan.

Choices.without\_mono Choices.lean 62

Sentiasa ambil yang bertentangan dengan undi tertentu. Ini menghormati pembalikan dan urutan pengiraan, namun lebih banyak undi ya boleh menyakiti. Peraturan tidak meniru undi sesiapa.

Choices.common Choices.lean 82

Katakan kejayaan untuk semua orang bersama-sama mengikuti tiga peraturan dan tiada penerima manfaat individu mempunyai dua pasukan yang berjaya yang tidak bersambung. Satu dan orang yang sama kemudian memutuskan kejayaan untuk setiap penerima manfaat.

Choices. joint\_can\_hide\_backups Choices.lean 99

Walaupun kejayaan semua orang bergantung kepada satu orang, seorang penerima manfaat tertentu mungkin mempunyai pembantu lain. Semak "semua orang bersama-sama" dan "masing-masing individu" secara berasingan.

## 57

**Siapa yang kita jumpa di setiap jalan?**

Pasukan berjaya apabila setiap laluan lengkap bertemu sekurang-kurangnya satu ahli pasukan.

Cuts.increasing Cuts.lean 23

Setelah satu pasukan meliputi semua laluan penularan, menambah orang menjaga setiap laluan dilindungi.

Cuts.presence Cuts.lean 28

Memandangkan penerima dan sumber yang boleh dicapai, seseorang boleh meliputi setiap laluan sendirian tepat apabila orang itu berada di setiap laluan.

Cuts.all\_or\_none Cuts.lean 40

Jika satu pasukan gagal, orang yang tinggal mesti berjaya. Keadaan ini sama dengan memerlukan setiap pasangan laluan untuk berkongsi seseorang.

Cuts.sole Cuts.lean 61

Semua orang kecuali orang tertentu gagal walaupun bersama-sama tepat apabila ada laluan yang tidak bertemu dengan utusan lain.

Cuts.exact\_person Cuts.lean 76

Kejayaan sebuah pasukan hanya bergantung kepada sama ada seseorang menyertai tepat apabila setiap laluan bertemu dengan orang itu dan sekurang-kurangnya satu laluan bertemu hanya dengan orang itu.

Cuts.dual\_point Cuts.lean 89

Dalam rangkaian dengan akar di mana mengesan ke belakang selalu berakhir, tepat satu pihak dari setiap bahagian berjaya jika dan hanya jika seseorang berada di setiap laluan dan merupakan satu-satunya orang di sekurang-kurangnya satu laluan.

Cuts.coincide Cuts.lean 103

Untuk peraturan ini mengenai laluan yang dilindungi, jika betul-betul satu pihak berjaya dalam setiap bahagian, ketiga-tiga syarat pengundian sudah berlaku.

Cuts.no\_second Cuts.lean 111

Jika satu pihak berjaya dalam setiap bahagian, dua orang yang berbeza tidak boleh masing-masing merangkumi semua laluan sahaja.

## 58

**Mampu membantu dan bersedia membantu**

Ada dua cara untuk menggunakan baucar. Pertama, jelaskan apa yang boleh dilakukan dan biayanya. Kemudian bandingkan pilihan di bawah cara penilaian yang berbeza.

Gift.singles Gift.lean 23

Jika nama tidak membuat perbezaan pada skor, mana-mana dua hasil yang memberi manfaat kepada hanya satu orang harus mempunyai skor yang sama.

Gift.strict\_iff Gift.lean 31

Katakan semua penerima tunggal kira sama dan membantu satu orang lagi sentiasa meningkatkan hasilnya. Alternatif yang lebih baik daripada membantu hanya satu orang apabila ia membantu sekurang-kurangnya dua orang.

Gift.capacity Gift.lean 57

Di bawah peraturan pengundian, jika setiap orang tidak mempunyai pasukan sandaran bebas, tepat satu peserta boleh membawa kejayaan kepada semua orang sahaja dan diperlukan oleh setiap pasukan yang berjaya.

Gift.outcome Gift.lean 74

Jika peserta utama boleh memberi manfaat kepada semua orang dan memilih untuk melepaskan bahagian mereka sendiri, orang lain yang mendapat manfaat.

Gift.offered Gift.lean 78

Di bawah anggapan tentang kebolehan dan skor, terdapat orang utama yang unik yang boleh memindahkan faedah mereka kepada orang lain. Hasilnya bertambah baik apabila sekurang-kurangnya dua orang lain mendapat manfaat.

Gift.still\_more Gift.lean 90

Memberi mata tambahan kepada seseorang masih boleh mengekalkan peraturan bahawa mengekalkan semua penerima semasa dan menambah satu lagi meningkatkan hasil.

Gift.reversal Gift.lean 101

Untuk dua kegunaan yang sama dari baucar, memberikan berat tambahan hanya kepada diri sendiri boleh membalikkan keutamaan sambil masih menghargai setiap penerima tambahan.

Roster.sample Roster.lean 10

Dengan objek yang cukup berbeza dalam senarai, kita boleh sepadan setiap nombor label yang diberikan kepada objek yang berbeza.

Roster.expand Roster.lean 25

Jika kita boleh sepadan setiap orang dalam A dengan orang yang berbeza dalam B, maka B mempunyai ruang untuk sekurang-kurangnya sebanyak orang sebagai A.

Roster.capacity\_of Roster.lean 29

Jika semua orang masuk ke dalam set terhingga tempat duduk berasingan, terdapat kiraan yang tepat. Kita boleh senaraikan orang sebanyak itu dan tidak lebih.

Roster.finite\_score Roster.lean 41

Untuk mana-mana populasi yang terhad ada cara penarafan yang mengabaikan nama dan ganjaran membantu satu orang lagi sambil mengekalkan semua penerima sebelumnya.

Roster.test\_case Roster.lean 81

Beri tiga orang pilihan yang sama untuk menebus baucar. Dua cara untuk menilai penerima tambahan masih boleh tidak bersetuju tentang melepaskan baucar.

## 59

**Masa mesej dan jangka hayat pengirimnya**

Dua percubaan mempunyai input awal yang sama dan jawapan kemudian yang berbeza. Pada pos yang tidak dapat dielakkan orang itu mesti bercakap secara peribadi semasa hidup.

History.view\_iff History.lean 54

Dua rekod bersetuju sehingga masa apabila mereka sepadan pada setiap masa pada atau sebelum masa itu.

History.causal History.lean 62

Jika input sehingga setiap kali menentukan hasil sehingga masa itu, keseluruhan sejarah input menentukan keseluruhan hasil.

History.lost\_signal History.lean 68

Di pos yang dikhaskan untuk orang yang hidup bercakap secara peribadi, tidak ada mesej keluar pada saat orang itu mati.

History.silent History.lean 74

Katakan rekod awal bersetuju, orang itu kekal mati sepanjang tempoh kemudian dan tiada siapa yang boleh menghantar mesej di tempat mereka. Rekod di pos masih bersetuju dalam kedua-dua percubaan.

History.living\_window History.lean 85

Jika input sebelumnya bersetuju tetapi jawapan baru berbeza, dan perbezaan itu mesti melalui jawatan di mana hanya orang yang hidup boleh bercakap secara peribadi, orang itu hidup sekurang-kurangnya satu saat di antara.

History.actual\_again History.lean 94

Hubungkan kematian yang disahkan dengan saat kemudian apabila orang yang sama masih hidup. Ini memberikan urutan hidup semula selepas kematian.

History.same\_bearer History.lean 101

Di bawah keadaan rangkaian penuh, anggap orang yang sama yang tidak dapat dielakkan benar-benar mati. Jawapan baru yang memenuhi syarat untuk ucapan peribadi menunjukkan bahawa orang itu hidup lagi dalam selang waktu yang diberikan.

History.next\_slot History.lean 110

Jika julat masa menyusut hanya untuk selang seterusnya, aktiviti yang dimaksudkan berlaku dalam selang itu.

History.fresh\_origin History.lean 117

Dalam rangkaian di mana titik hilir tidak boleh berubah tanpa sebab atau melihat masa depan, perbezaan dalam jawapan baru mesti mencerminkan perbezaan baru di sumber.

## 60

**Ujian jawapan yang dirakam dan langsung**

Terminal menyambung hanya satu tiang relay. Mengubah kabel mungkin meninggalkan output tidak berubah, jadi rekod sahaja boleh membawa kita untuk mengenal pasti orang yang salah sebagai tidak dapat dielakkan.

Relay.src Relay.lean 34

Dengan kabel dalam eksperimen relay, setiap titik membawa kembali kepada sumber yang sama yang bergantung pada titik lain.

Relay.graph Relay.lean 43

Kabel ini memenuhi tiga syarat. Mengesan hujung ke belakang, cawangan boleh bersatu semula dan keseluruhan rajah disambungkan.

Relay.gate Relay.lean 52

Pesuruh yang disambungkan ke terminal terletak pada setiap laluan lengkap.

Relay.short Relay.lean 63

Untuk setiap terminal kita boleh memberikan laluan lengkap dengan hanya tiga titik, terminal, orang yang disambungkan kepadanya dan sumber.

Relay.unique\_gate Relay.lean 69

Ikut laluan terpendek. Tiada utusan selain daripada yang disambungkan ke terminal boleh berada di setiap laluan.

Relay.first Relay.lean 77

Utusan ini adalah utusan biasa yang paling dekat dengan sumbernya.

Relay.signal Relay.lean 91

Hantar isyarat pada masa yang dipilih dan rekod isyarat membezakan dua nilai input.

Relay.echo Relay.lean 96

Jika penerimaan tidak boleh mendahului penghantaran dan dua log menghantar bersetuju sehingga masa yang diberikan, penghantaran yang tertunda tidak boleh membuat perbezaan yang lebih awal.

Relay.causalPast Relay.lean 106

Apabila mesej dihantar pada atau sebelum penerimaan, eksperimen relay ini tidak menggunakan input sebelum ia wujud.

Relay.laws Relay.lean 117

Jika menghantar sebelum penerimaan atau mereka berlaku bersama-sama, eksperimen relay memenuhi semua syarat rangkaian yang disenaraikan di sini.

## 61

**Bagaimana perbezaan waktu mempengaruhi penilaian kita?**

Gunakan selang 0 untuk kehidupan sebelum kematian dan selang 1 untuk kematian. Bandingkan penjelasan mesej yang diterima hanya dalam selang 2.

Relay.original Relay.lean 128

Sumber dalam eksperimen hadir dalam setiap kes dan rekodnya membezakan semua kes.

Relay.channel Relay.lean 131

Pos yang tidak dapat dielakkan menduduki titik yang berbeza dari sumber dan menyampaikan maklumat yang cukup untuk membezakan setiap kes.

Relay.chosen\_iff Relay.lean 135

Seseorang adalah perantara pertama yang tidak dapat dielakkan yang kita cari jika dan hanya jika sambungan itu benar-benar melalui orang itu.

Relay.timing Relay.lean 141

Dalam eksperimen ini, jawapan baru memerlukan penghantaran selepas penutup asal dan penerimaan oleh tarikh akhir baru. Syarat-syarat itu juga mencukupi.

Relay.involved Relay.lean 170

Setiap jawatan manusia memberikan outputnya pada masa yang sama. Oleh itu, untuk menuntut bahawa hanya orang yang hidup yang bercakap sama dengan menuntut semua orang ini hidup ketika mereka menghantar.

Cases.died Cases.lean 26

Pada kedua-dua kalendar orang yang kita pilih masih hidup lebih awal dan mati pada hari pertama.

Cases.recovered Cases.lean 30

Pada kalendar ini, penukaran untuk hidup semula kemudian menentukan sama ada orang yang dipilih hidup semula.

Cases.still Cases.lean 39

Dalam kalendar tanpa hidup kembali, orang itu tetap mati dari hari pertama dan seterusnya.

Cases.old Cases.lean 57

Rekod yang dibuat sebelum ini membolehkan orang itu hidup lagi atau kekal mati selama-lamanya. Kedua-dua kes sesuai dengan eksperimen.

Cases.newTrial Cases.lean 62

Alternatif di mana orang itu hidup semula dan memberikan jawapan baru pada masa itu juga memenuhi semua syarat.

Cases.late\_but\_old Cases.lean 67

Tiada kelewatan dalam menyampaikan rakaman terdahulu menjadikannya jawapan baru dalam erti kata rekod terdahulu yang sama diikuti dengan jawapan yang berbeza.

## 62

**Bagaimana skrip yang dipilih terlebih dahulu berfungsi?**

Hantar nombor pada permulaan. Sistem automatik menggunakannya untuk memilih jawapan. Pembinaan ini membenarkan sebarang jadual carian dan meninggalkan kelayakan dunia sebenar terbuka.

Archive.coding Archive.lean 38

Letakkan penanda format yang sama pada setiap rekod awam dan kita masih boleh memberitahu mana kandungan asal yang sama.

Archive.key\_read Archive.lean 42

Beri setiap percubaan nombor sendiri. Membacanya sekali akan membezakan antara ujian.

Archive.read Archive.lean 47

Jika rekod awam adalah berbeza untuk bermula dengan, menggunakan format penerbitan yang sama mengekalkan mereka berbeza.

Archive.key\_iff Archive.lean 51

Dalam pembinaan ini, dua percubaan yang berbeza boleh mempunyai sejarah yang sama di sumber atau pos utama hanya sebelum nombor dihantar.

Archive.causal\_iff Archive.lean 67

Kita boleh menerbitkan semua rekod tepat pada masanya tanpa menggunakan maklumat masa depan lebih awal tepat apabila ujian yang berbeza mempunyai hasil yang sama sebelum nombor itu tiba.

Archive.laws Archive.lean 89

Apabila percubaan mempunyai rekod yang berbeza dan tiada yang berbeza sebelum nombor tiba, sistem kami memenuhi setiap keperluan untuk rangkaian.

Archive.role Archive.lean 99

Sistem yang telah diatur sebelumnya masih mempunyai sumber umum yang sah dan pos yang tidak dapat dielakkan yang menyampaikan semua maklumat yang membezakan.

Archive.active Archive.lean 105

Selagi semua orang masih hidup ketika nombor itu diserahkan, penerbitan automatik kemudian menghormati peraturan bahawa orang hanya bercakap secara peribadi semasa masih hidup.

Archive.fresh\_iff Archive.lean 112

Dengan urutan masa yang betul, perbezaan baru muncul tepat apabila nombor keluar selepas penutup asal dan rekod awam berbeza dengan tarikh akhir baru.

## 63

**Berapa lama rekod awam kita perlukan?**

Tanpa had bebas pada bila skrip dipilih, kita boleh menyimpan setiap mesej awam sama dan masih memberikan hasil yang bertentangan untuk kehidupan.

Archive.recordable Archive.lean 147

Anggaplah setiap perbicaraan mempunyai rekod awam yang berbeza. Jika kita berikan nombor pada permulaan, kita boleh menghantar rekod yang tepat sama ada atau tidak orang itu kemudian kembali hidup.

Archive.no\_public\_test Archive.lean 155

Biarkan skrip dipilih terlebih dahulu dan catatan awam dari mana-mana panjang boleh muat dua kalendar yang bertentangan kehidupan. Kedua-dua lulus pemeriksaan rangkaian.

Archive.compatible\_live Archive.lean 163

Beberapa rekod yang berbeza hanya kemudian juga boleh datang dari seseorang yang telah kembali ke kehidupan dan jawapan di tempat. Ini memenuhi syarat untuk jawapan yang benar-benar baru.

Archive.remove\_duplicates Archive.lean 171

Perlakukan rekod awam yang sama sebagai output tunggal. Setiap percubaan asal masih boleh memulihkan rekod lengkapnya.

Archive.nobody Archive.lean 184

Dalam satu cerita dua orang, satu mati dan kekal mati manakala yang lain kekal hidup. Tiada siapa hidup lagi selepas kematian.

Archive.stronger\_target Archive.lean 194

Jika kita membenarkan rancangan awal, rekod yang mengikuti laluan peribadi yang ditetapkan tidak dapat menjamin sebarang tuntutan yang lebih kuat yang memerlukan seseorang hidup lagi selepas kematian.

Archive.existence\_only Archive.lean 202

Jika tuntutan memerlukan sekurang-kurangnya satu orang untuk hidup lagi selepas kematian, kewujudan sesuatu tidak boleh menetapkannya di setiap domain yang tidak kosong dan setiap kalendar kehidupan.

Archive.both\_signs Archive.lean 209

Dalam domain yang sama tidak kosong kita boleh mengatur untuk seseorang untuk hidup semula selepas kematian atau untuk tidak ada yang melakukannya.

Archive.all\_logs Archive.lean 217

Jika kita membenarkan pilihan awal skrip dan jadual carian yang tidak terhad, setiap set rekod awam membenarkan hasil yang bertentangan untuk kehidupan. Ini termasuk rekod berulang.

## 64

**Apa yang boleh mesej yang sama menolak?**

Memperbaiki rekod awam berbeza dengan memperbaiki rekod lengkap di setiap titik. Malah yang terakhir mungkin meninggalkan kehidupan kemudian tidak stabil.

Cases.fresh Cases.lean 70

Contoh jawapan di tempat memenuhi keperluan rekod awal yang sama dan jawapan baru yang berbeza pada hari kedua.

Cases.same\_visible\_history Cases.lean 73

Rakaman terdahulu dan jawapan di tempat boleh menggunakan pendawaian yang sama dan memberikan rekod yang sama di setiap terminal awam pada setiap masa.

Cases.output\_is\_sensitive Cases.lean 79

Malah jawapan yang tepat mencerminkan dua input yang berbeza mungkin telah direkodkan terlebih dahulu.

Cases.both Cases.lean 86

Memperbaiki nama, laluan dan semua mesej dalam rangkaian. Kita masih mempunyai satu kalendar di mana orang itu hidup lagi dan satu di mana orang itu tidak pernah.

Cases.even\_identified Cases.lean 94

Walaupun orang yang sama memenuhi peranan sumber dan utusan, rakaman awal masih membenarkan kedua-dua hasil untuk hidup.

Cases.strong\_independence Cases.lean 100

Semua keadaan struktur ini bersama dengan kematian yang disahkan tidak menjamin kembalinya kehidupan atau ketiadaan kehidupan yang berterusan.

Cases.stronger Cases.lean 108

Jika tuntutan yang lebih kuat memerlukan orang yang dipilih untuk hidup lagi selepas kematian, keadaan yang dikongsi oleh eksperimen ini tidak dapat menjamin tuntutan yang lebih kuat sama ada.

Cases.from\_existence Cases.lean 113

Dalam model ini, fakta kosong domain yang tidak kosong pastinya tidak dapat menubuhkan tuntutan bahawa walaupun keadaan eksperimen yang lebih kuat gagal menubuhkan.

Cases.next\_life Cases.lean 120

Katakanlah hanya orang ini boleh bercakap secara peribadi di pos, orang itu mati pada hari pertama dan jawapan yang benar-benar baru muncul pada hari kedua. Orang itu masih hidup pada hari kedua.

## 65

**Pada hari apa orang itu hidup semula?**

Uji jawapan automatik, satu orang mengisi dua peranan dan rekod yang sama di bawah pendawaian yang berbeza secara berasingan. Tarikh masih memerlukan bukti untuk kedua-dua had.

Cases.realized Cases.lean 128

Kita boleh menulis contoh matematik konkrit untuk hujah bersyarat di atas. Tempatnya sesuai dengan satu sama lain.

Cases.machine Cases.lean 131

Biarkan mesin menjawab selepas orang itu mati dan walaupun jawapan yang benar-benar baru kemudian tidak memberikan jaminan bahawa orang itu hidup lagi.

Cases.no\_identification Cases.lean 139

Simpan eksperimen penuh, kematian dan jawapan baru kemudian. Satu orang boleh mengisi kedua-dua sumber dan jawatan, atau dua orang boleh mengisi mereka secara berasingan.

Cases. same\_records\_different\_gate Cases.lean 148

Simpan mesej di setiap titik dan ubah hanya pengkabelan. Seseorang yang berbeza boleh menjadi orang yang melalui setiap laluan mesti melalui.

Calendar.unique\_time Calendar.lean 19

Selepas satu kematian, dua tarikh yang berbeza tidak boleh kedua-duanya menjadi hari pertama kembali ke kehidupan.

Calendar.interval Calendar.lean 22

Untuk menetapkan pulangan pertama pada hari tertentu, menolak kehidupan dalam tempoh yang ada dan mengesahkan kehidupan pada hari itu. Bersama-sama ini juga mencukupi.

Calendar.third\_iff Calendar.lean 34

Anggap hari kematian sebagai hari pertama. Kembali pertama pada hari ketiga bermakna betul-betul bahawa orang itu masih mati pada hari kedua dan hidup pada hari ketiga.

Calendar.date Calendar.lean 48

Jika orang itu mati pada setiap hari sebelumnya dalam selang dan jawapan baru yang memerlukan orang itu disahkan pada tarikh akhir, kita boleh mengenal pasti hari pertama kembali ke kehidupan.

Calendar.inclusive Calendar.lean 56

Gabungkan kematian, ketiadaan kehidupan yang berterusan pada hari kedua, jawapan baru pada hari ketiga dan peraturan yang memerlukan jawapan peribadi dalam satu rangkaian. Kita dapat pengembalian pertama pada hari ketiga dan masa kehidupan selepas kematian.

## 66

**Betapa tepatnya jawapan baru untuk hari ini?**

Jawablah soalan-soalan itu dan ubahlah kalendar hidup. Cari entri yang mesti mengatakan "hidup" dan yang mungkin kekal kosong.

Calendar.dies Calendar.lean 73

Apa pun tarikh balik selepas hari pertama yang kita pilih untuk kalendar ini, hari pertama memenuhi definisi mati.

Calendar.when Calendar.lean 76

Dalam kalendar di mana kehidupan bermula dan berterusan dari hari tertentu, itu benar-benar hari pertama kembali ke kehidupan.

Calendar.test\_at Calendar.lean 84

Jika orang itu kembali pada masa penghantaran dan menghantar pada masa penerimaan, kematian, ucapan peribadi dan penghantaran semua boleh memenuhi syarat dalam jenis eksperimen ini.

Calendar.any\_time Calendar.lean 91

Simpan jawapan baru dan semua data penghantaran tetap. Kembali ke kehidupan pertama boleh jatuh pada hari selepas hari pertama sehingga dan termasuk hari jawapan.

Calendar.fixed\_data Calendar.lean 98

Jawapan yang sama pada hari ketiga sesuai dengan pengembalian pada hari kedua dan pengembalian pertama pada hari ketiga.

Calendar.actual\_third Calendar.lean 106

Satu contoh konkrit mempunyai kematian pada hari pertama, tiada kehidupan pada hari kedua, jawapan baru pada hari ketiga dan kembali pertama pada hari itu. Keadaan ini boleh bertahan bersama.

Coverage.sound Coverage.lean 26

"Seseorang hanya boleh bercakap semasa masih hidup" memerlukan setiap saat ucapan peribadi dikira sebagai salah satu daripada saat-saat kehidupan.

Coverage.range Coverage.lean 31

Memandangkan masa yang diketahui hidup dan jangka hayat yang mungkin, kalendar yang dibenarkan terletak tepat di antara batas-batas itu dan termasuk setiap hari ucapan peribadi.

Coverage.extremes Coverage.lean 38

Apabila keadaan mempunyai penyelesaian, kedua-dua set hari yang paling kecil dan terbesar yang mungkin hidup memberikan kalendar yang sah.

Coverage.complete Coverage.lean 47

Walau berapa banyak tarikh yang kita namakan, untuk memeriksa sama ada negeri yang diperlukan memegang setiap kalendar yang dibenarkan kita hanya perlu memeriksa dua kalendar yang melampau.

## 67

**Sejauh mana kita boleh memperluaskan rekod aktiviti?**

Bandingkan bertanya tentang setiap selang dengan bertanya berkali-kali atau bahkan berkali-kali.

Coverage.forced Coverage.lean 57

Tanpa undang-undang lain mengenai kehidupan, hari dijamin menjadi hari kehidupan tepat apabila rekod yang ada atau ucapan peribadi yang disahkan memerlukannya.

Coverage.excluded Coverage.lean 61

Apabila kekangan itu sesuai, orang itu mesti mati pada hari tertentu tepat ketika jangka hayat yang dibenarkan mengecualikannya.

Coverage.after\_iff Coverage.lean 65

Untuk menjamin kehidupan sekurang-kurangnya sekali selepas hari tertentu, rekod atau ucapan peribadi mesti memaksa sekurang-kurangnya satu hari kemudian menjadi hari kehidupan.

Coverage.finite\_limit Coverage.lean 74

Jika jaminan bebas dan mesej peribadi berhenti pada tarikh yang terhad, kita sentiasa boleh menambah hari kemudian tanpa kehidupan. Kehidupan yang berterusan selama-lamanya tetap tidak terbukti.

Sequence.earlier Sequence.lean 15

Apabila rekod awal dua percubaan bersetuju sepanjang, kita boleh bergerak pemotongan awal dan kemudian perbezaan dalam jawapan masih kekal.

Sequence.forever Sequence.lean 21

Kematian, ketiadaan kehidupan yang berterusan pada hari berikutnya, peranan peribadi yang diperlukan dan jawapan yang benar-benar baru setiap hari dari hari ketiga dan seterusnya cukup untuk mewujudkan kehidupan yang berterusan hari demi hari dari hari ketiga.

Sequence.past Sequence.lean 46

Sistem yang menghantar hanya satu isyarat pada masa tertentu dalam setiap percubaan boleh beroperasi sepenuhnya pada maklumat yang sudah ada pada setiap masa.

Sequence.laws Sequence.lean 53

Jika semua ujian mempunyai masa isyarat yang berbeza, susunan isyarat tunggal ini memenuhi syarat rangkaian.

Sequence.base Sequence.lean 67

Walaupun hanya satu isyarat untuk setiap percubaan, kita boleh mempunyai sumber yang sama dan pos yang tidak dapat dielakkan yang menyampaikan semua maklumat.

## 68

**Satu aliran jawapan yang berterusan dan kehidupan yang berterusan**

Ujian setiap hari dari hari ketiga memberikan jaminan yang paling kuat mengenai masa. Untuk mengenal pasti orang itu, kita masih memerlukan dua rekod izin yang bertindih.

Sequence.voice Sequence.lean 74

Percubaan ini memenuhi peraturan ucapan peribadi jika dan hanya jika setiap penceramah hidup pada setiap saat ketika orang itu mungkin bercakap.

Sequence.ask Sequence.lean 84

Bandingkan percubaan dengan isyarat awal dengan satu dengan isyarat kemudian. Kita boleh mengesan perbezaan baru apabila isyarat sebelumnya keluar.

Sequence.repeated Sequence.lean 100

Sediakan ujian supaya isyarat mungkin setiap hari dari hari ketiga. Kita boleh menguji jawapan baru setiap hari.

Sequence.achieved Sequence.lean 106

Kami memberikan contoh konkrit yang memenuhi semua syarat rangkaian dengan kematian pada hari pertama, tidak ada kehidupan pada hari kedua dan ujian untuk jawapan baru setiap hari dari hari ketiga.

Sequence.intermittence Sequence.lean 120

Walaupun banyak jawapan baru yang sah pada hari ketiga, lima, tujuh dan seterusnya meninggalkan ruang untuk hari tanpa kehidupan di antara.

Identification.utterance Identification.lean 20

Apabila percubaan berbeza hanya dengan satu selang dan rekod sebelumnya yang sama memberi jalan kepada jawapan baru yang berbeza, pos yang tidak dapat dielakkan sebenarnya menghantar sesuatu dalam selang itu dalam sekurang-kurangnya satu percubaan.

Identification. earlier\_source Identification.lean 38

Dalam rangkaian deterministik ini, memeriksa bahawa rekod terdahulu bersetuju di seluruh rangkaian adalah sama dengan memeriksa hanya rekod terdahulu di sumber biasa.

Identification.listed Identification.lean 46

Jika hanya orang yang disenaraikan boleh menghantar mesej, orang di pos yang tidak dapat dielakkan dalam selang masa jawapan baru mesti berada dalam senarai.

Identification.identify Identification.lean 54

Dua selang memberi jawapan baru. Jika orang yang sama memegang jawatan yang sama sepanjang dan hanya satu calon adalah pada kedua-dua senarai orang yang layak, kita boleh mengenal pasti orang itu.

## 69

**Bagaimana dua ujian boleh mengenal pasti B?**

Selepas hujah umum untuk mengenal pasti seseorang, periksa tiga calon tetap satu demi satu. Senarai memberitahu kita siapa yang layak. Kita masih perlu menentukan siapa yang bertindak.

Identification.named\_date Identification.lean 63

Gunakan rangkaian dan dua jawapan untuk mengenal pasti jawatan biasa dan orang yang memegangnya. Tambah kematian yang disahkan, tiada kehidupan pada hari kedua dan peraturan ucapan peribadi untuk menetapkan kembali pertama pada hari ketiga.

Identification. named\_series Identification.lean 81

Juga memerlukan ujian untuk jawapan baru dalam setiap selang dari hari ketiga. Kemudian kehidupan yang berterusan diikuti untuk orang yang sama yang dikenal pasti oleh kedua-dua senarai.

Lists.overlap Lists.lean 38

Hanya B boleh berada dalam senarai orang yang layak dalam kedua-dua selang waktu.

Lists.not\_single Lists.lean 41

Setiap senarai mempunyai dua orang yang layak. Tiada senarai sahaja mengenal pasti satu calon unik.

Lists.past Lists.lean 46

Eksperimen tiga orang tidak pernah menggunakan maklumat yang tiba hanya kemudian.

Lists.laws Lists.lean 56

Diagram pengkabelan ini untuk tiga orang memenuhi semua syarat untuk penghantaran.

Lists.pin Lists.lean 69

Dalam peranti ini, setiap kali tiang manusia menghantar isyarat, pendawaian mengenal pasti tiang B dan masa yang diberikan untuk percubaan itu.

Lists.access Lists.lean 79

Setiap output peribadi dari peranti memenuhi syarat kelayakan pada masa ia berlaku.

Lists.personal Lists.lean 84

Dengan B yang bertanggungjawab sepanjang masa, setiap output manusia dari peranti berlaku semasa orang yang bertanggungjawab masih hidup.

Lists.before Lists.lean 89

Dalam contoh B, dia masih hidup, mati pada hari pertama dan masih mati pada hari kedua.

## 70

**Mengambil giliran sebagai contoh yang bertentangan dengan definisi masa yang lebih awal**

Periksa contoh tiga orang pertama, kemudian bandingkan kalendar kehidupan dengan buku sebelumnya. Perbandingan ini mengimport tafsiran terdahulu secara berasingan.

Lists.repeated Lists.lean 92

Dalam setiap selang dari hari ketiga dan seterusnya kita boleh menemui dua percubaan dengan sejarah yang sama sehingga ke titik itu dan jawapan yang berbeza selepas itu.

Lists.realized Lists.lean 110

Dalam contoh yang kita bina, kita mencari satu jawatan yang unik yang tidak dapat dielakkan dan mengenal pasti B sebagai pemegangnya. Kita dapat membuktikan bahawa B mula-mula kembali hidup pada hari ketiga dan masih hidup pada hari keempat.

Lists.continued Lists.lean 116

Eksperimen tiga orang yang sama juga memenuhi syarat untuk meneruskan ujian setiap hari. Ini menubuhkan kehidupan berterusan dari hari ketiga dan seterusnya.

Lists.relay Lists.lean 124

Biarkan A dan C bergilir. Seseorang yang masih hidup dan diberi kuasa masih menghantar setiap mesej, sementara B boleh kekal mati sepanjang masa.

Comparison.exact17 Comparison.lean 28

Di bawah bacaan yang diterima pakai dalam buku sebelumnya, item 17 adalah bersamaan dengan kembali pertama ke kehidupan mengikut sifat manusia pada hari ketiga.

Comparison.transport17 Comparison.lean 36

Setelah kita sepadankan orang dan hari kematian secara jelas, item 17 dalam buku sebelumnya dan pengembalian pertama pada hari ketiga dalam kalendar baru saling menyiratkan.

Comparison.pattern17 Comparison.lean 41

Buku sebelumnya sudah memerlukan kehidupan untuk terus. Apabila item 17 berlaku, itu menetapkan keadaan setiap hari selepas kematian.

Comparison.projection Comparison.lean 56

Bandingkan kalendar kehidupan dengan hari kematian. Setiap kalendar yang sesuai dengan item 17 juga boleh sesuai dengan contoh dari buku sebelumnya di mana semua 31 item berlaku. Hasil ini hanya berkaitan dengan lajur itu.

Comparison.instantiates Comparison.lean 68

Contoh dengan kehidupan berterusan dari hari ketiga sepadan dengan lajur masa model dalam buku sebelumnya yang memenuhi semua 31 item.

## 71

**Perbandingan dengan item 17 jilid sebelumnya**

Periksa kalendar kehidupan dari hari kematian. Kita masih perlu membekalkan syarat-syarat lain buku sebelumnya secara berasingan.

Comparison.never Comparison.lean 73

Kalendar tanpa kehidupan kembali tidak boleh sesuai dengan item 17 dalam buku sebelumnya.

Comparison.old\_independent Comparison.lean 77

Mesej dan orang yang dirakamkan sama boleh muat dua kalendar. Satu sepadan dengan lajur masa contoh sebelumnya yang lengkap. Yang lain gagal walaupun item 17.

Comparison. fresh\_independent Comparison.lean 87

Walaupun jawapan baru dan kehidupan sebenar kembali selepas kematian ditubuhkan, tarikh pertama boleh berubah. Satu kalendar memenuhi syarat masa yang lebih awal dan yang lain gagal.

Comparison.alternative Comparison.lean 102

Setelah kita sepadan dengan orang dan masa, mengesahkan ketiadaan kehidupan pada hari kedua dan jawapan peribadi baru pada hari ketiga. Item 17 seterusnya di bawah pembacaan terdahulu.

Comparison.nonvacuous Comparison.lean 111

Satu set data yang sah benar-benar memenuhi keperluan tambahan bersama-sama. Kesimpulan itu berlaku tanpa sebarang pertentangan antara syarat-syarat.

Comparison.complete\_time Comparison.lean 121

Dengan jawapan baru setiap hari dan keperluan lain yang ada, kalendar boleh muat model terdahulu yang lengkap. Contoh terdahulu masih membekalkan lajur lain.

Comparison.gaps\_matter Comparison.lean 132

Walaupun dengan pulangan pertama pada hari ketiga, kalendar dengan jurang antara hari-hari alternatif jawapan gagal keperluan kesinambungan sebelumnya. Ia tidak boleh muat bacaan penuh item 17.

Comparison.read\_day Comparison.lean 143

Pilih tarikh dan orang permulaan. Dengan perlawanan yang betul antara kalendar, kita boleh memeriksa tuntutan tentang kembali pertama di seluruh mereka.

## 72

**Kembali kepada andaian bahawa sesuatu yang wujud**

Dalam mana-mana domain yang tidak kosong kita boleh mengisi dua kalendar yang bertentangan kehidupan jika syarat-syarat matematik lain meninggalkan kalendar percuma.

Comparison.named\_route Comparison.lean 150

Kita tinggalkan peranan yang menentukan. Dari rangkaian, dua senarai kelayakan dan tindak balas baru, kita dapat mengetahui siapa yang mengambil tugas dan pemulihan pertama berlaku pada hari ketiga. Mengenali orang ini dengan orang dalam jilid sebelumnya memerlukan hujah yang berasingan.

Comparison.three\_people Comparison.lean 161

Contoh dengan tiga orang memberikan kalendar yang konsisten dengan item 17 dalam jilid sebelumnya. Tarikhnya bersesuaian. Kita masih belum dapat membuktikan bahawa orang dalam eksperimen ini adalah Yesus yang bersejarah.

Comparison.no\_name\_rescues Comparison.lean 171

Dalam contoh di mana tidak ada yang hidup lagi selepas kematian, walaupun memilih nama dan tarikh secara bebas selepas itu tidak dapat memberi kita perlawanan untuk item 17.

Comparison.necessary\_part Comparison.lean 186

Jika kalendar kematian dan kehidupan seseorang sesuai dengan model lengkap dari jilid sebelumnya, ia juga sesuai dengan item 17 dari model itu.

Comparison.arbitrary\_name Comparison.lean 197

Pilih mana-mana calon. Kita boleh buat dua kalendar sepakat pada hari kedua. Selepas itu, satu sepadan dengan lajur masa contoh sebelumnya yang lengkap dan yang lain gagal item 17 untuk semua orang.

Comparison.free\_background Comparison.lean 216

Mana-mana latar belakang tambahan dengan contoh yang tidak kosong yang meninggalkan kalendar hidup bebas masih membenarkan kedua-dua penyelesaian bertentangan.

Comparison. from\_bare\_existence Comparison.lean 224

Domain yang tidak kosong sahaja tidak menjamin bahawa seseorang mati dan kembali seperti yang diperlukan oleh item 17 atau menolak kalendar yang sesuai dengan contoh sebelumnya.

Halaman · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[Struktur dalaman kewujudan](book-3-1.md#1)

[Panduan membaca](README.md) · [Baca bersama-sama (5)](lessons.md) · [Bahagian-bahagian Bible (66)](scripture.md) · [Soalan-soalan Alkitab (265)](questions.md) · [Apa yang kita anggap (144)](premises.md) · [Apa yang boleh kita simpulkan (49)](claims.md)
