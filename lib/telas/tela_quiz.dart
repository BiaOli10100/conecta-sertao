
import 'package:flutter/material.dart';
import '../dados/quiz.dart';
import '../widgets.dart';

// Exibe o quiz e controla as respostas e a pontuação.
class TelaQuiz extends StatefulWidget {
  const TelaQuiz({super.key});

  @override
  State<TelaQuiz> createState() => _TelaQuizState();
}

class _TelaQuizState extends State<TelaQuiz> {
  int perguntaAtual = 0;
  int? alternativaSelecionada;
  int acertos = 0;
  bool respostaConferida = false;

  // Confere se a alternativa escolhida está correta.
  void conferirResposta() {
    if (alternativaSelecionada == null || respostaConferida) return;

    setState(() {
      respostaConferida = true;

      if (alternativaSelecionada == perguntas[perguntaAtual].correta) {
        acertos++;
      }
    });
  }

  // Avança para a próxima pergunta.
  void proximaPergunta() {
    if (perguntaAtual < perguntas.length - 1) {
      setState(() {
        perguntaAtual++;
        alternativaSelecionada = null;
        respostaConferida = false;
      });
    } else {
      setState(() {
        perguntaAtual = perguntas.length;
      });
    }
  }

  // Reinicia o quiz para uma nova tentativa.
  void reiniciarQuiz() {
    setState(() {
      perguntaAtual = 0;
      alternativaSelecionada = null;
      acertos = 0;
      respostaConferida = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Exibe o resultado quando todas as perguntas terminam.
    if (perguntaAtual >= perguntas.length) {
      return _telaResultado();
    }

    final pergunta = perguntas[perguntaAtual];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Cabeçalho da atividade.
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
                        'Hora de praticar!',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Teste seus conhecimentos sobre internet e tecnologia.',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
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
                    Icons.quiz,
                    color: Color(0xFF102A43),
                    size: 32,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Progresso das perguntas.
          Container(
            padding: const EdgeInsets.all(17),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(17),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Seu progresso',
                      style: TextStyle(
                        color: Color(0xFF102A43),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '${perguntaAtual + 1} de ${perguntas.length}',
                      style: const TextStyle(
                        color: Color(0xFF159A83),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: (perguntaAtual + 1) / perguntas.length,
                    minHeight: 9,
                    backgroundColor: const Color(0xFFE8EDF0),
                    valueColor: const AlwaysStoppedAnimation(
                      Color(0xFFF4A340),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 22),

          // Cartão com a pergunta atual.
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(21),
            decoration: BoxDecoration(
              color: const Color(0xFF102A43),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF4A340),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'PERGUNTA ${perguntaAtual + 1}',
                    style: const TextStyle(
                      color: Color(0xFF102A43),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 17),
                Text(
                  pergunta.pergunta,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            'Escolha uma alternativa:',
            style: TextStyle(
              color: Color(0xFF102A43),
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          // Lista de alternativas da pergunta.
          ...List.generate(pergunta.alternativas.length, (index) {
            final selecionada = alternativaSelecionada == index;
            final correta = pergunta.correta == index;

            Color corFundo = Colors.white;
            Color corBorda = const Color(0xFFE0E6E9);
            Color corTexto = const Color(0xFF102A43);
            IconData? icone;

            if (respostaConferida && correta) {
              corFundo = const Color(0xFFE1F4EC);
              corBorda = const Color(0xFF159A83);
              icone = Icons.check_circle;
            } else if (respostaConferida && selecionada && !correta) {
              corFundo = const Color(0xFFFCE8E6);
              corBorda = Colors.red;
              corTexto = Colors.red.shade800;
              icone = Icons.cancel;
            } else if (selecionada) {
              corFundo = const Color(0xFFFFF0D9);
              corBorda = const Color(0xFFF4A340);
              icone = Icons.radio_button_checked;
            }

            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: InkWell(
                borderRadius: BorderRadius.circular(15),
                onTap: respostaConferida
                    ? null
                    : () {
                        setState(() {
                          alternativaSelecionada = index;
                        });
                      },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: corFundo,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      color: corBorda,
                      width: selecionada || (respostaConferida && correta)
                          ? 1.8
                          : 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          pergunta.alternativas[index],
                          style: TextStyle(
                            color: corTexto,
                            fontSize: 14,
                            fontWeight: selecionada
                                ? FontWeight.bold
                                : FontWeight.w500,
                          ),
                        ),
                      ),
                      if (icone != null)
                        Icon(
                          icone,
                          color: respostaConferida && correta
                              ? const Color(0xFF159A83)
                              : selecionada && respostaConferida
                                  ? Colors.red
                                  : const Color(0xFFF4A340),
                        ),
                    ],
                  ),
                ),
              ),
            );
          }),

          // Explicação exibida após conferir a resposta.
          if (respostaConferida) ...[
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(17),
              decoration: BoxDecoration(
                color: alternativaSelecionada == pergunta.correta
                    ? const Color(0xFFE1F4EC)
                    : const Color(0xFFFCE8E6),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        alternativaSelecionada == pergunta.correta
                            ? Icons.check_circle
                            : Icons.info,
                        color: alternativaSelecionada == pergunta.correta
                            ? const Color(0xFF159A83)
                            : Colors.red,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          alternativaSelecionada == pergunta.correta
                              ? 'Muito bem! Resposta correta.'
                              : 'Não foi dessa vez!',
                          style: const TextStyle(
                            color: Color(0xFF102A43),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 9),
                  Text(
                    pergunta.explicacao,
                    style: const TextStyle(
                      color: Color(0xFF102A43),
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ],

          const SizedBox(height: 20),

          // Botão de conferência ou avanço.
          BotaoPrincipal(
            texto: respostaConferida
                ? perguntaAtual == perguntas.length - 1
                    ? 'Ver resultado'
                    : 'Próxima pergunta'
                : 'Conferir resposta',
            icone: respostaConferida
                ? Icons.arrow_forward
                : Icons.check,
            aoClicar: respostaConferida
                ? proximaPergunta
                : alternativaSelecionada == null
                    ? null
                    : conferirResposta,
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // Apresenta a pontuação final do participante.
  Widget _telaResultado() {
    final percentual = (acertos / perguntas.length * 100).round();

    String mensagem;

    if (percentual >= 80) {
      mensagem = 'Excelente! Você mandou muito bem!';
    } else if (percentual >= 50) {
      mensagem = 'Muito bom! Continue praticando!';
    } else {
      mensagem = 'Continue aprendendo. Você consegue!';
    }

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(25),
              decoration: const BoxDecoration(
                color: Color(0xFFFFF0D9),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.emoji_events,
                color: Color(0xFFF4A340),
                size: 65,
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              'Quiz concluído!',
              style: TextStyle(
                color: Color(0xFF102A43),
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              mensagem,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFF526575),
                fontSize: 15,
              ),
            ),
            const SizedBox(height: 25),

            // Cartão com a pontuação obtida.
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: const Color(0xFF102A43),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                children: [
                  Text(
                    '$percentual%',
                    style: const TextStyle(
                      color: Color(0xFFF4A340),
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '$acertos de ${perguntas.length} respostas corretas',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            BotaoPrincipal(
              texto: 'Tentar novamente',
              icone: Icons.refresh,
              aoClicar: reiniciarQuiz,
            ),
          ],
        ),
      ),
    );
  }
}