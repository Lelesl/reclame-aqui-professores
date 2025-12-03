import 'package:flutter/material.dart';

class ManageUsersScreen extends StatefulWidget {
  const ManageUsersScreen({super.key});

  @override
  State<ManageUsersScreen> createState() => _ManageUsersScreenState();
}

class _ManageUsersScreenState extends State<ManageUsersScreen> {
  // Lista Mockada baseada no seu Postman (Users GET)
  final List<Map<String, dynamic>> _users = [
    {"id": "1", "name": "Pedro Gayzinho", "email": "pedro@gmail.com"},
    {"id": "2", "name": "Josué Farias", "email": "josue.farias@gmail.com"},
    {"id": "3", "name": "Aluno Teste", "email": "aluno@faculdade.edu.br"},
  ];

  void _deleteUser(int index) {
    setState(() {
      _users.removeAt(index);
    });
    // TODO: Chamar API DELETE /users/:id
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Usuário banido/removido.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gerenciar Usuários')),
      body: ListView.builder(
        itemCount: _users.length,
        itemBuilder: (context, index) {
          final user = _users[index];
          return ListTile(
            leading: const Icon(Icons.person),
            title: Text(user['name']),
            subtitle: Text(user['email']),
            trailing: IconButton(
              icon: const Icon(Icons.block, color: Colors.red),
              onPressed: () => _deleteUser(index),
            ),
          );
        },
      ),
    );
  }
}