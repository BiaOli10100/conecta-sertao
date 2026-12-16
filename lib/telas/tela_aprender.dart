import 'package:flutter/material.dart';
import '../dados/conteudos.dart';
import '../widgets.dart';

// Exibe os conteúdos educativos disponíveis no aplicativo.
class TelaAprender extends StatelessWidget {
  final Set<int> concluidos;
  final Function(int) aoConcluir;

  const TelaAprender({
    super.key,
    required this.concluidos,
    required this.aoConcluir,
  });

  // Abre o conteúdo selecionado para leitura.
  void abrirConteudo(BuildContext context, int indice) {
    final conteudo = conteudos[indice];
    final concluido = concluidos.contains(indice);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              24,
              20,
              24,
              24 + MediaQuery.of(context).viewInsets.bottom,
            ),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Detalhe visual no topo da janela.
                  Center(
                    child: Container(
                      width: 42,
                      height: 5,
                      decoration: BoxDecoration(
                        color: Colors.black12,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Ícone e título do conteúdo.
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF0D9),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(
                      conteudo.icone,
                      color: const Color(0xFF102A43),
                      size: 34,
                    ),
                  ),

                  const SizedBox(height: 18),

                  Text(
                    conteudo.titulo,
                    style: const TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF102A43),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Texto explicativo do assunto.
                  Text(
                    conteudo.texto,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.7,
                      color: Colors.black87,
                    ),
                  ),

                  const SizedBox(height: 26),

                  // Registra a conclusão do conteúdo.
                  BotaoPrincipal(
                    texto: concluido
                        ? 'Conteúdo concluído'
                        : 'Marcar como concluído',
                    icone: concluido
                        ? Icons.check_circle
                        : Icons.check,
                    aoClicar: concluido
                        ? () => Navigator.pop(context)
                        : () {
                            aoConcluir(indice);
                            Navigator.pop(context);
                          },
                  ),

                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Cabeçalho da área de aprendizagem.
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFF102A43),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Aprender',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Descubra como a internet e as tecnologias de conexão funcionam.',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF4A340),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.menu_book_rounded,
                  color: Color(0xFF102A43),
                  size: 34,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // Acompanhamento do aprendizado.
        Container(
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
                    'Seu aprendizado',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF102A43),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              IndicadorProgresso(
                concluidos: concluidos.length,
                total: conteudos.length,
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),

        // Apresentação da lista de conteúdos.
        const Text(
          'Conteúdos disponíveis',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF102A43),
          ),
        ),

        const SizedBox(height: 12),

        // Lista os conteúdos cadastrados no arquivo de dados.
        ...List.generate(conteudos.length, (indice) {
          final conteudo = conteudos[indice];
          final concluido = concluidos.contains(indice);

          return Card(
            color: Colors.white,
            elevation: 0,
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(17),
              side: BorderSide(
                color: concluido
                    ? const Color(0xFF159A83).withValues(alpha: 0.35)
                    : Colors.transparent,
              ),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 15,
                vertical: 10,
              ),

              // Ícone com fundo colorido.
              leading: Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: concluido
                      ? const Color(0xFFE0F3ED)
                      : const Color(0xFFFFF0D9),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(
                  conteudo.icone,
                  color: concluido
                      ? const Color(0xFF159A83)
                      : const Color(0xFF102A43),
                  size: 27,
                ),
              ),

              title: Text(
                conteudo.titulo,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: Color(0xFF102A43),
                ),
              ),

              subtitle: Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  conteudo.resumo,
                  style: const TextStyle(
                    fontSize: 13,
                    height: 1.4,
                    color: Colors.black54,
                  ),
                ),
              ),

              trailing: Icon(
                concluido
                    ? Icons.check_circle
                    : Icons.arrow_forward_ios,
                color: concluido
                    ? const Color(0xFF159A83)
                    : const Color(0xFFF4A340),
                size: 20,
              ),

              onTap: () => abrirConteudo(context, indice),
            ),
          );
        }),
      ],
    );
  }
}