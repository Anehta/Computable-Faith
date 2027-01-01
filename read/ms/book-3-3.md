# Credo · 3 · Struktur dalaman kewujudan · 81–92

[Panduan membaca](README.md) · [Baca bersama-sama (5)](lessons.md) · [Bahagian-bahagian Bible (66)](scripture.md) · [Soalan-soalan Alkitab (265)](questions.md) · [Apa yang kita anggap (144)](premises.md) · [Apa yang boleh kita simpulkan (49)](claims.md)

Bahasa Melayu · [English](../en/book-3-3.md) · [简体中文](../zh-Hans/book-3-3.md) · [Indeks Bahasa](../../LANGUAGES.md)

> Teks ini diterjemahkan oleh komputer dan mungkin mengandungi kesilapan. Bandingkan terjemahan ini dengan yang asal sebelum anda mengajar daripadanya. Teks Bahasa Inggeris muncul di mana terjemahan hilang.

Edisi bacaan ini mengikut nombor halaman asal. Periksa halaman asal untuk diagram, formula dan eksperimen.

Halaman · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[81](#81) · [82](#82) · [83](#83) · [84](#84) · [85](#85) · [86](#86) · [87](#87) · [88](#88) · [89](#89) · [90](#90) · [91](#91) · [92](#92)

## 81

**Mengesampingkan sampel yang tidak mungkin**

Bangunan yang cukup kuat mungkin mustahil untuk dipenuhi. Kami juga memeriksa bahawa sekurang-kurangnya satu mesin boleh menghasilkan bacaan ini.

Evidence.sample\_of\_pattern Evidence.lean 11

Ambil kalendar lengkap yang kekal ya selama-lamanya selepas pemulihan. Setiap bahagian yang terhingga dari awal memenuhi keperluan pemerhatian yang sepadan.

Evidence.possible Evidence.lean 14

Untuk k dan m positif, terikat terkecil yang membenarkan sampel adalah k ditambah yang lebih kecil daripada m dan 2.

Evidence.useful Evidence.lean 28

Untuk sampel itu mungkin dan untuk menjamin pemulihan kekal, terikat mestilah sekurang-kurangnya k ditambah 2 dan ketat kurang daripada k ditambah m.

Evidence.least\_days Evidence.lean 33

Anggaplah had atas yang diketahui n sekurang-kurangnya k tambah 2. Jangka masa paling pendek untuk jawapan "ya" yang memberikan jaminan adalah tepat n tolak k tambah 1 hari.

Evidence.every\_cut Evidence.lean 48

Walau berapa banyak jawapan ya yang kita lihat, selagi k ditambah m keadaan dibenarkan kita masih mempunyai contoh balas untuk jaminan.

Evidence.four Evidence.lean 53

Dengan empat negeri kedua-dua dua hari dan tiga hari berlari ya adalah mungkin. Hanya yang lebih lama yang menjamin keabadian.

## 82

**Jam nombor bulat yang boleh kita jalankan ke belakang**

Jam menambah satu setiap langkah. Tetapkan sifar dan mengekalkan kedua-dua langkah dan titik permulaan. Hanya fungsi identiti yang tinggal. Kita masih boleh mengubah ujian untuk membaca jam.

Shift.reversible Shift.lean 16

Menambah satu pada setiap langkah pada garis bilangan bulat tidak pernah menggabungkan keadaan dan setiap kedudukan mempunyai pendahulu.

Shift.forwards Shift.lean 19

Mulakan pada sifar pada garisan nombor bulat dan tambah satu setiap hari. Nombor hari kemudian sepadan dengan bilangan bulat yang dicapai.

Shift.unbounded Shift.lean 26

Jam nombor bulat melawat keadaan segar selama-lamanya. Tiada sempadan yang terhingga meliputi keadaan yang boleh dicapai.

Shift.commutant Shift.lean 32

Setiap fungsi dari jam nombor bulat kepada dirinya sendiri yang mengekalkan langkahnya menggeser keseluruhan garis dengan jarak tetap.

Shift.rigid Shift.lean 55

Jika kita juga mengekalkan sifar tetap, walaupun pergeseran mesti sifar. Setiap titik kekal di mana ia berada.

Shift.without\_origin Shift.lean 60

Tanpa titik permulaan yang ditetapkan, sifat yang tidak berubah di bawah setiap penamaan semula yang mengekalkan langkah memberikan jawapan yang sama pada dua titik.

Shift.template Shift.lean 70

Jam nombor bulat dan satu ujian tetap boleh menghasilkan gangguan sepanjang masa yang dipilih diikuti dengan ya kekal.

Shift.alternative Shift.lean 77

Satu lagi ujian bersetuju sepanjang masa yang tidak terhingga sehingga hari terakhir gangguan dan kemudian tidak pernah berkata ya lagi.

Shift.any\_horizon Shift.lean 91

Pilih hari terakhir pemerhatian. Kita boleh tukar kepada ujian yang sesuai sepanjang hari dan tidak diketahui selepas itu.

Shift.unforced Shift.lean 103

Tetapkan jam nombor bulat dan titik permulaan. Mengubah hanya ujian boleh menghasilkan mana-mana kalendar dari sifar dan seterusnya.

## 83

**Maklumat tersembunyi pada permulaan**

Gunakan langkah yang boleh dipulihkan yang sama dan ujian tetap yang sama. Kali ini keadaan permulaan mengandungi suis yang bacaan terdahulu belum didedahkan.

Hidden.orbit Hidden.lean 18

Dalam keadaan yang termasuk suis, satu langkah hanya mengubah masa. Suisnya tetap diletakkan.

Hidden.reversible Hidden.lean 20

Walaupun dengan suis yang disertakan dalam keadaan lengkap, kita masih boleh mengesan setiap langkah ke belakang.

Hidden.state\_at Hidden.lean 25

Mulakan dengan suis dalam satu kedudukan. Selepas beberapa hari kita mencapai tarikh yang sama dengan suis yang tidak berubah.

Hidden.twin Hidden.lean 33

Kedua-dua tetapan suis bersetuju sepanjang masa lalu melalui hari terakhir gangguan. Selepas itu, salah seorang memberikan ya kekal dan yang lain tidak pernah memberikan ya lagi.

Hidden.both\_gaps Hidden.lean 50

Kedua-dua titik permulaan benar-benar sesuai dengan ya awal dan gangguan berikutnya. premis adalah konsisten.

Hidden.two\_outcomes Hidden.lean 54

Di bawah peraturan dan ujian yang sama, satu titik permulaan akhirnya memberikan ya untuk selama-lamanya manakala yang lain tidak pernah memberikan ya lagi.

Hidden.same\_full\_state Hidden.lean 61

Jika keadaan lengkap pada dua kali benar-benar sesuai, bacaan selepas bilangan langkah lebih lanjut yang sama juga sesuai.

Hidden.externally\_distinct Hidden.lean 67

Tiada terjemahan yang dapat mengekalkan kedua-dua langkah harian dan bacaan sambil mengambil titik permulaan pertama ke yang kedua.

## 84

**Batas bawah pada dua laluan digabungkan**

Satu kalendar pulih secara kekal pada masa. Seorang lagi bersetuju melalui pemotongan tetapi kemudian gagal untuk sepadan. Hitung semua negeri yang dikunjungi oleh kedua-dua laluan bersama-sama.

Diverge.mismatch Diverge.lean 16

Jika dua rekod pada satu mesin bermula sama, slot gelap terdahulu tidak boleh berkongsi keadaannya dengan slot yang diperhatikan kemudian di jalan lain. Untuk slot awal semak bacaan seterusnya juga.

Diverge.bad\_segment Diverge.lean 34

Pada jalan yang akan gagal kemudian, setiap negeri dari sifar sehingga tetapi tidak termasuk yang terakhir diketahui ya mesti berbeza.

Diverge.aligned Diverge.lean 41

Jika laluan bertemu pada masa yang sepadan atau laluan yang gagal menyertai peregangan kekal laluan lain terlalu cepat, mereka tidak dapat berpecah seperti yang diperlukan.

Diverge.apart Diverge.lean 53

Tiada satu pun k tambah 2 keadaan pertama di jalan pemulihan kekal boleh dikongsi dengan k tambah m keadaan pertama di jalan lain.

Diverge.cost Diverge.lean 63

Tambah dua set keadaan yang tidak bersambung. Satu mesin mesti mempunyai ruang untuk sekurang-kurangnya dua kali k ditambah m ditambah 2 keadaan.

## 85

**Bolehkah mesin yang sama menampung dua masa depan?**

Baris yang sama dengan titik akhir, dua titik permulaan dan satu set bacaan. Melihat sekurang-kurangnya satu tanda pemulihan penting di sini.

Common.offset Common.lean 17

Biarlah dua penunjuk mengikuti garis lurus yang sama. Penunjuk utama bermula pada slot k tambah m dan berhenti di slot terakhir.

Common.persistent Common.lean 27

Dari titik permulaan yang utama kita mendapat tepat k slot gelap diikuti dengan cahaya kekal.

Common.early Common.lean 36

Dari titik permulaan yang terakhir, bacaan boleh sepadan dengan laluan pertama di seluruh sampel, dengan syarat kita telah memerhatikan beberapa pemulihan.

Common.extinguished Common.lean 45

Satu slot selepas pemerhatian terakhir, penunjuk belakang memberi tidak lagi.

Common.witness Common.lean 53

Di bawah peraturan dan bacaan yang sama, kedua-dua titik permulaan ini benar-benar memberikan ketidaksepakatan yang diperlukan.

Common.budget Common.lean 62

Garis dengan dua kali k tambah m tambah 2 negeri mempunyai ruang untuk kedua-dua jalan.

Common.sharp Common.lean 72

Setelah kita telah diperhatikan pemulihan, mesin dikongsi boleh menghasilkan perbezaan ini tepat apabila ia mempunyai sekurang-kurangnya dua kali k tambah m tambah 2 negeri.

Common.against\_known Common.lean 78

Katakan kita tahu satu titik permulaan memberikan pemulihan kekal dan jumlah negeri jatuh di bawah ambang untuk pertikaian. Satu lagi titik permulaan yang sepadan dengan sampel mesti sesuai dengan keseluruhan kalendar juga.

Common.seven\_or\_eight Common.lean 85

Selepas dua hari tidak diikuti oleh dua hari yang diperhatikan ya, tujuh negeri bersama tidak dapat menampung kedua-dua masa depan. Lapan boleh.

## 86

**Apabila kita belum melihat satu pemulihan**

Perlakukan m sama dengan sifar secara berasingan. Pembinaan pada halaman sebelumnya memerlukan m positif.

Before.disjoint Before.lean 9

Sebelum kita melihat pemulihan, dua slot pertama jalan lain juga tidak boleh berkongsi k pertama ditambah 2 negeri yang diperlukan oleh jalan kekal.

Before.cost Before.lean 32

Hitung kedua-dua titik permulaan bersama-sama. Keambiguan ini memerlukan sekurang-kurangnya k ditambah 4 keadaan lengkap.

Before.on\_time Before.lean 62

Dalam contoh tambahan, bermula dari sifar membawa kita ke titik akhir pada masa yang tepat dan meninggalkan kita di sana.

Before.waits Before.lean 72

Penunjuk kedua bermula di slot k tambah 2 dan mula-mula bergerak ke slot menunggu khas.

Before.range Before.lean 77

Jika tidak pernah dilepaskan, penunjuk kedua kekal di slot menunggu dari langkah pertama dan seterusnya.

Before.later Before.lean 87

Jika dilepaskan, penunjuk kedua menyertai laluan asal ke titik akhir satu langkah terlambat.

Before.different Before.lean 98

Kedua-dua tetapan untuk pelepasan memberikan penunjuk kedua sama ada tidak ada lagi jawapan ya atau kembali satu hari kemudian daripada yang dirancang.

Before.witness Before.lean 110

Kedua-dua contoh percanggahan, satu hari lewat dan tiada pulangan sama sekali, menggunakan k tambah 4 keadaan.

Before.zero\_boundary Before.lean 139

Sebelum kita melihat sebarang pemulihan, batas bawah yang tepat untuk model dengan percanggahan adalah k tambah 4.

Before.all\_lengths Before.lean 147

Sebelum "ya" baru pertama, batas bawah ialah k tambah 4. Selepas kita melihat satu lagi ya ia menjadi dua kali k tambah m tambah 2.

## 87

**Setiap bacaan dari sekarang**

Mesin mempunyai titik permulaan, langkah dan ujian untuk membacanya. Dua negeri boleh dibezakan jika mereka memberikan bacaan yang berbeza pada hari yang akan datang.

Observer.suffix Observer.lean 27

Mulakan rakaman lagi pada keadaan yang dicapai selepas langkah n. Kita baca bahagian rekod asal dari slot n dan seterusnya.

Observer.shift Observer.lean 32

Ambil satu langkah dari keadaan tertentu dan kemudian mula membaca. Ini menjatuhkan tepat entri pertama dari rekod asal.

Observer.preserves Observer.lean 38

Terjemahan yang mengekalkan langkah dan bacaan juga mengekalkan semua bacaan masa depan dari setiap negeri.

Observer.agreement Observer.lean 44

Pasangkan titik permulaan juga dan seluruh kalendar sebelum dan selepas terjemahan bersetuju.

Observer.route Observer.lean 48

Terjemahan yang mengekalkan permulaan dan langkah sepadan dengan keadaan lengkap yang dikunjungi kedua-dua pihak setiap hari.

Observer.one\_route Observer.lean 52

Jika setiap keadaan boleh dicapai dari awal, paling banyak satu terjemahan boleh mengekalkan titik permulaan, langkah dan bacaan.

Observer.into\_reduced Observer.lean 58

Katakan semua negeri di kedua-dua belah pihak boleh dicapai dan masa depan membezakan negeri di sisi penerima. Rekod yang sama memberikan terjemahan yang unik yang meliputi keseluruhan sistem itu.

## 88

**Bagaimana kita boleh menghapuskan perbezaan yang tidak dapat dilihat?**

Ganti setiap negeri dengan keseluruhan rekod masa depan bermula di sana. Rekod yang berbeza memberikan bilangan minimum keadaan yang dapat dibezakan yang kita perlukan, walaupun beberapa keadaan dalaman mungkin tetap tersembunyi.

Minimal.reconstruction Minimal.lean 10

Dua mesin dengan semua keadaan berlebihan dikeluarkan memberikan rekod yang sama sama apabila terdapat perlawanan unik dari keseluruhan struktur mereka.

Minimal.path Minimal.lean 34

Ambil bahagian-bahagian yang tinggal dari kalendar sebagai negeri. Selepas n langkah kita mempunyai bahagian bermula pada slot n.

Minimal.actual Minimal.lean 44

Sebuah mesin yang dibina dari bahagian-bahagian yang tersisa membaca kalendar asal hari demi hari.

Minimal.reduced Minimal.lean 50

Setiap bahagian ini boleh dicapai, dan mana-mana dua bahagian yang berbeza memberikan bacaan yang berbeza pada satu ketika.

Minimal.compress Minimal.lean 62

Jika setiap keadaan dalam mesin asal boleh dicapai, ada cara yang unik untuk memetakan ke mesin hanya mengekalkan kesinambungan yang dapat dibezakan.

Minimal.tails Minimal.lean 67

Mesin yang dikurangkan mempunyai paling banyak n keadaan tepat apabila dua dari n tambah 1 lanjutan pertama bersetuju.

Minimal.lower Minimal.lean 74

Setiap had atas pada keadaan yang boleh dicapai pada mesin yang menghasilkan kalendar yang sama mesti meliputi kiraan keadaan mesin yang dikurangkan.

Minimal.exact\_memory Minimal.lean 79

Bolehkah kita menghasilkan kalendar dengan maksimum n keadaan? Kita hanya perlu memeriksa sama ada mesin standard yang dibina dari kemungkinan kesinambungan sesuai dengan had itu.

Minimal.price Minimal.lean 86

Untuk pemulihan kekal selepas k slot gelap berturut-turut dengan k positif, mesin yang dikurangkan memerlukan tepat k tambah 2 keadaan.

Minimal.invisible Minimal.lean 95

Kalendar yang sama boleh datang dari siri langkah yang terhingga atau dari jam nombor bulat yang melawat kedudukan baru selama-lamanya.

## 89

**Apakah petunjuk identiti yang boleh diberikan oleh kalendar?**

Kedudukan pertama telah dikenal pasti secara bebas. Dalam mencari yang kedua, membedakan menguji hanya sampel terhad daripada mengetahui terlebih dahulu bahawa seseorang sesuai dengan keseluruhan kalendar.

Identify.source Identify.lean 14

Jika perlawanan yang diketahui untuk orang pertama mesti tetap tetap, sumber kedudukan kedua yang berbeza mestilah orang yang berkelayakan yang berbeza.

Identify.one\_match Identify.lean 19

Dengan tiga di setiap pihak dan yang pertama sudah dikenal pasti, seluruh perlawanan adalah unik tepat apabila hanya satu daripada dua yang lain layak.

Identify.detect Identify.lean 48

Apabila setiap laluan menggunakan lebih sedikit keadaan daripada ambang pemerhatian, satu calon yang lulus sampel adalah bersamaan dengan perlawanan unik yang sesuai dengan kalendar penuh.

Identify.known\_source Identify.lean 56

Katakan kita sudah tahu betul-betul satu orang yang sesuai dengan keseluruhan kalendar dan kedua-dua mereka mempunyai terlalu sedikit negeri untuk menyembunyikan perbezaan pendapat. Kemudian hanya orang itu boleh lulus sampel.

Identify.zero\_known Identify.lean 63

Jika kita belum melihat pemulihan tetapi masih tahu betul-betul satu orang sesuai, jumlah gabungan di bawah k ditambah 4 negeri juga membolehkan kita mengenal pasti orang itu dari sampel.

Recognition.fits Recognition.lean 16

Berikan kedua-dua calon titik permulaan dalam sistem yang sama. Kita boleh gunakan gabungan terhad untuk dua laluan dalam contoh tiga orang.

Recognition.distinguishes Recognition.lean 25

Dalam pasangan laluan yang berbeza, tepat satu orang sesuai dengan keseluruhan kalendar, namun sampel terhad tidak dapat mengenal pasti orang itu secara unik.

Recognition.sharp Recognition.lean 39

Jika kita tahu betul-betul satu orang sesuai dengan rekod penuh, keadaan yang tepat terikat yang menjamin pengenalan oleh pemerhatian terhad bergantung kepada sama ada kita telah melihat pemulihan pertama.

Recognition.demo\_small Recognition.lean 58

Dalam demonstrasi, laluan dari titik permulaan mana-mana orang melawat paling banyak empat keadaan lengkap.

Recognition.demo\_sample Recognition.lean 68

Hanya satu daripada dua orang yang lain dalam demonstrasi itu berkata tidak pada dua hari pertama dan ya dari hari ketiga hingga hari kelima.

Recognition. demo\_identifies Recognition.lean 75

Dalam contoh itu, diberikan orang pertama dan kedudukan kedua yang berbeza, sampel terhingga menentukan jadual perlawanan yang sah yang unik.

## 90

**Operasi asal dalam jilid sebelumnya dan item 8**

Perbandingan di bawah mengimport dua buku pertama secara berasingan. Di sini kita membandingkan operasi bernilai tunggal dalam buku ini dengan sistem penjanaan terdahulu dan bertanya sama ada operasi itu sahaja boleh menyelesaikan tiga nama.

Calibration.number Comparison.lean 14

Kedua-dua buku menyatakan "tepat tiga orang" secara berbeza. Memeriksa setiap bahagian menunjukkan bahawa ungkapan adalah setara.

Calibration.generation Comparison.lean 23

Reflection dan penjanaan keadaan dalam buku terdahulu mencukupi untuk membuat operasi pasangan memenuhi keperluan buku ini untuk pertukaran dan penamaan semula sewenang-wenang.

Calibration.all\_choices Comparison.lean 37

Ambil operasi dalam buku ini dan pilih dua orang yang berbeza sebagai titik permulaan dan rakan sejawatnya. Kita boleh melengkapkan sistem yang memenuhi syarat generasi terdahulu.

Calibration.forget\_origin Comparison.lean 50

Dengan lebih daripada satu orang, sisihkan titik permulaan dan refleksi sebelumnya. Syarat operasi yang tinggal adalah betul-betul dua peraturan kami.

Calibration.built\_in Comparison.lean 60

Tafsiran sebelumnya termasuk keadaan penjanaan mengikut definisi. Operasi yang dilakukan secara automatik memenuhi peraturan baru.

Calibration.eight Comparison.lean 63

Item 8 dalam buku sebelumnya mengatakan bahawa Bapa, Yesus dan Roh Kudus adalah berbeza dan bersama-sama menyumbang kepada ketiga-tiga orang yang dilihat.

Calibration.named\_points Comparison.lean 67

Di bawah peranan yang diberikan dalam titik 8, menerapkan operasi asal kepada Bapa dan Yesus memberikan orang yang tersisa.

Calibration.every\_eighth Comparison.lean 76

Setelah kita menentukan mana dua orang dalam model baru yang sepadan dengan Bapa dan Yesus, yang ketiga dan seluruh meja adalah unik.

Calibration.no\_second Comparison.lean 82

Hanya mengenal pasti bapa dan dua perlawanan masih mengekalkan keseluruhan operasi. Satu yang sepadan dengan orang lain dengan Yesus dan yang lain tidak.

## 91

**Bacaan harian dalam item 17**

Bandingkan hanya lajur yang merekodkan kehidupan manusia dari hari kematian dalam model terdahulu. Tafsirannya sudah memerlukan kehidupan untuk terus selepas pemulihan.

Calibration.Days.clock Comparison.lean 100

Anggap hari kematian sebagai hari pertama. Tambahlah "ya" awal pada rekod lama dengan "ya" dari hari ketiga dan seterusnya untuk mendapatkan corak baru.

Calibration. Days.projection Comparison.lean 115

Dalam lajur yang konsisten dengan item 17 jilid sebelumnya dan dengan model semua 31 item, menambah ya awal memberikan rangkaian jawapan ya yang tidak terputus bermula tepat pada hari ketiga.

Calibration. Days.admissible Comparison.lean 121

Beberapa ujian tetap boleh sepadan dengan lajur kalendar model terdahulu bersama dengan hari sifar dengan tepat apabila keadaan lengkap hari kedua tidak pernah berulang.

Calibration.Days.same\_law Comparison.lean 128

Dengan syarat dua hari awal tidak mungkin, peraturan tetap masih tidak boleh memaksa setiap ujian yang dibenarkan untuk menyesuaikan kalendar item 17.

Calibration. Days.reversible\_needs\_infinity Comparison.lean 133

Jika langkah tidak pernah menggabungkan negeri dan kita mendapat kalendar termasuk hari sifar dan item 17, tiada had atas yang terhingga boleh meliputi negeri.

Calibration. Days.hidden\_state Comparison.lean 139

Di bawah peraturan dan ujian yang sama, dua tetapan suis memberikan rekod awal yang sama. Satu yang sepadan dengan kalendar model yang memenuhi semua 31 item. Yang lain gagal walaupun kalendar item 17.

Calibration.Days.enough Comparison.lean 148

Dengan maksimum empat keadaan, lulus sampel melalui hari kelima memberi kita model semua 31 item yang sepadan dengan lajur ini.

Calibration. Days.insufficient Comparison.lean 152

Penunjuk empat kedudukan dengan cahaya pada hari ketiga dan keempat tidak boleh muat seluruh kalendar item 17 sebelumnya.

Calibration. Days.arbitrary\_length Comparison.lean 160

Tanpa terikat pada keadaan, mana-mana rangkaian jawapan ya yang diperhatikan membenarkan dua kesinambungan. Satu sepadan dengan lajur dan satu gagal untuk sepadan.

## 92

**Membandingkan identiti dan kalendar bersama-sama**

Kita masih membandingkan hanya satu identiti dan satu lajur kalendar. Model terdahulu memenuhi semua 31 item. Data lain yang sepadan dengan kedua-dua ciri ini masih memerlukan alasan bebas untuk semua 31.

Calibration.Joint.dated Comparison.lean 182

Untuk model awal tertentu yang sudah memenuhi item 17, corak kalendar buku ini bersamaan dengan ya pada hari sifar dan persetujuan hari demi hari dari kematian dan seterusnya.

Calibration. Joint.coordinate Comparison.lean 188

Setelah kita menetapkan syarat kalendar terdahulu, membandingkan kedua-dua orang pertama dan bacaan harian adalah setara dengan syarat projek baru untuk mencocokkan dua kedudukan.

Calibration. Joint.identification Comparison.lean 195

Jika model terdahulu memenuhi semua 31 item dan setiap laluan melawat paling banyak empat negeri, calon unik yang lulus sampel memberikan tepat satu cara untuk sepadan dengan identiti menggunakan lajur itu.

Calibration. Joint.actual\_example Comparison.lean 201

Antara model-model awal yang kami kumpulkan, satu mempunyai perlawanan unik dengan demonstrasi kami pada orang pertama dan satu lajur kalendar.

Calibration. Joint.same\_record Comparison.lean 210

Ubah suis tersembunyi calon yang dipilih. Rekod semua orang sepanjang hari kedua tetap sama.

Calibration.Joint.detected Comparison.lean 222

Dengan satu daripada tiga orang yang sudah sepadan dengan yang pertama, menghidupkan suis orang lain boleh memberikan perlawanan unik kepada dua keping maklumat dalam model terdahulu.

Calibration.Joint.nobody Comparison.lean 236

Dengan penyah, kalendar dari kematian dan seterusnya gagal item 17 buku sebelumnya untuk setiap orang yang kita boleh pilih.

Calibration. Joint.all\_structure Comparison.lean 241

Simpan operasi tiga orang, orang pertama, peraturan, ujian dan dua hari pertama tetap. Perbezaan pada hari ketiga boleh meninggalkan satu pihak dengan perlawanan unik dan yang lain dengan tiada.

Halaman · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[Beberapa andaian dan doktrin Kristian](book-4-1.md#1)

[Panduan membaca](README.md) · [Baca bersama-sama (5)](lessons.md) · [Bahagian-bahagian Bible (66)](scripture.md) · [Soalan-soalan Alkitab (265)](questions.md) · [Apa yang kita anggap (144)](premises.md) · [Apa yang boleh kita simpulkan (49)](claims.md)
