import 'package:flutter/material.dart';
import '../home/home_screen.dart';
import '../admin/admin_home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  //verifica se os campos estao vazios
  final _formKey = GlobalKey<FormState>();

  //captura de texto digitado
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  // Variável para alternar entre "Modo Login" e "Modo Cadastro"
  bool _isLogin = true;

  // Função chamada ao clicar no botão
  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final name = _nameController.text;
      final email = _emailController.text;
      final password = _passwordController.text;

      if (_isLogin) {
        // 1. Verifica se é o ADMIN
        if (email == 'admin@admin.com' && password == 'admin123') {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const AdminHomeScreen()),
          );
        } 
        // 2. Senão, é aluno normal
        else {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const HomeScreen()),
          );
        }
      } else {
        print("Tentando Cadastrar: $name, $email");
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar simples
      appBar: AppBar(
        title: Text(_isLogin ? 'Bem-vindo ao Turing me livra!!' : 'Criar Conta'),
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(
                  Icons.school, // Ícone de chapéu de formatura
                  size: 80,
                  color: Colors.blue,
                ),
                const SizedBox(height: 30),

                if (!_isLogin)
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: 'Nome Completo',
                      prefixIcon: Icon(Icons.person),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Por favor, insira seu nome.';
                      }
                      return null;
                    },
                  ),
                if (!_isLogin) const SizedBox(height: 16),

                // Campo EMAIL
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'E-mail',
                    prefixIcon: Icon(Icons.email),
                  ),
                  validator: (value) {
                    if (value == null || !value.contains('@')) {
                      return 'Insira um e-mail válido.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Campo SENHA
                TextFormField(
                  controller: _passwordController,
                  obscureText: true, // Esconde a senha
                  decoration: const InputDecoration(
                    labelText: 'Senha',
                    prefixIcon: Icon(Icons.lock),
                  ),
                  validator: (value) {
                    if (value == null || value.length < 6) {
                      return 'A senha deve ter pelo menos 6 caracteres.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),

                // (Entrar ou Cadastrar)
                ElevatedButton(
                  onPressed: _submitForm,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    textStyle: const TextStyle(fontSize: 18),
                  ),
                  child: Text(_isLogin ? 'ENTRAR' : 'CADASTRAR'),
                ),
                const SizedBox(height: 16),

                // Botão para alternar entre Login e Cadastro
                TextButton(
                  onPressed: () {
                    setState(() {
                      _isLogin = !_isLogin; // Inverte o valor (true vira false e vice-versa)
                    });
                  },
                  child: Text(
                    _isLogin
                        ? 'Não tem conta? Crie uma agora.'
                        : 'Já tem conta? Faça login.',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}