import 'package:flutter/material.dart';
import 'add_professor_screen.dart';

class ManageProfessorsScreen extends StatefulWidget {
  const ManageProfessorsScreen({super.key});

  @override
  State<ManageProfessorsScreen> createState() => _ManageProfessorsScreenState();
}

class _ManageProfessorsScreenState extends State<ManageProfessorsScreen> {
  // Lista
  final List<Map<String, dynamic>> _professors = [
    {"id": "1", "name": "Andreia Proto", "subject": "Engenharia"},
    {"id": "2", "name": "Severus Snape", "subject": "Poções"},
    {"id": "3", "name": "Josue pimentinha", "subject": "sacanagem II"},
  ];

  void _deleteProfessor(int index) {
    setState(() {
      _professors.removeAt(index);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Professor removido com sucesso.')),
    );
    // TODO: Chamar API DELETE /professors/:id
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gerenciar Professores')),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddProfessorScreen()),
          );
        },
      ),
      body: ListView.separated(
        itemCount: _professors.length,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          final prof = _professors[index];
          return ListTile(
            leading: CircleAvatar(
              child: Text(prof['name'][0]), // Primeira letra do nome
            ),
            title: Text(prof['name']),
            subtitle: Text(prof['subject']),
            trailing: IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () {
                // Confirmação antes de apagar
                showDialog(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: const Text('Excluir Professor?'),
                    content: const Text('Isso apagará também os comentários associados.'),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancelar')),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(ctx); // Fecha o alerta
                          _deleteProfessor(index); // Apaga
                        },
                        child: const Text('EXCLUIR', style: TextStyle(color: Colors.red)),
                      ),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}