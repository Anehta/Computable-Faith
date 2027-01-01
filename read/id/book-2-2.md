# Credo · 2 · Dari keberadaan menuju Kristus? · 41–72

[Panduan membaca](README.md) · [Baca bersama (5)](lessons.md) · [Ayat-ayat Alkitab (66)](scripture.md) · [Pertanyaan Alkitab (265)](questions.md) · [Premis (144)](premises.md) · [Kesimpulan (49)](claims.md)

Bahasa Indonesia · [English](../en/book-2-2.md) · [简体中文](../zh-Hans/book-2-2.md) · [Indeks bahasa](../../LANGUAGES.md)

> Draf ini memuat terjemahan mesin yang mungkin keliru. Bandingkan teks ini dengan aslinya sebelum mengajar atau membagikannya. Bagian berbahasa Inggris ditandai dengan EN.

Nomor halaman mengikuti buku asli. Lihat buku asli untuk memeriksa gambar, rumus, dan percobaan.

Halaman · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72)

## 41

**Bagaimana kita mengatakan “setidaknya sebanyak ini”?**

Pertama pastikan kita bisa menghitung jumlah benda yang dibutuhkan. Kemudian gabungkan pertanyaan-pertanyaan yang lebih kecil ke dalam tabel jawaban berdasarkan nomor.

Equality.fill\_depth Spectrum.lean 43

Meminta berturut-turut untuk objek yang lebih berbeda menambahkan jumlah yang sama dari quantifiers bersarang.

Equality.makes\_space Spectrum.lean 50

Setelah kita menemukan sejumlah objek yang berbeda, tidak ada daftar yang lebih pendek dapat berisi mereka semua.

Equality.fill\_correct Spectrum.lean 64

Mengingat beberapa objek yang berbeda di tangan, kita dapat menemukan jumlah yang dibutuhkan dari yang segar tepat ketika kapasitas total cukup.

Equality.atLeast\_correct Spectrum.lean 85

Kalimat yang kita tulis untuk "setidaknya ini banyak" benar-benar mengekspresikan batas bawah pada hitungan.

Equality.capacity Spectrum.lean 88

Sebuah ruangan dengan jumlah kursi tetap dapat mengakomodasi sebuah kelompok tepat ketika orang-orang tidak lebih banyak dari kursi.

Equality.sharp Spectrum.lean 98

Untuk menguji apakah ada setidaknya satu objek lagi, berhenti satu singkat memberikan jawaban yang salah. Secara umum kita tidak bisa menurunkan batas pada cek.

Equality.word\_ok Spectrum.lean 109

Menulis program ya atau tidak sebagai kalimat logis mempertahankan jawabannya.

Equality.yes\_branch Spectrum.lean 112

Ketika kondisi ini berlaku, kita hanya perlu jawaban pertama dari dua jawaban.

Equality.no\_branch Spectrum.lean 117

Ketika kondisi gagal, kita hanya perlu jawaban kedua.

## 42

**Pertanyaan apa yang berada di luar bahasa itu sendiri?**

Kita hanya menggunakan logika orde pertama, kesetaraan dan variabel tanpa makna lebih lanjut. Menambahkan nama, warna atau hubungan membutuhkan studi baru.

Equality.profile\_correct Spectrum.lean 126

Ubah jawaban untuk setiap hitungan menjadi urutan pertanyaan. Untuk setiap hitungan di luar batas yang dipilih, gunakan jawaban terakhir lagi.

Equality.profile\_depth Spectrum.lean 140

Pertanyaan tentang hitungan tetap dalam batas yang dipilih pada bersarang.

Equality.sizes\_only Spectrum.lean 153

Dalam bahasa dengan kesetaraan saja, setiap kalimat tanpa variabel terbuka dapat diganti dengan kombinasi ambang pada hitungan. Ini bekerja di domain terbatas dan tak terbatas.

Equality.spectra Spectrum.lean 165

Daftar nilai kebenaran untuk setiap ukuran mulai dari nol. Kalimat yang hanya menggunakan kesetaraan mengungkapkan daftar yang akhirnya berhenti berubah.

Equality.formula\_fixed Spectrum.lean 189

Dengan hanya satu tempat yang tersisa untuk mengidentifikasi objek dan tidak ada nama tambahan atau hubungan, mengubah nama segala sesuatu mempertahankan penilaian.

Equality. formulas\_cannot\_name Spectrum.lean 193

Jika rumus semacam ini memilih persis satu objek, tidak mungkin ada dua objek yang berbeda untuk memulai.

Equality.no\_parity Spectrum.lean 197

Tidak ada kalimat tunggal yang hanya menggunakan kesetaraan dapat menguji apakah ukuran itu genap untuk setiap ukuran terbatas positif.

Equality.nat\_room Spectrum.lean 205

Tidak peduli berapa banyak tempat yang kita tentukan, ada cukup banyak bilangan asli yang berbeda untuk mengisi mereka.

Equality.no\_finiteness Spectrum.lean 209

Setiap kalimat menggunakan kesetaraan saja yang berlaku di setiap domain tak terbatas juga berlaku di domain tak terbatas dari semua bilangan asli.

## 43

**Ada di sini dan ada di mana-mana**

Kebutuhan selalu relatif terhadap kemungkinan yang kita akui. Menemukan sesuatu di sini tidak memberi kita hak untuk menganggap setiap kasus adalah nonempty.

Possibility.unavoidable Possibility.lean 21

Ketika setiap hal harus datang dengan segala sesuatu yang dibutuhkan, sebuah kasus adalah nonempty tepat ketika sumber umum hadir.

Possibility.necessary\_iff Possibility.lean 25

Ketika semua ketergantungan dihormati, sumber umum hadir dalam setiap kasus persis ketika setiap kasus adalah nonempty.

Possibility. one\_necessary\_source Possibility.lean 30

Gabungkan tiga aturan untuk sumber umum dengan dua kondisi pada setiap dunia. Setiap dunia tidak kosong dan berisi apa pun yang dibutuhkan anggotanya. Maka satu sumber yang unik hadir di mana-mana.

Possibility. path\_characterization Possibility.lean 42

Setiap daftar yang menghormati ketergantungan dan termasuk A harus termasuk B persis ketika kita dapat mengikuti ketergantungan dari A ke B.

Possibility. robust\_necessity Possibility.lean 46

Di antara semua daftar yang tidak kosong yang menghormati ketergantungan, sumber umum saja yang sangat diperlukan untuk setiap daftar.

Possibility. no\_modal\_shortcut Possibility.lean 59

Bahkan dengan sesuatu di sini dan sumber unik dalam diagram, memungkinkan satu daftar kosong mengesampingkan apa pun yang hadir di mana-mana.

Possibility.shifting Possibility.lean 69

A dan B bergantian. Seseorang selalu hadir, namun tidak ada yang hadir setiap saat.

Possibility. common\_by\_omission Possibility.lean 82

Misalkan tidak ada daftar kosong, kita dapat menggabungkan ketidakhadiran dari dua daftar, dan satu daftar terbatas. Setidaknya satu orang tidak pernah absen.

Possibility.endless\_loss Possibility.lean 106

Terus angkat titik awal dari daftar bilangan bulat. Setiap daftar tidak kosong dan kita bisa terus mempersempitnya. Akhirnya setiap bilangan bulat keluar.

Possibility. indistinguishable\_doubles Possibility.lean 114

Dua orang mungkin selalu muncul bersama-sama bahkan ketika semua aturan berlaku. Kehadiran konstan sendiri meninggalkan keunikan terbuka.

## 44

**Jika orang-orang hadir bersama-sama, mengapa jumlah mereka masih belum pasti?**

Mempersempit daftar sejauh mungkin hanya menunjukkan bahwa semua orang yang tersisa selalu hadir. Kita masih harus bertanya apakah ada dua yang bisa dibedakan.

Presence.minimum Presence.lean 23

Jika kita dapat menggabungkan ketidakhadiran dan memiliki satu daftar terbatas, beberapa daftar berisi persis orang-orang yang selalu hadir.

Presence.iff\_minimum Presence.lean 49

Diberikan satu daftar terbatas, kita dapat menggabungkan dua set ketidakhadiran persis ketika ada daftar yang berisi semua dan hanya orang-orang yang selalu hadir.

Presence.unique\_pattern Presence.lean 55

Kondisi dalam daftar memastikan setidaknya satu orang selalu hadir. Semua orang seperti itu memiliki satu pola penampilan.

Presence.unique\_bearer Presence.lean 61

Memerlukan daftar yang memisahkan setiap pasangan orang yang berbeda memberi kita jaminan lebih lanjut bahwa hanya satu orang yang selalu hadir.

Presence.joint\_room Presence.lean 72

Dalam contoh di mana satu orang adalah opsional dan semua orang lain selalu hadir, kita dapat mempertahankan ketidakhadiran dari dua daftar sekaligus.

Presence.necessary\_room Presence.lean 80

Dalam contoh ini semua orang kecuali orang opsional selalu hadir.

Presence.mem\_enum Presence.lean 92

