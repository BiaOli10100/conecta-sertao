
 // Representa uma pergunta do quiz.
class Pergunta {
  final String pergunta;
  final List<String> alternativas;
  final int correta;
  final String explicacao;

  const Pergunta(
    this.pergunta,
    this.alternativas,
    this.correta,
    this.explicacao,
  );
}

// Perguntas utilizadas na atividade de revisão.
const List<Pergunta> perguntas = [
  Pergunta(
    'O que é a internet?',
    [
      'Um aplicativo de mensagens',
      'Uma rede mundial de dispositivos conectados',
      'Um tipo de computador',
      'Um programa de edição',
    ],
    1,
    'A internet conecta dispositivos e redes ao redor do mundo.',
  ),
  Pergunta(
    'Qual é a principal função do roteador?',
    [
      'Imprimir documentos',
      'Armazenar fotografias',
      'Encaminhar dados entre redes',
      'Carregar a bateria do celular',
    ],
    2,
    'O roteador encaminha dados e permite a comunicação entre dispositivos e redes.',
  ),
  Pergunta(
    'O que caracteriza uma rede comunitária?',
    [
      'Participação da comunidade na rede',
      'Uso exclusivo de redes sociais',
      'Ausência de equipamentos',
      'Conexão apenas em empresas',
    ],
    0,
    'Redes comunitárias envolvem a participação local na construção ou gestão da conectividade.',
  ),
  Pergunta(
    'Qual atitude ajuda a proteger suas contas?',
    [
      'Compartilhar senhas',
      'Usar a mesma senha em tudo',
      'Deixar as contas sem proteção',
      'Criar senhas fortes e diferentes',
    ],
    3,
    'Senhas fortes e diferentes dificultam o acesso indevido às suas contas.',
  ),
  Pergunta(
    'O que é fibra óptica?',
    [
      'Um aplicativo de celular',
      'Uma tecnologia que transmite dados por sinais de luz',
      'Um tipo de senha',
      'Uma rede social',
    ],
    1,
    'A fibra óptica utiliza sinais de luz para transmitir informações.',
  ),
];
