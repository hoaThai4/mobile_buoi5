# Dự án 2: Ứng dụng "Tin tức Thời tiết"

## Đáp ứng yêu cầu
- Tích hợp API OpenWeatherMap (sử dụng `http` gửi GET).
- Màn hình chính:
  - `StatefulWidget` quản lý trạng thái.
  - `TextField` nhập tên thành phố, `ElevatedButton` kích hoạt gọi API.
  - `FutureBuilder` hiển thị trạng thái tải/thành công/lỗi.
  - Text + icon mô tả thời tiết.
- Quản lý trạng thái & xử lý lỗi:
  - `setState` cập nhật UI khi có dữ liệu.
  - `try-catch` bắt lỗi mạng/thành phố sai, hiển thị `SnackBar`/`AlertDialog`.
- Lưu trữ dữ liệu:
  - `SharedPreferences` lưu thành phố tìm gần nhất; tự động tải lại khi mở app.

## Cách chạy
1. Tạo API key miễn phí tại https://openweathermap.org/api
2. Mở `lib/config.dart` và đặt `openWeatherApiKey = 'YOUR_KEY'`.
3. Chạy:
   ```bash
   flutter pub get
   flutter run -d chrome
   ```
