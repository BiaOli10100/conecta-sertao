import 'package:flutter/material.dart';

// Representa cada orientação de segurança digital.
class Dica {
  final String titulo;
  final String descricao;
  final String detalhe;
  final IconData icone;

  const Dica(
    this.titulo,
    this.descricao,
    this.detalhe,
    this.icone,
  );
}

// Dicas para uma navegação mais segura na internet.
const List<Dica> dicas = [
  Dica(
    'Crie senhas fortes',
    'Evite senhas fáceis de adivinhar.',
    'Utilize senhas longas, misturando letras, números e símbolos. Evite usar datas de nascimento ou informações pessoais. Não repita a mesma senha em todos os serviços.',
    Icons.password,
  ),
  Dica(
    'Cuidado com links',
    'Desconfie de mensagens suspeitas.',
    'Antes de clicar em um link recebido por mensagem ou e-mail, verifique quem enviou e para onde ele direciona. Golpistas podem criar páginas falsas para roubar informações.',
    Icons.link,
  ),
  Dica(
    'Proteja seus dados',
    'Compartilhe informações com cuidado.',
    'Evite publicar dados pessoais, documentos, endereço ou informações bancárias em locais públicos. Confira as configurações de privacidade dos aplicativos que utiliza.',
    Icons.privacy_tip,
  ),
  Dica(
    'Mantenha seus dispositivos atualizados',
    'Atualizações ajudam a proteger seus aparelhos.',
    'Sempre que possível, mantenha o sistema operacional e os aplicativos atualizados. As atualizações podem corrigir falhas de segurança e melhorar o funcionamento.',
    Icons.system_update,
  ),
  Dica(
    'Use redes Wi-Fi com atenção',
    'Tenha cuidado ao acessar redes públicas.',
    'Em redes públicas, evite acessar serviços bancários ou realizar operações sensíveis. Prefira sites com conexão segura e não compartilhe informações confidenciais.',
    Icons.wifi_lock,
  ),
];