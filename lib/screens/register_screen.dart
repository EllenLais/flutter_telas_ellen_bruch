import 'package:flutter/material.dart';
import '../widgets/input_field.dart';
import '../widgets/custom_button.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cadastro"),
        backgroundColor: Colors.deepOrange,
        leading: const BackButton(),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            InputField(label: "Nome"),
            const SizedBox(height: 15),
            InputField(label: "E-mail"),
            const SizedBox(height: 15),
            InputField(label: "Senha", obscureText: true),
            const SizedBox(height: 15),
            InputField(label: "Confirmar Senha", obscureText: true),
            const SizedBox(height: 25), 
            SizedBox(
              width: double.infinity, 
              height: 55, 
              child: CustomButton(
                text: "Cadastrar",
                onPressed: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}
