
import 'package:flutter/material.dart';
import 'telas/tela_principal.dart';

// Cores principais da identidade visual.
const Color azul = Color(0xFF102A43);
const Color laranja = Color(0xFFF4A340);
const Color verde = Color(0xFF159A83);
const Color fundo = Color(0xFF102A43);
const Color branco = Color(0xFFFFFFFF);
const Color textoSecundario = Color(0xFF526575);

// Configuração geral do aplicativo.
class ConectaSertaoApp extends StatelessWidget {
  const ConectaSertaoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ConectaSertão',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: fundo,

        colorScheme: ColorScheme.fromSeed(
          seedColor: azul,
          primary: azul,
          secondary: laranja,
          tertiary: verde,
          surface: branco,
        ),

        appBarTheme: const AppBarTheme(
          backgroundColor: azul,
          foregroundColor: branco,
          elevation: 0,
          centerTitle: false,
        ),

        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: branco,
          indicatorColor: const Color(0xFFFFF0D9),
          elevation: 0,
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return const TextStyle(
                color: azul,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              );
            }

            return const TextStyle(
              color: textoSecundario,
              fontSize: 12,
            );
          }),
          iconTheme: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return const IconThemeData(color: azul);
            }

            return const IconThemeData(color: textoSecundario);
          }),
        ),

        fontFamily: 'Roboto',
      ),
      home: const TelaPrincipal(),
    );
  }
}