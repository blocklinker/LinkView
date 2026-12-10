import 'package:flutter/material.dart';

import 'dashboard_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  /// Cria o estado responsável por controlar a tela de Login.
  /// Permite atualizar os campos, mensagens de erro
  /// e a visibilidade da senha.
  ///
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController userController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  String? errorMessage;
  bool obscurePassword = true;

  /// Valida as credenciais informadas pelo usuário.
  ///
  /// Caso estejam corretas, direciona o usuário ao Dashboard.
  /// Caso contrário, apresenta uma mensagem de erro.
  ///
  /// Nesta versão, a autenticação é demonstrativa
  /// e não utiliza servidor ou banco de dados.
  ///
  void login() {
    final user = userController.text.trim();
    final password = passwordController.text;

    if (user == 'cliente' && password == 'linkview123') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const DashboardPage()),
      );
    } else {
      setState(() {
        errorMessage = 'Usuário ou senha incorretos.';
      });
    }
  }

  /// Libera os recursos utilizados pelos controladores
  /// dos campos de usuário e senha quando a tela é destruída.
  @override
  void dispose() {
    userController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  /// Constrói a interface visual da tela de Login.
  ///
  /// Organiza a identidade visual do LinkView,
  /// os campos de autenticação, o botão de entrada
  /// e as mensagens de validação.
  ///
  /// Retorna um Widget que representa a tela completa.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // Painel visual lateral
          Expanded(
            flex: 5,
            child: Container(
              color: const Color(0xFF102F40),
              padding: const EdgeInsets.all(48),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.location_on_rounded,
                    color: Color(0xFF38C5D9),
                    size: 58,
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'LinkView',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Monitoramento inteligente de contêineres.',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 21,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    'Acompanhe a localização e a segurança '
                    'dos seus dispositivos em um só lugar.',
                    style: TextStyle(
                      color: Colors.white60,
                      fontSize: 15,
                      height: 1.7,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Formulário
          Expanded(
            flex: 5,
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(32),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 380),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'Bem-vindo!',
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF183849),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Entre na sua conta para acessar o LinkView.',
                        style: TextStyle(color: Colors.black54),
                      ),
                      const SizedBox(height: 32),

                      const Text(
                        'Usuário',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: userController,
                        decoration: InputDecoration(
                          hintText: 'Digite seu usuário',
                          prefixIcon: const Icon(Icons.person_outline),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onSubmitted: (_) => login(),
                      ),

                      const SizedBox(height: 20),
                      const Text(
                        'Senha',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: passwordController,
                        obscureText: obscurePassword,
                        decoration: InputDecoration(
                          hintText: 'Digite sua senha',
                          prefixIcon: const Icon(Icons.lock_outline),
                          suffixIcon: IconButton(
                            icon: Icon(
                              obscurePassword
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                            ),
                            onPressed: () {
                              setState(() {
                                obscurePassword = !obscurePassword;
                              });
                            },
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onSubmitted: (_) => login(),
                      ),

                      if (errorMessage != null) ...[
                        const SizedBox(height: 14),
                        Text(
                          errorMessage!,
                          style: const TextStyle(
                            color: Colors.red,
                            fontSize: 13,
                          ),
                        ),
                      ],

                      const SizedBox(height: 28),
                      SizedBox(
                        height: 50,
                        child: ElevatedButton(
                          onPressed: login,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF126B83),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            'Entrar',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),
                      const Center(
                        child: Text(
                          'LinkView • Protótipo de apresentação',
                          style: TextStyle(color: Colors.black45, fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
