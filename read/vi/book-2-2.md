# Credo · 2 · Từ sự hiện hữu đến Đấng Christ? · 41–72

[Hướng dẫn đọc](README.md) · [Cùng đọc (5)](lessons.md) · [Các đoạn Kinh Thánh (66)](scripture.md) · [Câu hỏi Kinh Thánh (265)](questions.md) · [Tiền đề (144)](premises.md) · [Kết luận (49)](claims.md)

Tiếng Việt · [English](../en/book-2-2.md) · [简体中文](../zh-Hans/book-2-2.md) · [Chỉ số ngôn ngữ](../../LANGUAGES.md)

> Bản nháp này có sử dụng dịch máy và có thể có sai sót. Trước khi giảng dạy hoặc chia sẻ, hãy đối chiếu bản dịch với nguyên bản. Các đoạn tiếng Anh được đánh dấu EN.

Bản đọc này giữ nguyên số trang của bản gốc. Hãy đối chiếu với bản gốc khi xem sơ đồ, công thức và thí nghiệm.

Các trang · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72)

## 41

**Làm thế nào để nói "ít nhất là nhiều như thế này"?**

Đầu tiên hãy chắc chắn rằng chúng ta có thể đếm được số lượng vật thể cần thiết. Sau đó kết hợp các câu hỏi nhỏ hơn thành một bảng các câu trả lời theo số.

Equality.fill\_depth Spectrum.lean 43

Yêu cầu liên tiếp các đối tượng khác biệt hơn sẽ thêm cùng một số lượng định lượng lồng nhau.

Equality.makes\_space Spectrum.lean 50

Một khi chúng ta tìm thấy một số lượng nhất định các đối tượng riêng biệt, không có danh sách ngắn hơn có thể chứa tất cả chúng.

Equality.fill\_correct Spectrum.lean 64

Với một số đối tượng riêng biệt trong tay, chúng ta có thể tìm thấy số lượng cần thiết của những cái mới chính xác khi tổng công suất là đủ.

Equality.atLeast\_correct Spectrum.lean 85

Câu chúng tôi đã viết cho ít nhất là nhiều thực sự thể hiện một giới hạn thấp hơn trên đếm.

Equality.capacity Spectrum.lean 88

Một căn phòng với số lượng ghế cố định có thể chứa một nhóm chính xác khi số người không nhiều hơn số ghế.

Equality.sharp Spectrum.lean 98

Để kiểm tra xem có ít nhất một đối tượng nữa hay không, dừng một đối tượng ngắn sẽ đưa ra câu trả lời sai. Nói chung, chúng ta không thể hạ thấp giới hạn trên kiểm tra.

Equality.word\_ok Spectrum.lean 109

Viết một chương trình có hoặc không như một câu logic sẽ bảo tồn câu trả lời của nó.

Equality.yes\_branch Spectrum.lean 112

Khi điều kiện được giữ, chúng ta chỉ cần câu trả lời đầu tiên trong hai câu trả lời.

Equality.no\_branch Spectrum.lean 117

Khi điều kiện thất bại, chúng ta chỉ cần câu trả lời thứ hai.

## 42

**Những câu hỏi nào nằm ngoài bản thân ngôn ngữ?**

Chúng ta chỉ sử dụng logic thứ tự nhất, sự bình đẳng và các biến không có ý nghĩa hơn nữa. Thêm tên, màu sắc hoặc mối quan hệ đòi hỏi một nghiên cứu mới.

Equality.profile\_correct Spectrum.lean 126

Chuyển các câu trả lời cho mỗi con số thành một chuỗi câu hỏi. Đối với mỗi đếm vượt quá giới hạn đã chọn, hãy sử dụng câu trả lời cuối cùng một lần nữa.

Equality.profile\_depth Spectrum.lean 140

Các câu hỏi về số lượng nằm trong giới hạn được chọn về tổ.

Equality.sizes\_only Spectrum.lean 153

Trong một ngôn ngữ với sự bình đẳng một mình, mỗi câu không có biến mở có thể được thay thế bằng một sự kết hợp của các ngưỡng trên đếm. Điều này hoạt động trong các lĩnh vực hữu hạn và vô hạn.

Equality.spectra Spectrum.lean 165

Danh sách các giá trị thực đối với mỗi kích thước bắt đầu từ số không. Các câu chỉ sử dụng sự bình đẳng thể hiện chính xác các danh sách mà cuối cùng ngừng thay đổi.

Equality.formula\_fixed Spectrum.lean 189

Chỉ còn lại một chỗ để xác định một đối tượng và không có tên hoặc mối quan hệ bổ sung, đổi tên mọi thứ sẽ giữ lại phán quyết.

Equality. formulas\_cannot\_name Spectrum.lean 193

Nếu một công thức của loại này chọn chính xác một đối tượng, không thể có hai đối tượng riêng biệt để bắt đầu.

Equality.no\_parity Spectrum.lean 197

Không có câu nào chỉ sử dụng sự bình đẳng có thể kiểm tra xem kích thước là chẵn cho mọi kích thước hữu hạn dương.

Equality.nat\_room Spectrum.lean 205

Dù có bao nhiêu vị trí chúng ta chỉ định, có đủ số tự nhiên riêng biệt để lấp đầy chúng.

Equality.no\_finiteness Spectrum.lean 209

Bất kỳ câu nào sử dụng sự bình đẳng một mình mà giữ trong mọi miền không rỗng hữu hạn cũng giữ trong miền vô hạn của tất cả các số tự nhiên.

## 43

**Tồn tại ở đây và tồn tại khắp nơi**

Sự cần thiết luôn luôn tương đối với những khả năng mà chúng ta thừa nhận. Tìm một cái gì đó ở đây không cho chúng tôi quyền để giả định mọi trường hợp là không trống.

Possibility.unavoidable Possibility.lean 21

Khi mỗi thứ phải đi kèm với mọi thứ nó cần, một trường hợp là không rỗng chính xác khi nguồn chung có mặt.

Possibility.necessary\_iff Possibility.lean 25

Khi tất cả các phụ thuộc được tôn trọng, nguồn chung có mặt trong mọi trường hợp chính xác khi mỗi trường hợp là không trống.

Possibility. one\_necessary\_source Possibility.lean 30

Kết hợp ba quy tắc cho một nguồn chung với hai điều kiện trên mỗi thế giới. Mỗi thế giới không trống rỗng và chứa đựng bất cứ điều gì các thành viên của nó cần. Vậy có một nguồn duy nhất ở khắp mọi nơi.

Possibility. path\_characterization Possibility.lean 42

Mỗi danh sách tôn trọng các phụ thuộc và bao gồm A phải bao gồm B chính xác khi chúng ta có thể theo dõi các phụ thuộc từ A đến B.

Possibility. robust\_necessity Possibility.lean 46

Trong tất cả các danh sách không rỗng tôn trọng các phụ thuộc, chỉ có nguồn chung là không thể thiếu cho mọi danh sách.

Possibility. no\_modal\_shortcut Possibility.lean 59

Ngay cả với một cái gì đó ở đây và một nguồn duy nhất trong sơ đồ, cho phép một danh sách trống loại trừ bất cứ điều gì có mặt ở khắp mọi nơi.

Possibility.shifting Possibility.lean 69

A và B thay nhau. Ai đó luôn có mặt, nhưng không ai có mặt mọi lúc.

Possibility. common\_by\_omission Possibility.lean 82

Giả sử không có danh sách nào trống, chúng ta có thể kết hợp các trường hợp vắng mặt từ bất kỳ hai danh sách nào, và một danh sách là hữu hạn. Ít nhất có một người không bao giờ vắng mặt.

Possibility.endless\_loss Possibility.lean 106

Tiếp tục nâng điểm bắt đầu của danh sách các số nguyên. Mỗi danh sách là không trống và chúng ta có thể tiếp tục thu hẹp nó xuống. Cuối cùng, mọi số nguyên đều bị bỏ ra.

Possibility. indistinguishable\_doubles Possibility.lean 114

Hai người có thể luôn xuất hiện cùng nhau ngay cả khi tất cả các quy tắc giữ. Sự hiện diện liên tục cho phép sự độc đáo mở ra.

## 44

**Nếu con người có mặt cùng nhau, tại sao số lượng của họ vẫn chưa chắc chắn?**

Thu hẹp danh sách càng xa càng tốt chỉ cho thấy mọi người còn lại luôn có mặt. Chúng ta vẫn phải hỏi liệu có thể phân biệt được hai cái nào.

Presence.minimum Presence.lean 23

Nếu chúng ta có thể kết hợp sự vắng mặt và có một danh sách hữu hạn, một số danh sách chứa chính xác những người luôn có mặt.

Presence.iff\_minimum Presence.lean 49

Với một danh sách hữu hạn, chúng ta có thể kết hợp bất kỳ hai bộ vắng mặt chính xác khi một danh sách tồn tại chứa tất cả và chỉ có những người luôn có mặt.

Presence.unique\_pattern Presence.lean 55

Các điều kiện trong danh sách đảm bảo ít nhất một người luôn có mặt. Tất cả những người như thế đều có chung một kiểu dáng ngoại hình.

Presence.unique\_bearer Presence.lean 61

Yêu cầu một danh sách tách biệt mỗi cặp người khác nhau cho chúng ta thêm một sự đảm bảo rằng chỉ có một người luôn có mặt.

Presence.joint\_room Presence.lean 72

Trong ví dụ mà một người là tùy chọn và tất cả những người khác luôn có mặt, chúng ta có thể duy trì sự vắng mặt từ hai danh sách cùng một lúc.

Presence.necessary\_room Presence.lean 80

Trong ví dụ này, tất cả mọi người ngoại trừ người tùy chọn luôn có mặt.

Presence.mem\_enum Presence.lean 92

Danh sách số hữu hạn mà chúng tôi tạo ra thực sự bao gồm mọi số trong phạm vi được chỉ định.

Presence.any\_size Presence.lean 103

