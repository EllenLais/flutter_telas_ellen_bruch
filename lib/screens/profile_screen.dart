import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange.shade50,
      appBar: AppBar(
        title: const Text("Meu Perfil"),
        backgroundColor: Colors.deepOrange,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 30),

            CircleAvatar(
              radius: 60,
              backgroundImage: const NetworkImage(
                  "https://d1muf25xaso8hp.cloudfront.net/https://img.criativodahora.com.br/2025/02/criativo-67aab290ccd24img-2025-02-1067aab290ccd26.jpg?w=400&h=&auto=compress&dpr=1&fit=max"),
              backgroundColor: Colors.orange.shade100,
            ),
            const SizedBox(height: 15),
            const Text(
              "Ellen Bruch",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            Text(
              "ellen@email.com",
              style: TextStyle(color: Colors.grey.shade700, fontSize: 14),
            ),

            const SizedBox(height: 25),
            Divider(color: Colors.orange.shade200, thickness: 1),

            _buildMenuItem(Icons.edit, "Editar perfil", onTap: () {
            }),
            _buildMenuItem(Icons.history, "Histórico de pedidos"),
            _buildMenuItem(Icons.settings, "Configurações"),
            _buildMenuItem(Icons.help_outline, "Ajuda"),
            const SizedBox(height: 10),
            _buildMenuItem(Icons.exit_to_app, "Sair", isLogout: true),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String title,
      {bool isLogout = false, VoidCallback? onTap}) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: isLogout ? Colors.red : Colors.deepOrange),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: isLogout ? Colors.red : Colors.black87,
          ),
        ),
        trailing:
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        onTap: onTap ?? () {},
      ),
    );
  }
}