Daftar terbatas angka yang kita hasilkan benar-benar mencakup setiap angka dalam rentang yang ditentukan.

Presence.any\_size Presence.lean 103

Setiap bilangan bulat positif bisa menjadi jumlah orang yang selalu hadir. Bahkan jika daftarnya berbeda, orang-orang itu dapat berbagi satu pola penampilan.

## 45

**Bagaimana ketergantungan individu membentuk jalur?**

Di sini kita mengikuti panah dari hasil kembali ke kondisi. Mengakhiri setiap jalur, bergabung kembali cabang dan menghubungkan diagram masing-masing mengatasi masalah yang berbeda.

Path.one Dependence.lean 20

Ketergantungan langsung tunggal sudah menjadi jalur ketergantungan.

Path.append Dependence.lean 22

Jika kamu bisa mencapai A lalu pergi dari A ke B, menyatukan kedua jalur itu akan membawamu ke B.

Path.along Dependence.lean 27

Sebuah properti yang dilestarikan di sepanjang setiap tepi dilestarikan sepanjang jalan ke ujung lain dari setiap jalur yang terbatas.

Ground.pinned Dependence.lean 56

Menelusuri kembali dari titik tanpa prasyarat hanya membawa kita ke titik itu sendiri.

Ground.bound Dependence.lean 61

Jika setiap pencarian mundur berakhir, kita bisa mendapatkan dari titik mana pun ke satu tanpa prasyarat lebih lanjut.

Ground.normal Dependence.lean 72

Jika setiap pencarian mundur berakhir dan setiap garpu dapat bergabung kembali, kita hanya mencapai satu titik awal akhir dari tempat tertentu.

Ground.transport Dependence.lean 90

Jika setiap pencarian mundur berakhir dan cabang dapat bergabung kembali, dua titik terhubung ketika kita mengabaikan arah panah mengarah kembali ke titik awal yang sama.

Ground.one\_source Dependence.lean 100

Jaringan yang tidak kosong, penghentian setiap pencarian mundur, cabang yang dapat bergabung kembali dan diagram yang terhubung bersama menjamin sumber umum yang unik.

Forks.without\_contact Forks.lean 11

Simpan pengakhiran dan aturan untuk garpu tetapi biarkan dua titik terisolasi. Kita bisa kehilangan sumber yang sama.

Forks.without\_join Forks.lean 28

Pertahankan keterkaitan dan penghentian tetapi biarkan satu hal bergantung pada dua kondisi yang tidak terkait. Sekali lagi kita bisa kehilangan sumber yang sama.

## 46

**Apakah memiliki sumber menyingkirkan melacak kembali selamanya?**

Mampu mencapai tempat yang sama pada akhirnya berbeda dengan memiliki setiap jalan berakhir.

Ground.near\_forward Dependence.lean 106

Setiap rute yang bisa kita ikuti di sepanjang panah tetap terbuka setelah kita menghapus arah.

Ground.near\_backward Dependence.lean 111

Hapus arah dan kita juga dapat mengikuti rute sepanjang panah terbalik.

Ground.conditions Dependence.lean 116

Dengan sumber umum tidak ada bagian yang terisolasi. Cabang dari setiap garpu dapat bertemu di sumbernya.

Ground.exact Dependence.lean 122

Dalam jaringan nonempty di mana setiap pencarian ke belakang berakhir, memiliki sumber umum yang unik setara dengan terhubung dengan setiap garpu yang dapat bergabung kembali.

Ground.unique\_primitive Dependence.lean 126

Setelah kita memiliki sumber umum tanpa prasyarat, tidak ada titik awal independen kedua dalam diagram.

Ground.rank Dependence.lean 129

Jika tingkat yang ditandai dengan nomor asli secara ketat menurun dengan setiap langkah mundur, pencarian harus berakhir.

Forks.without\_stop Forks.lean 51

Setiap nomor tergantung pada yang lebih besar. Diagram terhubung dan cabang dapat bertemu, namun kita tidak pernah mencapai titik awal.

Forks. termination\_not\_required Forks.lean 76

Pada setiap langkah kita bisa pergi langsung ke nol atau terus pergi ke angka yang lebih besar. Masih ada sumber umum yang unik, namun beberapa jalur tidak pernah berakhir.

## 47

**Apa yang bisa kita pelajari dari catatan tersebut?**

Mampu mencari jawaban hanya membutuhkan korespondensi. Ini meninggalkan terbuka apakah seseorang telah belajar untuk menggunakannya atau dapat mengontrol hasilnya.

Info.readable\_iff Information.lean 35

Kita dapat mencari jawaban dari sinyal saja tepat ketika jawabannya sama dalam dua situasi yang memberikan sinyal itu.

Info.complete\_iff Information.lean 45

Sebuah sinyal menjawab setiap pertanyaan ya-atau-tidak tentang uji coba jika dan hanya jika uji coba yang berbeda selalu memberikan sinyal yang berbeda.

Info.propagate Information.lean 54

Misalkan ada satu sumber umum, setiap pencarian ke belakang berakhir dan masukan menentukan hasil hilir. Catatan identik pada sumber kemudian memberikan catatan identik di seluruh jaringan.

Info.source\_criterion Information.lean 63

Dalam jaringan deterministik ini sumber dapat membedakan semua percobaan persis ketika catatan dari seluruh jaringan bersama-sama dapat membedakan mereka.

Info.first\_difference Information.lean 71

Jika jaringan berubah dan masukan menentukan hasil hilir, hanya sumber yang dapat berubah sementara semua masukan langsung tetap tetap.

Info.frozen Information.lean 83

Ketika input menentukan hasil hilir dan setiap pencarian ke belakang berakhir, memperbaiki sumber umum memperbaiki seluruh jaringan.

Info.powers Information.lean 87

Jika sinyal membedakan setiap kasus, mampu mengaturnya untuk setiap nilai yang mungkin setara dengan mampu merealisasikan setiap deskripsi kasus yang dapat dicapai.

Info.signal\_not\_control Information.lean 96

Tampilan yang sama membedakan dua situasi. Satu pengontrol dapat memilih keduanya dan yang lain hanya dapat memilih satu. Melihat perbedaannya tidak menjamin kontrol.

Info.internal\_limit Information.lean 106

Jika setiap negara hanya dapat mengkodekan satu pertanyaan, setidaknya satu pertanyaan ya atau tidak tentang negara akan hilang dari daftar.

Info.two\_laws Information.lean 118

Dua titik dengan ketergantungan satu arah tunggal memenuhi ketiga kondisi. Jalur berakhir, cabang dapat bergabung kembali dan diagram terhubung.

Info.need\_local\_law Information.lean 129

Izinkan titik hilir untuk berubah sendiri. Sumber dapat tetap tetap sementara catatan gabungan masih menceritakan dua kasus yang terpisah.

## 48

**Bagaimana kita bisa menghubungkan dua nama?**

Pertama membutuhkan petunjuk yang konsisten. Baca setiap link orang yang sama di kedua arah dan ikuti link satu per satu sepanjang rantai.

Names.rev Names.lean 25

Jika rantai petunjuk dari orang yang sama mengarah dari A ke B, itu juga mengarah dari B ke A.

Names.trans Names.lean 30

Jika bukti menghubungkan A dengan B sebagai orang yang sama, dan juga menghubungkan B dengan C dengan cara itu, maka bukti tersebut menghubungkan A dengan C.

Names.same Names.lean 32

Jika setiap petunjuk orang yang sama dapat diandalkan, rantai petunjuk ini masih mengidentifikasi satu orang.

Names.conflict Names.lean 40

Jika catatan yang dapat diandalkan mengatakan bahwa nama-nama dari dua kelompok yang berbeda merujuk kepada orang-orang yang berbeda, orang-orang dalam kelompok-kelompok itu pastilah berbeda.

Names.card Names.lean 48

Dua nama dihubungkan oleh tautan orang yang sama persis ketika daftar nama yang dapat diakses dari masing-masing identik.

Names.faithful Names.lean 55

Tanpa konflik, kita bisa menetapkan orang yang berbeda untuk setiap kelompok nama yang terhubung dan memenuhi semua petunjuk.

Names.consistent Names.lean 59

Menetapkan semua nama kepada orang-orang adalah mungkin persis ketika tidak ada pasangan secara eksplisit disebut berbeda juga terhubung oleh link orang yang sama.

Names.equality Names.lean 65

Dengan petunjuk yang konsisten dan tidak ada batasan jumlah orang, dua nama harus merujuk pada orang yang sama hanya jika rantai petunjuk orang yang sama menghubungkan mereka.

## 49

**Kapan kita bisa menyingkirkan orang lain?**

Bisakah kita menggabungkan dua nama? Bandingkan pertanyaan serupa di jaringan. Jika semua orang harus melalui satu orang, apakah itu mengesampingkan tim sukses lainnya?

Names.fuse Names.lean 71

Begitu kita mengganti angka B dengan angka A, keduanya memiliki angka yang sama.

Names.changed Names.lean 73

Ketika kita menggabungkan hanya dua kelompok angka, setiap angka yang sebelumnya berbeda yang menjadi sama harus datang dari kedua kelompok tersebut.

