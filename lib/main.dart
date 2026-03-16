import 'package:flutter/material.dart';
import 'package:atividade1503/screens/login_screen.dart';
import 'package:atividade1503/screens/cadastro_screen.dart';
import 'package:atividade1503/screens/feed_screen.dart';

void main() {
  runApp(const InstagramCloneApp());
}

class InstagramCloneApp extends StatelessWidget {
  const InstagramCloneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Instagram Clone Simulação',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.purple),
        useMaterial3: true,
      ),
      initialRoute: '/login', // Inicia na tela de Login
      routes: {
        '/login': (context) => const LoginScreen(),
        '/cadastro': (context) => const CadastroScreen(),
        '/feed': (context) => const FeedScreen(),
      },
    );
  }
}
