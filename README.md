# UsersList App - Nguyễn Văn Quang (2351160542)

Ứng dụng quản lý người dùng với đầy đủ tính năng CRUD, thống kê và chế độ sáng/tối.

## 🚀 Tính năng chính

### ✅ Quản lý người dùng
- **Thêm người dùng mới** với form validation
- **Sửa thông tin người dùng** với các trường bắt buộc
- **Xóa người dùng** với confirmation dialog
- **Tìm kiếm người dùng** theo tên

### 📊 Thống kê
- **Biểu đồ tròn**: Phân bố theo thành phố
- **Biểu đồ cột**: Phân bố theo nghề nghiệp
- **Thống kê tổng quan**: Số lượng users, thành phố, nghề nghiệp
- **Danh sách chi tiết**: Chi tiết số lượng theo nhóm

### 🌙 Giao diện
- **Chế độ sáng/tối**: Toggle theme với animation
- **Responsive UI**: Hoạt động trên web và mobile
- **Material Design**: UI hiện đại và đẹp mắt
- **Loading states**: Hiển thị trạng thái tải dữ liệu

## 🛠️ Công nghệ sử dụng

- **Flutter 3.x**: Framework chính
- **Firebase Firestore**: Database realtime
- **Provider**: State management
- **FL Chart**: Data visualization
- **Material Design**: UI components

## 📱 Cách chạy ứng dụng

### 1. Cài đặt dependencies
```bash
flutter pub get
```

### 2. Cấu hình Firebase
1. Tạo project Firebase tại [Firebase Console](https://console.firebase.google.com)
2. Enable Firestore Database
3. Cập nhật `lib/firebase_options.dart` với thông tin project của bạn

### 3. Chạy ứng dụng
```bash
flutter run -d chrome
```

## 📂 Cấu trúc project

```
lib/
├── main.dart              # Entry point với ThemeProvider
├── models/
│   └── user_model.dart    # Model User với validation
├── providers/
│   └── theme_provider.dart # Quản lý theme sáng/tối
├── screens/
│   ├── user_list_screen.dart  # Trang chính CRUD
│   └── statistics_screen.dart # Trang thống kê
├── services/
│   └── api_service.dart   # Firebase service
└── firebase_options.dart  # Firebase config
```

## 🔧 Firebase Setup

### 1. Tạo Firestore Database
```javascript
// Firestore Rules (test mode)
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if true;
    }
  }
}
```

### 2. Collection Structure
```
users/
├── documentId (auto-generated)
│   ├── name: string
│   ├── email: string
│   ├── phone: string
│   ├── city: string
│   ├── job: string
│   ├── avatar: string (optional)
│   └── userId: number (auto-increment)
```

## 📋 Validation Rules

- **Họ tên**: Bắt buộc, không rỗng
- **Email**: Bắt buộc, format email hợp lệ
- **Điện thoại**: Bắt buộc, không rỗng
- **Thành phố**: Bắt buộc, không rỗng
- **Nghề nghiệp**: Bắt buộc, không rỗng
- **Avatar**: Tùy chọn, mặc định sẽ dùng ảnh random

## 🎯 Demo Features

1. **CRUD Operations**: Thêm/sửa/xóa users với Firebase
2. **Real-time Sync**: Dữ liệu sync ngay lập tức
3. **Search**: Tìm kiếm theo tên với Firebase queries
4. **Statistics**: Biểu đồ phân tích dữ liệu
5. **Theme Toggle**: Chuyển đổi sáng/tối mượt mà

## 📞 Liên hệ

- **Tên**: Nguyễn Văn Quang
- **MSSV**: 2351160542
- **Email**: quangnguyenvan2k5@gmail.com

---

**Đồ án TH3 - Lập trình Di động** 🎓
