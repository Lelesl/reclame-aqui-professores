import 'package:flutter/material.dart';

class ReviewScreen extends StatefulWidget {
  final Map<String, dynamic> professor;

  const ReviewScreen({super.key, required this.professor});

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  final _commentController = TextEditingController();
  int _selectedScore = 0; // Armazena a nota (0 a 5)
  final _formKey = GlobalKey<FormState>();

  void _submitReview() {
    // Validação básica
    if (_selectedScore == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor, selecione uma nota (estrelas).')),
      );
      return;
    }

    if (_formKey.currentState!.validate()) {
      
      final reviewData = {
        "professor_id": widget.professor['id'],
        "comment": _commentController.text,
        "score": _selectedScore,
        // "user_id": 
      };

      print("Enviando avaliação: $reviewData");

      // Fecha a tela e volta para os detalhes, mostrando confirmação
      Navigator.pop(context, true); 
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Avaliar Professor'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Cabeçalho simples
              Text(
                "Como foi sua experiência com ${widget.professor['name']}?",
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              //avaliação por estrelas
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (index) {
                    return IconButton(
                      iconSize: 40,
                      onPressed: () {
                        setState(() {
                          _selectedScore = index + 1; // +1 porque o índice começa em 0
                        });
                      },
                      // Se o índice for menor que a nota selecionada, pinta de amarelo
                      icon: Icon(
                        index < _selectedScore ? Icons.star : Icons.star_border,
                        color: Colors.amber,
                      ),
                    );
                  }),
                ),
              ),
              const Center(
                child: Text(
                  "Toque nas estrelas para dar uma nota",
                  style: TextStyle(color: Colors.grey),
                ),
              ),
              const SizedBox(height: 30),

              //cometario
              TextFormField(
                controller: _commentController,
                maxLines: 5, 
                decoration: const InputDecoration(
                  labelText: 'Escreva seu comentário...',
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(),
                  hintText: 'Ex: O professor explica bem, mas...',
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'O comentário não pode ficar vazio.';
                  }
                  if (value.length < 10) {
                    return 'Escreva pelo menos 10 caracteres.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 30),

              //botao envia
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submitReview,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text(
                    'ENVIAR AVALIAÇÃO',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}