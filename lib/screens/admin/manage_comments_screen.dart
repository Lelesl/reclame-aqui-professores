import 'package:flutter/material.dart';

class ManageCommentsScreen extends StatefulWidget {
  const ManageCommentsScreen({super.key});

  @override
  State<ManageCommentsScreen> createState() => _ManageCommentsScreenState();
}

class _ManageCommentsScreenState extends State<ManageCommentsScreen> {
  final List<Map<String, dynamic>> _comments = [
    {
      "id": "101",
      "userName": "Josué Farias",
      "professorName": "Andreia Proto",
      "comment": "nem fui na aula",
      "score": 4
    },
    {
      "id": "102",
      "userName": "Anônimo",
      "professorName": "Severus Snape",
      "comment": "tive que mamar pra passar",
      "score": 1
    },
  ];

  void _deleteComment(int index) {
    setState(() {
      _comments.removeAt(index);
    });
    // TODO: Chamar API DELETE /comments/:id
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Comentário removido.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Moderação de Comentários')),
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: _comments.length,
        itemBuilder: (context, index) {
          final item = _comments[index];
          return Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Quem falou de Quem
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "${item['userName']} sobre ${item['professorName']}",
                        style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
                      ),
                      Icon(Icons.star, color: Colors.amber, size: 16),
                      Text(" ${item['score']}"),
                    ],
                  ),
                  const Divider(),
                  // O Comentário
                  Text(
                    item['comment'],
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 10),
                  // Botão de Excluir
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton.icon(
                      onPressed: () => _deleteComment(index),
                      icon: const Icon(Icons.delete_forever, color: Colors.red),
                      label: const Text("Remover Comentário", style: TextStyle(color: Colors.red)),
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}