import 'package:flutter/material.dart';
import '../widgets/input_field.dart';
import '../widgets/custom_button.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Login"),
        backgroundColor: Colors.deepOrange,
        leading: BackButton(),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            InputField(label: "E-mail"),
            const SizedBox(height: 20), 
            InputField(label: "Senha", obscureText: true),
            const SizedBox(height: 30), 
            SizedBox(
              width: double.infinity, 
              child: CustomButton(
                text: "Entrar",
                onPressed: () {},
              ),
            ),
            const SizedBox(height: 15),
            TextButton(
              onPressed: () {},
              child: const Text(
                "Criar conta",
                style: TextStyle(color: Colors.deepOrange, fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