Names.can\_merge Names.lean 82

Jika tidak ada petunjuk mengatakan bahwa dua kelompok nama orang yang berbeda, memperlakukan mereka sebagai satu orang masih sesuai setiap kondisi yang diketahui.

Names.inequality Names.lean 92

Dengan petunjuk yang konsisten, dua nama harus mengacu pada orang yang berbeda jika dan hanya jika setidaknya satu petunjuk antara dua kelompok mengatakan orang-orang itu berbeda.

Names.undecided Names.lean 98

Tanpa rantai orang yang sama atau bukti orang yang berbeda, kita bisa mengatur satu kasus dengan satu orang dan yang lain dengan dua orang.

Names.elimination Names.lean 104

Jika daftar itu benar-benar mencakup semua orang dan kita telah menyingkirkan semua kandidat lainnya, kita dapat mengidentifikasi yang tersisa.

Network.aligns Network.lean 10

Dalam jaringan uji coba, orang yang memutuskan apakah tim mencakup semua rute adalah orang yang harus melewati setiap rute ke terminal umum.

Network.one Network.lean 24

Tandai kedua terminal sebagai orang juga. Masih hanya ada satu orang yang harus dilalui semua rute.

Network.both\_teams Network.lean 36

Bahwa satu orang saja dapat menutupi semua rute. Yang lain juga bisa berhasil dengan menutupi kedua terminal.

Network.weaker Network.lean 44

Bahkan dengan hanya satu orang di setiap rute, kedua tim dalam divisi dapat berhasil. Kedua persyaratan berbeda dalam kekuatan.

## 50

**Titik-titik apa saja yang harus dilalui setiap rute?**

Tentukan titik mana yang mungkin kita gunakan di sepanjang jalur. Jika jalur melalui wilayah itu ada, kita bisa mempelajari titik mana yang dibutuhkan setiap rute.

Route.start Routes.lean 19

Sebuah wilayah yang memungkinkan rute lengkap harus mencakup titik awal.

Route.last Routes.lean 24

Sebuah wilayah yang memungkinkan rute lengkap juga harus mencakup tujuannya.

Route.relax Routes.lean 29

Memperluas wilayah dan setiap rute sebelumnya terbuka tetap terbuka.

Route.prepend Routes.lean 34

Tambahkan satu langkah di depan dan sertakan titik awal baru di wilayah itu untuk membuat rute yang lebih panjang.

Route.append Routes.lean 38

Dua jalur yang bertemu ujung ke ujung di wilayah yang sama juga membentuk jalur di wilayah itu.

Route.plain Routes.lean 43

Menghapus pembatasan pada titik-titik di sepanjang jalan dan setiap rute sebelumnya terbuka tetap terbuka.

Route.paths Routes.lean 48

Jika ada jalan, kita bisa mengikutinya ketika setiap titik diizinkan.

Route.tails Routes.lean 53

Dari setiap titik sepanjang rute yang diizinkan kita dapat melanjutkan ke tujuan aslinya.

Route.trim Routes.lean 58

Menghilangkan titik-titik yang tidak dapat dicapai dari tempat awal sebelumnya mempertahankan bagian rute ini melalui titik awal saat ini.

RouteOrder.closed Routes.lean 71

Jika menelusuri kembali satu langkah pada satu waktu harus berakhir, menelusuri kembali setidaknya satu langkah pada satu waktu tidak bisa terus selamanya.

RouteOrder.lower\_of\_ne Routes.lean 80

Pergi dari titik A ke titik B yang berbeda membutuhkan setidaknya satu langkah.

RouteOrder.no\_loop Routes.lean 85

Jika setiap pencarian mundur berakhir, tidak ada jumlah positif langkah dapat membawa kita kembali ke tempat yang sama.

## 51

**Dalam urutan apa kita harus melewati poin-poin itu?**

Melacak pesan dari penerima kembali ke sumber. Jika setiap rute kembali dari B melewati C, maka C lebih dekat ke sumber daripada B atau B itu sendiri.

RouteOrder.antisym Routes.lean 89

Misalkan setiap pencarian ke belakang harus berhenti. Jika kita dapat melacak A kembali ke B dan B kembali ke A, mereka harus berada di posisi yang sama.

RouteOrder.minimal Routes.lean 95

Ketika setiap pencarian ke belakang berakhir, setiap set tidak kosong dari titik kandidat memiliki setidaknya satu dari yang kita dapat melacak kembali ke tidak ada kandidat lain.

RouteOrder.self Routes.lean 108

Setiap rute yang dimulai pada suatu titik termasuk titik itu.

RouteOrder.endpt Routes.lean 109

Semua rute ke tujuan tertentu termasuk tujuan itu.

RouteOrder.transfer Routes.lean 111

Jika titik yang diperlukan berbeda dari titik awal, itu tetap tidak dapat dihindari setelah langkah pertama.

RouteOrder.below Routes.lean 114

Jika kita bisa mencapai sumbernya, kita juga bisa mencapai setiap titik yang terletak di semua jalan menuju itu.

RouteOrder.comesAfter Routes.lean 117

Setiap jalan menuju sumber melewati A. Setiap jalan dari A menuju sumber melewati B. Jadi jalan aslinya harus melewati B juga.

RouteOrder.if\_children Routes.lean 120

Sebelum kita mencapai sumber, jika suatu titik tidak dapat dihindari setelah setiap langkah pertama yang mungkin, itu sudah tidak dapat dihindari.

RouteOrder.compare Routes.lean 127

Titik-titik pada setiap rute dari tempat tertentu ke sumber memiliki urutan. Setidaknya satu dari dua terletak pada setiap rute dari yang lain ke sumber.

RouteOrder.nearest Routes.lean 142

Dari setiap kelompok yang tidak kosong dari poin tak terhindarkan bersama kita dapat memilih yang paling dekat dengan sumbernya. Semua yang lain harus melewati itu untuk mencapai sumber.

## 52

**Kapan pertemuan berpasangan menyiratkan bahwa satu orang hadir sepanjang?**

Hitung hanya poin yang ditandai sebagai orang di muka. Rute dapat berbagi mesin tanpa berbagi satu orang.

Bottleneck.flip Bottleneck.lean 25

Jika rute dari A dan B berbagi titik yang tak terhindarkan, menukar A dan B mempertahankan fakta itu.

Bottleneck.backwards Bottleneck.lean 29

Jika tanda-tanda pada dua jalur tidak memiliki tumpang tindih, menukar jalur membuat mereka terpisah.

Bottleneck.consolidate Bottleneck.lean 35

Anggaplah setiap kemungkinan langkah mundur berikutnya di sisi ini berbagi orang yang tidak dapat dihindari dengan sisi lain. Kita bisa menemukan satu orang kedua belah pihak harus sudah melewati.

Bottleneck.advance Bottleneck.lean 48

Jika kedua belah pihak tidak memiliki orang yang tidak dapat dihindari secara umum, satu sisi yang masih kurang dari sumber dapat mengambil setidaknya satu langkah mundur dan menjaga properti itu.

Bottleneck.lift Bottleneck.lean 55

Misalkan dua rute berbagi tidak ada orang. Jika titik yang ingin kita tambahkan tidak berbagi orang dengan rute lain, kita dapat dengan aman menambahkan langkah itu.

Bottleneck.base Bottleneck.lean 63

Ketika satu ujung sudah menjadi sumber dan kedua belah pihak tidak berbagi orang yang tak terhindarkan, kita bisa langsung memilih dua rute yang tidak berbagi orang.

Bottleneck.disjoint\_routes Bottleneck.lean 70

Jika setiap pencarian mundur berakhir, dua sisi dengan tidak ada orang yang tak terhindarkan memiliki rute lengkap yang tidak berbagi orang sama sekali.

Bottleneck.pair\_iff Bottleneck.lean 92

Setiap pasangan rute ditelusuri kembali dari dua penerima berbagi orang tepat ketika ada satu orang tidak ada pihak bisa menghindari.

Bottleneck.common Bottleneck.lean 113

Diberikan sumber dan penerima, misalkan setiap pencarian mundur berakhir dan setiap pasangan rute lengkap berbagi orang. Di antara orang-orang di setiap rute, persis satu yang paling dekat dengan sumbernya.

Bottleneck.from\_gate Bottleneck.lean 130

Jika satu orang berada di setiap rute, dua rute tentu saja akan bertemu dengan orang itu.

Bottleneck.criterion Bottleneck.lean 133

Di bawah kondisi jaringan kami, menguji apakah setiap pasangan rute berbagi orang adalah setara dengan menguji untuk utusan umum yang unik yang paling dekat dengan sumbernya.

Bottleneck.failure Bottleneck.lean 139

Jika tidak ada orang di setiap rute melalui jaringan, kita dapat memilih dua rute yang berbagi tidak ada orang.

## 53

**Menelusuri perbedaan dalam apa yang kita terima kembali ke pengirim**

Tempatkan semua pesan penerima bersama. Jika input menentukan output, perbedaan dalam output mengarah kembali ke perbedaan hulu.

