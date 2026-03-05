import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

class ApiService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<List<UserModel>> fetchUsers() async {
    try {
      // Tạm thời bỏ orderBy để test kết nối cơ bản
      QuerySnapshot querySnapshot = await _db
          .collection('users')
          .get();
      
      // Debug: In ra dữ liệu thô từ Firestore
      print('Total documents: ${querySnapshot.docs.length}');
      for (var doc in querySnapshot.docs) {
        print('Firestore data: ${doc.data()}');
      }
      
      return querySnapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return UserModel.fromFirestore(data, doc.id);
      }).toList();
    } catch (e) {
      print('Error in fetchUsers: $e');
      throw Exception('Lỗi kết nối Firebase: ${e.toString()}');
    }
  }

  // Lấy user ID tiếp theo cho auto-increment
  Future<int> _getNextUserId() async {
    try {
      // Lấy user có ID lớn nhất
      QuerySnapshot querySnapshot = await _db
          .collection('users')
          .orderBy('userId', descending: true)
          .limit(1)
          .get();
      
      if (querySnapshot.docs.isEmpty) {
        return 1; // Bắt đầu từ 1 nếu chưa có user nào
      }
      
      final lastUserId = querySnapshot.docs.first.get('userId') ?? 0;
      return lastUserId + 1;
    } catch (e) {
      return 1; // Fallback về 1 nếu có lỗi
    }
  }

  // Thêm user mới với auto-increment ID
  Future<void> addUser(UserModel user) async {
    try {
      final nextUserId = await _getNextUserId();
      final userWithId = user.toMap();
      userWithId['userId'] = nextUserId; // Thêm userId cho việc sắp xếp
      
      await _db.collection('users').add(userWithId);
    } catch (e) {
      throw Exception('Lỗi thêm user: ${e.toString()}');
    }
  }

  // Cập nhật user
  Future<void> updateUser(UserModel user) async {
    try {
      // Giữ nguyên userId khi cập nhật
      final docSnapshot = await _db.collection('users').doc(user.id).get();
      final existingData = docSnapshot.data();
      
      final userWithId = user.toMap();
      if (existingData != null && existingData.containsKey('userId')) {
        userWithId['userId'] = existingData['userId'];
      }
      
      await _db.collection('users').doc(user.id).update(userWithId);
    } catch (e) {
      throw Exception('Lỗi cập nhật user: ${e.toString()}');
    }
  }

  // Xóa user
  Future<void> deleteUser(String userId) async {
    try {
      await _db.collection('users').doc(userId).delete();
    } catch (e) {
      throw Exception('Lỗi xóa user: ${e.toString()}');
    }
  }

  // Tìm kiếm user theo tên
  Future<List<UserModel>> searchUsers(String query) async {
    try {
      if (query.isEmpty) {
        return fetchUsers();
      }
      
      QuerySnapshot querySnapshot = await _db
          .collection('users')
          .where('name', isGreaterThanOrEqualTo: query)
          .where('name', isLessThanOrEqualTo: query + '\uf8ff')
          .get();
      
      return querySnapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return UserModel.fromFirestore(data, doc.id);
      }).toList();
    } catch (e) {
      throw Exception('Lỗi tìm kiếm user: ${e.toString()}');
    }
  }
}
