import 'package:flutter/material.dart';
import 'package:flutter_firestore/models/user_model.dart';
import 'package:flutter_firestore/services/firebase_service.dart';
import 'package:flutter_firestore/repositories/user_repository.dart';

class UserListPage extends StatefulWidget {
  const UserListPage({super.key});

  @override
  State<UserListPage> createState() => _UserListPageState();
}

class _UserListPageState extends State<UserListPage> {
  late final UserRepository userRepository;
  late Future<List<UserModel>> futureUsers;

  @override
  void initState() {
    super.initState();
    userRepository = UserRepository(FirebaseService("usuarios"));
    futureUsers = userRepository.getAllUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Lista de Usuários",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.indigo,
      ),
      body: FutureBuilder<List<UserModel>>(
        future: futureUsers,
        builder: (context, snapshot) {
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Nenhum usuário cadastrado."));
          }

          final users = snapshot.data!;

          return ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, index) {
              final user = users[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  title: Text(user.nome),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Idade: ${user.idade}"),
                      Text("Email: ${user.email}"),
                      Text("CPF: ${user.cpf}"),
                      Text("Telefone: ${user.telefone}"),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