Transmission.trace\_change Transmission.lean 22

Dalam jaringan di mana masukan menentukan hasil hilir, catatan yang berbeda pada penerima memungkinkan kita menelusuri jalur perbedaan sepanjang jalan kembali ke sumbernya.

Transmission. carries\_difference Transmission.lean 40

Jika catatan hilir membedakan dua percobaan, catatan di setiap pos yang tidak dapat dihindari harus membedakan mereka juga.

Transmission.clarity Transmission.lean 46

Jika catatan yang diterima membedakan semua kasus, catatan di setiap pos umum untuk setiap rute juga membedakan mereka semua.

Transmission.source\_clear Transmission.lean 54

Jika catatan yang diterima membedakan semua kasus, catatan di sumber juga membedakan mereka semua.

Transmission.read\_together Transmission.lean 58

Dalam kondisi ini sumber dan posting bersama dapat menjawab pertanyaan ya atau tidak yang sama tentang percobaan dari catatan mereka.

Transmission.source Transmission.lean 91

Di bawah kondisi jaringan penuh ada sumber umum tunggal. Hal ini hadir dalam setiap kasus dan catatan yang membedakan semua percobaan.

Transmission.channel Transmission.lean 97

Untuk sumber seperti itu ada persis satu pos manusia terdekat umum untuk setiap rute. Ini menempati tempat yang berbeda dari sumber dan membedakan hanya sebagai banyak percobaan.

Transmission.combined Transmission.lean 104

Membawa kedua argumen ke dalam satu jaringan mengidentifikasi kedua sumber umum yang unik dan pos bersama yang paling dekat dengannya.

Transmission.no\_visibility Transmission.lean 111

Jika catatan hilir gagal membedakan semua uji coba, kita dapat memberikan contoh di mana sumber membedakan uji coba yang tidak dapat dihindari pos.

## 54

**Menggabungkan daftar dari banyak orang**

Mulailah dengan metode matematika umum. Tambahkan satu orang pada satu waktu dan biarkan setiap rantai daftar bersarang digabungkan.

Chain.le\_self Chain.lean 26

Semua orang dalam daftar milik daftar itu.

Chain.antisym Chain.lean 28

Jika masing-masing dari dua daftar berisi yang lain, mereka daftar orang yang sama.

Chain.trans Chain.lean 31

Semua orang dalam daftar A ada di daftar B. Semua orang dalam daftar B ada di daftar C. Jadi semua orang di daftar A ada di daftar C.

Chain.member Chain.lean 34

Gabungkan orang-orang dari beberapa daftar dan masing-masing daftar asli yang terkandung dalam satu gabungan.

Chain.extend Chain.lean 50

Menambahkan orang yang dipilih membuat semua orang yang sudah ada dalam daftar.

Chain.compareWith Chain.lean 52

Bandingkan setiap tahap dengan tahap yang memenuhi aturan untuk menambahkan satu orang pada satu waktu. Tahap lainnya cocok di dalamnya atau sudah berisi langkah berikutnya.

Chain.tight Chain.lean 72

Setiap tahap yang kita bangun sesuai spesifikasi memenuhi aturan untuk menambahkan satu orang pada satu waktu.

Chain.tower Chain.lean 102

Daftar yang dibudidayakan dengan cara yang ditentukan dapat dibandingkan. Dari dua apapun, satu harus mengandung yang lain.

Chain.top Chain.lean 108

Pilih orang baru setiap kali ada yang hilang dan izinkan daftar bersarang untuk digabungkan. Kita akhirnya bisa memasukkan semua orang.

Chain.induction Chain.lean 120

Misalkan sebuah properti berlaku untuk daftar kosong, bertahan menambahkan setiap orang dan bertahan menggabungkan daftar bersarang. Maka itu berlaku untuk daftar semua orang.

## 55

**Berapa banyak tiga aturan voting menyiratkan bersama-sama?**

Lebih banyak suara ya tidak bisa menyakiti. Membalikkan setiap suara membalikkan hasil. Menghitung baris terlebih dahulu dan kolom terlebih dahulu memberikan jawaban yang sama pada setiap tabel persegi.

Selection.endpoints Selection.lean 31

Jika lebih banyak suara "ya" tidak bisa membahayakan dan membalikkan semua suara membalikkan hasil, penolakan bulat kalah dan persetujuan bulat menang.

Selection.exclusive Selection.lean 36

Berdasarkan dua aturan ini, dua tim tanpa anggota bersama tidak dapat masing-masing membawa proposal sendiri.

Selection.no\_split Selection.lean 40

Ketika ketiga aturan voting berlaku, dua tim yang kalah secara terpisah juga kalah bersama.

Selection.chain\_limit Selection.lean 68

Ambil rantai tim kalah yang bersarang dengan panjang apapun. Tiga aturan menjamin bahwa bahkan tim gabungan kalah.

Selection.single Selection.lean 86

Bahkan dengan jumlah pemilih yang tak terbatas, tiga aturan memastikan bahwa seseorang dapat membawa proposal dengan satu suara.

Selection.individual Selection.lean 95

Misalkan lebih banyak suara "ya" tidak akan merugikan dan membalikkan setiap suara membalikkan hasilnya. Jika satu orang bisa menang sendirian, proposal harus kalah tanpa orang itu.

Selection.identity Selection.lean 106

Jika hasil setiap pemungutan suara selalu cocok dengan baik suara A dan suara B, A dan B harus orang yang sama.

Selection.exactly\_one Selection.lean 109

Bersama-sama tiga aturan memberikan unik menentukan pemilih. Hasilnya selalu sesuai dengan jawaban orang itu.

Selection.point\_laws Selection.lean 114

Memilih satu pemilih yang menentukan di muka dan mengambil jawaban orang itu sebagai hasilnya benar-benar memenuhi ketiga aturan.

Selection.as\_point Selection.lean 117

Jika aturan setuju dengan satu orang's vote dalam setiap pemungutan suara, itu adalah fungsi yang sama seperti membaca bahwa suara secara langsung.

Selection.characterization Selection.lean 122

Ketiga kondisi voting bersama-sama setara dengan memiliki tepat satu pemilih yang suaranya selalu menentukan hasilnya.

Selection.no\_anonymous Selection.lean 132

Dengan dua orang yang berbeda, kita tidak bisa menjaga ketiga kondisi dan juga bersikeras bahwa pertukaran dua suara tidak pernah mengubah hasilnya.

## 56

**Apa yang bisa berubah jika kita menjatuhkan satu aturan?**

Periksa tiga kondisi pada contoh kecil. Kemudian tanyakan secara terpisah tentang membantu semua orang bersama-sama dan membantu setiap orang secara individu.

Choices.more\_mono Choices.lean 19

Ketika mayoritas dari tiga sudah menyetujui, satu suara lagi tidak bisa menyebabkan kerugian.

Choices.more\_dual Choices.lean 25

Mengubah ketiga suara dan hasil mayoritas terbalik juga.

Choices.table\_result Choices.lean 33

Di meja persegi tiga orang yang sama, mengambil mayoritas baris pertama menang dan mengambil mayoritas kolom pertama kalah.

Choices.without\_exchange Choices.lean 36

Mayoritas suara di antara tiga memenuhi dua aturan pertama. Tanpa aturan baris dan kolom, satu orang tidak perlu memutuskan hasilnya.

Choices.without\_dual Choices.lean 46

Biarkan satu suara ya cukup. Lebih banyak suara "ya" tidak akan merugikan dan baris dan kolom setuju, tetapi membalikkan semua suara mungkin membuat hasilnya tidak berubah. Tidak ada satu pemilih harus memutuskan itu.

Choices.without\_mono Choices.lean 62

Selalu mengambil kebalikan dari suara tertentu. Ini menghormati pembalikan dan urutan penghitungan, namun lebih banyak suara ya bisa menyakitkan. Aturan tidak meniru suara siapa pun.

Choices.common Choices.lean 82

Misalkan kesuksesan untuk semua orang bersama mengikuti tiga aturan dan tidak ada penerima manfaat individu yang memiliki dua tim sukses yang terpisah. Satu dan orang yang sama kemudian memutuskan keberhasilan untuk setiap penerima manfaat.

Choices. joint\_can\_hide\_backups Choices.lean 99

Bahkan ketika kesuksesan semua orang bersama tergantung pada satu orang, seorang penerima manfaat tertentu mungkin memiliki pembantu lain. Periksa "semua orang bersama-sama" dan "setiap orang" secara terpisah.

## 57

**Siapa yang kita temui di setiap jalan?**

Sebuah tim berhasil ketika setiap rute lengkap memenuhi setidaknya satu anggota tim.

Cuts.increasing Cuts.lean 23

Setelah tim menutupi semua rute penularan, menambahkan orang membuat setiap rute tertutup.

Cuts.presence Cuts.lean 28

Diberikan penerima dan sumber terjangkau, seseorang dapat mencakup setiap rute sendiri persis ketika orang itu berada di setiap rute.

Cuts.all\_or\_none Cuts.lean 40

