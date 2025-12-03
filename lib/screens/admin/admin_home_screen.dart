import 'package:flutter/material.dart';
import 'manage_professors_screen.dart';
import 'manage_users_screen.dart';
import 'manage_comments_screen.dart';
import '../login/login_screen.dart';

class AdminHomeScreen extends StatelessWidget {
  const AdminHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Painel Administrativo'),
        backgroundColor: Colors.redAccent,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.exit_to_app),
            onPressed: () {
               Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
              );
            },
          )
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildAdminCard(
            context,
            icon: Icons.school,
            title: "Gerenciar Professores",
            subtitle: "Listar, excluir e cadastrar docentes",
            color: Colors.blue,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ManageProfessorsScreen()),
              );
            },
          ),
          
          // 2. GERENCIAR COMENTÁRIOS
          _buildAdminCard(
            context,
            icon: Icons.comment_bank,
            title: "Moderar Comentários",
            subtitle: "Visualizar e apagar avaliações",
            color: Colors.orange,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ManageCommentsScreen()),
              );
            },
          ),
          
          //manage user
           _buildAdminCard(
            context,
            icon: Icons.group,
            title: "Gerenciar Usuários",
            subtitle: "Controle de alunos cadastrados",
            color: Colors.purple,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ManageUsersScreen()),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAdminCard(BuildContext context,
      {required IconData icon,
      required String title,
      required String subtitle,
      required Color color,
      required VoidCallback onTap}) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color,
          child: Icon(icon, color: Colors.white),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        contentPadding: const EdgeInsets.all(16),
        onTap: onTap,
      ),
    );
  }
}