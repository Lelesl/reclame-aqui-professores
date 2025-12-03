import 'package:flutter/material.dart';
import '../review/review_screen.dart';
import '../login/login_screen.dart';

class ProfessorDetailsScreen extends StatefulWidget {
  //Recebe os dados do professor vindo da tela anterior
  final Map<String, dynamic> professor;

  const ProfessorDetailsScreen({super.key, required this.professor});

  @override
  State<ProfessorDetailsScreen> createState() => _ProfessorDetailsScreenState();
}

class _ProfessorDetailsScreenState extends State<ProfessorDetailsScreen> {
  //comentários fictícios para teste visual
  final List<Map<String, dynamic>> _comments = [
    {
      "user": "Aluno Anônimo",
      "comment": "Explica muito bem, mas a prova é difícil.",
      "score": 4,
      "date": "10/05/2024"
    },
    {
      "user": "Josué pimentel",
      "comment": "Não fui em nenhuma aula e mesmo assim passei!",
      "score": 5,
      "date": "12/05/2024"
    },
    {
      "user": "Pedro do mal",
      "comment": "reprovei",
      "score": 5,
      "date": "15/05/2024"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.professor['name']),
        backgroundColor: Colors.blue,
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
      // Botão Flutuante para add novo comentário
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ReviewScreen(professor: widget.professor),
            ),
          );

          if (result == true) {
            if (!mounted) return; 
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Avaliação enviada com sucesso!"),
                backgroundColor: Colors.green,
              ),
            );
          }
        },
        label: const Text('Avaliar'),
        icon: const Icon(Icons.rate_review),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(24.0),
            color: Colors.blue.withOpacity(0.1),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.blue,
                  child: Text(
                    widget.professor['avatar'],
                    style: const TextStyle(fontSize: 30, color: Colors.white),
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.professor['name'],
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        widget.professor['subject'],
                        style: const TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 24),
                          const SizedBox(width: 4),
                          Text(
                            "${widget.professor['rating']}",
                            style: const TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            "(${_comments.length} avaliações)",
                            style: const TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const Divider(height: 1),

          //lista de comentários
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _comments.length,
              itemBuilder: (context, index) {
                final comment = _comments[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              comment['user'],
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            Text(
                              comment['date'],
                              style: const TextStyle(color: Colors.grey, fontSize: 12),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: List.generate(5, (starIndex) {
                            return Icon(
                              starIndex < comment['score']
                                  ? Icons.star
                                  : Icons.star_border,
                              color: Colors.amber,
                              size: 18,
                            );
                          }),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          comment['comment'],
                          style: const TextStyle(fontSize: 15),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}