Jika sebuah tim gagal, orang-orang yang tersisa harus berhasil. Kondisi ini setara dengan mengharuskan setiap pasangan rute untuk berbagi satu orang.

Cuts.sole Cuts.lean 61

Semua orang kecuali orang tertentu gagal bahkan bersama-sama persis ketika ada rute yang bertemu tidak ada utusan lain.

Cuts.exact\_person Cuts.lean 76

Keberhasilan sebuah tim hanya tergantung pada apakah orang tertentu bergabung tepat ketika setiap rute bertemu orang itu dan setidaknya satu rute bertemu hanya orang itu.

Cuts.dual\_point Cuts.lean 89

Dalam jaringan dengan akar di mana pelacakan ke belakang selalu berakhir, persis satu sisi dari setiap divisi berhasil jika dan hanya jika seseorang berada di setiap rute dan adalah satu-satunya orang di setidaknya satu rute.

Cuts.coincide Cuts.lean 103

Untuk aturan ini tentang mencakup rute, jika tepat satu sisi berhasil di setiap divisi, ketiga kondisi voting sudah berlaku.

Cuts.no\_second Cuts.lean 111

Jika tepat satu sisi berhasil dalam setiap divisi, dua orang yang berbeda tidak dapat masing-masing menutupi semua rute sendiri.

## 58

**Mampu membantu dan bersedia membantu**

Ada dua cara untuk menggunakan voucher. Pertama, jelaskan apa yang bisa dilakukan dan berapa biayanya. Kemudian bandingkan pilihan di bawah cara penilaian yang berbeda.

Gift.singles Gift.lean 23

Jika nama tidak membuat perbedaan pada skor, dua hasil yang menguntungkan hanya satu orang harus memiliki skor yang sama.

Gift.strict\_iff Gift.lean 31

Misalkan semua penerima tunggal dihitung sama dan membantu satu orang lagi selalu meningkatkan hasilnya. Alternatif yang lebih baik adalah membantu satu orang ketika membantu setidaknya dua orang.

Gift.capacity Gift.lean 57

Di bawah aturan pemungutan suara, jika setiap orang tidak memiliki tim cadangan independen, persis satu peserta dapat membawa kesuksesan untuk semua orang sendirian dan dibutuhkan oleh setiap tim yang sukses.

Gift.outcome Gift.lean 74

Jika peserta kunci dapat menguntungkan semua orang sendirian dan memilih untuk melepaskan bagian mereka sendiri, tepatnya orang lain yang mendapat manfaat.

Gift.offered Gift.lean 78

Di bawah asumsi tentang kemampuan dan skor, ada orang kunci yang unik yang dapat mentransfer manfaat mereka kepada orang lain. Hasilnya lebih baik ketika setidaknya dua orang lain mendapat manfaat.

Gift.still\_more Gift.lean 90

Memberi orang tertentu poin tambahan masih dapat mempertahankan aturan bahwa menjaga semua penerima saat ini dan menambahkan satu lagi meningkatkan hasil.

Gift.reversal Gift.lean 101

Untuk dua penggunaan voucher yang sama, memberikan bobot tambahan hanya untuk diri sendiri dapat membalikkan preferensi sambil tetap menghargai setiap penerima tambahan.

Roster.sample Roster.lean 10

Dengan cukup objek yang berbeda pada daftar, kita dapat mencocokkan masing-masing dari sejumlah label untuk objek yang berbeda.

Roster.expand Roster.lean 25

Jika kita bisa mencocokkan setiap orang di A dengan orang yang berbeda di B, maka B memiliki ruang untuk setidaknya sebanyak orang sebagai A.

Roster.capacity\_of Roster.lean 29

Jika semua orang masuk ke dalam satu set terbatas kursi terpisah, ada hitungan yang tepat. Kita bisa daftar itu banyak orang dan tidak lebih.

Roster.finite\_score Roster.lean 41

Untuk setiap populasi terbatas ada cara mencetak yang mengabaikan nama dan hadiah membantu satu orang lagi sambil menjaga semua penerima sebelumnya.

Roster.test\_case Roster.lean 81

Beri tiga orang pilihan yang sama untuk menebus voucher. Dua cara menilai penerima tambahan masih bisa tidak setuju tentang menyerahkan voucher.

## 59

**Waktu pengiriman pesan dan masa hidup dari pengirimnya**

Dua percobaan memiliki input awal yang identik dan jawaban yang berbeda. Di pos tak terhindarkan orang itu harus berbicara secara pribadi saat masih hidup.

History.view\_iff History.lean 54

Dua catatan setuju sampai waktu ketika mereka cocok di setiap saat pada atau sebelum waktu itu.

History.causal History.lean 62

Jika input sampai setiap kali menentukan hasil sampai saat itu, seluruh riwayat input menentukan seluruh hasil.

History.lost\_signal History.lean 68

Di pos yang disediakan untuk orang yang masih hidup berbicara secara langsung, tidak ada pesan yang keluar saat orang itu meninggal.

History.silent History.lean 74

Anggaplah catatan sebelumnya setuju, orang tersebut tetap mati sepanjang interval kemudian dan tidak ada yang dapat mengirim pesan di tempat mereka. Catatan di pos masih sepakat dalam kedua percobaan.

History.living\_window History.lean 85

Jika input sebelumnya setuju tetapi jawaban baru berbeda, dan perbedaan harus melalui pos di mana hanya orang yang hidup dapat berbicara secara langsung, orang itu hidup setidaknya satu saat di antaranya.

History.actual\_again History.lean 94

Hubungkan kematian yang dikonfirmasi dengan saat-saat berikutnya ketika orang yang sama masih hidup. Ini memberikan urutan hidup lagi setelah kematian.

History.same\_bearer History.lean 101

Di bawah kondisi jaringan penuh, misalkan orang yang sama tak terhindarkan benar-benar meninggal. Sebuah jawaban baru yang memenuhi persyaratan untuk pidato pribadi menyiratkan bahwa orang itu hidup lagi dalam interval yang diberikan.

History.next\_slot History.lean 110

Jika rentang waktu menyusut hanya untuk interval berikutnya, kegiatan yang bersangkutan terjadi dalam interval itu.

History.fresh\_origin History.lean 117

Dalam jaringan di mana titik hilir tidak dapat berubah tanpa sebab atau melihat masa depan, perbedaan dalam jawaban baru harus mencerminkan perbedaan baru di sumber.

## 60

**Menguji jawaban yang direkam dan langsung**

Sebuah terminal terhubung hanya dengan satu tiang relay. Mengubah kabel mungkin meninggalkan output tidak berubah, sehingga catatan saja dapat membawa kita untuk mengidentifikasi orang yang salah sebagai tidak dapat dihindari.

Relay.src Relay.lean 34

Dengan kabel dalam percobaan relay, setiap titik mengarah kembali ke sumber yang sama yang tidak bergantung pada titik lain.

Relay.graph Relay.lean 43

Kabel ini memenuhi tiga syarat. Menelusuri ujung ke belakang, cabang dapat bergabung kembali dan seluruh diagram terhubung.

Relay.gate Relay.lean 52

Pesan yang terhubung ke terminal terletak pada setiap rute lengkap.

Relay.short Relay.lean 63

Untuk setiap terminal kita dapat memberikan rute lengkap dengan hanya tiga poin, terminal, orang yang terhubung ke itu dan sumber.

Relay.unique\_gate Relay.lean 69

Ikuti rute terpendek itu. Tidak ada utusan selain yang terhubung ke terminal bisa ada di setiap rute.

Relay.first Relay.lean 77

Utusan ini adalah utusan umum yang paling dekat dengan sumbernya.

Relay.signal Relay.lean 91

Kirim sinyal pada waktu yang dipilih dan catatan sinyal membedakan dua nilai input.

Relay.echo Relay.lean 96

Jika penerimaan tidak dapat mendahului pengiriman dan dua mengirim log setuju sampai waktu tertentu, pengiriman tertunda tidak dapat membuat perbedaan lebih awal.

Relay.causalPast Relay.lean 106

Ketika pesan dikirim pada atau sebelum penerimaan, percobaan relay ini tidak menggunakan input sebelum ada.

Relay.laws Relay.lean 117

Jika pengiriman mendahului penerimaan atau mereka terjadi bersama-sama, percobaan relay memenuhi semua kondisi jaringan yang tercantum di sini.

## 61

**Bagaimana perbedaan waktu mempengaruhi penilaian kita?**

Gunakan interval 0 untuk kehidupan sebelum kematian dan interval 1 untuk kematian. Bandingkan penjelasan dari pesan yang diterima hanya dalam interval 2.

Relay.original Relay.lean 128

Sumber dalam percobaan hadir dalam setiap kasus dan catatan membedakan semua kasus.

Relay.channel Relay.lean 131

Pos yang tak terhindarkan menempati titik yang berbeda dari sumbernya dan menyampaikan informasi yang cukup untuk membedakan setiap kasus.

Relay.chosen\_iff Relay.lean 135

Seseorang adalah perantara pertama yang tak terhindarkan yang kita cari jika dan hanya jika koneksi benar-benar melewati orang itu.

