import 'package:flutter/material.dart';
import '../widgets.dart';

// Tela inicial do aplicativo.
class TelaInicio extends StatelessWidget {
  final int concluidos;
  final Function(int) aoNavegar;

  const TelaInicio({
    super.key,
    required this.concluidos,
    required this.aoNavegar,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF102A43),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
               // Logo do aplicativo.
              Image.asset(
              'assets/sertaosemfundo.png',
              height: 55,
              fit: BoxFit.contain,
            ),

                const SizedBox(height: 24),

                // Apresentação principal.
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(21),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(19),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 11,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF0D9),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'APRENDA E CONECTE-SE',
                          style: TextStyle(
                            color: Color(0xFF102A43),
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.7,
                          ),
                        ),
                      ),

                      const SizedBox(height: 17),

                      const Text(
                        'Olá! Seja bem-vindo(a)!',
                        style: TextStyle(
                          color: Color(0xFF102A43),
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 9),

                      const Text(
                        'Aprenda mais sobre internet, conectividade e segurança digital de um jeito simples e acessível.',
                        style: TextStyle(
                          color: Color(0xFF526575),
                          fontSize: 14,
                          height: 1.5,
                        ),
                      ),

                      const SizedBox(height: 19),

                      SizedBox(
                        width: double.infinity,
                        child: BotaoPrincipal(
                          texto: 'Começar a aprender',
                          icone: Icons.arrow_forward,
                          aoClicar: () => aoNavegar(1),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                // Atalhos para as áreas do aplicativo.
                const Text(
                  'Explore o aplicativo',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 13),

                LayoutBuilder(
                  builder: (context, constraints) {
                    final colunas = constraints.maxWidth >= 600 ? 4 : 2;

                    return GridView.count(
                      crossAxisCount: colunas,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: colunas == 4 ? 1.15 : 1.25,
                      children: [
                        _CartaoAtalho(
                          icone: Icons.menu_book_rounded,
                          titulo: 'Aprender',
                          descricao: 'Explore conteúdos',
                          cor: const Color(0xFF159A83),
                          aoClicar: () => aoNavegar(1),
                        ),
                        _CartaoAtalho(
                          icone: Icons.shield_rounded,
                          titulo: 'Segurança',
                          descricao: 'Navegue com cuidado',
                          cor: const Color(0xFF159A83),
                          aoClicar: () => aoNavegar(2),
                        ),
                        _CartaoAtalho(
                          icone: Icons.quiz_rounded,
                          titulo: 'Quiz',
                          descricao: 'Teste seus conhecimentos',
                          cor: const Color(0xFFF4A340),
                          aoClicar: () => aoNavegar(3),
                        ),
                        _CartaoAtalho(
                          icone: Icons.search_rounded,
                          titulo: 'Glossário',
                          descricao: 'Conheça os termos',
                          cor: const Color(0xFFF4A340),
                          aoClicar: () => aoNavegar(4),
                        ),
                      ],
                    );
                  },
                ),

                const SizedBox(height: 24),

                // Acompanhamento das atividades concluídas.
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.emoji_events_outlined,
                            color: Color(0xFFF4A340),
                            size: 27,
                          ),
                          const SizedBox(width: 10),
                          const Text(
                            'Seu progresso',
                            style: TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF102A43),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      IndicadorProgresso(
                        concluidos: concluidos,
                        total: 5,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Cartão utilizado para acessar as áreas do aplicativo.
class _CartaoAtalho extends StatelessWidget {
  final IconData icone;
  final String titulo;
  final String descricao;
  final Color cor;
  final VoidCallback aoClicar;

  const _CartaoAtalho({
    required this.icone,
    required this.titulo,
    required this.descricao,
    required this.cor,
    required this.aoClicar,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: aoClicar,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: cor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icone,
                  size: 28,
                  color: cor,
                ),
              ),

              const SizedBox(height: 12),

              Text(
                titulo,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF102A43),
                ),
              ),

              const SizedBox(height: 4),

              Text(
                descricao,
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF526575),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}