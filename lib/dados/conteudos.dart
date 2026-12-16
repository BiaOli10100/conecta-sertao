import 'package:flutter/material.dart';

// Representa cada conteúdo disponível na área Aprender.
class Conteudo {
  final String titulo;
  final String resumo;
  final String texto;
  final IconData icone;

  const Conteudo(
    this.titulo,
    this.resumo,
    this.texto,
    this.icone,
  );
}

// Conteúdos educativos do ConectaSertão.
const List<Conteudo> conteudos = [
  Conteudo(
    'O que é internet?',
    'Entenda como funciona a rede mundial.',
    'A internet é uma rede mundial que conecta computadores, celulares e outros dispositivos. Por meio dela, podemos trocar mensagens, estudar, trabalhar, acessar informações e utilizar diversos serviços.\n\nPara funcionar, a internet depende de equipamentos, redes de comunicação e empresas ou organizações que oferecem conexão.',
    Icons.language,
  ),
  Conteudo(
    'Como funciona o Wi-Fi?',
    'Conheça a conexão sem fio.',
    'Wi-Fi é uma tecnologia que permite conectar dispositivos a uma rede sem utilizar cabos. O roteador transmite sinais de rádio que permitem a comunicação entre celulares, computadores e outros aparelhos.\n\nA qualidade da conexão pode variar conforme a distância, obstáculos, interferências e capacidade dos equipamentos.',
    Icons.wifi,
  ),
  Conteudo(
    'Redes comunitárias',
    'Tecnologia construída com participação coletiva.',
    'Uma rede comunitária é uma iniciativa em que pessoas de uma comunidade participam da construção, organização ou gestão de uma infraestrutura de conectividade.\n\nEssas redes podem ampliar o acesso à internet e fortalecer a autonomia local, a colaboração e a participação das pessoas nas decisões sobre a tecnologia.',
    Icons.groups,
  ),
  Conteudo(
    'Conhecendo o roteador',
    'Saiba para que serve esse equipamento.',
    'O roteador é um equipamento responsável por encaminhar dados entre redes e permitir que vários dispositivos compartilhem uma conexão.\n\nEm muitas casas, ele também disponibiliza uma rede Wi-Fi. É importante posicioná-lo em um local adequado e proteger sua rede com uma senha segura.',
    Icons.router,
  ),
  Conteudo(
    'Fibra óptica',
    'Conheça uma tecnologia de transmissão.',
    'A fibra óptica transmite informações por meio de sinais de luz que percorrem filamentos muito finos de vidro ou material plástico.\n\nEssa tecnologia permite transmitir grandes quantidades de dados e pode oferecer alta velocidade e estabilidade. Sua implantação depende de infraestrutura e planejamento.',
    Icons.cable,
  ),
];