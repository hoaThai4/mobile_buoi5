# Hướng dẫn Cấu hình Cloudinary cho Photo Social App

## Bước 1: Tạo Tài khoản Cloudinary

1. Truy cập [Cloudinary.com](https://cloudinary.com/)
2. Nhấn "Sign Up" hoặc "Get Started Free"
3. Điền thông tin đăng ký
4. Xác nhận email
5. Đăng nhập vào dashboard

## Bước 2: Lấy Cloud Name

1. Đăng nhập Cloudinary Dashboard
2. Trên trang chủ, bạn sẽ thấy **Cloud Name**
3. Copy giá trị này (VD: `my-cloud-name`)

## Bước 3: Tạo Upload Preset

Upload Preset cho phép bạn upload ảnh mà không cần API Key bí mật.

### Tạo Unsigned Upload Preset (Được khuyến nghị cho mobile):

1. Truy cập **Settings** → **Upload** (hoặc **Upload** tab trực tiếp)
2. Scroll xuống phần **Upload presets**
3. Nhấn **Add upload preset**
4. Điền thông tin:
   - **Name**: `photo_social_app` (hoặc tên bạn chọn)
   - **Unsigned**: ON (kích hoạt)
   - **Folder**: `photo_social_app/posts` (tùy chọn, để tổ chức ảnh)
5. Nhấn **Save**

### Lấy Upload Preset Name:
- Quay lại Upload presets, copy tên preset bạn vừa tạo

## Bước 4: Cấu hình trong Ứng dụng

### Cập nhật `lib/service_locator.dart`:

```dart
getIt.registerSingleton<PostRemoteDataSource>(
  PostRemoteDataSourceImpl(
    firestore: getIt<FirebaseFirestore>(),
    dio: getIt<Dio>(),
    cloudinaryUrl: 'https://api.cloudinary.com/v1_1/YOUR_CLOUD_NAME/image/upload',
    cloudinaryPreset: 'YOUR_UPLOAD_PRESET',
  ),
);
```

**Thay thế:**
- `YOUR_CLOUD_NAME` → Cloud Name của bạn (VD: `dv5h2abc`)
- `YOUR_UPLOAD_PRESET` → Tên preset bạn vừa tạo (VD: `photo_social_app`)

### Ví dụ:
```dart
cloudinaryUrl: 'https://api.cloudinary.com/v1_1/dv5h2abc/image/upload',
cloudinaryPreset: 'photo_social_app',
```

## Bước 5: Cấu hình Transformation (Tùy chọn)

Để tối ưu hóa ảnh:

### Trong `lib/data/datasources/post_remote_datasource.dart`:

```dart
Future<String> _uploadToCloudinary(File imageFile) async {
  try {
    final formData = FormData.fromMap({
      'file': await MultipartFile.fromFile(
        imageFile.path,
        filename: imageFile.path.split('/').last,
      ),
      'upload_preset': cloudinaryPreset,
      // Tùy chọn transformations:
      'folder': 'photo_social_app/posts',
      'transformation': [
        // Resize và compress
        {'width': 1200, 'height': 1200, 'crop': 'limit', 'quality': 'auto:best'},
        // Tạo thumbnail
        {'fetch_format': 'auto'}
      ],
    });

    final response = await dio.post(
      cloudinaryUrl,
      data: formData,
    );

    if (response.statusCode == 200) {
      return response.data['secure_url'] ?? response.data['url'];
    } else {
      throw Exception('Failed to upload image to Cloudinary');
    }
  } catch (e) {
    throw Exception('Error uploading to Cloudinary: $e');
  }
}
```

## Bước 6: Kiểm tra Upload

### Test Upload:

1. Chạy ứng dụng: `flutter run`
2. Đăng ký tài khoản mới
3. Truy cập trang Create Post
4. Chọn ảnh từ thư viện
5. Viết mô tả
6. Nhấn "Post"

### Kiểm tra Cloudinary:

1. Trở lại Cloudinary Dashboard
2. Truy cập **Media Library**
3. Bạn sẽ thấy ảnh vừa upload

## Cấu hình Nâng cao

### 1. Image Optimization

Thêm vào upload:
```dart
'eager': [
  {'width': 300, 'height': 300, 'crop': 'thumb', 'gravity': 'face'},
  {'width': 600, 'crop': 'scale'}
],
```

### 2. Auto Format

```dart
'fetch_format': 'auto',  // Automatically choose best format (WebP, JPEG, PNG)
'quality': 'auto:good',   // Automatic quality optimization
```

### 3. Transformations cho Display

Khi hiển thị ảnh trong ứng dụng:

```dart
// Thay vì: https://res.cloudinary.com/cloud/image/upload/v123/photo.jpg
// Dùng: https://res.cloudinary.com/cloud/image/upload/w_400,h_400,c_fill,q_auto/v123/photo.jpg

// Hoặc sử dụng URL builder:
String getOptimizedImageUrl(String imageUrl, {int width = 400}) {
  // Chèn transformation vào URL
  return imageUrl.replaceFirst(
    '/upload/',
    '/upload/w_$width,h_$width,c_fill,q_auto/',
  );
}
```

### 4. Bảo mật (Production)

Cho production, sử dụng **Signed Upload**:

1. Đặt `Unsigned` = OFF cho preset
2. Lấy **API Key** và **API Secret** từ Settings → Account
3. Generate signature trên backend (bảo vệ credentials)
4. Gửi signature với upload request

## Tính Năng Cloudinary

### Những tính năng bạn có thể sử dụng:

- **Image Optimization**: Tự động tối ưu hóa kích thước và định dạng
- **Responsive Images**: Tạo responsive URL cho các kích thước khác nhau
- **Watermarking**: Thêm logo/watermark vào ảnh
- **Effects**: Áp dụng filters và effects
- **Face Detection**: Tự động crop tập trung vào khuôn mặt
- **Delivery Optimization**: CDN toàn cầu

## Troubleshooting

### 1. 401 Unauthorized
- Kiểm tra `cloudinaryPreset` có chính xác không
- Ensure preset là unsigned

### 2. 400 Bad Request
- Kiểm tra định dạng file (JPEG, PNG, WebP)
- Kiểm tra kích thước file (< 100MB)

### 3. Ảnh không upload
- Kiểm tra Internet connection
- Verify Cloud Name
- Check Firebase Firestore rules

### 4. Upload chậm
- Giảm kích thước ảnh trước upload
- Sử dụng `imageQuality: 80` trong image_picker
- Thêm compression transformation

## Lệnh CLI Cloudinary (Nâng cao)

```bash
# Liệt kê tất cả resources
curl -u "YOUR_API_KEY:" https://api.cloudinary.com/v1_1/YOUR_CLOUD_NAME/resources/image

# Xóa ảnh cụ thể
curl -X DELETE -u "YOUR_API_KEY:" \
  https://api.cloudinary.com/v1_1/YOUR_CLOUD_NAME/resources/image/destroy \
  -d "public_id=photo_social_app/posts/image_id"

# Liệt kê upload presets
curl -u "YOUR_API_KEY:" \
  https://api.cloudinary.com/v1_1/YOUR_CLOUD_NAME/upload_presets
```

## Giới hạn Free Tier Cloudinary

- **Storage**: 10GB
- **Monthly transformations**: Không giới hạn
- **Bandwidth**: 20GB/month
- **API calls**: 500 request/hour

## Tài liệu Tham khảo

- [Cloudinary Upload API](https://cloudinary.com/documentation/image_upload_api)
- [Upload Presets](https://cloudinary.com/documentation/upload_presets)
- [Transformations](https://cloudinary.com/documentation/image_transformation_reference)
- [Dart/Flutter SDK](https://cloudinary.com/documentation/cloudinary_flutter)

## Câu Hỏi Thường Gặp

### Q: Có thể sử dụng Firebase Storage thay vì Cloudinary không?
**A**: Có thể, nhưng Cloudinary cung cấp transformations, optimization tốt hơn.

### Q: Ảnh lưu trữ bao lâu?
**A**: Miễn là bạn không xóa chúng. Cloudinary lưu vĩnh viễn.

### Q: Có thể private upload?
**A**: Có, sử dụng Signed Upload hoặc cấu hình CORS rules.

### Q: Làm thế nào để xóa ảnh?
**A**: Sử dụng Admin API (cần authentication) hoặc từ Cloudinary Dashboard.

---

**Hết! Bây giờ bạn đã sẵn sàng sử dụng Cloudinary cho ứng dụng Photo Social.**
