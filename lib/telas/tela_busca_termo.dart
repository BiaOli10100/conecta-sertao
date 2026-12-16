
import 'package:flutter/material.dart';
import '../dados/termos.dart';

// Exibe os termos e permite pesquisar suas definições.
class TelaBuscaTermo extends StatefulWidget {
  const TelaBuscaTermo({super.key});

  @override
  State<TelaBuscaTermo> createState() => _TelaBuscaTermoState();
}

class _TelaBuscaTermoState extends State<TelaBuscaTermo> {
  final TextEditingController campoBusca = TextEditingController();

  String pesquisa = '';

  // Libera o controlador quando a tela é encerrada.
  @override
  void dispose() {
    campoBusca.dispose();
    super.dispose();
  }

  // Filtra os termos pelo nome ou pela definição.
  List<Termo> get termosFiltrados {
    if (pesquisa.isEmpty) {
      return termos;
    }

    return termos.where((termo) {
      final nome = termo.nome.toLowerCase();
      final definicao = termo.definicao.toLowerCase();
      final busca = pesquisa.toLowerCase();

      return nome.contains(busca) || definicao.contains(busca);
    }).toList();
  }

  // Limpa o campo de pesquisa.
  void limparPesquisa() {
    campoBusca.clear();

    setState(() {
      pesquisa = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    final lista = termosFiltrados;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Cabeçalho do glossário.
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: const Color(0xFF102A43),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Glossário',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Conheça os principais termos relacionados à internet e à tecnologia.',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.all(13),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF4A340),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(
                    Icons.menu_book,
                    color: Color(0xFF102A43),
                    size: 32,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 22),

          // Campo de pesquisa.
          const Text(
            'Encontre um termo',
            style: TextStyle(
              color: Color(0xFF102A43),
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          TextField(
            controller: campoBusca,
            onChanged: (valor) {
              setState(() {
                pesquisa = valor.trim();
              });
            },
            decoration: InputDecoration(
              hintText: 'Digite uma palavra...',
              hintStyle: const TextStyle(
                color: Color(0xFF82919B),
                fontSize: 14,
              ),
              prefixIcon: const Icon(
                Icons.search,
                color: Color(0xFF159A83),
              ),
              suffixIcon: pesquisa.isNotEmpty
                  ? IconButton(
                      onPressed: limparPesquisa,
                      icon: const Icon(
                        Icons.close,
                        color: Color(0xFF526575),
                      ),
                    )
                  : null,
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: const BorderSide(
                  color: Color(0xFFE0E6E9),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: const BorderSide(
                  color: Color(0xFFF4A340),
                  width: 1.8,
                ),
              ),
            ),
          ),

          const SizedBox(height: 18),

          // Quantidade de termos encontrados.
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 12,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF0D9),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.library_books_outlined,
                  color: Color(0xFF102A43),
                  size: 20,
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Text(
                    '${lista.length} ${lista.length == 1 ? 'termo encontrado' : 'termos encontrados'}',
                    style: const TextStyle(
                      color: Color(0xFF102A43),
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Lista de termos ou mensagem de pesquisa vazia.
          if (lista.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 35,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Column(
                children: [
                  Icon(
                    Icons.search_off,
                    color: Color(0xFFF4A340),
                    size: 48,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Nenhum termo encontrado',
                    style: TextStyle(
                      color: Color(0xFF102A43),
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 7),
                  Text(
                    'Tente pesquisar com outra palavra.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF526575),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            )
          else
            ...lista.map((termo) {
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: const Color(0xFFE5EAED),
                  ),
                ),
                child: Theme(
                  data: Theme.of(context).copyWith(
                    dividerColor: Colors.transparent,
                  ),
                  child: ExpansionTile(
                    tilePadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 5,
                    ),
                    childrenPadding: const EdgeInsets.fromLTRB(
                      16,
                      0,
                      16,
                      17,
                    ),
                    leading: Container(
                      width: 43,
                      height: 43,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF0D9),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.lightbulb_outline,
                        color: Color(0xFF102A43),
                        size: 23,
                      ),
                    ),
                    title: Text(
                      termo.nome,
                      style: const TextStyle(
                        color: Color(0xFF102A43),
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.keyboard_arrow_down,
                      color: Color(0xFFF4A340),
                      size: 26,
                    ),
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF4F7F8),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          termo.definicao,
                          style: const TextStyle(
                            color: Color(0xFF526575),
                            fontSize: 14,
                            height: 1.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),

          const SizedBox(height: 15),
        ],
      ),
    );
  }
}