Bất kỳ số nguyên dương nào cũng có thể là số chính xác của những người luôn có mặt. Ngay cả khi danh sách khác nhau, những người đó có thể chia sẻ một mô hình xuất hiện duy nhất.

## 45

**Làm thế nào những sự phụ thuộc cá nhân tạo thành một con đường?**

Ở đây chúng ta theo các mũi tên từ kết quả trở lại điều kiện. Kết thúc mỗi con đường, nối lại các nhánh và kết nối sơ đồ mỗi giải quyết một vấn đề khác nhau.

Path.one Dependence.lean 20

Một sự phụ thuộc trực tiếp duy nhất đã là một con đường phụ thuộc.

Path.append Dependence.lean 22

Nếu bạn có thể đến A và sau đó đi từ A đến B, kết hợp hai con đường sẽ đưa bạn đến B.

Path.along Dependence.lean 27

Một thuộc tính được bảo tồn dọc theo mỗi cạnh được bảo tồn tất cả các cách để kết thúc khác của bất kỳ con đường hữu hạn.

Ground.pinned Dependence.lean 56

Theo dõi trở lại từ một điểm mà không có điều kiện tiên quyết chỉ đưa chúng ta đến chính điểm đó.

Ground.bound Dependence.lean 61

Nếu mọi tìm kiếm ngược lại kết thúc, chúng ta có thể đi từ bất kỳ điểm nào đến một điểm mà không cần thêm điều kiện tiên quyết nào nữa.

Ground.normal Dependence.lean 72

Nếu mọi tìm kiếm ngược lại kết thúc và mọi ngã ba có thể nối lại, chúng ta chỉ đạt đến một điểm khởi đầu cuối cùng từ một nơi nhất định.

Ground.transport Dependence.lean 90

Nếu mọi tìm kiếm ngược lại kết thúc và các nhánh có thể nối lại, hai điểm kết nối khi chúng ta bỏ qua hướng mũi tên dẫn trở lại cùng một điểm bắt đầu cuối cùng.

Ground.one\_source Dependence.lean 100

Một mạng không trống, chấm dứt mọi tìm kiếm ngược, các chi nhánh có thể nối lại và một sơ đồ kết nối với nhau đảm bảo một nguồn chung duy nhất.

Forks.without\_contact Forks.lean 11

Giữ kết thúc và quy tắc cho forks nhưng cho phép hai điểm cô lập. Chúng ta có thể mất nguồn chung.

Forks.without\_join Forks.lean 28

Giữ kết nối và chấm dứt nhưng để một điều phụ thuộc vào hai điều kiện không liên quan. Một lần nữa chúng ta có thể mất nguồn thông tin chung.

## 46

**Có nguồn lây có nghĩa là không thể truy vết mãi mãi?**

Có thể đến cùng một nơi cuối cùng khác với việc có mọi con đường đến một kết thúc.

Ground.near\_forward Dependence.lean 106

Bất kỳ con đường nào chúng ta có thể đi theo các mũi tên vẫn còn mở sau khi chúng ta xóa các hướng dẫn.

Ground.near\_backward Dependence.lean 111

Xóa các hướng dẫn và chúng tôi cũng có thể làm theo một tuyến đường dọc theo các mũi tên ngược lại.

Ground.conditions Dependence.lean 116

Với một nguồn thông thường không có những phần bị cô lập. Các nhánh của mỗi nhánh có thể gặp nhau tại nguồn.

Ground.exact Dependence.lean 122

Trong một mạng không trống nơi mọi tìm kiếm ngược kết thúc, có một nguồn chung duy nhất tương đương với việc được kết nối với mọi ngã ba có thể tham gia lại.

Ground.unique\_primitive Dependence.lean 126

Một khi chúng ta có một nguồn chung mà không có điều kiện tiên quyết, không có điểm khởi đầu độc lập thứ hai trong sơ đồ.

Ground.rank Dependence.lean 129

Nếu một mức được đánh dấu bằng một số tự nhiên giảm nghiêm ngặt với mỗi bước lùi, việc tìm kiếm phải kết thúc.

Forks.without\_stop Forks.lean 51

Mỗi số phụ thuộc vào một số lớn hơn. Biểu đồ được kết nối và các nhánh có thể gặp nhau, nhưng chúng ta không bao giờ đạt đến điểm bắt đầu.

Forks. termination\_not\_required Forks.lean 76

Ở mỗi bước chúng ta có thể đi thẳng đến 0 hoặc tiếp tục đi đến những con số lớn hơn. Vẫn còn một nguồn thông tin chung duy nhất, nhưng một số con đường không bao giờ kết thúc.

## 47

**Chúng ta có thể học được gì từ các ghi chép?**

Có thể tìm kiếm một câu trả lời chỉ cần một sự tương ứng. Nó để mở cho dù bất kỳ ai đã học cách sử dụng nó hoặc có thể kiểm soát kết quả.

Info.readable\_iff Information.lean 35

Chúng ta có thể tìm ra một câu trả lời từ một tín hiệu một mình chính xác khi câu trả lời là giống nhau trong bất kỳ hai tình huống cung cấp tín hiệu đó.

Info.complete\_iff Information.lean 45

Một tín hiệu trả lời mọi câu hỏi có hoặc không về các thử nghiệm nếu và chỉ khi các thử nghiệm riêng biệt luôn đưa ra các tín hiệu riêng biệt.

Info.propagate Information.lean 54

Giả sử có một nguồn chung, mọi kết thúc tìm kiếm ngược và đầu vào xác định kết quả hạ nguồn. Các bản ghi giống hệt tại nguồn sau đó cung cấp các bản ghi giống hệt nhau trên toàn mạng.

Info.source\_criterion Information.lean 63

Trong mạng xác định này, nguồn có thể phân biệt tất cả các thử nghiệm chính xác khi các bản ghi của toàn bộ mạng có thể phân biệt chúng.

Info.first\_difference Information.lean 71

Nếu mạng thay đổi và đầu vào xác định kết quả hạ nguồn, chỉ có nguồn có thể thay đổi trong khi tất cả các đầu vào trực tiếp của nó vẫn cố định.

Info.frozen Information.lean 83

Khi đầu vào xác định kết quả hạ nguồn và mọi tìm kiếm ngược lại kết thúc, sửa chữa nguồn chung sửa chữa toàn bộ mạng.

Info.powers Information.lean 87

Nếu tín hiệu phân biệt mọi trường hợp, có thể đặt nó vào bất kỳ giá trị có thể nào tương đương với việc có thể nhận ra bất kỳ mô tả nào có thể đạt được về một trường hợp.

Info.signal\_not\_control Information.lean 96

Cùng một màn hình phân biệt hai tình huống. Một bộ điều khiển có thể chọn cả hai và một bộ điều khiển khác chỉ có thể chọn một. Nhìn thấy sự khác biệt không đảm bảo kiểm soát.

Info.internal\_limit Information.lean 106

Nếu mỗi tiểu bang chỉ có thể mã hóa một câu hỏi, ít nhất một câu hỏi có hoặc không về các tiểu bang sẽ bị thiếu trong danh sách.

Info.two\_laws Information.lean 118

Hai điểm với một phụ thuộc một chiều duy nhất đáp ứng cả ba điều kiện. Con đường kết thúc, nhánh có thể nối lại và sơ đồ được kết nối.

Info.need\_local\_law Information.lean 129

Cho phép một điểm xuống dòng tự thay đổi. Nguồn gốc có thể ở lại cố định trong khi các hồ sơ kết hợp vẫn nói hai trường hợp khác nhau.

## 48

**Làm sao chúng ta có thể kết nối hai cái tên?**

Đầu tiên cần những manh mối nhất quán. Đọc từng liên kết của cùng một người theo bất kỳ hướng nào và đi theo các liên kết từng cái một dọc theo một chuỗi.

Names.rev Names.lean 25

Nếu một chuỗi các manh mối của cùng một người dẫn từ A đến B, nó cũng dẫn từ B đến A.

Names.trans Names.lean 30

Nếu bằng chứng liên kết A với B như là cùng một người, và cũng liên kết B với C theo cách đó, thì nó liên kết A với C.

Names.same Names.lean 32

Nếu mỗi manh mối của cùng một người là đáng tin cậy, một chuỗi những manh mối này vẫn xác định một người.

Names.conflict Names.lean 40

Nếu một bản ghi đáng tin cậy nói rằng tên của hai nhóm khác nhau ám chỉ những người khác nhau, thì những người trong hai nhóm đó phải khác nhau.

Names.card Names.lean 48

Hai tên được kết nối bởi các liên kết cùng một người chính xác khi danh sách tên có thể truy cập từ mỗi tên là giống hệt nhau.

Names.faithful Names.lean 55

Không có mâu thuẫn, chúng ta có thể chỉ định một người khác nhau cho mỗi nhóm tên được kết nối và thỏa mãn tất cả các manh mối.

Names.consistent Names.lean 59

Việc gán tất cả các tên cho mọi người là có thể chính xác khi không có cặp được gọi rõ ràng là khác nhau cũng được kết nối bởi các liên kết cùng một người.

Names.equality Names.lean 65

Với những manh mối nhất quán và không có giới hạn về số lượng người, hai cái tên phải đề cập đến cùng một người chỉ khi một chuỗi manh mối cùng một người kết nối chúng.

## 49

**Khi nào có thể loại trừ một người khác?**

Chúng ta có thể kết hợp 2 cái tên được không? So sánh một câu hỏi tương tự trong mạng. Nếu tất cả mọi người phải trải qua một người, điều đó có loại trừ các đội thành công khác không?

Names.fuse Names.lean 71

Khi chúng ta thay số của B bằng số của A, cả hai đều có cùng một số.

Names.changed Names.lean 73

Khi chúng ta kết hợp hai nhóm số, bất kỳ số nào khác biệt trước đó trở nên bằng nhau phải đến từ hai nhóm đó.

Names.can\_merge Names.lean 82