Relay.timing Relay.lean 141

Dalam percobaan ini sebuah balasan baru membutuhkan pengiriman setelah cutoff asli dan penerimaan oleh tenggat waktu baru. Syarat-syarat itu juga cukup.

Relay.involved Relay.lean 170

Setiap posting manusia memberikan outputnya pada saat yang sama. Memerlukan bahwa hanya orang yang hidup berbicara berarti sama dengan mengharuskan semua orang ini hidup ketika mereka mengirim.

Cases.died Cases.lean 26

Pada kedua kalender orang yang kita pilih hidup lebih awal dan mati pada hari pertama.

Cases.recovered Cases.lean 30

Pada kalender ini, pengalihan untuk kembalinya kehidupan di kemudian hari menentukan apakah orang yang dipilih hidup lagi.

Cases.still Cases.lean 39

Pada kalender tanpa kehidupan kembali, orang itu tetap mati dari hari pertama dan seterusnya.

Cases.old Cases.lean 57

Rekaman yang dibuat sebelumnya memungkinkan orang untuk hidup lagi nanti atau untuk tetap mati selamanya. Kedua kasus sesuai dengan percobaan.

Cases.newTrial Cases.lean 62

Alternatif di mana orang itu hidup lagi dan memberikan jawaban baru pada saat itu juga memenuhi semua syarat.

Cases.late\_but\_old Cases.lean 67

Tidak ada penundaan dalam memberikan catatan sebelumnya membuatnya menjadi jawaban baru dalam arti catatan sebelumnya yang identik diikuti dengan jawaban yang berbeda.

## 62

**Bagaimana sebuah naskah yang dipilih sebelumnya bekerja?**

Kirim nomor di awal. Sistem otomatis menggunakannya untuk memilih jawaban. Konstruksi ini memungkinkan setiap tabel pencarian dan meninggalkan kelayakan dunia nyata terbuka.

Archive.coding Archive.lean 38

Masukkan penanda format yang sama pada setiap catatan publik dan kita masih bisa tahu isi aslinya yang mana yang sama.

Archive.key\_read Archive.lean 42

Berikan setiap percobaan nomor sendiri. Membacanya sekali membedakan cobaan.

Archive.read Archive.lean 47

Jika catatan publik berbeda dari awal, menerapkan format penerbitan yang sama membuat mereka tetap berbeda.

Archive.key\_iff Archive.lean 51

Dalam konstruksi ini dua percobaan yang berbeda dapat memiliki sejarah yang identik pada sumber atau pos kunci hanya sebelum nomor dikirim.

Archive.causal\_iff Archive.lean 67

Kita dapat mempublikasikan semua catatan tepat waktu tanpa menggunakan informasi masa depan lebih awal tepatnya ketika uji coba yang berbeda memiliki hasil yang identik sebelum angka tersebut tiba.

Archive.laws Archive.lean 89

Ketika uji coba memiliki catatan yang berbeda dan tidak ada yang berbeda sebelum jumlahnya tiba, sistem kami memenuhi setiap persyaratan untuk jaringan.

Archive.role Archive.lean 99

Sistem yang telah diatur sebelumnya masih memiliki sumber umum yang valid dan pos yang tak terhindarkan yang menyampaikan semua informasi yang membedakan.

Archive.active Archive.lean 105

Selama semua orang masih hidup ketika nomor diserahkan, penerbitan otomatis kemudian menghormati aturan bahwa orang hanya berbicara secara langsung saat masih hidup.

Archive.fresh\_iff Archive.lean 112

Dengan urutan waktu yang benar, perbedaan baru muncul tepat ketika nomor keluar setelah cut-off asli dan catatan publik berbeda dengan tenggat waktu baru.

## 63

**Berapa lama catatan publik yang kita butuhkan?**

Tanpa batasan independen pada saat naskah dipilih, kita dapat menyimpan setiap pesan publik persis sama dan masih memberikan hasil yang berlawanan untuk kehidupan.

Archive.recordable Archive.lean 147

Misalkan setiap persidangan memiliki catatan publik yang berbeda. Jika kita memberikan nomor pada awalnya, kita bisa memberikan catatan yang tepat apakah orang itu kemudian kembali hidup atau tidak.

Archive.no\_public\_test Archive.lean 155

Biarkan naskahnya dipilih sebelumnya dan bahkan catatan publik dari panjang apapun bisa cocok dengan dua kalender kehidupan yang berlawanan. Keduanya lulus pemeriksaan jaringan.

Archive.compatible\_live Archive.lean 163

Beberapa catatan yang berbelok hanya kemudian juga bisa berasal dari orang yang telah kembali hidup dan menjawab di tempat. Hal-hal tersebut memenuhi syarat-syarat sebagai balasan yang benar-benar baru.

Archive.remove\_duplicates Archive.lean 171

Perlakukan catatan publik yang identik sebagai output tunggal. Setiap percobaan asli masih dapat memulihkan catatan lengkapnya.

Archive.nobody Archive.lean 184

Dalam satu cerita tentang dua orang, salah satu meninggal dan tetap mati sementara yang lain tetap hidup. Tidak ada yang hidup lagi setelah kematian.

Archive.stronger\_target Archive.lean 194

Jika kita membiarkan pengaturan sebelumnya, bahkan catatan yang mengikuti jalur pribadi tertentu tidak dapat menjamin klaim yang lebih kuat yang mengharuskan seseorang untuk hidup lagi setelah kematian.

Archive.existence\_only Archive.lean 202

Jika sebuah klaim membutuhkan setidaknya satu orang untuk hidup lagi setelah kematian, keberadaan sesuatu saja tidak dapat menetapkannya di setiap domain yang tidak kosong dan setiap kalender kehidupan.

Archive.both\_signs Archive.lean 209

Dalam domain nonempty yang sama kita dapat mengatur seseorang untuk hidup lagi setelah kematian atau tidak ada yang melakukannya.

Archive.all\_logs Archive.lean 217

Jika kita mengizinkan pilihan awal dari sebuah naskah dan tabel pencarian tak terbatas, setiap set catatan publik memungkinkan hasil yang berlawanan untuk kehidupan. Ini termasuk catatan berulang.

## 64

**Apa yang bisa pesan yang sama mengesampingkan?**

Memperbaiki catatan publik berbeda dengan memperbaiki catatan lengkap di setiap titik. Bahkan yang terakhir mungkin meninggalkan kehidupan kemudian tidak tenang.

Cases.fresh Cases.lean 70

Contoh jawaban di tempat memenuhi persyaratan catatan identik sebelumnya dan jawaban baru yang berbeda pada hari kedua.

Cases.same\_visible\_history Cases.lean 73

Rekaman sebelumnya dan jawaban di tempat dapat menggunakan kabel yang sama dan memberikan catatan yang identik di setiap terminal publik setiap saat.

Cases.output\_is\_sensitive Cases.lean 79

Bahkan jawaban yang akurat mencerminkan dua input yang berbeda mungkin telah dicatat sebelumnya.

Cases.both Cases.lean 86

Perbaiki nama, rute dan semua pesan di jaringan. Kita masih memiliki satu kalender di mana orang itu hidup lagi dan satu di mana orang itu tidak pernah.

Cases.even\_identified Cases.lean 94

Bahkan jika orang yang sama mengisi peran sumber dan utusan, rekaman yang lebih awal masih memungkinkan kedua hasil untuk hidup.

Cases.strong\_independence Cases.lean 100

Semua kondisi struktural ini bersama dengan kematian yang dikonfirmasi tidak menjamin kembalinya kehidupan atau ketidakhadiran kehidupan yang berlanjut.

Cases.stronger Cases.lean 108

Jika klaim yang lebih kuat mengharuskan orang yang dipilih untuk hidup lagi setelah kematian, kondisi yang dibagikan oleh eksperimen ini tidak dapat menjamin klaim yang lebih kuat itu.

Cases.from\_existence Cases.lean 113

Dalam model ini fakta kosong dari domain tidak kosong tentu tidak dapat menetapkan klaim bahwa bahkan kondisi eksperimental yang lebih kuat gagal untuk menetapkan.

Cases.next\_life Cases.lean 120

Misalkan hanya orang ini dapat berbicara secara pribadi di pos, orang itu mati pada hari pertama dan jawaban yang benar-benar baru muncul pada hari kedua. Orang itu masih hidup pada hari kedua.

## 65

**Pada hari apa orang itu pertama kali hidup kembali?**

Uji jawaban otomatis, satu orang mengisi dua peran dan catatan yang sama di bawah kabel yang berbeda secara terpisah. Tanggal masih membutuhkan bukti untuk kedua batas.

Cases.realized Cases.lean 128

Kita bisa menuliskan contoh matematika konkret dari argumen kondisional di atas. Premis-premisnya cocok satu sama lain.

Cases.machine Cases.lean 131

Membiarkan mesin untuk menjawab setelah orang meninggal dan bahkan jawaban benar-benar baru kemudian tidak memberikan jaminan bahwa orang itu hidup lagi.

Cases.no\_identification Cases.lean 139

