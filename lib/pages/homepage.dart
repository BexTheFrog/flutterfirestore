import 'package:flutter/material.dart';
import 'package:flutter_firestore/models/user_model.dart';
import 'package:flutter_firestore/pages/listar_page.dart';
import 'package:flutter_firestore/repositories/user_repository.dart';
import 'package:flutter_firestore/services/firebase_service.dart';
import 'package:flutter_firestore/widgets/custom_button.dart';
import 'package:flutter_firestore/widgets/custom_form.dart';
import 'package:flutter_firestore/widgets/function/cpfvalidation.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController nomeController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController telefoneController = TextEditingController();
  final TextEditingController idadeController = TextEditingController();
  final TextEditingController cpfController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: Center(
          child: Text(
            widget.title,
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Cadastre-se no sistema",
            style: TextStyle(
              fontSize: 20,
              color: Colors.indigoAccent,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Form(
              child: Column(
                children: [
                  CustomFormField(
                    label: 'Nome',
                    hintText: 'User Name',
                    controller: nomeController,
                    keyboardType: TextInputType.name,
                  ),
                  CustomFormField(
                    label: 'Email',
                    hintText: 'user@mail.com',
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  CustomFormField(
                    label: 'Idade',
                    hintText: '',
                    controller: idadeController,
                    keyboardType: TextInputType.number,
                  ),
                  CustomFormField(
                    label: 'Telefone',
                    hintText: '55+ 11 98765-4321',
                    controller: telefoneController,
                    keyboardType: TextInputType.phone,
                  ),
                  CustomFormField(
                    label: 'CPF',
                    hintText: '123.456.789-00',
                    controller: cpfController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [CpfInputFormatter()],
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CustomButton(
              text: "Cadastre-se",
              onPressed: () async {
                final user = UserModel(
                  null,
                  nomeController.text,
                  int.tryParse(idadeController.text) ?? 0,
                  emailController.text,
                  cpfController.text,
                  telefoneController.text,
                );

                final repo = UserRepository(FirebaseService("usuarios"));
                String id = await repo.createUser(user);
              },
              color: Colors.indigoAccent,
              textColor: Colors.white,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CustomButton(
              text: "Visualizar Cadastros",
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const UserListPage()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