Nếu không có manh mối nói rằng hai nhóm tên người khác nhau, đối xử với họ như một người vẫn phù hợp với mọi điều kiện được biết đến.

Names.inequality Names.lean 92

Với các manh mối nhất quán, hai tên phải đề cập đến những người khác nhau nếu và chỉ khi có ít nhất một manh mối giữa hai nhóm nói rằng những người đó khác nhau.

Names.undecided Names.lean 98

Không có chuỗi cùng một người cũng không có bằng chứng của những người khác nhau, chúng ta có thể sắp xếp một trường hợp với một người và một trường hợp khác với hai người.

Names.elimination Names.lean 104

Nếu danh sách thực sự bao gồm tất cả mọi người và chúng tôi đã loại trừ tất cả các ứng cử viên khác, chúng tôi có thể xác định người còn lại.

Network.aligns Network.lean 10

Trong mạng thử nghiệm, người quyết định liệu nhóm có bao gồm tất cả các tuyến đường hay không chính là người mà mọi tuyến đường đến một nhà ga công cộng phải đi qua.

Network.one Network.lean 24

Ghi cả hai thiết bị đầu cuối là người. Vẫn chỉ có một người mà mọi con đường phải đi qua.

Network.both\_teams Network.lean 36

Chỉ một người có thể đi qua tất cả các tuyến đường. Những người khác cũng có thể thành công bằng cách bao phủ cả hai thiết bị đầu cuối.

Network.weaker Network.lean 44

Ngay cả khi chỉ có một người trên mỗi tuyến đường, cả hai đội trong một bộ phận có thể thành công. Hai yêu cầu khác nhau về cường độ.

## 50

**Mỗi tuyến đường phải đi qua những điểm nào?**

Xác định những điểm mà chúng ta có thể sử dụng dọc theo một con đường. Nếu một con đường xuyên qua khu vực đó tồn tại, chúng ta có thể nghiên cứu những điểm mà mỗi tuyến đường cần.

Route.start Routes.lean 19

Một khu vực cho phép một tuyến đường hoàn chỉnh phải bao gồm điểm bắt đầu của nó.

Route.last Routes.lean 24

Một khu vực cho phép một tuyến đường hoàn chỉnh cũng phải bao gồm điểm đến của nó.

Route.relax Routes.lean 29

Mở rộng khu vực và mọi tuyến đường đã mở trước đó vẫn mở.

Route.prepend Routes.lean 34

Thêm một bước ở phía trước và bao gồm điểm bắt đầu mới trong khu vực để thực hiện một tuyến đường dài hơn.

Route.append Routes.lean 38

Hai đường đi gặp nhau đầu vào đầu ra trong cùng một vùng cũng tạo thành một đường đi trong vùng đó.

Route.plain Routes.lean 43

Tháo bỏ các hạn chế trên các điểm dọc theo con đường và mọi tuyến đường đã mở trước đó vẫn còn mở.

Route.paths Routes.lean 48

Nếu một con đường tồn tại, chúng ta có thể đi theo nó khi mọi điểm được cho phép.

Route.tails Routes.lean 53

Từ mỗi điểm dọc theo một tuyến đường được phép chúng ta có thể tiếp tục đến đích ban đầu của nó.

Route.trim Routes.lean 58

Loại bỏ các điểm không thể đạt được từ một điểm bắt đầu trước đó sẽ bảo vệ phần này của tuyến đường thông qua điểm bắt đầu hiện tại.

RouteOrder.closed Routes.lean 71

Nếu đi ngược một bước một lúc phải kết thúc, đi ngược ít nhất một bước một lần cũng không thể tiếp tục mãi mãi.

RouteOrder.lower\_of\_ne Routes.lean 80

Đi từ điểm A đến điểm B khác nhau cần ít nhất một bước.

RouteOrder.no\_loop Routes.lean 85

Nếu mọi lần tìm kiếm ngược lại kết thúc, không có số bước tích cực nào có thể đưa chúng ta trở lại cùng một nơi.

## 51

**Chúng ta phải đi qua những điểm đó theo thứ tự nào?**

Theo dõi một tin nhắn từ người nhận trở lại nguồn. Nếu mọi tuyến đường trở lại từ B đi qua C, thì C gần với nguồn hơn B hoặc chính là B.

RouteOrder.antisym Routes.lean 89

Giả sử mọi cuộc tìm kiếm ngược đều phải dừng lại. Nếu chúng ta có thể truy ngược A về B và B về A, thì chúng hẳn là cùng một vị trí.

RouteOrder.minimal Routes.lean 95

Khi mỗi tìm kiếm ngược kết thúc, bất kỳ tập hợp không rỗng nào của các điểm ứng cử viên có ít nhất một trong đó chúng ta có thể truy tìm lại các ứng cử viên khác.

RouteOrder.self Routes.lean 108

Mỗi đường đi bắt đầu từ một điểm bao gồm điểm đó.

RouteOrder.endpt Routes.lean 109

Tất cả các tuyến đến một điểm đến nhất định bao gồm điểm đến đó.

RouteOrder.transfer Routes.lean 111

Nếu một điểm cần thiết khác với điểm bắt đầu, nó vẫn là không thể tránh khỏi sau bất kỳ bước đầu tiên nào.

RouteOrder.below Routes.lean 114

Nếu chúng ta có thể đến được nguồn gốc, chúng ta cũng có thể đến được mọi điểm nằm trên mọi con đường dẫn đến nó.

RouteOrder.comesAfter Routes.lean 117

Mọi đường đi tới nguồn đều đi qua A. Mọi đường đi từ A tới nguồn đều đi qua B. Vậy đường đi ban đầu cũng phải đi qua B.

RouteOrder.if\_children Routes.lean 120

Trước khi chúng ta đến nguồn, nếu một điểm là không thể tránh khỏi sau mỗi bước đầu tiên có thể, nó đã là không thể tránh khỏi.

RouteOrder.compare Routes.lean 127

Các điểm trên mỗi tuyến đường từ một nơi nhất định đến nguồn có một thứ tự. Ít nhất một trong bất kỳ hai nằm trên mỗi tuyến đường từ bên kia đến nguồn.

RouteOrder.nearest Routes.lean 142

Từ bất kỳ nhóm không rỗng nào của các điểm không thể tránh được chung, chúng ta có thể chọn điểm gần nguồn nhất. Tất cả những người khác phải đi qua nó để đến được nguồn.

## 52

**Khi nào cuộc họp theo cặp ngụ ý rằng một người có mặt trong suốt?**

Chỉ tính điểm được đánh dấu là người trước. Các tuyến đường có thể chia sẻ một máy mà không cần chia sẻ một người.

Bottleneck.flip Bottleneck.lean 25

Nếu các tuyến đường từ A và B chia sẻ một điểm không thể tránh khỏi, việc trao đổi A và B sẽ duy trì thực tế đó.

Bottleneck.backwards Bottleneck.lean 29

Nếu các dấu hiệu trên hai đường đi không có sự chồng chéo, trao đổi đường đi để lại chúng không liên kết.

Bottleneck.consolidate Bottleneck.lean 35

Giả sử mỗi bước lùi tiếp theo có thể xảy ra ở phía này chia sẻ một người không thể tránh khỏi với phía bên kia. Chúng ta có thể tìm được một người mà cả hai bên đều phải đi qua.

Bottleneck.advance Bottleneck.lean 48

Nếu các bên không có người không thể tránh khỏi chung, một bên vẫn thiếu nguồn có thể ít nhất một bước lùi và giữ lại tài sản đó.

Bottleneck.lift Bottleneck.lean 55

Giả sử hai con đường chia sẻ không có người. Nếu điểm chúng tôi muốn thêm chia sẻ không có người với các tuyến đường khác, chúng tôi có thể an toàn thêm bước đó.

Bottleneck.base Bottleneck.lean 63

Khi một kết thúc đã là nguồn và hai bên không chia sẻ người không thể tránh khỏi, chúng ta có thể trực tiếp chọn hai tuyến đường không chia sẻ người.

Bottleneck.disjoint\_routes Bottleneck.lean 70

Nếu mọi cuộc tìm kiếm ngược lại kết thúc, hai bên không có người chung không thể tránh khỏi có các tuyến đường hoàn chỉnh không chia sẻ bất kỳ người nào.

Bottleneck.pair\_iff Bottleneck.lean 92

Mỗi cặp đường đi được truy tìm từ hai người nhận chia sẻ một người chính xác khi có một người mà không bên nào có thể tránh được.

Bottleneck.common Bottleneck.lean 113

Cho một nguồn và một người nhận, giả sử mỗi tìm kiếm ngược lại kết thúc và mỗi cặp tuyến hoàn chỉnh chia sẻ một người. Trong số những người trên mỗi tuyến đường, chính xác là một người gần nhất với nguồn gốc.

Bottleneck.from\_gate Bottleneck.lean 130

Nếu có một người trên mỗi tuyến đường, bất kỳ hai tuyến đường nào sẽ gặp người đó.

Bottleneck.criterion Bottleneck.lean 133

Dưới điều kiện mạng của chúng tôi, kiểm tra xem mỗi cặp tuyến có chia sẻ một người hay không tương đương với việc kiểm tra một thông điệp duy nhất chung gần nhất với nguồn.

Bottleneck.failure Bottleneck.lean 139

Nếu không có người trên mỗi tuyến đường thông qua mạng, chúng ta có thể chọn hai tuyến đường mà không có người.

## 53

**Theo dõi sự khác biệt trong những gì chúng tôi nhận được trở lại người gửi**

Đặt tất cả các thông điệp của người nhận lại với nhau. Nếu đầu vào xác định đầu ra, sự khác biệt trong đầu ra dẫn lại sự khác biệt ở thượng nguồn.

Transmission.trace\_change Transmission.lean 22

Trong một mạng lưới mà các đầu vào quyết định các kết quả hạ nguồn, các bản ghi khác nhau ở người nhận cho phép chúng ta truy tìm một con đường của sự khác biệt tất cả các con đường trở lại nguồn.