Simpan percobaan penuh, kematian dan kemudian balasan baru. Satu orang bisa mengisi baik sumber maupun pos, atau dua orang bisa mengisi secara terpisah.

Cases. same\_records\_different\_gate Cases.lean 148

Simpan pesan di setiap titik dan ubah hanya kabelnya. Seseorang yang berbeda bisa menjadi orang yang harus dilalui setiap rute.

Calendar.unique\_time Calendar.lean 19

Setelah satu kematian, dua tanggal yang berbeda tidak bisa menjadi hari pertama kembali ke kehidupan.

Calendar.interval Calendar.lean 22

Untuk menetapkan kembali pertama pada hari tertentu, mengesampingkan kehidupan di periode antara dan mengkonfirmasi kehidupan pada hari itu. Bersama-sama ini juga cukup.

Calendar.third\_iff Calendar.lean 34

Hitung hari kematian sebagai hari pertama. Kembalinya pertama pada hari ketiga berarti orang itu masih mati pada hari kedua dan masih hidup pada hari ketiga.

Calendar.date Calendar.lean 48

Jika orang itu meninggal pada setiap hari sebelumnya dalam interval dan jawaban baru yang mengharuskan orang itu diverifikasi pada tenggat waktu, kita dapat mengidentifikasi hari pertama kembali ke kehidupan.

Calendar.inclusive Calendar.lean 56

Gabungkan kematian, tidak adanya kehidupan terus menerus pada hari kedua, jawaban baru pada hari ketiga dan aturan yang mengharuskan jawaban pribadi dalam satu jaringan. Kita mendapatkan pengembalian pertama pada hari ketiga dan waktu kehidupan setelah kematian.

## 66

**Seberapa tepat jawaban segar menetapkan hari itu?**

Jawabannya tetap dan ubah hanya kalender kehidupan. Cari entri yang harus mengatakan "hidup" dan yang mungkin tetap kosong.

Calendar.dies Calendar.lean 73

Apapun tanggal kembali setelah hari pertama yang kita pilih untuk kalender ini, hari pertama memenuhi definisi menjadi mati.

Calendar.when Calendar.lean 76

Pada kalender di mana kehidupan dimulai dan berlanjut dari hari tertentu, itu benar-benar hari pertama kembali ke kehidupan.

Calendar.test\_at Calendar.lean 84

Jika orang itu kembali pada saat mengirim dan mengirim pada saat penerimaan, kematian, pidato pribadi dan transmisi semua dapat memenuhi kondisi dalam jenis eksperimen ini.

Calendar.any\_time Calendar.lean 91

Simpan jawaban baru dan semua data pengiriman tetap. Kembali ke kehidupan pertama bisa jatuh pada hari setelah hari satu sampai dan termasuk hari jawaban.

Calendar.fixed\_data Calendar.lean 98

Jawaban yang sama pada hari ketiga cocok untuk pengembalian pada hari kedua dan pengembalian pertama pada hari ketiga.

Calendar.actual\_third Calendar.lean 106

Satu contoh konkret memiliki kematian pada hari pertama, tidak ada kehidupan pada hari kedua, jawaban baru pada hari ketiga dan kembali pertama hari itu. Kondisi ini bisa bertahan bersama.

Coverage.sound Coverage.lean 26

"Seseorang hanya bisa berbicara saat masih hidup" menuntut setiap saat bicara pribadi dihitung di antara saat-saat kehidupan.

Coverage.range Coverage.lean 31

Mengingat waktu yang diketahui hidup dan rentang kemungkinan hidup, kalender yang diizinkan berada tepat di antara batas-batas itu dan mencakup setiap hari pembicaraan pribadi.

Coverage.extremes Coverage.lean 38

Setiap kali kondisi memiliki solusi, kedua set terkecil dan terbesar mungkin hari hidup memberikan kalender yang valid.

Coverage.complete Coverage.lean 47

Tidak peduli berapa banyak tanggal yang kita sebutkan, untuk memeriksa apakah negara-negara yang diperlukan memegang setiap kalender yang diizinkan kita hanya perlu memeriksa dua kalender ekstrim.

## 67

**Seberapa jauh kita dapat memperpanjang catatan aktivitas?**

Bandingkan bertanya tentang setiap interval dengan bertanya berkali-kali atau bahkan berkali-kali.

Coverage.forced Coverage.lean 57

Tanpa hukum lain tentang kehidupan, suatu hari dijamin menjadi hari kehidupan tepat ketika catatan yang ada atau pernyataan pribadi yang dikonfirmasi mengharuskannya.

Coverage.excluded Coverage.lean 61

Ketika pembatasan itu cocok, orang itu harus mati pada hari tertentu tepat ketika rentang kehidupan yang diizinkan mengecualikannya.

Coverage.after\_iff Coverage.lean 65

Untuk menjamin kehidupan setidaknya sekali setelah hari tertentu, catatan atau pidato pribadi harus memaksa setidaknya satu hari kemudian menjadi hari kehidupan.

Coverage.finite\_limit Coverage.lean 74

Jika jaminan independen dan pesan pribadi berhenti pada tanggal yang terbatas, kita selalu dapat menambahkan hari kemudian tanpa hidup. Kehidupan yang berlanjut selamanya tetap belum terbukti.

Sequence.earlier Sequence.lean 15

Ketika catatan sebelumnya dari dua percobaan setuju di seluruh, kita dapat memindahkan cutoff lebih awal dan kemudian perbedaan dalam jawaban masih tetap.

Sequence.forever Sequence.lean 21

Kematian, ketidakhadiran kehidupan yang berlanjut keesokan harinya, peran pribadi yang diperlukan dan jawaban yang benar-benar baru setiap hari dari hari ketiga dan seterusnya cukup untuk menetapkan kehidupan yang berlanjut hari demi hari dari hari ketiga.

Sequence.past Sequence.lean 46

Sebuah sistem yang mengirimkan hanya satu sinyal pada waktu tertentu dalam setiap percobaan dapat beroperasi sepenuhnya pada informasi yang sudah tersedia pada setiap saat.

Sequence.laws Sequence.lean 53

Jika semua percobaan memiliki waktu sinyal yang berbeda, pengaturan satu sinyal ini memenuhi kondisi jaringan.

Sequence.base Sequence.lean 67

Bahkan dengan satu sinyal per percobaan, kita dapat memiliki sumber umum dan pos tak terhindarkan yang menyampaikan semua informasi.

## 68

**Aliran jawaban yang terus menerus dan kehidupan yang terus menerus**

Pengujian setiap hari dari hari ketiga memberikan jaminan terkuat tentang waktu. Untuk mengidentifikasi orang itu, kita masih membutuhkan dua catatan izin yang tumpang tindih.

Sequence.voice Sequence.lean 74

Uji coba ini memenuhi aturan pidato pribadi jika dan hanya jika setiap pembicara hidup setiap saat ketika orang itu mungkin berbicara.

Sequence.ask Sequence.lean 84

Bandingkan percobaan dengan sinyal sebelumnya dengan satu dengan sinyal kemudian. Kita dapat mendeteksi perbedaan baru ketika sinyal sebelumnya keluar.

Sequence.repeated Sequence.lean 100

Siapkan uji coba sehingga sinyal mungkin setiap hari dari hari ketiga. Kita kemudian dapat menguji jawaban baru dari hari ke hari.

Sequence.achieved Sequence.lean 106

Kami memberikan contoh konkret memenuhi semua kondisi jaringan dengan kematian pada hari pertama, tidak ada kehidupan pada hari kedua dan tes untuk jawaban baru setiap hari dari hari ketiga.

Sequence.intermittence Sequence.lean 120

Bahkan banyak sekali jawaban baru yang valid pada hari ketiga, kelima, ketujuh dan seterusnya meninggalkan ruang untuk hari tanpa kehidupan di antaranya.

Identification.utterance Identification.lean 20

Ketika uji coba berbeda hanya dengan satu interval dan catatan sebelumnya yang identik memberi jalan kepada jawaban baru yang berbeda, pos yang tidak dapat dihindari benar-benar mengirim sesuatu dalam interval itu dalam setidaknya satu uji coba.

Identification. earlier\_source Identification.lean 38

Dalam jaringan deterministik ini, memeriksa bahwa catatan sebelumnya setuju di seluruh jaringan setara dengan memeriksa hanya catatan sebelumnya di sumber umum.

Identification.listed Identification.lean 46

Jika hanya orang yang terdaftar yang dapat mengirim pesan, orang di pos yang tak terhindarkan dalam interval jawaban baru harus ada dalam daftar.

Identification.identify Identification.lean 54

Dua interval memberikan jawaban baru. Jika orang yang sama memegang posisi yang sama sepanjang dan hanya satu kandidat pada kedua daftar orang yang memenuhi syarat, kita dapat mengidentifikasi orang itu.

## 69

**Bagaimana dua tes dapat mengidentifikasi B?**

Setelah argumen umum untuk mengidentifikasi seseorang, periksa tiga kandidat tetap satu per satu. Sebuah daftar memberitahu kita siapa yang memenuhi syarat. Kita masih perlu menentukan siapa yang bertindak.

