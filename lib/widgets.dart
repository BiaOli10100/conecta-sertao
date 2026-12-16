import 'package:flutter/material.dart';

// Cabeçalho utilizado sobre o fundo azul-marinho.
class CabecalhoTela extends StatelessWidget {
  final String titulo;
  final String descricao;

  const CabecalhoTela({
    super.key,
    required this.titulo,
    required this.descricao,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          titulo,
          style: const TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          descricao,
          style: const TextStyle(
            fontSize: 15,
            height: 1.5,
            color: Color(0xFFDCE7F0),
          ),
        ),
      ],
    );
  }
}

// Cartão branco para destacar informações e conteúdos.
class CartaoInformacao extends StatelessWidget {
  final String titulo;
  final String descricao;
  final IconData icone;
  final VoidCallback? aoClicar;

  const CartaoInformacao({
    super.key,
    required this.titulo,
    required this.descricao,
    required this.icone,
    this.aoClicar,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(14),
        leading: Icon(
          icone,
          size: 30,
          color: const Color(0xFFF4A340),
        ),
        title: Text(
          titulo,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF102A43),
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(
            descricao,
            style: const TextStyle(
              height: 1.4,
              color: Color(0xFF526575),
            ),
          ),
        ),
        onTap: aoClicar,
      ),
    );
  }
}

// Botão principal utilizado nas ações do aplicativo.
class BotaoPrincipal extends StatelessWidget {
  final String texto;
  final VoidCallback? aoClicar;
  final IconData? icone;

  const BotaoPrincipal({
    super.key,
    required this.texto,
    required this.aoClicar,
    this.icone,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: aoClicar,
        icon: Icon(icone ?? Icons.arrow_forward),
        label: Text(
          texto,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFF4A340),
          foregroundColor: const Color(0xFF102A43),
          disabledBackgroundColor: const Color(0xFFE5E5E5),
          disabledForegroundColor: const Color(0xFF82919B),
          padding: const EdgeInsets.symmetric(vertical: 15),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(13),
          ),
        ),
      ),
    );
  }
}

// Mostra o andamento das atividades concluídas.
class IndicadorProgresso extends StatelessWidget {
  final int concluidos;
  final int total;

  const IndicadorProgresso({
    super.key,
    required this.concluidos,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    final progresso = total > 0 ? concluidos / total : 0.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$concluidos de $total atividades concluídas',
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: Color(0xFF102A43),
          ),
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: progresso.clamp(0.0, 1.0),
            minHeight: 9,
            backgroundColor: const Color(0xFFE8EDEF),
            color: const Color(0xFFF4A340),
          ),
        ),
      ],
    );
  }
}