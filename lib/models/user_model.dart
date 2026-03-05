class UserModel {
  final String id;
  final String name;
  final String email;
  final String avatar;
  final String city;
  final String job;
  final String phone;
  final int? userId; // Thêm userId cho auto-increment

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.avatar,
    required this.city,
    required this.job,
    required this.phone,
    this.userId, // Optional cho existing users
  });

  factory UserModel.fromFirestore(Map<String, dynamic> json, String documentId) {
    return UserModel(
      id: documentId,
      name: json['name']?.toString() ?? 'No Name',
      email: json['email']?.toString() ?? 'No Email',
      avatar: json['avatar']?.toString() ?? 'https://i.pravatar.cc/150?u=$documentId',
      city: json['city']?.toString() ?? 'Unknown City',
      job: json['job']?.toString() ?? 'No Job',
      phone: json['phone']?.toString() ?? 'No Phone',
      userId: json['userId'] as int?, // Xử lý userId riêng
    );
  }

  // Giữ lại để tương thích nếu cần
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? 'No Name',
      email: json['email']?.toString() ?? 'No Email',
      avatar: json['avatar']?.toString() ?? 'https://i.pravatar.cc/150?u=${json['id']}',
      city: json['city']?.toString() ?? 'Unknown City',
      job: json['job']?.toString() ?? 'No Job',
      phone: json['phone']?.toString() ?? 'No Phone',
      userId: json['userId'] as int?,
    );
  }

  // Thêm method toMap cho việc cập nhật dữ liệu
  Map<String, dynamic> toMap() {
    final Map<String, dynamic> map = {
      'name': name,
      'email': email,
      'avatar': avatar,
      'city': city,
      'job': job,
      'phone': phone,
    };
    
    // Chỉ thêm userId nếu có giá trị
    if (userId != null) {
      map['userId'] = userId;
    }
    
    return map;
  }
}
