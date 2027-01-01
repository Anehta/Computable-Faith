# Credo · 3 · Struktur batin keberadaan · 81–92

[Panduan membaca](README.md) · [Baca bersama (5)](lessons.md) · [Ayat-ayat Alkitab (66)](scripture.md) · [Pertanyaan Alkitab (265)](questions.md) · [Premis (144)](premises.md) · [Kesimpulan (49)](claims.md)

Bahasa Indonesia · [English](../en/book-3-3.md) · [简体中文](../zh-Hans/book-3-3.md) · [Indeks bahasa](../../LANGUAGES.md)

> Draf ini memuat terjemahan mesin yang mungkin keliru. Bandingkan teks ini dengan aslinya sebelum mengajar atau membagikannya. Bagian berbahasa Inggris ditandai dengan EN.

Nomor halaman mengikuti buku asli. Lihat buku asli untuk memeriksa gambar, rumus, dan percobaan.

Halaman · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[81](#81) · [82](#82) · [83](#83) · [84](#84) · [85](#85) · [86](#86) · [87](#87) · [88](#88) · [89](#89) · [90](#90) · [91](#91) · [92](#92)

## 81

**Menyingkirkan sampel yang tidak mungkin**

Premis yang cukup kuat mungkin tidak mungkin untuk dipenuhi. Kami juga memeriksa bahwa setidaknya satu mesin dapat menghasilkan pembacaan ini.

Evidence.sample\_of\_pattern Evidence.lean 11

Ambil setiap kalender lengkap yang tetap ya selamanya setelah pemulihan. Setiap bagian terbatas dari awal memenuhi persyaratan pengamatan yang sesuai.

Evidence.possible Evidence.lean 14

Untuk positif k dan m terikat terkecil yang memungkinkan sampel adalah k ditambah yang lebih kecil dari m dan 2.

Evidence.useful Evidence.lean 28

Agar sampel mungkin dan menjamin pemulihan permanen, terikat harus setidaknya k ditambah 2 dan benar-benar kurang dari k ditambah m.

Evidence.least\_days Evidence.lean 33

Misalkan batas atas yang diketahui n adalah setidaknya k ditambah 2. Jangka waktu terpendek dari jawaban ya yang memberikan jaminan adalah tepatnya n dikurangi k ditambah 1 hari.

Evidence.every\_cut Evidence.lean 48

Tidak peduli berapa banyak jawaban "ya" berturut-turut yang kita lihat, selama k ditambah m negara diperbolehkan kita masih memiliki contoh kontra untuk jaminan.

Evidence.four Evidence.lean 53

Dengan empat negara bagian kedua dua hari dan tiga hari berjalan ya mungkin. Hanya yang lebih panjang yang menjamin permanen.

## 82

**Sebuah jam integer kita bisa berjalan mundur**

Jam menambahkan satu setiap langkah. Tetapkan nol dan pertahankan langkah dan titik awal. Hanya fungsi identitas yang tersisa. Kita masih bisa mengubah tes untuk membaca jam.

Shift.reversible Shift.lean 16

Menambahkan satu pada setiap langkah pada garis bilangan bulat tidak pernah menggabungkan keadaan dan setiap posisi memiliki pendahulu.

Shift.forwards Shift.lean 19

Mulai dari nol di garis bilangan bulat dan tambahkan satu setiap hari. Jumlah hari kemudian cocok dengan bilangan bulat yang dicapai.

Shift.unbounded Shift.lean 26

Jam integer mengunjungi keadaan baru selamanya. Tidak ada batas yang terbatas mencakup keadaan yang dapat dicapai.

Shift.commutant Shift.lean 32

Setiap fungsi dari jam bilangan bulat ke dirinya sendiri yang mempertahankan langkahnya menggeser seluruh garis dengan jarak tetap.

Shift.rigid Shift.lean 55

Jika kita juga menjaga nol tetap, bahkan pergeseran harus nol. Setiap titik tetap di tempatnya.

Shift.without\_origin Shift.lean 60

Tanpa titik awal yang ditunjuk, properti yang tidak berubah di bawah setiap penamaan ulang yang mempertahankan langkah memberikan jawaban yang sama di dua titik.

Shift.template Shift.lean 70

Sebuah jam integer dan satu tes tetap dapat menghasilkan gangguan dari panjang yang dipilih diikuti oleh ya permanen.

Shift.alternative Shift.lean 77

Tes lain setuju sepanjang masa lalu yang tak terbatas sampai hari terakhir dari gangguan dan kemudian tidak pernah mengatakan ya lagi.

Shift.any\_horizon Shift.lean 91

Pilih hari terakhir observasi. Kita selalu dapat beralih ke tes yang setuju sepanjang hari dan pergi gelap segera setelahnya.

Shift.unforced Shift.lean 103

Perbaiki jam integer dan titik awal. Mengubah hanya tes dapat menghasilkan setiap kalender dari nol dan seterusnya.

## 83

**Informasi tersembunyi di awal**

Gunakan langkah reversibel yang sama dan tes tetap yang sama. Kali ini keadaan awal berisi saklar yang pembacaan sebelumnya belum mengungkapkan.

Hidden.orbit Hidden.lean 18

Dalam keadaan yang mencakup saklar, langkah hanya mengubah waktu. Saklarnya tetap ada.

Hidden.reversible Hidden.lean 20

Bahkan dengan saklar disertakan dalam keadaan lengkap, kita masih bisa melacak setiap langkah mundur.

Hidden.state\_at Hidden.lean 25

Mulai dengan saklar di satu posisi. Setelah beberapa hari kita mencapai tanggal yang sesuai dengan saklar yang tidak berubah.

Hidden.twin Hidden.lean 33

Kedua pengaturan saklar setuju sepanjang masa lalu melalui hari terakhir gangguan. Setelah itu salah satu memberikan ya permanen dan yang lain tidak pernah memberikan ya lagi.

Hidden.both\_gaps Hidden.lean 50

Kedua titik awal benar-benar cocok dengan ya awal dan gangguan berikutnya. Premisnya konsisten.

Hidden.two\_outcomes Hidden.lean 54

Di bawah aturan dan tes yang sama, satu titik awal akhirnya memberikan ya selamanya sementara yang lain tidak pernah memberikan ya lagi.

Hidden.same\_full\_state Hidden.lean 61

Jika keadaan lengkap pada dua kali benar-benar cocok, pembacaan setelah jumlah langkah lebih lanjut yang sama juga cocok.

Hidden.externally\_distinct Hidden.lean 67

Tidak ada terjemahan yang dapat melestarikan langkah harian dan pembacaan sambil mengambil titik awal yang pertama ke yang kedua.

## 84

**Batas bawah pada dua jalur yang digabungkan**

Satu kalender pulih secara permanen tepat waktu. Yang lain setuju melalui potongan tetapi kemudian gagal untuk cocok. Hitung semua keadaan yang berbeda yang dikunjungi oleh dua jalur bersama-sama.

Diverge.mismatch Diverge.lean 16

Jika dua catatan pada satu mesin dimulai sama, slot gelap sebelumnya tidak dapat berbagi statusnya dengan slot yang diamati di jalur lain. Untuk slot awal periksa bacaan berikutnya juga.

Diverge.bad\_segment Diverge.lean 34

Pada jalur yang akan gagal kemudian, setiap negara dari nol hingga tetapi tidak termasuk terakhir yang diketahui ya harus berbeda.

Diverge.aligned Diverge.lean 41

Jika jalur bertemu pada waktu yang cocok atau jalur yang gagal bergabung dengan peregangan permanen jalur lain terlalu cepat, mereka tidak dapat menyimpang sesuai kebutuhan.

Diverge.apart Diverge.lean 53

Tak satu pun dari k pertama ditambah 2 negara di jalur pemulihan permanen dapat dibagikan dengan k pertama ditambah m negara di jalur lain.

Diverge.cost Diverge.lean 63

Tambahkan dua himpunan keadaan yang tidak berhubungan. Satu mesin harus memiliki ruang untuk setidaknya dua kali k ditambah m ditambah 2 negara.

## 85

**Bisakah mesin yang sama menampung dua masa depan?**

Garis yang sama dengan titik akhir, dua titik awal dan satu set pembacaan. Setelah melihat setidaknya satu tanda pemulihan masalah di sini.

Common.offset Common.lean 17

Biarkan dua penunjuk mengikuti garis lurus yang sama. Pointer depan dimulai pada slot k plus m dan berhenti di slot terakhir.

Common.persistent Common.lean 27

Dari titik awal utama kita mendapatkan tepat k slot gelap diikuti dengan cahaya permanen.

Common.early Common.lean 36

Dari titik awal yang tertinggal, pembacaan dapat cocok dengan jalur pertama di seluruh sampel, asalkan kita telah mengamati beberapa pemulihan.

Common.extinguished Common.lean 45

Satu slot setelah pengamatan terakhir, penunjuk belakang memberi tidak lagi.

Common.witness Common.lean 53

Di bawah aturan dan pembacaan yang sama, dua titik awal ini benar-benar memberikan perbedaan pendapat yang diperlukan.

Common.budget Common.lean 62

Sebuah garis dengan dua kali k ditambah m ditambah 2 negara memiliki ruang untuk kedua jalur.

Common.sharp Common.lean 72

Setelah kita telah mengamati pemulihan, mesin bersama dapat menghasilkan ketidaksepakatan ini persis ketika ia memiliki setidaknya dua kali k ditambah m ditambah 2 negara.

Common.against\_known Common.lean 78

Misalkan kita tahu satu titik awal memberikan pemulihan permanen dan jumlah total negara jatuh di bawah ambang batas untuk ketidaksepakatan. Titik awal lain yang cocok dengan sampel harus sesuai dengan seluruh kalender juga.

Common.seven\_or\_eight Common.lean 85

Setelah dua hari tidak diikuti oleh dua hari yang diamati ya, tujuh negara bagian bersama tidak dapat mengakomodasi kedua masa depan. Delapan kaleng.

## 86

**Ketika kita belum melihat satu pun pemulihan**

Perlakukan m sama dengan nol secara terpisah. Konstruksi pada halaman sebelumnya membutuhkan m positif.

Before.disjoint Before.lean 9

Sebelum kita melihat pemulihan, dua slot pertama dari jalur lain juga tidak dapat berbagi k pertama ditambah 2 negara yang dibutuhkan oleh jalur permanen.

Before.cost Before.lean 32

Hitung kedua titik awal bersama-sama. Ambiguitas ini membutuhkan setidaknya k ditambah 4 keadaan lengkap.

Before.on\_time Before.lean 62

Dalam contoh tambahan, mulai dari nol membawa kita ke titik akhir tepat waktu dan meninggalkan kita di sana.

Before.waits Before.lean 72

Pointer kedua dimulai pada slot k ditambah 2 dan pertama bergerak ke slot menunggu khusus.

Before.range Before.lean 77

Jika tidak pernah dilepaskan, pointer kedua tetap di slot menunggu dari langkah pertama dan seterusnya.

Before.later Before.lean 87

Jika dilepaskan, penunjuk kedua bergabung dengan jalur asli ke titik akhir satu langkah terlambat.

Before.different Before.lean 98

Dua pengaturan untuk melepaskan memberi penunjuk kedua tidak ada lagi jawaban ya atau kembali satu hari kemudian dari yang direncanakan.

Before.witness Before.lean 110

Kedua contoh ketidaksepakatan, satu hari terlambat dan tidak ada kembali sama sekali, menggunakan hanya k ditambah 4 negara.

Before.zero\_boundary Before.lean 139

Sebelum kita melihat pemulihan apa pun, batas bawah yang tepat untuk model dengan ketidaksepakatan adalah k ditambah 4.

Before.all\_lengths Before.lean 147

Sebelum pertama baru ya, batas bawah adalah k ditambah 4. Setelah kita melihat sebuah ya baru itu menjadi dua kali k ditambah m ditambah 2.

## 87

**Setiap pembacaan dari sekarang**

Sebuah mesin memiliki titik awal, langkah dan tes untuk membacanya. Dua negara dapat dibedakan jika mereka memberikan bacaan yang berbeda pada beberapa hari mendatang.

Observer.suffix Observer.lean 27

Mulai merekam lagi pada keadaan yang dicapai setelah n langkah. Kami membaca bagian dari catatan asli dari slot n dan seterusnya.

Observer.shift Observer.lean 32

Ambil satu langkah dari keadaan tertentu dan kemudian mulai membaca. Ini menjatuhkan persis entri pertama dari catatan asli.

Observer.preserves Observer.lean 38

Terjemahan yang menyimpan langkah-langkah dan pembacaan juga menyimpan semua pembacaan masa depan dari setiap negara.

Observer.agreement Observer.lean 44

Cocokkan titik awal juga dan seluruh kalender sebelum dan sesudah terjemahan setuju.

Observer.route Observer.lean 48

Terjemahan yang mempertahankan awal dan langkah sesuai dengan keadaan lengkap yang dikunjungi kedua belah pihak setiap hari.

Observer.one\_route Observer.lean 52

Jika setiap negara dapat dicapai dari awal, paling banyak satu terjemahan dapat mempertahankan titik awal, langkah dan pembacaan.

Observer.into\_reduced Observer.lean 58

Misalkan semua negara di kedua sisi dapat dicapai dan masa depan membedakan negara di sisi penerima. Catatan yang sama memberikan terjemahan yang unik yang mencakup seluruh sistem itu.

## 88

**Bagaimana kita bisa menghilangkan perbedaan yang tidak bisa kita lihat?**

Ganti setiap negara dengan seluruh catatan masa depan dimulai dari sana. Catatan yang berbeda memberikan jumlah minimum negara yang dapat dibedakan yang kita butuhkan, meskipun beberapa negara bagian internal mungkin tetap tersembunyi.

Minimal.reconstruction Minimal.lean 10

Dua mesin dengan semua negara redundant dihapus memberikan catatan yang sama persis ketika ada pertandingan unik dari seluruh struktur mereka.

Minimal.path Minimal.lean 34

Ambil bagian-bagian yang tersisa dari kalender sebagai negara. Setelah n langkah kita memiliki bagian yang dimulai pada slot n.

Minimal.actual Minimal.lean 44

Sebuah mesin yang dibuat dari bagian-bagian yang tersisa membaca kalender asli hari demi hari.

Minimal.reduced Minimal.lean 50

Masing-masing dari bagian-bagian ini dapat dicapai, dan setiap dua bagian yang berbeda memberikan bacaan yang berbeda di beberapa titik.

Minimal.compress Minimal.lean 62

Jika setiap negara di mesin asli dapat dicapai, ada cara unik untuk memetakan ke mesin hanya mempertahankan kelanjutan yang dapat dibedakan.

Minimal.tails Minimal.lean 67

Mesin yang direduksi memiliki paling banyak n keadaan tepat ketika dua dari n pertama ditambah 1 kelanjutan setuju.

Minimal.lower Minimal.lean 74

Setiap batas atas pada keadaan yang dapat dicapai dari mesin yang menghasilkan kalender yang sama harus mencakup hitungan keadaan mesin yang dikurangi.

Minimal.exact\_memory Minimal.lean 79

Bisakah kita membuat kalender dengan paling banyak n keadaan? Kita hanya perlu memeriksa apakah mesin standar yang dibangun dari kelanjutan-kelanjutan yang mungkin masuk dalam batas tersebut.

Minimal.price Minimal.lean 86

Untuk pemulihan permanen setelah k slot gelap berturut-turut dengan k positif, mesin yang dikurangi membutuhkan persis k ditambah 2 keadaan.

Minimal.invisible Minimal.lean 95

Kalender yang sama bisa datang dari serangkaian langkah yang terbatas atau dari jam bilangan bulat yang mengunjungi posisi baru selamanya.

## 89

**Petunjuk identitas apa yang bisa diberikan kalender kepada kita?**

Posisi pertama sudah diidentifikasi secara independen. Dalam mencari yang kedua, membedakan menguji hanya sampel terbatas dari mengetahui sebelumnya bahwa seseorang cocok seluruh kalender.

Identify.source Identify.lean 14

Jika pertandingan yang diketahui untuk orang pertama harus tetap tetap, sumber posisi kedua yang berbeda harus orang yang memenuhi syarat yang berbeda.

Identify.one\_match Identify.lean 19

Dengan tiga di setiap sisi dan yang pertama sudah diidentifikasi, seluruh pertandingan adalah unik tepat ketika hanya satu dari dua lainnya memenuhi syarat.

Identify.detect Identify.lean 48

Ketika setiap jalur menggunakan negara yang lebih sedikit dari ambang observasi, satu kandidat yang melewati sampel setara dengan pertandingan unik yang sesuai dengan kalender penuh.

Identify.known\_source Identify.lean 56

Misalkan kita sudah tahu persis satu orang cocok seluruh kalender dan dua bersama-sama memiliki terlalu sedikit negara untuk menyembunyikan perbedaan pendapat. Maka hanya orang itu yang bisa melewati sampel.

Identify.zero\_known Identify.lean 63

Jika kita belum melihat pemulihan tetapi masih tahu persis satu orang cocok, jumlah gabungan di bawah k ditambah 4 negara juga memungkinkan kita mengidentifikasi orang itu dari sampel.

Recognition.fits Recognition.lean 16

Berikan dua kandidat titik awal dalam sistem yang sama. Kita sekarang bisa menggunakan gabungan terikat untuk dua jalur dalam contoh tiga orang.

Recognition.distinguishes Recognition.lean 25

Dalam sepasang jalur yang berbeda, persis satu orang cocok dengan seluruh kalender, namun sampel terbatas tidak dapat mengidentifikasi orang itu secara unik.

Recognition.sharp Recognition.lean 39

Jika kita tahu persis satu orang cocok dengan catatan penuh, keadaan yang tepat terikat yang menjamin identifikasi oleh pengamatan terbatas tergantung pada apakah kita sudah melihat pemulihan pertama.

Recognition.demo\_small Recognition.lean 58

Dalam demonstrasi jalur dari titik awal setiap orang mengunjungi paling banyak empat keadaan lengkap.

Recognition.demo\_sample Recognition.lean 68

Hanya satu dari dua orang lainnya dalam demonstrasi mengatakan tidak pada dua hari pertama dan ya dari hari ketiga sampai hari kelima.

Recognition. demo\_identifies Recognition.lean 75

Dalam contoh itu, diberikan orang pertama dan posisi kedua yang berbeda, sampel terbatas menentukan tabel pertandingan yang valid unik.

## 90

**Operasi asli dalam volume sebelumnya dan item 8**

Perbandingan di bawah ini mengimpor dua buku pertama secara terpisah. Di sini kita membandingkan operasi bernilai tunggal dalam buku ini dengan sistem yang menghasilkan sebelumnya dan bertanya apakah operasi itu sendiri dapat menyelesaikan tiga nama.

Calibration.number Comparison.lean 14

Kedua buku tersebut mengekspresikan "tepatnya tiga orang" secara berbeda. Memeriksa setiap bagian menunjukkan bahwa ungkapan-ungkapan itu setara.

Calibration.generation Comparison.lean 23

Refleksi dan kondisi generasi dalam buku sebelumnya cukup untuk membuat operasi pasangannya memenuhi persyaratan buku ini untuk pertukaran dan penamaan ulang sewenang-wenang.

Calibration.all\_choices Comparison.lean 37

Ambil operasi dalam buku ini dan pilih dua orang yang berbeda sebagai titik awal dan rekan-rekannya. Kita bisa menyelesaikan sistem yang memenuhi kondisi generasi sebelumnya.

Calibration.forget\_origin Comparison.lean 50

Dengan lebih dari satu orang, sisihkan titik awal dan refleksi sebelumnya. Kondisi pada operasi yang tersisa adalah persis dua aturan kami.

Calibration.built\_in Comparison.lean 60

Interpretasi sebelumnya mencakup kondisi generasi menurut definisi. Operasi yang dilakukan secara otomatis memenuhi aturan baru.

Calibration.eight Comparison.lean 63

Ayat 8 dalam buku sebelumnya mengatakan bahwa Bapa, Yesus dan Roh Kudus berbeda dan bersama-sama mewakili ketiga orang yang dimaksud.

Calibration.named\_points Comparison.lean 67

Di bawah peran yang diberikan dalam poin 8, menerapkan operasi asli kepada Bapa dan Yesus memberikan orang yang tersisa.

Calibration.every\_eighth Comparison.lean 76

Setelah kita menentukan mana dua orang dalam model baru cocok dengan Bapa dan Yesus, pertandingan ketiga dan seluruh meja yang unik.

Calibration.no\_second Comparison.lean 82

Mengidentifikasi hanya Bapa dan dua pertandingan masih menjaga seluruh operasi. Yang satu mencocokkan orang lain dengan Yesus dan yang lainnya tidak.

## 91

**Bacaan harian pada item 17**

Bandingkan hanya kolom mencatat kehidupan manusia dari hari kematian dalam model sebelumnya. Interpretasinya sudah mengharuskan kehidupan untuk terus setelah pemulihan.

Calibration.Days.clock Comparison.lean 100

Hitung hari kematian sebagai hari pertama. Tambahkan ya awal ke catatan lama dengan ya dari hari ketiga dan seterusnya untuk mendapatkan pola baru.

Calibration. Days.projection Comparison.lean 115

Dalam kolom yang konsisten baik dengan item 17 dari volume sebelumnya dan dengan model dari semua 31 item, menambahkan yes awal memberikan run yang tidak terputus dari jawaban ya mulai tepat pada hari ketiga.

Calibration. Days.admissible Comparison.lean 121

Beberapa tes tetap dapat mencocokkan kolom kalender model sebelumnya bersama dengan hari nol dengan tepat ketika keadaan lengkap hari dua tidak pernah terulang.

Calibration.Days.same\_law Comparison.lean 128

Asalkan dua hari awal tidak mungkin, aturan tetap masih tidak bisa memaksa setiap tes yang diizinkan agar sesuai dengan kalender item 17.

Calibration. Days.reversible\_needs\_infinity Comparison.lean 133

Jika sebuah langkah tidak pernah menggabungkan negara dan kita mendapatkan kalender termasuk hari nol dan item 17, tidak ada batas atas yang terbatas dapat mencakup negara.

Calibration. Days.hidden\_state Comparison.lean 139

Di bawah aturan dan tes yang sama, dua pengaturan switch memberikan catatan sebelumnya yang identik. Satu cocok dengan kalender model yang memenuhi semua 31 item. Yang lainnya gagal bahkan kalender item 17.

Calibration.Days.enough Comparison.lean 148

Dengan paling banyak empat negara, melewati sampel melalui hari kelima memberi kita model dari semua 31 item yang cocok dengan kolom ini.

Calibration. Days.insufficient Comparison.lean 152

Dial empat posisi dengan lampu menyala pada hari ketiga dan keempat tidak bisa muat seluruh kalender dari item 17 sebelumnya.

Calibration. Days.arbitrary\_length Comparison.lean 160

Dengan tidak ada batas pada negara-negara, setiap berjalan terbatas dari jawaban ya yang diamati mengizinkan dua kelanjutan. Satu cocok dengan kolom dan satu gagal cocok.

## 92

**Membandingkan identitas dan kalender bersama**

Kami masih membandingkan hanya satu identitas dan satu kolom kalender. Model sebelumnya memenuhi semua 31 item. Data lain yang sesuai dengan dua fitur tersebut masih membutuhkan alasan independen untuk semua 31.

Calibration.Joint.dated Comparison.lean 182

Untuk model sebelumnya tertentu yang sudah memenuhi item 17, pola kalender buku ini setara dengan ya pada hari nol dan persetujuan hari demi hari dari kematian dan seterusnya.

Calibration. Joint.coordinate Comparison.lean 188

Setelah kita menetapkan kondisi kalender sebelumnya, membandingkan orang pertama dan pembacaan harian sama dengan kondisi proyek baru untuk mencocokkan dua posisi.

Calibration. Joint.identification Comparison.lean 195

Jika model sebelumnya memenuhi semua 31 item dan setiap jalur mengunjungi paling banyak empat negara, kandidat unik yang melewati sampel memberikan persis satu cara untuk mencocokkan identitas menggunakan kolom itu.

Calibration. Joint.actual\_example Comparison.lean 201

Di antara model-model sebelumnya yang kami kumpulkan, salah satunya memiliki kecocokan unik dengan demonstrasi kami pada orang pertama dan satu kolom kalender.

Calibration. Joint.same\_record Comparison.lean 210

Ubah tombol tersembunyi dari kandidat yang dipilih. Rekor semua orang selama hari kedua tetap sama.

Calibration.Joint.detected Comparison.lean 222

Dengan satu dari tiga orang yang sudah cocok dengan yang pertama, menghidupkan saklar orang lain dapat memberikan kecocokan unik untuk dua potongan informasi dalam model sebelumnya.

Calibration.Joint.nobody Comparison.lean 236

Dengan matikan, kalender dari kematian ke depan gagal item 17 dari buku sebelumnya untuk setiap orang kita bisa memilih.

Calibration. Joint.all\_structure Comparison.lean 241

Pertahankan operasi tiga orang, orang pertama, aturan, tes dan dua hari pertama tetap. Perbedaan pada hari ketiga dapat meninggalkan satu sisi dengan pertandingan unik dan yang lain tanpa.

Halaman · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[Beberapa premis dan ajaran Kristen](book-4-1.md#1)

[Panduan membaca](README.md) · [Baca bersama (5)](lessons.md) · [Ayat-ayat Alkitab (66)](scripture.md) · [Pertanyaan Alkitab (265)](questions.md) · [Premis (144)](premises.md) · [Kesimpulan (49)](claims.md)
