

# Lab 6: Responsive Movie Genre Browsing Screen

## 📝 Giới thiệu dự án

Dự án này là một ứng dụng Flutter cho phép người dùng duyệt danh sách phim theo thể loại, tìm kiếm và sắp xếp. Mục tiêu chính là xây dựng một giao diện **Responsive** (Đáp ứng) có thể tự thay đổi bố cục linh hoạt khi chạy trên Điện thoại, Máy tính bảng hoặc trình duyệt Web.

## 📁 Cấu trúc thư mục (Project Structure)

Dự án được tổ chức theo chuẩn **Clean Code**, tách biệt giữa dữ liệu (Model), giao diện (Widget) và logic màn hình (Screen):

```text
lib/
├── models/
│   └── movie.dart           # Định nghĩa lớp dữ liệu Movie và Mock Data (Bước 2)
├── widgets/
│   ├── movie_card.dart      # Thẻ phim thông minh, tự điều chỉnh ảnh/chữ (Bước 8)
│   ├── search_bar.dart      # Thanh tìm kiếm bo góc (Bước 4)
│   ├── genre_chips.dart     # Danh sách thể loại dùng Wrap (Bước 5)
│   └── sort_dropdown.dart   # Menu sắp xếp (Bước 6)
├── screens/
│   └── genre_screen.dart    # Màn hình chính điều khiển Logic & Responsive (Bước 3, 7, 8)
└── main.dart                # Điểm khởi chạy ứng dụng (Entry point)

```

---

## 🚀 Cách giải quyết các vấn đề kỹ thuật

### 1. Tính đáp ứng (Responsive Layout)

Chúng ta không sử dụng kích thước cố định mà dựa vào không gian thực tế của thiết bị:

* **Điểm ngắt (Breakpoint):** Sử dụng `LayoutBuilder` để lấy `maxWidth`. Nếu chiều rộng `>= 800px`, danh sách phim hiển thị 2 cột (`GridView`), ngược lại hiển thị 1 cột (`ListView`).
* **Tự động xuống dòng:** Widget `Wrap` được dùng cho các thẻ thể loại giúp chúng tự động xuống hàng khi màn hình hẹp, tránh lỗi tràn viền ngang.

### 2. Logic Lọc và Sắp xếp (Filter & Sort)

Để đảm bảo hiệu suất và dữ liệu gốc không bị thay đổi:

* **Lọc đa năng:** Sử dụng thuộc tính tính toán (`getter visibleMovies`) để kết hợp lọc theo từ khóa tìm kiếm (không phân biệt hoa thường) và danh sách thể loại được chọn bằng hàm `.where()`.
* **Sắp xếp linh hoạt:** Sử dụng hàm `.sort()` kết hợp `switch-case` để người dùng có thể đổi kiểu hiển thị ngay lập tức (A-Z, Năm, Đánh giá).

### 3. Xử lý lỗi Tràn viền (Overflow Error)

Đây là vấn đề phổ biến nhất khi thiết kế giao diện:

* **Vấn đề:** Khi tiêu đề phim quá dài hoặc không gian Card quá hẹp, nội dung sẽ bị tràn.
* **Giải pháp:** * Sử dụng `Expanded` cho phần ảnh để ảnh tự co giãn theo diện tích còn trống.
* Sử dụng `TextOverflow.ellipsis` để cắt gọn các tiêu đề quá dài bằng dấu "...".
* Cấu trúc Column linh hoạt để phần chữ luôn được ưu tiên không gian hiển thị trước.



### 4. Tính năng nâng cao (Bonus Features)

* **Badge:** Hiển thị số lượng bộ lọc đang chọn giúp người dùng dễ dàng theo dõi.
* **Clear Filters:** Cho phép đưa trạng thái ứng dụng về mặc định chỉ với một lần nhấn.
* **Adaptive Styling:** Font chữ và Padding bên trong thẻ phim được tính toán lại dựa trên độ rộng của Card để đảm bảo tính thẩm mỹ trên mọi thiết bị.

---

## 🛠️ Hướng dẫn cài đặt và chạy

1. Đảm bảo bạn đã cài đặt Flutter SDK.
2. Giải nén thư mục dự án.
3. Mở Terminal tại thư mục dự án và chạy:
```bash
flutter pub get
flutter run

```



---

*Dự án hoàn thành đúng yêu cầu Lab 6 – Module 6: Responsive UI & Adaptive Layouts.*

