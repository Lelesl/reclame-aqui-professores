import 'package:flutter/material.dart';
import '../professor_details/professor_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Map<String, dynamic>> _allProfessors = [
    {
      "id": "1",
      "name": "Belo",
      "subject": "Matemática",
      "rating": 4.5,
      "avatar": "PG" // Iniciais para o avatar
    },
    {
      "id": "2",
      "name": "Andreia",
      "subject": "Engenharia Web",
      "rating": 2.0,
      "avatar": "SS"
    },
    {
      "id": "3",
      "name": "Alvo Dumbledore",
      "subject": "Diretoria",
      "rating": 5.0,
      "avatar": "AD"
    },
    {
      "id": "4",
      "name": "Heverton",
      "subject": "Estruturas",
      "rating": 4.8,
      "avatar": "WW"
    },
  ];

  List<Map<String, dynamic>> _foundProfessors = [];

  @override
  void initState() {
    super.initState();
    _foundProfessors = _allProfessors; 
  }

  // Função de filtro da busca
  void _runFilter(String enteredKeyword) {
    List<Map<String, dynamic>> results = [];
    if (enteredKeyword.isEmpty) {
      results = _allProfessors;
    } else {
      results = _allProfessors
          .where((user) =>
              user["name"].toLowerCase().contains(enteredKeyword.toLowerCase()))
          .toList();
    }

    setState(() {
      _foundProfessors = results;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Professores'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.exit_to_app),
            onPressed: () {
              // Volta para a tela de login
              Navigator.pop(context); 
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            //buscar prof
            TextField(
              onChanged: (value) => _runFilter(value),
              decoration: const InputDecoration(
                labelText: 'Buscar professor...',
                suffixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10.0)),
                ),
              ),
            ),
            const SizedBox(height: 20),
            
            //lista
            Expanded(
              child: _foundProfessors.isNotEmpty
                  ? ListView.builder(
                      itemCount: _foundProfessors.length,
                      itemBuilder: (context, index) {
                        final professor = _foundProfessors[index];
                        return Card(
                          elevation: 3, // Sombra do card
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: Colors.blueAccent,
                              child: Text(
                                professor['avatar'], 
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                            title: Text(
                              professor['name'],
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text(professor['subject']),
                            trailing: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: _getRatingColor(professor['rating']),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                "${professor['rating']} ★",
                                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                              ),
                            ),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ProfessorDetailsScreen(professor: professor),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    )
                  : const Center(
                      child: Text(
                        'Nenhum professor encontrado',
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  // Funçãozinha visual para mudar a cor da nota
  Color _getRatingColor(double rating) {
    if (rating >= 4.0) return Colors.green;
    if (rating >= 2.5) return Colors.orange;
    return Colors.red;
  }
}