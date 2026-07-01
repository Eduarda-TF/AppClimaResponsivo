import 'package:flutter/material.dart';
import '../models/cidade_clima.dart';
import 'cidade_card.dart';

class AreaCidades extends StatelessWidget {
  final List<CidadeClima> cidades;
  final int colunas;

  const AreaCidades({
    super.key,
    required this.cidades,
    required this.colunas,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: cidades.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: colunas,
        childAspectRatio: 0.9,
      ),
      itemBuilder: (context, index) {
        final cidade = cidades[index];

        return CidadeCard(
          cidade: cidade,
          onTap: () {
            showDialog(
              context: context,
              builder: (_) => AlertDialog(
                title: Text(cidade.nome),
                content: Text(
                  "${cidade.temperatura}°C - ${cidade.condicao}",
                ),
              ),
            );
          },
        );
      },
    );
  }
}