Transmission. carries\_difference Transmission.lean 40

Nếu hồ sơ hạ nguồn phân biệt hai thử nghiệm, hồ sơ tại mỗi vị trí không thể tránh được cũng phải phân biệt chúng.

Transmission.clarity Transmission.lean 46

Nếu hồ sơ nhận được phân biệt tất cả các trường hợp, hồ sơ tại bất kỳ vị trí nào chung cho mỗi tuyến đường cũng phân biệt tất cả chúng.

Transmission.source\_clear Transmission.lean 54

Nếu các hồ sơ nhận được phân biệt tất cả các trường hợp, hồ sơ tại nguồn cũng phân biệt tất cả chúng.

Transmission.read\_together Transmission.lean 58

Với các điều kiện đã cho, nguồn và vị trí chung có thể dựa vào những gì mình ghi nhận để trả lời cùng một loạt câu hỏi có hoặc không về các lần thử.

Transmission.source Transmission.lean 91

Dưới điều kiện mạng đầy đủ có một nguồn chung duy nhất. Nó có mặt trong mọi trường hợp và hồ sơ của nó phân biệt tất cả các phiên tòa.

Transmission.channel Transmission.lean 97

Đối với một nguồn như vậy có chính xác một vị trí con người gần nhất với mỗi tuyến đường. Nó chiếm một vị trí khác với nguồn và phân biệt như nhiều thử thách.

Transmission.combined Transmission.lean 104

Mang hai lập luận vào một mạng lưới xác định cả nguồn chung độc đáo và bài đăng chia sẻ gần nhất với nó.

Transmission.no\_visibility Transmission.lean 111

Nếu hồ sơ hạ lưu không phân biệt được tất cả các thử nghiệm, chúng ta có thể đưa ra một ví dụ nơi nguồn phân biệt các thử nghiệm mà bài đăng không thể tránh được.

## 54

**Kết hợp danh sách từ vô số người**

Bắt đầu với một phương pháp toán học chung. Thêm một người tại một thời điểm và cho phép bất kỳ chuỗi danh sách tổ hợp nào được kết hợp.

Chain.le\_self Chain.lean 26

Mọi người trong danh sách đều thuộc danh sách đó.

Chain.antisym Chain.lean 28

Nếu mỗi danh sách có chứa danh sách khác, họ liệt kê cùng một người.

Chain.trans Chain.lean 31

Mọi người trong danh sách A đều có trong danh sách B. Mọi người trong danh sách B đều có trong danh sách C. Vậy mọi người trong danh sách A đều có trong danh sách C.

Chain.member Chain.lean 34

Kết hợp những người từ nhiều danh sách và mỗi danh sách ban đầu được chứa trong danh sách kết hợp.

Chain.extend Chain.lean 50

Thêm một người được chọn giữ tất cả mọi người đã có trong danh sách.

Chain.compareWith Chain.lean 52

So sánh bất kỳ giai đoạn nào với giai đoạn đáp ứng quy tắc cho việc thêm một người tại một thời điểm. Giai đoạn khác hoặc là phù hợp với nó hoặc đã có bước tiếp theo của nó.

Chain.tight Chain.lean 72

Mỗi giai đoạn chúng tôi xây dựng như quy định đáp ứng các quy tắc cho thêm một người tại một thời điểm.

Chain.tower Chain.lean 102

Danh sách được nuôi cấy theo cách quy định có thể được so sánh. Trong bất kỳ hai, một phải chứa đựng cái kia.

Chain.top Chain.lean 108

Chọn một người mới bất cứ khi nào có ai đó bị mất tích và cho phép các danh sách được kết hợp. Cuối cùng chúng ta có thể bao gồm tất cả mọi người.

Chain.induction Chain.lean 120

Giả sử một thuộc tính giữ cho danh sách trống, tồn tại khi thêm bất kỳ người nào và tồn tại khi kết hợp các danh sách lồng nhau. Vậy nó giữ cho danh sách của mọi người.

## 55

**3 quy tắc bỏ phiếu cùng nhau ẩn chứa bao nhiêu?**

Nhiều phiếu đồng ý hơn không thể làm hại. Việc đảo ngược mỗi phiếu bầu đảo ngược kết quả. Đếm hàng trước và cột trước cho cùng một câu trả lời trên mọi bảng vuông.

Selection.endpoints Selection.lean 31

Nếu nhiều phiếu "có" không thể làm tổn thương và đảo ngược tất cả các phiếu bầu sẽ đảo ngược kết quả, sự từ chối nhất trí sẽ thua và sự chấp thuận nhất trí sẽ thắng.

Selection.exclusive Selection.lean 36

Theo hai quy tắc này, hai nhóm không có thành viên chung không thể thực hiện đề xuất một mình.

Selection.no\_split Selection.lean 40

Khi cả ba quy tắc bỏ phiếu đều đúng, hai đội thua riêng biệt cũng thua cùng nhau.

Selection.chain\_limit Selection.lean 68

Lấy một chuỗi các đội thua bất kỳ chiều dài nào. Ba quy tắc đảm bảo rằng ngay cả đội kết hợp cũng thua.

Selection.single Selection.lean 86

Ngay cả với vô số cử tri, ba quy tắc đảm bảo rằng ai đó có thể đưa ra đề xuất với một phiếu bầu duy nhất.

Selection.individual Selection.lean 95

Giả sử nhiều phiếu "có" không làm tổn thương và đảo ngược mọi phiếu bầu sẽ đảo ngược kết quả. Nếu một người có thể giành chiến thắng một mình, đề xuất phải thua mà không có người đó.

Selection.identity Selection.lean 106

Nếu kết quả của mỗi phiếu bầu luôn phù hợp với cả phiếu bầu của A và phiếu bầu của B, A và B phải là cùng một người.

Selection.exactly\_one Selection.lean 109

Cùng với nhau ba quy tắc tạo ra một cử tri quyết định duy nhất. Kết quả luôn phù hợp với câu trả lời của người đó.

Selection.point\_laws Selection.lean 114

Chọn một cử tri quyết định trước và lấy câu trả lời của người đó làm kết quả thực sự đáp ứng cả ba quy tắc.

Selection.as\_point Selection.lean 117

Nếu một quy tắc phù hợp với phiếu bầu của một người trong mỗi lá phiếu, nó có cùng chức năng như đọc trực tiếp phiếu bầu đó.

Selection.characterization Selection.lean 122

Ba điều kiện bỏ phiếu cùng nhau tương đương với việc có chính xác một cử tri mà phiếu bầu luôn xác định kết quả.

Selection.no\_anonymous Selection.lean 132

Với hai người khác nhau, chúng ta không thể giữ cả ba điều kiện và cũng nhấn mạnh rằng trao đổi bất kỳ hai phiếu bầu không bao giờ thay đổi kết quả.

## 56

**Điều gì có thể thay đổi nếu chúng ta bỏ qua một quy tắc?**

Kiểm tra ba điều kiện trên các ví dụ nhỏ. Sau đó hỏi riêng về việc giúp đỡ tất cả mọi người cùng nhau và giúp đỡ từng người một.

Choices.more\_mono Choices.lean 19

Khi đa số ba người đã chấp thuận, một phiếu đồng ý nữa không thể gây ra tổn thất.

Choices.more\_dual Choices.lean 25

Chuyển ngược cả 3 phiếu bầu và kết quả đa số cũng đảo ngược.

Choices.table\_result Choices.lean 33

Trên cùng một bàn vuông ba người, lấy đa số hàng đầu tiên chiến thắng và lấy đa số cột đầu tiên thua.

Choices.without\_exchange Choices.lean 36

Việc bỏ phiếu đa số giữa ba đáp ứng hai quy tắc đầu tiên. Nếu không có quy tắc hàng và cột, một người không cần phải quyết định kết quả.

Choices.without\_dual Choices.lean 46

Hãy để một phiếu đồng ý là đủ. Nhiều phiếu đồng ý hơn không thể làm tổn thương và các hàng và cột đồng ý, nhưng đảo ngược tất cả các phiếu bầu có thể giữ cho kết quả không thay đổi. Không một cử tri nào phải quyết định nó.

Choices.without\_mono Choices.lean 62

Luôn luôn lấy ngược lại của một phiếu bầu cụ thể. Điều này tôn trọng sự đảo ngược và thứ tự đếm, nhưng nhiều phiếu "có" hơn có thể làm tổn thương. Quy tắc không sao chép phiếu bầu của bất kỳ ai.

Choices.common Choices.lean 82

Giả sử thành công cho tất cả mọi người theo ba quy tắc và không có người hưởng lợi cá nhân nào có hai nhóm thành công không liên kết. Một và cùng một người sau đó quyết định thành công cho mỗi người thụ hưởng.

Choices. joint\_can\_hide\_backups Choices.lean 99

Ngay cả khi thành công của tất cả mọi người phụ thuộc vào một người, một người thụ hưởng cụ thể có thể có những người giúp đỡ khác. Kiểm tra "tất cả mọi người cùng nhau" và "mỗi người" riêng biệt.

## 57

**Chúng ta gặp ai trên mỗi con đường?**

Một nhóm thành công khi mỗi tuyến đường hoàn thành gặp ít nhất một thành viên trong nhóm.

Cuts.increasing Cuts.lean 23

Một khi một nhóm bao phủ tất cả các tuyến đường truyền, việc thêm người giữ cho mọi tuyến đường được bao phủ.

Cuts.presence Cuts.lean 28

Với một người nhận và một nguồn có thể tiếp cận, ai đó có thể bao gồm mỗi tuyến một mình chính xác khi người đó là trên mỗi tuyến.

Cuts.all\_or\_none Cuts.lean 40

Nếu một nhóm thất bại, những người còn lại phải thành công. Điều kiện này tương đương với yêu cầu mỗi cặp tuyến đường chia sẻ một người.

Cuts.sole Cuts.lean 61

