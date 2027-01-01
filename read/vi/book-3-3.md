# Credo · 3 · Cấu trúc bên trong của sự hiện hữu · 81–92

[Hướng dẫn đọc](README.md) · [Cùng đọc (5)](lessons.md) · [Các đoạn Kinh Thánh (66)](scripture.md) · [Câu hỏi Kinh Thánh (265)](questions.md) · [Tiền đề (144)](premises.md) · [Kết luận (49)](claims.md)

Tiếng Việt · [English](../en/book-3-3.md) · [简体中文](../zh-Hans/book-3-3.md) · [Chỉ số ngôn ngữ](../../LANGUAGES.md)

> Bản nháp này có sử dụng dịch máy và có thể có sai sót. Trước khi giảng dạy hoặc chia sẻ, hãy đối chiếu bản dịch với nguyên bản. Các đoạn tiếng Anh được đánh dấu EN.

Bản đọc này giữ nguyên số trang của bản gốc. Hãy đối chiếu với bản gốc khi xem sơ đồ, công thức và thí nghiệm.

Các trang · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[81](#81) · [82](#82) · [83](#83) · [84](#84) · [85](#85) · [86](#86) · [87](#87) · [88](#88) · [89](#89) · [90](#90) · [91](#91) · [92](#92)

## 81

**Loại trừ những mẫu không thể có**

Căn cứ đủ mạnh có thể không thể đáp ứng được. Chúng tôi cũng kiểm tra rằng ít nhất một máy có thể tạo ra các bài đọc này.

Evidence.sample\_of\_pattern Evidence.lean 11

Lấy bất kỳ lịch hoàn chỉnh nào mà vẫn là có mãi mãi sau khi hồi phục. Mỗi phần hữu hạn từ đầu đáp ứng các yêu cầu quan sát tương ứng.

Evidence.possible Evidence.lean 14

Đối với tích cực k và m giới hạn nhỏ nhất cho phép mẫu là k cộng với nhỏ nhất của m và 2.

Evidence.useful Evidence.lean 28

Để mẫu có thể và để đảm bảo thu hồi vĩnh viễn, giới hạn phải ít nhất là k cộng 2 và nghiêm ngặt nhỏ hơn k cộng m.

Evidence.least\_days Evidence.lean 33

Giả sử giới hạn trên n được biết ít nhất là k cộng 2. Số câu trả lời "có" ngắn nhất có thể đảm bảo chính xác là n trừ k cộng 1 ngày.

Evidence.every\_cut Evidence.lean 48

Tuy nhiên nhiều câu trả lời có liên tiếp chúng ta thấy, miễn là k cộng với m tiểu bang được cho phép chúng ta vẫn có một counterexample để bảo đảm.

Evidence.four Evidence.lean 53

Với bốn tiểu bang cả hai cuộc chạy đua hai ngày và ba ngày của yes là có thể. Chỉ có cái dài hơn mới đảm bảo sự bền vững.

## 82

**Một đồng hồ số nguyên chúng ta có thể chạy ngược**

Chiếc đồng hồ thêm một cái cho mỗi bước. Xác định số không và duy trì cả bước và điểm bắt đầu. Chỉ còn lại chức năng nhận dạng. Chúng ta vẫn có thể thay đổi bài kiểm tra để đọc đồng hồ.

Shift.reversible Shift.lean 16

Thêm một ở mỗi bước trên đường số nguyên không bao giờ hợp nhất các trạng thái và mọi vị trí đều có người tiền nhiệm.

Shift.forwards Shift.lean 19

Bắt đầu từ số 0 trên đường số nguyên và thêm một ngày. Số ngày sau đó phù hợp với số nguyên đạt được.

Shift.unbounded Shift.lean 26

Đồng hồ số nguyên truy cập một trạng thái mới mãi mãi. Không có ranh giới hữu hạn bao gồm các trạng thái có thể đạt được của nó.

Shift.commutant Shift.lean 32

Mỗi hàm từ đồng hồ số nguyên đến chính nó bảo tồn bước của nó dịch chuyển toàn bộ đường thẳng bằng một khoảng cách cố định.

Shift.rigid Shift.lean 55

Nếu chúng ta cũng giữ 0 cố định, ngay cả sự dịch chuyển phải là 0. Mọi điểm đều ở đúng vị trí.

Shift.without\_origin Shift.lean 60

Không có điểm bắt đầu được chỉ định, một thuộc tính không thay đổi dưới mọi tên gọi lại bảo tồn các bước cung cấp cùng một câu trả lời ở bất kỳ hai điểm nào.

Shift.template Shift.lean 70

Một đồng hồ số nguyên và một thử nghiệm cố định có thể tạo ra một sự gián đoạn của bất kỳ độ dài được chọn nào sau đó là một "có" vĩnh viễn.

Shift.alternative Shift.lean 77

Một bài kiểm tra khác đồng ý trong suốt quá khứ vô tận cho đến ngày cuối cùng của sự gián đoạn và sau đó không bao giờ nói "có" một lần nữa.

Shift.any\_horizon Shift.lean 91

Chọn ngày quan sát cuối cùng. Chúng ta luôn có thể chuyển sang một bài kiểm tra mà đồng ý trong ngày đó và đi tối ngay sau đó.

Shift.unforced Shift.lean 103

Cài đặt đồng hồ số nguyên và điểm bắt đầu. Chỉ cần thay đổi bài kiểm tra có thể tạo ra bất kỳ lịch nào từ 0 trở đi.

## 83

**Thông tin ẩn ngay từ đầu**

Sử dụng cùng một bước đảo ngược và cùng một thử nghiệm cố định. Lần này trạng thái ban đầu chứa một công tắc mà các bài đọc trước đó vẫn chưa tiết lộ.

Hidden.orbit Hidden.lean 18

Trong trạng thái bao gồm một công tắc, một bước chỉ thay đổi thời gian. Công tắc giữ nguyên vị trí.

Hidden.reversible Hidden.lean 20

Thậm chí với công tắc được bao gồm trong trạng thái hoàn chỉnh, chúng ta vẫn có thể truy tìm từng bước lùi lại.

Hidden.state\_at Hidden.lean 25

Bắt đầu với công tắc ở một vị trí. Sau bất kỳ số ngày nào chúng ta đạt đến ngày tương ứng với công tắc không thay đổi.

Hidden.twin Hidden.lean 33

Cả hai thiết lập chuyển đổi đồng ý trong suốt quá khứ thông qua ngày gián đoạn cuối cùng. Sau đó một người nói có vĩnh viễn và người kia không bao giờ nói có nữa.

Hidden.both\_gaps Hidden.lean 50

Cả hai điểm khởi đầu thực sự phù hợp với câu yes ban đầu và câu ngắt lời sau đó. Các tiền đề đều nhất quán.

Hidden.two\_outcomes Hidden.lean 54

Dưới cùng một quy tắc và thử nghiệm, một điểm khởi đầu cuối cùng sẽ nói "có" mãi mãi trong khi điểm khác không bao giờ nói "có" nữa.

Hidden.same\_full\_state Hidden.lean 61

Nếu các trạng thái hoàn chỉnh ở hai lần thực sự phù hợp, các bài đọc sau bất kỳ số bước tiếp theo nào cũng phù hợp.

Hidden.externally\_distinct Hidden.lean 67

Không có bản dịch nào có thể duy trì cả bước hàng ngày và đọc trong khi đưa điểm bắt đầu đầu tiên đến điểm thứ hai.

## 84

**Một giới hạn thấp hơn trên hai con đường kết hợp**

Một lịch phục hồi vĩnh viễn đúng thời gian. Một người khác đồng ý thông qua cắt giảm nhưng sau đó không phù hợp. Đếm tất cả các trạng thái riêng biệt được viếng thăm bởi hai con đường cùng nhau.

Diverge.mismatch Diverge.lean 16

Nếu hai ghi chép trên một máy bắt đầu giống nhau, một khe tối sớm hơn không thể chia sẻ trạng thái của nó với một khe được quan sát sau đó trên đường khác. Đối với khe ban đầu kiểm tra đọc tiếp theo cũng vậy.

Diverge.bad\_segment Diverge.lean 34

Trên con đường sẽ thất bại sau này, mọi trạng thái từ 0 lên nhưng không bao gồm "có" cuối cùng được biết đến phải được phân biệt.

Diverge.aligned Diverge.lean 41

Nếu các con đường gặp nhau tại các thời điểm phù hợp hoặc con đường thất bại kết nối với phần vĩnh viễn của con đường khác quá sớm, chúng không thể phân cách theo yêu cầu.

Diverge.apart Diverge.lean 53

Không có trạng thái k cộng 2 đầu tiên trên con đường phục hồi vĩnh viễn có thể được chia sẻ với các trạng thái k cộng m đầu tiên trên con đường khác.

Diverge.cost Diverge.lean 63

Cộng hai tập hợp trạng thái rời rạc. Một máy phải có chỗ cho ít nhất hai lần k cộng m cộng 2 trạng thái.

## 85

**Một cỗ máy có thể chứa hai tương lai không?**

Cùng một đường với một điểm kết thúc, hai điểm bắt đầu và một bộ đọc. Có thấy ít nhất một dấu hiệu của sự hồi phục ở đây.

Common.offset Common.lean 17

Hãy để hai con trỏ đi theo cùng một đường thẳng. Con trỏ dẫn đầu bắt đầu ở khe k cộng m và dừng lại ở khe cuối cùng.

Common.persistent Common.lean 27

Từ điểm khởi đầu dẫn đầu chúng ta nhận được chính xác k khe tối tiếp theo là ánh sáng vĩnh viễn.

Common.early Common.lean 36

Từ điểm bắt đầu cuối cùng, các bài đọc có thể phù hợp với đường đi đầu tiên trong toàn bộ mẫu, miễn là chúng tôi đã quan sát thấy một số phục hồi.

Common.extinguished Common.lean 45

Một khe sau khi quan sát cuối cùng, con trỏ theo dõi lại cho không.

Common.witness Common.lean 53

Theo cùng một quy tắc và cách đọc, hai điểm khởi đầu này thực sự đưa ra sự bất đồng cần thiết.

Common.budget Common.lean 62

Một đường thẳng với hai lần k cộng m cộng 2 trạng thái có chỗ cho cả hai đường dẫn.

Common.sharp Common.lean 72

Một khi chúng ta đã quan sát phục hồi, một máy chia sẻ có thể tạo ra sự bất đồng này chính xác khi nó có ít nhất hai lần k cộng với m cộng với 2 trạng thái.

Common.against\_known Common.lean 78

Giả sử chúng ta biết một điểm khởi đầu cho sự phục hồi vĩnh viễn và tổng số tiểu bang giảm xuống dưới ngưỡng bất đồng. Một điểm khởi đầu khác phù hợp với mẫu cũng phải phù hợp với toàn bộ lịch.

Common.seven\_or\_eight Common.lean 85

Sau hai ngày không theo sau hai ngày quan sát có, bảy trạng thái chia sẻ không thể chứa cả hai tương lai. 8 lon.

## 86

**Khi chúng ta vẫn chưa thấy một sự phục hồi duy nhất**

Xử lý m bằng 0 riêng biệt. Việc xây dựng trên trang trước cần một m dương.

Before.disjoint Before.lean 9

Trước khi chúng ta thấy bất kỳ sự phục hồi nào, hai khe đầu tiên của con đường khác cũng không thể chia sẻ các trạng thái k cộng 2 đầu tiên cần thiết cho con đường vĩnh viễn.

Before.cost Before.lean 32

Đếm cả hai điểm bắt đầu cùng nhau. Sự mơ hồ này cần ít nhất k cộng 4 trạng thái hoàn chỉnh.

Before.on\_time Before.lean 62

Trong ví dụ thêm, bắt đầu từ 0 đưa chúng ta đến điểm kết thúc đúng giờ và để chúng ta ở đó.

Before.waits Before.lean 72

Con trỏ thứ hai bắt đầu tại khe k cộng 2 và đầu tiên di chuyển đến một khe chờ đặc biệt.

Before.range Before.lean 77

Nếu không bao giờ được giải phóng, con trỏ thứ hai vẫn ở trong khe chờ từ bước đầu tiên trở đi.

Before.later Before.lean 87

Nếu được giải phóng, con trỏ thứ hai tham gia đường dẫn ban đầu đến điểm cuối một bước trễ.

Before.different Before.lean 98

Hai thiết lập cho việc phát hành cho điểm thứ hai hoặc không có thêm câu trả lời có hoặc một ngày trở lại muộn hơn dự kiến.

Before.witness Before.lean 110

Cả hai ví dụ của sự bất đồng, một ngày trễ và không có trở lại ở tất cả, sử dụng chỉ k cộng 4 tiểu bang.

Before.zero\_boundary Before.lean 139

Trước khi chúng ta nhìn thấy bất kỳ phục hồi, chính xác giới hạn dưới cho một mô hình với bất đồng là k cộng 4.

Before.all\_lengths Before.lean 147

Trước câu trả lời có mới đầu tiên, giới hạn dưới là k cộng 4. Sau khi chúng ta thấy một yes mới nó trở thành hai lần k cộng m cộng 2.

## 87

**Mỗi lần đọc từ bây giờ**

Một cỗ máy có một điểm khởi đầu, một bước và một bài kiểm tra để đọc nó. Hai trạng thái có thể được phân biệt nếu chúng đưa ra các bài đọc khác nhau vào một ngày nào đó trong tương lai.

Observer.suffix Observer.lean 27

Bắt đầu ghi lại một lần nữa ở trạng thái đạt được sau n bước. Chúng tôi đọc phần của bản ghi ban đầu từ khe n trở đi.

Observer.shift Observer.lean 32

Bước ra khỏi một trạng thái nhất định và bắt đầu đọc. Điều này loại bỏ chính xác mục đầu tiên từ bản ghi ban đầu.

Observer.preserves Observer.lean 38

Một bản dịch lưu giữ các bước và các bài đọc cũng lưu giữ tất cả các bài đọc trong tương lai từ mọi trạng thái.

Observer.agreement Observer.lean 44

Kết hợp các điểm bắt đầu và toàn bộ lịch trước và sau khi dịch phù hợp.

Observer.route Observer.lean 48

Một bản dịch giữ nguyên khởi đầu và bước đi phù hợp với các tiểu bang hoàn chỉnh mà hai bên ghé thăm mỗi ngày.

Observer.one\_route Observer.lean 52

Nếu mọi trạng thái có thể đạt được ngay từ đầu, tối đa một bản dịch có thể bảo tồn điểm bắt đầu, bước và đọc.

Observer.into\_reduced Observer.lean 58

Giả sử tất cả các trạng thái ở cả hai bên đều có thể đạt được và tương lai phân biệt các trạng thái ở phía nhận. Những bản ghi chép giống hệt nhau cung cấp một bản dịch độc đáo bao trùm toàn bộ hệ thống đó.

## 88

**Làm thế nào để loại bỏ sự khác biệt mà chúng ta không thể nhìn thấy?**

Thay thế từng trạng thái bằng toàn bộ bản ghi tương lai bắt đầu từ đó. Các bản ghi khác nhau cung cấp số lượng tối thiểu các trạng thái có thể phân biệt mà chúng ta cần, mặc dù một số trạng thái nội bộ có thể vẫn ẩn.

Minimal.reconstruction Minimal.lean 10

Hai máy với tất cả các trạng thái dư thừa được loại bỏ cho cùng một bản ghi chính xác khi có một trận đấu duy nhất của toàn bộ cấu trúc của chúng.

Minimal.path Minimal.lean 34

Lấy các phần còn lại của một lịch như các tiểu bang. Sau n bước chúng ta có phần bắt đầu từ khe n.

Minimal.actual Minimal.lean 44

Một cỗ máy được chế tạo từ các bộ phận còn lại đọc ra lịch ban đầu mỗi ngày.

Minimal.reduced Minimal.lean 50

Mỗi một phần này đều có thể tiếp cận được, và bất kỳ hai phần riêng biệt nào cũng cho ra những đọc khác nhau tại một thời điểm nào đó.

Minimal.compress Minimal.lean 62

Nếu mọi trạng thái trong máy gốc có thể đạt được, có một cách duy nhất để lập bản đồ nó trên máy giữ chỉ có thể phân biệt được sự tiếp tục.

Minimal.tails Minimal.lean 67

Máy giảm có tối đa n trạng thái chính xác khi hai trong số n cộng 1 tiếp tục đầu tiên đồng ý.

Minimal.lower Minimal.lean 74

Mỗi giới hạn trên các trạng thái có thể đạt được của một máy tạo ra cùng một lịch phải bao gồm số trạng thái của máy giảm.

Minimal.exact\_memory Minimal.lean 79

Liệu chúng ta có thể sản xuất được lịch với tối đa n trạng thái? Chúng ta chỉ cần kiểm tra xem máy tiêu chuẩn được xây dựng từ các tiếp tục có thể có phù hợp với giới hạn đó hay không.

Minimal.price Minimal.lean 86

Để phục hồi vĩnh viễn sau k khe tối liên tiếp với tích cực k, máy giảm cần chính xác k cộng 2 trạng thái.

Minimal.invisible Minimal.lean 95

Cùng một lịch có thể đến từ một loạt các bước hữu hạn hoặc từ một chiếc đồng hồ nguyên số đến thăm các vị trí mới mãi mãi.

## 89

**Lịch có thể cho chúng ta biết gì về danh tính?**

Vị trí đầu tiên đã được xác định độc lập. Trong việc tìm kiếm thứ hai, phân biệt thử nghiệm chỉ một mẫu hữu hạn từ việc biết trước rằng ai đó phù hợp với toàn bộ lịch.

Identify.source Identify.lean 14

Nếu trận đấu được biết đến cho người đầu tiên phải được cố định, nguồn của một vị trí thứ hai khác biệt phải là một người có trình độ khác nhau.

Identify.one\_match Identify.lean 19

Với ba bên và người đầu tiên đã được xác định, toàn bộ trận đấu là duy nhất chính xác khi chỉ có một trong hai người khác đủ điều kiện.

Identify.detect Identify.lean 48

Khi mỗi con đường sử dụng ít trạng thái hơn ngưỡng quan sát, một ứng cử viên vượt qua mẫu tương đương với một trận đấu duy nhất phù hợp với lịch đầy đủ.

Identify.known\_source Identify.lean 56

Giả sử chúng ta đã biết chính xác một người phù hợp với toàn bộ lịch và cả hai cùng nhau có quá ít tiểu bang để che giấu sự bất đồng. Sau đó chỉ có người đó có thể vượt qua mẫu.

Identify.zero\_known Identify.lean 63

Nếu chúng ta chưa thấy hồi phục nhưng vẫn biết chính xác một người phù hợp, một số kết hợp dưới k cộng 4 trạng thái cũng cho phép chúng ta xác định người đó từ mẫu.

Recognition.fits Recognition.lean 16

Cung cấp cho hai ứng cử viên điểm khởi đầu trong cùng một hệ thống. Bây giờ chúng ta có thể sử dụng kết hợp giới hạn cho hai con đường trong ví dụ ba người.

Recognition.distinguishes Recognition.lean 25

Trong một cặp đường đi khác nhau, chính xác một người phù hợp với toàn bộ lịch, nhưng mẫu có giới hạn không thể xác định được người đó một cách độc đáo.

Recognition.sharp Recognition.lean 39

Nếu chúng ta biết chính xác một người phù hợp với toàn bộ hồ sơ, trạng thái chính xác bị ràng buộc đảm bảo nhận dạng bằng các quan sát hữu hạn phụ thuộc vào việc chúng ta đã nhìn thấy sự phục hồi đầu tiên hay chưa.

Recognition.demo\_small Recognition.lean 58

Trong cuộc trình diễn, con đường từ điểm bắt đầu của bất kỳ người nào đến thăm tối đa bốn trạng thái hoàn chỉnh.

Recognition.demo\_sample Recognition.lean 68

Chỉ có một trong hai người khác trong cuộc biểu tình cho không trong hai ngày đầu tiên và có từ ngày thứ ba đến ngày thứ năm.

Recognition. demo\_identifies Recognition.lean 75

Trong ví dụ đó, cho người đầu tiên và vị trí thứ hai khác biệt, mẫu hữu hạn xác định một bảng phù hợp duy nhất.

## 90

**Hoạt động ban đầu trong tập trước và mục 8**

Các so sánh dưới đây nhập hai cuốn sách đầu tiên một cách riêng biệt. Ở đây chúng tôi so sánh hoạt động giá trị đơn trong cuốn sách này với hệ thống tạo trước đó và hỏi liệu hoạt động này có thể giải quyết ba tên hay không.

Calibration.number Comparison.lean 14

Hai cuốn sách thể hiện "chính xác ba người" khác nhau. Kiểm tra từng phần cho thấy các biểu thức tương đương.

Calibration.generation Comparison.lean 23

Các điều kiện phản ánh và tạo trong cuốn sách trước đó đủ để làm cho hoạt động ghép đôi của nó đáp ứng các yêu cầu của cuốn sách này về trao đổi và đổi tên tùy ý.

Calibration.all\_choices Comparison.lean 37

Lấy hoạt động trong cuốn sách này và chọn bất kỳ hai người khác nhau như là điểm khởi đầu và đối tác của nó. Chúng ta có thể hoàn thành một hệ thống đáp ứng các điều kiện của thế hệ trước.

Calibration.forget\_origin Comparison.lean 50

Với nhiều hơn một người, bỏ qua điểm khởi đầu và phản ánh trước đó. Các điều kiện trên các hoạt động còn lại chính xác là hai quy tắc của chúng tôi.

Calibration.built\_in Comparison.lean 60

Giải thích trước đó bao gồm các điều kiện thế hệ theo định nghĩa. Hoạt động mà nó mang lại tự động đáp ứng các quy tắc mới.

Calibration.eight Comparison.lean 63

Điểm 8 trong cuốn sách trước đó nói rằng Cha, Chúa Giê-su và Thánh Linh là những người khác biệt và cùng nhau đại diện cho cả ba người được đề cập đến.

Calibration.named\_points Comparison.lean 67

Dưới các vai trò được nêu ở điểm 8, áp dụng hoạt động ban đầu cho Cha và Chúa Giê-su cho người còn lại.

Calibration.every\_eighth Comparison.lean 76

Một khi chúng ta xác định hai người nào trong mô hình mới phù hợp với Chúa Cha và Chúa Giêsu, thì sự phù hợp thứ ba và toàn bộ bảng là độc đáo.

Calibration.no\_second Comparison.lean 82

Chỉ xác định người cha và hai trận đấu vẫn giữ được toàn bộ hoạt động. Một người cho rằng một người nào đó là Chúa Giê-su, còn người kia thì không.

## 91

**Các bài đọc hàng ngày trong mục 17**

Hãy so sánh chỉ với cột ghi lại cuộc sống con người từ ngày chết trong mô hình trước đó. Sự giải thích của nó đòi hỏi sự sống phải tiếp tục sau khi hồi phục.

Calibration.Days.clock Comparison.lean 100

Tính ngày qua đời là ngày thứ nhất. Thêm một yes ban đầu vào hồ sơ cũ với yes từ ngày thứ ba trở đi để có được mẫu mới.

Calibration. Days.projection Comparison.lean 115

Trong cột phù hợp cả với mục 17 của tập trước và với mô hình của tất cả 31 mục, việc thêm vào câu trả lời có ban đầu cho một chuỗi trả lời có không bị gián đoạn bắt đầu chính xác vào ngày thứ ba.

Calibration. Days.admissible Comparison.lean 121

Một số thử nghiệm cố định có thể phù hợp với một cột lịch của mô hình trước đó cùng với ngày 0 chính xác khi trạng thái hoàn chỉnh của ngày hai không bao giờ lặp lại.

Calibration.Days.same\_law Comparison.lean 128

Cung cấp hai ngày đầu tiên của không là có thể, quy tắc cố định vẫn không thể buộc mọi thử nghiệm được phép phù hợp với lịch của mục 17.

Calibration. Days.reversible\_needs\_infinity Comparison.lean 133

Nếu một bước không bao giờ hợp nhất các tiểu bang và chúng tôi có được lịch bao gồm ngày 0 và mục 17, không có giới hạn trên hữu hạn nào có thể bao gồm các tiểu bang.

Calibration. Days.hidden\_state Comparison.lean 139

Dưới cùng một quy tắc và thử nghiệm, hai thiết lập công tắc cung cấp các bản ghi trước đó giống hệt nhau. Một phù hợp với lịch của một mô hình đáp ứng tất cả 31 mục. Cái còn lại thậm chí còn thiếu lịch của mục 17.

Calibration.Days.enough Comparison.lean 148

Với tối đa bốn trạng thái, vượt qua mẫu thông qua ngày năm cho chúng tôi một mô hình của tất cả 31 mục phù hợp với cột này.

Calibration. Days.insufficient Comparison.lean 152

Bàn quay bốn vị trí với ánh sáng bật vào ngày ba và bốn không thể phù hợp với toàn bộ lịch của mục 17 trước đó.

Calibration. Days.arbitrary\_length Comparison.lean 160

Với không giới hạn trên các trạng thái, bất kỳ chạy hữu hạn của quan sát được trả lời có cho phép hai tiếp tục. Một phù hợp với cột và một không phù hợp.

## 92

**So sánh danh tính và lịch cùng nhau**

Chúng tôi vẫn so sánh chỉ một danh tính và một cột lịch. Mô hình trước đó đáp ứng tất cả 31 mục. Các dữ liệu khác phù hợp với hai đặc điểm đó vẫn cần cơ sở độc lập cho tất cả 31.

Calibration.Joint.dated Comparison.lean 182

Đối với một mô hình cụ thể trước đó đã đáp ứng mục 17, mô hình lịch của cuốn sách này tương đương với một câu trả lời "có" vào ngày 0 và thỏa thuận mỗi ngày kể từ khi chết trở đi.

Calibration. Joint.coordinate Comparison.lean 188

Một khi chúng tôi xác định các điều kiện lịch trước đó, so sánh cả người đầu tiên và các bài đọc hàng ngày tương đương với điều kiện của dự án mới để phù hợp với hai vị trí.

Calibration. Joint.identification Comparison.lean 195

Nếu mô hình trước đó đáp ứng tất cả 31 mục và mỗi đường đi đến tối đa bốn trạng thái, một ứng cử viên duy nhất vượt qua mẫu cho chính xác một cách để phù hợp với danh tính bằng cách sử dụng cột đó.

Calibration. Joint.actual\_example Comparison.lean 201

Trong số các mô hình trước đó chúng tôi thực sự biên soạn, một có một trận đấu duy nhất với trình diễn của chúng tôi trên người đầu tiên và một cột lịch.

Calibration. Joint.same\_record Comparison.lean 210

Thay đổi công tắc ẩn của ứng viên được chọn. Kỷ lục của mọi người qua ngày thứ hai vẫn giữ nguyên.

Calibration.Joint.detected Comparison.lean 222

Với một trong ba người đã được kết hợp với người đầu tiên, bật công tắc của người khác có thể cung cấp một kết hợp duy nhất với hai thông tin trong mô hình trước đó.

Calibration.Joint.nobody Comparison.lean 236

Với việc tắt, lịch từ cái chết trở đi sẽ thất bại mục 17 của cuốn sách trước cho mọi người chúng ta có thể chọn.

Calibration. Joint.all\_structure Comparison.lean 241

Giữ hoạt động ba người, người đầu tiên, quy tắc, thử nghiệm và hai ngày đầu tiên cố định. Một sự khác biệt trong ngày thứ ba có thể để lại một bên với một trận đấu duy nhất và bên kia không có.

Các trang · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[Một số tiền đề và giáo lý Cơ Đốc](book-4-1.md#1)

[Hướng dẫn đọc](README.md) · [Cùng đọc (5)](lessons.md) · [Các đoạn Kinh Thánh (66)](scripture.md) · [Câu hỏi Kinh Thánh (265)](questions.md) · [Tiền đề (144)](premises.md) · [Kết luận (49)](claims.md)
