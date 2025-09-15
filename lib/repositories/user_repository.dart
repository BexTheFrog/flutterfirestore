import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_firestore/models/user_model.dart';
import 'package:flutter_firestore/services/firebase_service.dart';

class UserRepository {
  final FirebaseService _firebaseService;

  UserRepository(this._firebaseService);

  Future<String> createUser(UserModel? user) async {
    if (user == null) {
      print("O objeto usuário não pode ser nulo");
      return "";
    }

    return await _firebaseService.create(user.toMap());
  }

  Future<UserModel?> getUserbyId(String id) async {
    Map<String, dynamic>? userFound = await _firebaseService.readById(id);

    if (userFound == null) {
      return null;
    }

    UserModel user = UserModel.fromMap(id, userFound);
    return user;
  }

  Future<List<UserModel>> getAllUsers() async {
    final listAll = await _firebaseService.readAll();
    List<UserModel> listUsers = listAll
        .map((map) => UserModel.fromMap(map['id'], map))
        .toList();

    return listUsers;
  }

  Future<void> updateUser(UserModel user) async {
    await _firebaseService.update(user.id!, user.toMap());
  }

  Future<void> deleteUser(String id) async {
    await _firebaseService.delete(id);
  }
}
