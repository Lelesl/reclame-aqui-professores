import 'package:flutter/material.dart';

class AddProfessorScreen extends StatefulWidget {
  const AddProfessorScreen({super.key});

  @override
  State<AddProfessorScreen> createState() => _AddProfessorScreenState();
}

class _AddProfessorScreenState extends State<AddProfessorScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _subjectController = TextEditingController();

  void _saveProfessor() {
    if (_formKey.currentState!.validate()) {
      final newProfessor = {
        "name": _nameController.text,
        "subject": _subjectController.text,
      };

      print("Cadastrando professor: $newProfessor");

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Professor cadastrado com sucesso!'),
          backgroundColor: Colors.green,
        ),
      );
      
      // Limpa os campos para cadastrar o próximo
      _nameController.clear();
      _subjectController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Novo Professor')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const Text(
                "Cadastrar Docente",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              
              // Campo Nome
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Nome do Professor',
                  prefixIcon: Icon(Icons.person_add),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Informe o nome';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              
              // Campo Disciplina/Matéria
              TextFormField(
                controller: _subjectController,
                decoration: const InputDecoration(
                  labelText: 'Disciplina Principal',
                  prefixIcon: Icon(Icons.book),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Informe a disciplina';
                  return null;
                },
              ),
              const SizedBox(height: 24),

              // Botão Salvar
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _saveProfessor,
                  icon: const Icon(Icons.save),
                  label: const Text('SALVAR PROFESSOR'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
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