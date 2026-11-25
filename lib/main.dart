// =============================================================================
// EcoHábitos - Aplicativo de Hábitos Sustentáveis
// =============================================================================
// Este é o ponto de entrada do aplicativo. Aqui configuramos o tema visual
// com cores verdes que remetem à sustentabilidade, e definimos a tela inicial
// como a HomeScreen, que é a lista principal de hábitos.
// =============================================================================

import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  // Garante que os bindings do Flutter estejam inicializados antes de rodar o app.
  // Isso é necessário porque usamos SharedPreferences (operação assíncrona)
  // logo ao carregar a tela principal.
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const EcoHabitosApp());
}

// Widget raiz do aplicativo. Ele define o MaterialApp com o tema global
// e a rota inicial (HomeScreen).
class EcoHabitosApp extends StatelessWidget {
  const EcoHabitosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EcoHábitos',
      debugShowCheckedModeBanner: false,
      // Tema verde para combinar com o conceito de sustentabilidade
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2E7D32), // Verde escuro
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        // AppBar com visual limpo e moderno
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