Identification.named\_date Identification.lean 63

Gunakan jaringan dan dua jawaban untuk mengidentifikasi pos umum dan orang yang memegangnya. Tambahkan kematian yang dikonfirmasi, tidak ada kehidupan pada hari kedua dan aturan pidato pribadi untuk menetapkan kembali pertama pada hari ketiga.

Identification. named\_series Identification.lean 81

Juga memerlukan tes untuk jawaban baru di setiap interval dari hari ketiga. Kemudian kehidupan yang berlanjut mengikuti untuk orang yang sama yang diidentifikasi oleh dua daftar.

Lists.overlap Lists.lean 38

Hanya B yang bisa berada di daftar orang yang memenuhi syarat di kedua interval.

Lists.not\_single Lists.lean 41

Setiap daftar memiliki dua orang yang berbeda yang memenuhi syarat. Kedua daftar itu tidak mengidentifikasi satu kandidat yang unik.

Lists.past Lists.lean 46

Eksperimen tiga orang tidak pernah menggunakan informasi yang hanya datang kemudian.

Lists.laws Lists.lean 56

Diagram kabel khusus ini untuk tiga orang memenuhi semua syarat untuk transmisi.

Lists.pin Lists.lean 69

Dalam perangkat ini, setiap kali pos manusia mengirimkan sinyal, kabel mengidentifikasi pos Bs dan waktu yang diberikan untuk percobaan itu.

Lists.access Lists.lean 79

Setiap output pribadi dari perangkat memenuhi persyaratan kelayakan pada saat itu terjadi.

Lists.personal Lists.lean 84

Dengan B yang bertanggung jawab, setiap output manusia dari perangkat terjadi saat orang yang bertanggung jawab masih hidup.

Lists.before Lists.lean 89

Dalam contoh B hidup sebelumnya, mati pada hari pertama dan masih mati pada hari kedua.

## 70

**Mengambil giliran sebagai counterexample untuk definisi sebelumnya waktu**

Periksa contoh tiga orang pertama, kemudian bandingkan kalender kehidupan dengan buku sebelumnya. Perbandingan mengimpor interpretasi sebelumnya secara terpisah.

Lists.repeated Lists.lean 92

Dalam setiap interval dari hari ketiga dan seterusnya kita dapat menemukan dua percobaan dengan sejarah yang identik sampai titik itu dan jawaban yang berbeda setelahnya.

Lists.realized Lists.lean 110

Dalam contoh yang kami bangun, kami menemukan pos unik pertama yang tak terhindarkan dan mengidentifikasi B sebagai pemegangnya. Kami menetapkan bahwa B pertama kembali ke kehidupan pada hari ketiga dan tetap hidup pada hari keempat.

Lists.continued Lists.lean 116

Eksperimen tiga orang yang sama juga memenuhi syarat untuk melanjutkan tes setiap hari. Hal ini membuktikan bahwa kehidupan terus berlanjut dari hari ketiga dan seterusnya.

Lists.relay Lists.lean 124

Biarkan A dan C bergantian. Seseorang yang masih hidup dan berwenang masih mengirim setiap pesan, sementara B bisa tetap mati sepanjang waktu.

Comparison.exact17 Comparison.lean 28

Di bawah pembacaan yang diadopsi dalam buku sebelumnya, item 17 setara dengan pertama kembali ke kehidupan sesuai dengan sifat manusia pada hari ketiga.

Comparison.transport17 Comparison.lean 36

Setelah kita mencocokkan orang dan hari kematian secara eksplisit, item 17 dalam buku sebelumnya dan kembali pertama pada hari ketiga dalam kalender baru menyiratkan satu sama lain.

Comparison.pattern17 Comparison.lean 41

Buku sebelumnya sudah membutuhkan kehidupan untuk terus berlanjut. Setelah item 17 berlaku, itu menetapkan keadaan setiap hari setelah kematian.

Comparison.projection Comparison.lean 56

Bandingkan saja kalender kehidupan dengan hari kematian. Kalender apa pun yang sesuai dengan item 17 juga dapat sesuai dengan contoh dari buku sebelumnya di mana semua 31 item berlaku. Hasil ini hanya menyangkut kolom itu.

Comparison.instantiates Comparison.lean 68

Contoh dengan kehidupan terus menerus dari hari ketiga cocok dengan kolom waktu dari model di buku sebelumnya yang memenuhi semua 31 item.

## 71

**Perbandingan dengan item 17 dari volume sebelumnya**

Periksa hanya kalender kehidupan dari hari kematian. Kita masih perlu untuk menyediakan buku sebelumnya kondisi lain secara terpisah.

Comparison.never Comparison.lean 73

Kalender tanpa kembali ke kehidupan tidak bisa sesuai dengan item 17 di buku sebelumnya.

Comparison.old\_independent Comparison.lean 77

Pesan yang direkam dan orang yang sama bisa masuk ke dua kalender. Salah satunya cocok dengan kolom waktu dari contoh sebelumnya. Yang lainnya gagal bahkan item 17.

Comparison. fresh\_independent Comparison.lean 87

Bahkan ketika jawaban baru dan kebangkitan yang nyata setelah kematian telah ditetapkan, tanggal pertama dapat bervariasi. Satu kalender memenuhi kondisi waktu sebelumnya dan yang lain gagal.

Comparison.alternative Comparison.lean 102

Setelah kita cocok orang dan waktu, konfirmasi tidak adanya kehidupan pada hari kedua dan jawaban pribadi baru pada hari ketiga. Item 17 kemudian mengikuti di bawah pembacaan sebelumnya.

Comparison.nonvacuous Comparison.lean 111

Sebuah set data yang valid benar-benar memenuhi persyaratan tambahan bersama-sama. Kesimpulannya berlaku tanpa kontradiksi antara kondisi.

Comparison.complete\_time Comparison.lean 121

Dengan jawaban baru setiap hari dan persyaratan lainnya di tempat, kalender dapat cocok dengan model sebelumnya yang lengkap. Contoh sebelumnya masih memasok kolom lainnya.

Comparison.gaps\_matter Comparison.lean 132

Bahkan dengan pengembalian pertama pada hari ketiga, kalender dengan kesenjangan antara hari-hari jawaban bergantian tidak memenuhi persyaratan kontinuitas sebelumnya. Itu tidak cocok dengan pembacaan penuh dari item 17.

Comparison.read\_day Comparison.lean 143

Pilih tanggal awal dan orang. Dengan pencocokan yang nyata antara kalender, kita bisa memeriksa klaim tentang kembali pertama melintasi mereka.

## 72

**Kembali ke asumsi bahwa sesuatu itu ada**

Dalam setiap domain nonempty kita dapat mengisi dua kalender yang berlawanan dari kehidupan jika kondisi matematika lainnya meninggalkan kalender bebas.

Comparison.named\_route Comparison.lean 150

Kami membiarkan terbuka peran mana yang menentukan. Dari jaringan, dua daftar kualifikasi dan tanggapan baru, kita memperoleh siapa yang mengambil tugas dan bahwa pemulihan pertama terjadi pada hari ketiga. Mengidentifikasi orang ini dengan orang di jilid sebelumnya membutuhkan argumen terpisah.

Comparison.three\_people Comparison.lean 161

Contoh dengan tiga orang memberikan kalender yang konsisten dengan item 17 pada jilid sebelumnya. Tanggal berbaris. Kita masih harus menetapkan bahwa orang dalam percobaan itu adalah Yesus bersejarah.

Comparison.no\_name\_rescues Comparison.lean 171

Dalam contoh di mana tidak ada yang hidup lagi setelah kematian, bahkan memilih nama dan tanggal secara bebas setelah itu tidak dapat memberi kita kecocokan untuk item 17.

Comparison.necessary\_part Comparison.lean 186

Jika kalender kematian dan kehidupan seseorang sesuai dengan model lengkap dari volume sebelumnya, itu juga sesuai dengan item 17 dari model itu.

Comparison.arbitrary\_name Comparison.lean 197

Pilih calon mana saja. Kita bisa membuat dua kalender setuju melalui hari kedua. Setelah itu, salah satu cocok dengan kolom waktu dari contoh sebelumnya lengkap dan yang lain gagal item 17 untuk semua orang.

Comparison.free\_background Comparison.lean 216

Setiap latar belakang tambahan dengan contoh nonkosong yang meninggalkan kalender kehidupan bebas masih memungkinkan dua penyelesaian yang berlawanan.

Comparison. from\_bare\_existence Comparison.lean 224

Sebuah domain yang tidak kosong saja tidak menjamin bahwa seseorang meninggal dan kembali seperti yang dibutuhkan oleh item 17 atau mengesampingkan kalender yang sesuai dengan contoh sebelumnya.

Halaman · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[Struktur batin keberadaan](book-3-1.md#1)

[Panduan membaca](README.md) · [Baca bersama (5)](lessons.md) · [Ayat-ayat Alkitab (66)](scripture.md) · [Pertanyaan Alkitab (265)](questions.md) · [Premis (144)](premises.md) · [Kesimpulan (49)](claims.md)