Tất cả mọi người ngoại trừ một người nhất định thất bại ngay cả khi cùng nhau chính xác khi có một tuyến đường mà không gặp bất kỳ sứ giả nào khác.

Cuts.exact\_person Cuts.lean 76

Thành công của một nhóm chỉ phụ thuộc vào việc liệu một người cụ thể có tham gia chính xác khi mọi tuyến đường gặp người đó và ít nhất một tuyến đường chỉ gặp người đó hay không.

Cuts.dual\_point Cuts.lean 89

Trong một mạng có gốc mà việc truy tìm ngược lại luôn kết thúc, chính xác một bên của mỗi bộ phận thành công nếu và chỉ khi ai đó ở trên mỗi tuyến và là người duy nhất trên ít nhất một tuyến.

Cuts.coincide Cuts.lean 103

Đối với các quy tắc về việc bao gồm các tuyến đường, nếu chính xác một bên thành công trong mỗi bộ phận, cả ba điều kiện bỏ phiếu đã được thực hiện.

Cuts.no\_second Cuts.lean 111

Nếu chính xác một bên thành công trong mỗi sự phân chia, hai người khác biệt không thể mỗi người đi qua tất cả các tuyến đường một mình.

## 58

**Có thể giúp đỡ và sẵn sàng giúp đỡ**

Có hai cách để sử dụng phiếu giảm giá. Đầu tiên xác định những gì có thể làm và chi phí là bao nhiêu. Sau đó so sánh các lựa chọn dưới các cách chấm điểm khác nhau.

Gift.singles Gift.lean 23

Nếu tên không tạo ra sự khác biệt đối với điểm số, bất kỳ hai kết quả nào chỉ có lợi cho một người nên có điểm số bằng nhau.

Gift.strict\_iff Gift.lean 31

Giả sử tất cả những người nhận đơn lẻ đều được tính bằng nhau và giúp đỡ thêm một người luôn luôn cải thiện kết quả. Một sự thay thế nghiêm ngặt đánh bại việc giúp đỡ chỉ một người chính xác khi nó giúp ít nhất hai người.

Gift.capacity Gift.lean 57

Theo các quy tắc bỏ phiếu, nếu mỗi người thiếu một đội hỗ trợ độc lập, chính xác một người tham gia có thể mang lại thành công cho tất cả mọi người một mình và là cần thiết cho mọi đội thành công.

Gift.outcome Gift.lean 74

Nếu người tham gia chính có thể mang lại lợi ích cho tất cả mọi người một mình và chọn từ bỏ phần của mình, chính những người khác được hưởng lợi.

Gift.offered Gift.lean 78

Dưới những giả định về khả năng và điểm số, có một người duy nhất có thể chuyển lợi ích của họ cho người khác. Kết quả được cải thiện khi ít nhất hai người khác được hưởng lợi.

Gift.still\_more Gift.lean 90

Cung cấp thêm điểm cho một người cụ thể vẫn có thể duy trì quy tắc rằng giữ tất cả những người nhận hiện tại và thêm một người nữa cải thiện kết quả.

Gift.reversal Gift.lean 101

Đối với cùng hai cách sử dụng phiếu giảm giá, việc cho thêm trọng lượng chỉ cho bản thân có thể đảo ngược ưu tiên trong khi vẫn đánh giá mỗi người nhận thêm.

Roster.sample Roster.lean 10

Với đủ các đối tượng riêng biệt trên một danh sách, chúng ta có thể phù hợp với mỗi một số lượng nhãn cho một đối tượng khác nhau.

Roster.expand Roster.lean 25

Nếu chúng ta có thể ghép mỗi người trong A với một người khác trong B, thì B có chỗ cho ít nhất nhiều người như A.

Roster.capacity\_of Roster.lean 29

Nếu tất cả mọi người đều có chỗ ngồi riêng biệt, thì có một con số chính xác. Chúng ta có thể liệt kê tất cả những người đó và không có gì hơn.

Roster.finite\_score Roster.lean 41

Đối với bất kỳ dân số hữu hạn nào, có một cách ghi điểm mà bỏ qua tên và phần thưởng giúp thêm một người trong khi giữ lại tất cả những người nhận trước đó.

Roster.test\_case Roster.lean 81

Cho 3 người cùng lựa chọn đổi voucher. Hai cách định giá một người nhận thêm vẫn có thể không đồng ý về việc từ bỏ phiếu.

## 59

**Thời gian của một thông điệp và thời gian sống của người gửi nó**

Hai thử nghiệm có các đầu vào trước đó giống hệt nhau và các câu trả lời sau đó khác nhau. Tại vị trí không thể tránh khỏi người đó phải nói chuyện trực tiếp trong khi còn sống.

History.view\_iff History.lean 54

Hai bản ghi đồng ý đến một thời điểm khi chúng phù hợp ở mọi thời điểm vào hoặc trước thời điểm đó.

History.causal History.lean 62

Nếu đầu vào cho đến mỗi lần xác định kết quả cho đến thời điểm đó, toàn bộ lịch sử đầu vào xác định toàn bộ kết quả.

History.lost\_signal History.lean 68

Ở một vị trí dành riêng cho một người sống nói chuyện trực tiếp, không có thông điệp nào được đưa ra khi người đó đã chết.

History.silent History.lean 74

Giả sử các bản ghi trước đó đồng ý, người đó vẫn chết trong suốt khoảng thời gian sau và không ai có thể gửi tin nhắn thay cho họ. Các hồ sơ tại bưu điện vẫn đồng ý trong cả hai phiên tòa.

History.living\_window History.lean 85

Nếu đầu vào trước đó đồng ý nhưng câu trả lời mới khác nhau, và sự khác biệt phải đi qua một bài mà chỉ có một người sống có thể nói trực tiếp, người đó đã sống ít nhất một khoảnh khắc ở giữa.

History.actual\_again History.lean 94

Liên kết một cái chết được xác nhận với một khoảnh khắc sau đó khi cùng một người vẫn còn sống. Điều này cho ra trình tự sống lại sau khi chết.

History.same\_bearer History.lean 101

Trong điều kiện mạng đầy đủ, giả sử cùng một người không thể tránh khỏi thực sự đã chết. Một câu trả lời mới đáp ứng các điều kiện cho lời nói cá nhân ngụ ý rằng người đó đã sống lại trong khoảng thời gian được đưa ra.

History.next\_slot History.lean 110

Nếu phạm vi thời gian thu hẹp chỉ còn khoảng thời gian tiếp theo, hoạt động đề cập diễn ra trong khoảng thời gian đó.

History.fresh\_origin History.lean 117

Trong một mạng mà các điểm hạ lưu không thể thay đổi mà không có lý do hoặc nhìn thấy tương lai, sự khác biệt trong các phản hồi mới phải phản ánh sự khác biệt mới tại nguồn.

## 60

**Kiểm tra các câu trả lời được ghi trước và trực tiếp**

Một thiết bị đầu cuối chỉ kết nối với một cột chuyển tiếp. Thay đổi dây có thể để lại đầu ra không thay đổi, vì vậy các bản ghi có thể dẫn chúng ta để xác định người sai là không thể tránh khỏi.

Relay.src Relay.lean 34

Với hệ thống dây trong thí nghiệm chuyển tiếp, mỗi điểm dẫn về cùng một nguồn không phụ thuộc vào điểm khác.

Relay.graph Relay.lean 43

Cáp điện này đáp ứng ba điều kiện. Theo dõi các đầu ngược lại, các nhánh có thể nối lại và toàn bộ sơ đồ được kết nối.

Relay.gate Relay.lean 52

Thông điệp kết nối với đầu cuối nằm trên mỗi tuyến đường hoàn chỉnh.

Relay.short Relay.lean 63

Đối với mỗi thiết bị đầu cuối, chúng tôi có thể đưa ra một tuyến đường hoàn chỉnh chỉ với ba điểm, thiết bị đầu cuối, người được kết nối với nó và nguồn.

Relay.unique\_gate Relay.lean 69

Đi theo con đường ngắn nhất. Không có tin nhắn nào khác ngoài người được kết nối với thiết bị đầu cuối có thể trên mọi tuyến đường.

Relay.first Relay.lean 77

Thông điệp này là thông điệp chung gần nhất với nguồn.

Relay.signal Relay.lean 91

Gửi một tín hiệu tại thời điểm đã chọn và bản ghi tín hiệu phân biệt hai giá trị đầu vào.

Relay.echo Relay.lean 96

Nếu việc nhận không thể đi trước việc gửi và hai nhật ký gửi đồng ý đến một thời gian nhất định, việc giao hàng chậm không thể tạo ra sự khác biệt sớm hơn.

Relay.causalPast Relay.lean 106

Khi một tin nhắn được gửi tại hoặc trước khi nhận, thí nghiệm chuyển tiếp này không sử dụng đầu vào trước khi nó tồn tại.

Relay.laws Relay.lean 117

Nếu gửi đi trước khi nhận hoặc chúng xảy ra cùng một lúc, thí nghiệm chuyển tiếp đáp ứng tất cả các điều kiện mạng được liệt kê ở đây.

## 61

**Sự chênh lệch giờ ảnh hưởng như thế nào đến sự phán đoán của chúng ta?**

Sử dụng khoảng 0 cho cuộc sống trước khi chết và khoảng 1 cho cái chết. So sánh các giải thích của một tin nhắn chỉ nhận được trong khoảng thời gian 2.

Relay.original Relay.lean 128

Nguồn trong thí nghiệm có mặt trong mọi trường hợp và hồ sơ của nó phân biệt tất cả các trường hợp.

Relay.channel Relay.lean 131

Bài viết không thể tránh khỏi chiếm một điểm khác với nguồn và truyền đủ thông tin để phân biệt từng trường hợp.

Relay.chosen\_iff Relay.lean 135

Một người là trung gian đầu tiên không thể tránh khỏi mà chúng ta tìm kiếm nếu và chỉ nếu sự kết nối thực sự đi qua người đó.

