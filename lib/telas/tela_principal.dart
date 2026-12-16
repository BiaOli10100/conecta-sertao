import 'package:flutter/material.dart';

import 'tela_inicio.dart';
import 'tela_aprender.dart';
import 'tela_seguranca_digital.dart';
import 'tela_quiz.dart';
import 'tela_busca_termo.dart';

// Controla a navegação e o progresso das atividades.
class TelaPrincipal extends StatefulWidget {
  const TelaPrincipal({super.key});

  @override
  State<TelaPrincipal> createState() => _TelaPrincipalState();
}

class _TelaPrincipalState extends State<TelaPrincipal> {
  // Índice da página que está sendo exibida.
  int paginaAtual = 0;

  // Armazena os conteúdos que já foram concluídos.
  final Set<int> concluidos = {};

  // Atualiza o progresso quando um conteúdo é concluído.
  void marcarConcluido(int id) {
    setState(() {
      concluidos.add(id);
    });
  }

  @override
  Widget build(BuildContext context) {
    // Páginas disponíveis no aplicativo.
    final List<Widget> paginas = [
      TelaInicio(
        concluidos: concluidos.length,
        aoNavegar: (pagina) {
          setState(() {
            paginaAtual = pagina;
          });
        },
      ),
      TelaAprender(
        concluidos: concluidos,
        aoConcluir: marcarConcluido,
      ),
      const TelaSeguranca(),
      const TelaQuiz(),
      const TelaBuscaTermo(),
    ];

    return Scaffold(
      body: SafeArea(
        child: paginas[paginaAtual],
      ),

      // Menu inferior para acessar as áreas do aplicativo.
      bottomNavigationBar: NavigationBar(
        selectedIndex: paginaAtual,

        onDestinationSelected: (index) {
          setState(() {
            paginaAtual = index;
          });
        },

        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Início',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'Aprender',
          ),
          NavigationDestination(
            icon: Icon(Icons.shield_outlined),
            selectedIcon: Icon(Icons.shield),
            label: 'Segurança',
          ),
          NavigationDestination(
            icon: Icon(Icons.quiz_outlined),
            selectedIcon: Icon(Icons.quiz),
            label: 'Quiz',
          ),
          NavigationDestination(
            icon: Icon(Icons.search_outlined),
            selectedIcon: Icon(Icons.search),
            label: 'Buscar Termo tecnológico',
          ),
        ],
      ),
    );
  }
}