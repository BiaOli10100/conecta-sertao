import 'package:flutter/material.dart';
import '../dados/dicas.dart';

// Apresenta orientações para uma navegação mais segura.
class TelaSeguranca extends StatelessWidget {
  const TelaSeguranca({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF102A43),
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Cabeçalho da área de segurança.
          const Text(
            'Segurança Digital',
            style: TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Aprenda a proteger seus dados e navegar com mais tranquilidade na internet.',
            style: TextStyle(
              color: Color(0xFFDCE7F0),
              fontSize: 14,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 22),

          // Orientação geral sobre segurança na internet.
          Container(
            padding: const EdgeInsets.all(17),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(17),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.lightbulb_outline_rounded,
                  color: Color(0xFFF4A340),
                  size: 29,
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Fique atento!',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Color(0xFF102A43),
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Pequenos cuidados fazem diferença na proteção das suas informações e dos seus dispositivos.',
                        style: TextStyle(
                          fontSize: 13,
                          height: 1.5,
                          color: Color(0xFF526575),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          // Apresentação das orientações disponíveis.
          const Text(
            'Dicas de segurança',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 6),

          const Text(
            'Toque em cada orientação para saber mais.',
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFFDCE7F0),
            ),
          ),

          const SizedBox(height: 14),

          // Lista as dicas cadastradas no arquivo de dados.
          ...List.generate(dicas.length, (indice) {
            final dica = dicas[indice];

            return Card(
              color: Colors.white,
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Theme(
                data: Theme.of(context).copyWith(
                  dividerColor: Colors.transparent,
                ),
                child: ExpansionTile(
                  tilePadding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 8,
                  ),
                  childrenPadding: const EdgeInsets.fromLTRB(
                    16,
                    0,
                    16,
                    18,
                  ),
                  leading: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF0D9),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Icon(
                      dica.icone,
                      color: const Color(0xFFF4A340),
                      size: 25,
                    ),
                  ),
                  title: Text(
                    dica.titulo,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: Color(0xFF102A43),
                    ),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 5),
                    child: Text(
                      dica.descricao,
                      style: const TextStyle(
                        fontSize: 13,
                        height: 1.4,
                        color: Color(0xFF526575),
                      ),
                    ),
                  ),
                  iconColor: const Color(0xFFF4A340),
                  collapsedIconColor: const Color(0xFFF4A340),
                  children: [
                    const Divider(
                      color: Color(0xFFE9EDF0),
                      height: 12,
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        dica.detalhe,
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.6,
                          color: Color(0xFF34495E),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Row(
                      children: [
                        Icon(
                          Icons.check_circle_outline,
                          color: Color(0xFF159A83),
                          size: 18,
                        ),
                        SizedBox(width: 7),
                        Text(
                          'Cuide da sua segurança digital',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF159A83),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }),

          const SizedBox(height: 12),
        ],
      ),
    );
  }
}