Relay.timing Relay.lean 141

Trong thí nghiệm này, một câu trả lời mới đòi hỏi phải gửi sau khi cắt giảm ban đầu và nhận trước thời hạn mới. Những điều kiện đó cũng đủ.

Relay.involved Relay.lean 170

Mỗi bài viết của con người đều cho ra kết quả của nó cùng một lúc. Vì vậy, yêu cầu chỉ những người còn sống mới được phát biểu tương đương với việc yêu cầu tất cả những người này phải còn sống khi họ gửi đi.

Cases.died Cases.lean 26

Trên cả hai lịch, người mà chúng tôi chọn đã sống trước đó và chết vào ngày đầu tiên.

Cases.recovered Cases.lean 30

Trên các lịch này, việc chuyển sang trở lại cuộc sống sau này xác định chính xác liệu người được chọn có sống lại hay không.

Cases.still Cases.lean 39

Theo lịch không có sự sống lại, người đó vẫn chết từ ngày đầu tiên trở đi.

Cases.old Cases.lean 57

Một bản ghi âm được thực hiện trước sẽ cho phép người đó sống lại sau này hoặc vẫn còn chết mãi mãi. Cả hai trường hợp đều phù hợp với thí nghiệm.

Cases.newTrial Cases.lean 62

Sự thay thế mà người đó sống lại và đưa ra một câu trả lời mới vào thời điểm đó cũng đáp ứng tất cả các điều kiện.

Cases.late\_but\_old Cases.lean 67

Không có sự chậm trễ trong việc cung cấp bản ghi trước đó làm cho nó trở thành một câu trả lời mới theo nghĩa là các bản ghi trước đó giống hệt nhau theo sau là các câu trả lời khác nhau.

## 62

**Một kịch bản được chọn trước sẽ hoạt động như thế nào?**

Gửi số vào lúc bắt đầu. Một hệ thống tự động sử dụng nó để chọn một câu trả lời. Cấu trúc này cho phép bất kỳ bảng tìm kiếm nào và để lại khả thi thực tế của nó mở.

Archive.coding Archive.lean 38

Đặt một dấu hiệu định dạng chung trên mỗi hồ sơ công khai và chúng tôi vẫn có thể nói những nội dung ban đầu là giống nhau.

Archive.key\_read Archive.lean 42

Cung cấp cho mỗi thử nghiệm một số riêng của nó. Đọc nó một lần sẽ phân biệt những thử thách.

Archive.read Archive.lean 47

Nếu các hồ sơ công khai khác biệt ngay từ đầu, việc áp dụng cùng một định dạng xuất bản sẽ giữ cho chúng khác biệt.

Archive.key\_iff Archive.lean 51

Trong cấu tạo này hai thử nghiệm khác nhau có thể có lịch sử tương tự nhau tại nguồn hoặc bài viết khóa chỉ trước khi số được gửi.

Archive.causal\_iff Archive.lean 67

Chúng ta có thể công bố tất cả các hồ sơ đúng thời gian mà không cần sử dụng thông tin tương lai sớm chính xác khi các thử nghiệm khác nhau có kết quả giống hệt nhau trước khi số đến.

Archive.laws Archive.lean 89

Khi các thử nghiệm có hồ sơ riêng biệt và không có sự khác biệt trước khi số đến, hệ thống của chúng tôi đáp ứng mọi yêu cầu cho mạng.

Archive.role Archive.lean 99

Hệ thống sắp xếp trước vẫn có một nguồn thông thường hợp lệ và một bài đăng không thể tránh khỏi truyền tải tất cả các thông tin phân biệt.

Archive.active Archive.lean 105

Miễn là mọi người vẫn còn sống khi số được trao, sau đó xuất bản tự động tôn trọng quy tắc rằng mọi người chỉ nói chuyện trực tiếp khi còn sống.

Archive.fresh\_iff Archive.lean 112

Với thứ tự thời gian chính xác, một sự khác biệt mới xuất hiện chính xác khi số ra sau khi cắt giảm ban đầu và các hồ sơ công khai khác nhau theo thời hạn mới.

## 63

**Chúng ta cần hồ sơ công khai bao lâu?**

Không có giới hạn độc lập khi kịch bản được chọn, chúng ta có thể giữ mọi thông điệp công khai giống hệt nhau và vẫn đưa ra kết quả ngược lại cho cuộc sống.

Archive.recordable Archive.lean 147

Giả sử mỗi phiên tòa có một hồ sơ công khai riêng biệt. Nếu chúng ta gán số ngay từ đầu, chúng ta có thể giao những hồ sơ chính xác đó cho dù người đó sau đó có trở lại cuộc sống hay không.

Archive.no\_public\_test Archive.lean 155

Cho phép kịch bản được chọn trước và thậm chí một bản ghi công khai có độ dài bất kỳ có thể phù hợp với hai lịch đối lập của cuộc sống. Cả hai đều vượt qua kiểm tra mạng.

Archive.compatible\_live Archive.lean 163

Một số ghi chép chỉ phân tán sau này cũng có thể đến từ một người đã trở lại cuộc sống và trả lời tại chỗ. Những điều này đáp ứng các điều kiện cho một câu trả lời mới thực sự.

Archive.remove\_duplicates Archive.lean 171

Xử lý các hồ sơ công cộng giống nhau như một đầu ra duy nhất. Mỗi thử nghiệm ban đầu vẫn có thể khôi phục lại hồ sơ đầy đủ của nó.

Archive.nobody Archive.lean 184

Trong một câu chuyện về hai người, một người chết và vẫn chết trong khi người kia vẫn sống. Không ai sống lại sau khi chết.

Archive.stronger\_target Archive.lean 194

Nếu chúng ta cho phép sự sắp xếp trước, ngay cả một bản ghi chép theo một con đường cá nhân cụ thể cũng không thể đảm bảo bất cứ tuyên bố nào mạnh mẽ hơn đòi hỏi một người nào đó sống lại sau khi chết.

Archive.existence\_only Archive.lean 202

Nếu một tuyên bố yêu cầu ít nhất một người sống lại sau khi chết, sự tồn tại đơn thuần của một cái gì đó không thể thiết lập nó trên mọi lĩnh vực không trống rỗng và mọi lịch của cuộc sống.

Archive.both\_signs Archive.lean 209

Trong cùng một lĩnh vực không trống rỗng chúng ta có thể sắp xếp cho ai đó sống lại sau khi chết hoặc cho không ai làm như vậy.

Archive.all\_logs Archive.lean 217

Nếu chúng ta cho phép lựa chọn trước một kịch bản và bảng tìm kiếm không giới hạn, mỗi bộ hồ sơ công cộng cho phép kết quả ngược lại cho cuộc sống. Điều này bao gồm các bản ghi lặp lại.

## 64

**Cùng một thông điệp có thể loại trừ điều gì?**

Việc sửa chữa hồ sơ công khai khác với việc sửa chữa hồ sơ đầy đủ ở mọi điểm. Ngay cả điều sau này cũng có thể khiến cuộc sống sau này không ổn định.

Cases.fresh Cases.lean 70

Ví dụ về một câu trả lời tại chỗ đáp ứng yêu cầu của các hồ sơ trước đó giống nhau và các câu trả lời mới khác nhau vào ngày thứ hai.

Cases.same\_visible\_history Cases.lean 73

Một bản ghi trước đó và một câu trả lời tại chỗ có thể sử dụng cùng một dây và cung cấp các bản ghi giống hệt nhau tại mọi thiết bị đầu cuối công cộng mọi lúc.

Cases.output\_is\_sensitive Cases.lean 79

Ngay cả những câu trả lời phản ánh chính xác hai đầu vào khác nhau có thể đã được ghi lại trước.

Cases.both Cases.lean 86

Sửa tên, đường đi và tất cả các tin nhắn trong mạng. Chúng ta vẫn còn một lịch mà người đó sống lại và một lịch mà người đó không bao giờ sống.

Cases.even\_identified Cases.lean 94

Ngay cả khi cùng một người đóng vai trò của nguồn và sứ giả, bản ghi chép trước đó vẫn cho phép cả hai kết quả cho cuộc sống.

Cases.strong\_independence Cases.lean 100

Tất cả những điều kiện cấu trúc này cùng với một cái chết được xác nhận không đảm bảo sự trở lại cuộc sống sau này cũng như sự vắng mặt của cuộc sống.

Cases.stronger Cases.lean 108

Nếu một tuyên bố mạnh mẽ hơn yêu cầu người được chọn sống lại sau khi chết, các điều kiện được chia sẻ bởi các thí nghiệm này cũng không thể đảm bảo tuyên bố mạnh mẽ hơn.

Cases.from\_existence Cases.lean 113

Trong mô hình này, thực tế đơn thuần của một miền không rỗng chắc chắn không thể thiết lập các tuyên bố mà ngay cả các điều kiện thử nghiệm mạnh hơn cũng không thể thiết lập.

Cases.next\_life Cases.lean 120

Giả sử chỉ có người này có thể nói chuyện trực tiếp tại bưu điện, người đó đã chết vào ngày đầu tiên và một câu trả lời mới xuất hiện vào ngày thứ hai. Người đó còn sống vào ngày thứ hai.

## 65

**Vào ngày nào người đó lần đầu tiên sống lại?**

Kiểm tra một câu trả lời tự động, một người lấp đầy hai vai trò và các hồ sơ tương tự dưới dây dẫn khác nhau một cách riêng biệt. Ngày vẫn cần bằng chứng cho cả hai giới hạn.

Cases.realized Cases.lean 128

Chúng ta có thể viết ra một ví dụ toán học cụ thể của đối số điều kiện ở trên. Các tiền đề của nó phù hợp với nhau.

Cases.machine Cases.lean 131

Cho phép một cỗ máy trả lời sau khi người đó chết và ngay cả một câu trả lời thực sự mới sau đó cũng không đảm bảo rằng người đó đã sống lại.

