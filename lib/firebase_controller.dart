
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseController {
  static final CollectionReference users =
      FirebaseFirestore.instance.collection('users');

  // CREATE: Menambahkan data user
  static Future<void> createUsers(
      String name, String description) async {
    await users.add({
      'name': name,
      'description': description,
    });
  }

  // READ: Mengambil data user secara real-time
  static Stream<QuerySnapshot> StreamUsers() {
    return users.snapshots();
  }
}
