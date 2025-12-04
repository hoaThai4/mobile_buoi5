# Ứng dụng "Bộ sưu tập Công thức Nấu ăn"

## Tính năng khớp yêu cầu
- Màn hình chính (Danh sách):
  - Dùng `Scaffold` + `AppBar` tiêu đề "Công thức Nấu ăn".
  - Dùng `ListView.builder` hiển thị danh sách công thức.
  - Mỗi mục là `Card` + `ListTile` gồm tên, ảnh nhỏ, mô tả ngắn.
  - `RecipeItem` là `StatelessWidget`, nhận dữ liệu qua constructor.

- Màn hình chi tiết:
  - `Scaffold` + `AppBar` có nút "Quay lại" (do `Navigator` tự thêm).
  - Dùng `Column` + `Padding` để bố cục ảnh lớn, tiêu đề, nguyên liệu, các bước.
  - Hiển thị nguyên liệu & bước bằng `ListView`/`Column` và `Text`.
  - `DetailScreen` là `StatelessWidget`, nhận `Recipe` qua constructor.

- Điều hướng & Truyền dữ liệu:
  - Trong `onTap` của item dùng `Navigator.push()` để mở màn chi tiết.
  - Truyền nguyên đối tượng `Recipe` qua constructor màn chi tiết.

- Dữ liệu:
  - Dùng danh sách tĩnh `List<Recipe>` trong `lib/data/recipes.dart`.
  - Định nghĩa lớp `Recipe` trong `lib/models/recipe.dart`.

## Cách chạy
1. Cài Flutter SDK (3.x).
2. Mở thư mục dự án này và chạy:
   ```bash
   flutter pub get
   flutter run -d chrome   # hoặc thiết bị khác: android/ios/desktop
   ```