Cases.no\_identification Cases.lean 139

Giữ toàn bộ thí nghiệm, cái chết và câu trả lời mới sau đó. Một người có thể điền cả nguồn và bài đăng, hoặc hai người có thể điền chúng riêng biệt.

Cases. same\_records\_different\_gate Cases.lean 148

Giữ thông điệp ở mọi điểm và chỉ thay đổi dây điện. Một người khác có thể trở thành người mà mọi con đường phải đi qua.

Calendar.unique\_time Calendar.lean 19

Sau một cái chết, hai ngày khác nhau không thể là ngày đầu tiên trở lại cuộc sống.

Calendar.interval Calendar.lean 22

Để xác định sự trở lại đầu tiên vào một ngày nhất định, loại trừ sự sống trong khoảng thời gian giữa và xác nhận sự sống vào ngày đó. Cùng với nhau những điều này cũng đủ.

Calendar.third\_iff Calendar.lean 34

Tính ngày qua đời là ngày thứ nhất. Một lần trở lại đầu tiên vào ngày thứ ba chính xác có nghĩa là người đó vẫn chết vào ngày thứ hai và còn sống vào ngày thứ ba.

Calendar.date Calendar.lean 48

Nếu người đó đã chết vào mỗi ngày trước trong khoảng thời gian và một câu trả lời mới yêu cầu người đó được xác minh vào thời hạn, chúng tôi có thể xác định ngày đầu tiên trở lại cuộc sống.

Calendar.inclusive Calendar.lean 56

Kết hợp cái chết, tiếp tục vắng mặt của cuộc sống vào ngày thứ hai, một câu trả lời mới vào ngày thứ ba và quy tắc yêu cầu một câu trả lời cá nhân trong một mạng. Chúng ta có một lần trở lại đầu tiên vào ngày thứ ba và một thời gian của cuộc sống sau khi chết.

## 66

**Một câu trả lời tươi tắn ghim chặt ngày hôm nay chính xác như thế nào?**

Giữ câu trả lời cố định và chỉ thay đổi lịch của cuộc sống. Tìm các mục phải ghi là "sống" và những mục có thể còn trống.

Calendar.dies Calendar.lean 73

Dù ngày trở về nào sau ngày đầu tiên chúng ta chọn cho lịch này, ngày đầu tiên đáp ứng định nghĩa là chết.

Calendar.when Calendar.lean 76

Trên một lịch mà cuộc sống tiếp tục và tiếp tục từ một ngày nhất định, đó thực sự là ngày đầu tiên trở lại cuộc sống.

Calendar.test\_at Calendar.lean 84

Nếu người đó trở lại vào thời điểm gửi và gửi vào thời điểm nhận, cái chết, lời nói cá nhân và truyền tải đều có thể đáp ứng các điều kiện trong loại thí nghiệm này.

Calendar.any\_time Calendar.lean 91

Giữ câu trả lời mới và tất cả dữ liệu gửi cố định. Sự hồi sinh đầu tiên có thể xảy ra bất kỳ ngày nào sau ngày đầu tiên cho đến và bao gồm ngày trả lời.

Calendar.fixed\_data Calendar.lean 98

Câu trả lời tương tự vào ngày thứ ba phù hợp với cả việc trả lại vào ngày thứ hai và trả lại lần đầu tiên vào ngày thứ ba.

Calendar.actual\_third Calendar.lean 106

Một ví dụ cụ thể có cái chết vào ngày đầu tiên, không có sự sống vào ngày thứ hai, một câu trả lời mới vào ngày thứ ba và trở lại lần đầu tiên vào ngày đó. Những điều kiện này có thể tồn tại cùng nhau.

Coverage.sound Coverage.lean 26

"Một người chỉ có thể nói khi còn sống" đòi hỏi chính xác rằng mỗi khoảnh khắc của lời nói cá nhân được tính trong số những khoảnh khắc của cuộc sống.

Coverage.range Coverage.lean 31

Với thời gian được biết là sống và phạm vi của cuộc sống có thể, các lịch được phép nằm chính xác giữa những giới hạn đó và bao gồm mỗi ngày của lời nói cá nhân.

Coverage.extremes Coverage.lean 38

Bất cứ khi nào các điều kiện có một giải pháp, cả hai tập hợp nhỏ nhất và lớn nhất có thể của ngày sống đều cung cấp lịch hợp lệ.

Coverage.complete Coverage.lean 47

Dù có bao nhiêu ngày chúng ta đặt tên, để kiểm tra xem các tiểu bang cần thiết có giữ trên mọi lịch được phép không chúng ta chỉ cần kiểm tra hai lịch cực đoan.

## 67

**Chúng ta có thể mở rộng hồ sơ hoạt động đến đâu?**

So sánh việc hỏi về mỗi khoảng thời gian với việc hỏi nhiều lần hoặc thậm chí vô cùng nhiều lần.

Coverage.forced Coverage.lean 57

Không có luật nào khác về cuộc sống, một ngày được đảm bảo là một ngày của cuộc sống chính xác khi hồ sơ hiện có hoặc lời nói cá nhân được xác nhận yêu cầu nó.

Coverage.excluded Coverage.lean 61

Khi các giới hạn phù hợp với nhau, người đó phải chết vào một ngày nhất định chính xác khi phạm vi sống được phép loại trừ nó.

Coverage.after\_iff Coverage.lean 65

Để đảm bảo cuộc sống ít nhất một lần sau một ngày nhất định, một bản ghi chép hoặc lời nói cá nhân phải buộc ít nhất một ngày sau đó là một ngày của cuộc sống.

Coverage.finite\_limit Coverage.lean 74

Nếu các bảo đảm độc lập và tin nhắn cá nhân dừng lại ở một ngày hữu hạn, chúng ta luôn có thể thêm một ngày sau đó không có cuộc sống. Cuộc sống tiếp tục mãi mãi vẫn chưa được chứng minh.

Sequence.earlier Sequence.lean 15

Khi các hồ sơ trước đó của hai thử nghiệm đồng ý trong suốt, chúng ta có thể di chuyển cutoff sớm hơn và sự khác biệt sau này trong câu trả lời vẫn còn.

Sequence.forever Sequence.lean 21

Chết, tiếp tục vắng mặt của cuộc sống vào ngày hôm sau, một vai trò cá nhân cần thiết và những câu trả lời thực sự mới mỗi ngày từ ngày thứ ba trở đi là đủ để thiết lập cuộc sống tiếp tục ngày này qua ngày khác từ ngày thứ ba.

Sequence.past Sequence.lean 46

Một hệ thống chỉ gửi một tín hiệu tại một thời điểm nhất định trong mỗi thử nghiệm có thể hoạt động hoàn toàn trên thông tin đã có sẵn tại mỗi thời điểm.

Sequence.laws Sequence.lean 53

Nếu tất cả các thử nghiệm có thời gian tín hiệu khác nhau, sự sắp xếp tín hiệu đơn này đáp ứng các điều kiện mạng.

Sequence.base Sequence.lean 67

Thậm chí với một tín hiệu cho mỗi thử nghiệm, chúng ta có thể có một nguồn thông tin chung và một trạm không thể tránh khỏi để truyền lại tất cả thông tin.

## 68

**Dòng câu trả lời liên tục và cuộc sống liên tục**

Kiểm tra mỗi ngày từ ngày thứ ba cung cấp sự đảm bảo mạnh nhất về thời gian. Để xác định danh tính người đó, chúng ta vẫn cần hai hồ sơ cho phép chồng lên nhau.

Sequence.voice Sequence.lean 74

Những thử nghiệm này đáp ứng quy tắc phát biểu cá nhân nếu và chỉ khi mọi người nói đều còn sống vào mọi thời điểm khi người đó có thể nói.

Sequence.ask Sequence.lean 84

So sánh một thử nghiệm với một tín hiệu trước đó với một tín hiệu sau đó. Chúng ta có thể phát hiện một sự khác biệt mới khi tín hiệu trước đó đi ra.

Sequence.repeated Sequence.lean 100

Sắp xếp các thử nghiệm để có thể có tín hiệu mỗi ngày từ ngày thứ ba. Sau đó chúng ta có thể kiểm tra các câu trả lời mới mỗi ngày.

Sequence.achieved Sequence.lean 106

Chúng tôi đưa ra một ví dụ cụ thể đáp ứng tất cả các điều kiện mạng với cái chết vào ngày đầu tiên, không có cuộc sống vào ngày thứ hai và một thử nghiệm cho các câu trả lời mới mỗi ngày từ ngày thứ ba.

Sequence.intermittence Sequence.lean 120

Ngay cả vô số câu trả lời mới hợp lệ vào ngày thứ ba, năm, bảy và như vậy để lại chỗ cho một ngày không có cuộc sống ở giữa.

Identification.utterance Identification.lean 20

Khi các thử nghiệm khác nhau chỉ bằng một khoảng thời gian và các ghi chép tương tự trước đó nhường chỗ cho các câu trả lời mới khác nhau, bài đăng không thể tránh khỏi thực sự gửi một cái gì đó trong khoảng thời gian đó trong ít nhất một thử nghiệm.

Identification. earlier\_source Identification.lean 38

Trong mạng xác định này, kiểm tra rằng các bản ghi trước đó đồng ý trong toàn bộ mạng tương đương với việc kiểm tra chỉ các bản ghi trước đó tại nguồn chung.

Identification.listed Identification.lean 46

Nếu chỉ những người được liệt kê có thể gửi tin nhắn, người ở vị trí không thể tránh khỏi trong khoảng thời gian trả lời mới phải có trong danh sách.

Identification.identify Identification.lean 54

Hai khoảng cách cho những câu trả lời mới. Nếu cùng một người nắm giữ cùng một vị trí trong suốt và chỉ có một ứng cử viên nằm trong cả hai danh sách người đủ điều kiện, chúng tôi có thể xác định người đó.

## 69

**Làm thế nào hai xét nghiệm có thể xác định B?**

Sau lập luận chung để xác định một người, kiểm tra ba ứng cử viên cố định từng người một. Một danh sách cho chúng ta biết ai là người đủ điều kiện. Chúng ta vẫn cần phải xác định ai đã hành động.

Identification.named\_date Identification.lean 63

Sử dụng mạng và hai câu trả lời để xác định vị trí chung và người nắm giữ nó. Thêm cái chết được xác nhận, không có sự sống vào ngày thứ hai và quy tắc nói chuyện cá nhân để thiết lập một sự trở lại đầu tiên vào ngày thứ ba.

Identification. named\_series Identification.lean 81

Cũng yêu cầu một thử nghiệm cho các phản ứng mới trong mỗi khoảng thời gian từ ngày thứ ba. Sau đó tiếp tục cuộc sống của cùng một người được xác định bởi hai danh sách.

Lists.overlap Lists.lean 38

Chỉ có B có thể nằm trong danh sách những người đủ điều kiện trong cả hai khoảng thời gian.

Lists.not\_single Lists.lean 41

Mỗi danh sách có hai người đủ điều kiện. Không có danh sách nào chỉ riêng xác định một ứng cử viên duy nhất.

Lists.past Lists.lean 46

Thí nghiệm ba người không bao giờ sử dụng thông tin chỉ đến sau đó.

Lists.laws Lists.lean 56

Bản đồ dây điện đặc biệt này cho ba người đáp ứng mọi điều kiện cho việc truyền tải.

Lists.pin Lists.lean 69

Trong thiết bị này, bất cứ khi nào một cột con người gửi tín hiệu, dây dẫn sẽ xác định cột B và thời gian được gán cho thử nghiệm đó.

Lists.access Lists.lean 79

Mỗi đầu ra cá nhân từ thiết bị đáp ứng các yêu cầu đủ điều kiện tại thời điểm nó xảy ra.

Lists.personal Lists.lean 84

Với B chịu trách nhiệm trong suốt, mọi đầu ra của con người từ thiết bị xảy ra trong khi người chịu trách nhiệm còn sống.

Lists.before Lists.lean 89

Trong ví dụ B đã sống trước đó, chết vào ngày đầu tiên và vẫn chết vào ngày thứ hai.

## 70

**Lần lượt như một ví dụ đối lập với định nghĩa thời gian trước đó**

Kiểm tra ví dụ ba người đầu tiên, sau đó so sánh lịch cuộc sống với cuốn sách trước đó. Sự so sánh nhập các giải thích trước đó một cách riêng biệt.

Lists.repeated Lists.lean 92

Trong mỗi khoảng thời gian từ ngày thứ ba trở đi chúng ta có thể tìm thấy hai phiên tòa với lịch sử giống hệt nhau cho đến thời điểm đó và các câu trả lời khác nhau sau đó.

Lists.realized Lists.lean 110

Trong ví dụ mà chúng tôi xây dựng, chúng tôi tìm thấy một bài đăng không thể tránh khỏi duy nhất đầu tiên và xác định B là người giữ nó. Chúng ta khẳng định B đầu tiên trở lại cuộc sống vào ngày thứ ba và vẫn còn sống vào ngày thứ tư.

Lists.continued Lists.lean 116

Thí nghiệm ba người tương tự cũng đáp ứng các điều kiện để tiếp tục thử nghiệm mỗi ngày. Điều này chứng minh sự sống tiếp tục từ ngày thứ ba trở đi.

Lists.relay Lists.lean 124

Hãy để A và C thay nhau. Một người sống, được ủy quyền vẫn gửi mỗi tin nhắn, trong khi B có thể vẫn chết trong suốt.

Comparison.exact17 Comparison.lean 28

Theo cách đọc được thông qua trong cuốn sách trước, mục 17 tương đương với sự trở lại cuộc sống lần đầu tiên theo bản chất con người vào ngày thứ ba.

Comparison.transport17 Comparison.lean 36

Một khi chúng tôi khớp với người đó và ngày chết một cách rõ ràng, mục 17 trong cuốn sách trước đó và lần trở lại đầu tiên vào ngày thứ ba trong lịch mới ngụ ý nhau.

Comparison.pattern17 Comparison.lean 41

Cuốn sách trước đã yêu cầu sự sống tiếp tục. Một khi mục 17 được giữ, điều đó sẽ quyết định tình trạng của mỗi ngày sau khi chết.

Comparison.projection Comparison.lean 56

Hãy so sánh lịch của cuộc sống với ngày chết. Bất kỳ lịch nào phù hợp với mục 17 cũng có thể phù hợp với một ví dụ từ cuốn sách trước đó mà tất cả 31 mục đều phù hợp. Kết quả này chỉ liên quan đến cột đó.

Comparison.instantiates Comparison.lean 68

Ví dụ với cuộc sống tiếp tục từ ngày thứ ba phù hợp với cột thời gian của một mô hình trong cuốn sách trước đó đáp ứng tất cả 31 mục.

## 71

**So sánh với mục 17 của tập trước**

Chỉ kiểm tra lịch của cuộc sống từ ngày chết. Chúng ta vẫn cần cung cấp các điều kiện khác của cuốn sách trước đó một cách riêng biệt.

Comparison.never Comparison.lean 73

Lịch không có sự trở lại của cuộc sống không thể phù hợp với mục 17 trong cuốn sách trước.

Comparison.old\_independent Comparison.lean 77

Cùng một thông điệp và người ghi lại có thể phù hợp với hai lịch. Một phù hợp với cột thời gian của ví dụ đầy đủ trước đó. Còn cái kia còn thiếu mục 17.

Comparison. fresh\_independent Comparison.lean 87

Ngay cả khi một câu trả lời mới và một sự trở lại thực sự của cuộc sống sau khi chết được thiết lập, ngày đầu tiên có thể thay đổi. Một lịch đáp ứng các điều kiện thời gian trước đó và một khác không đáp ứng.

Comparison.alternative Comparison.lean 102

Một khi chúng tôi khớp với người và thời gian, xác nhận sự vắng mặt của cuộc sống vào ngày thứ hai và một câu trả lời cá nhân mới vào ngày thứ ba. Điểm 17 tiếp theo dưới dạng đọc trước đó.

Comparison.nonvacuous Comparison.lean 111

Một tập hợp dữ liệu hợp lệ thực sự đáp ứng những yêu cầu bổ sung đó với nhau. Kết luận này đúng mà không có bất kỳ mâu thuẫn nào giữa các điều kiện.

Comparison.complete\_time Comparison.lean 121

Với các câu trả lời mới mỗi ngày và các yêu cầu khác được đặt ra, lịch có thể phù hợp với một mô hình hoàn chỉnh trước đó. Ví dụ trước đó vẫn cung cấp các cột khác.

Comparison.gaps\_matter Comparison.lean 132

Ngay cả với một lần trả lời đầu tiên vào ngày thứ ba, lịch với khoảng trống giữa các ngày trả lời thay thế không đáp ứng yêu cầu liên tục trước đó. Nó không thể phù hợp với bài đọc đầy đủ của mục 17.

Comparison.read\_day Comparison.lean 143

Chọn bất kỳ ngày bắt đầu và người. Với một sự phù hợp thực sự giữa các lịch, chúng ta có thể kiểm tra tuyên bố về sự trở lại đầu tiên qua chúng.

## 72

**Trở lại với giả định rằng một cái gì đó tồn tại**

Trong bất kỳ lĩnh vực không trống nào chúng ta có thể lấp đầy hai lịch đối lập của cuộc sống nếu các điều kiện toán học khác để lại lịch trống.

Comparison.named\_route Comparison.lean 150

Chúng ta để mở vai trò nào là quyết định. Từ mạng lưới, hai danh sách các điều kiện đủ điều kiện và phản hồi mới, chúng tôi suy ra ai nhận nhiệm vụ và rằng sự phục hồi đầu tiên xảy ra vào ngày thứ ba. Việc xác định người này với người trong tập trước đòi hỏi một lập luận riêng biệt.

Comparison.three\_people Comparison.lean 161

Ví dụ với ba người cho một lịch phù hợp với mục 17 trong tập trước. Những ngày sắp xếp. Chúng tôi vẫn chưa xác định được rằng người trong thí nghiệm là Chúa Giê-su trong lịch sử.

Comparison.no\_name\_rescues Comparison.lean 171

Trong một ví dụ mà không ai sống lại sau khi chết, ngay cả việc tự do chọn tên và ngày sau đó cũng không thể cho chúng ta một điểm tương ứng với mục 17.

Comparison.necessary\_part Comparison.lean 186

Nếu lịch của một người chết và cuộc sống phù hợp với một mô hình hoàn chỉnh từ tập trước, nó cũng phù hợp với mục 17 của mô hình đó.

Comparison.arbitrary\_name Comparison.lean 197

Chọn bất kỳ ứng cử viên nào. Chúng ta có thể làm cho hai lịch phù hợp qua ngày thứ hai. Sau đó, một phù hợp với cột thời gian của ví dụ hoàn chỉnh trước đó và khác không có mục 17 cho tất cả mọi người.

Comparison.free\_background Comparison.lean 216

Bất kỳ nền tảng bổ sung nào với một ví dụ không rỗng mà để lại lịch của cuộc sống miễn phí vẫn cho phép hai kết thúc đối lập đó.

Comparison. from\_bare\_existence Comparison.lean 224

Một miền không trống một mình không đảm bảo rằng ai đó chết và trở lại như mục 17 yêu cầu cũng không loại trừ một lịch phù hợp với ví dụ trước đó đầy đủ.

Các trang · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[Cấu trúc bên trong của sự hiện hữu](book-3-1.md#1)

[Hướng dẫn đọc](README.md) · [Cùng đọc (5)](lessons.md) · [Các đoạn Kinh Thánh (66)](scripture.md) · [Câu hỏi Kinh Thánh (265)](questions.md) · [Tiền đề (144)](premises.md) · [Kết luận (49)](claims.md)
