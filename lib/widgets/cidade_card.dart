import 'package:flutter/material.dart';
import '../models/cidade_clima.dart';

class CidadeCard extends StatelessWidget {
  final CidadeClima cidade;
  final VoidCallback onTap;

  const CidadeCard({
    super.key,
    required this.cidade,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(
              cidade.imagem,
              height: 60,
            ),
            const SizedBox(height: 10),
            Text(
              cidade.nome,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text("${cidade.temperatura}°C"),
            Text(cidade.condicao),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: onTap,
              child: const Text("Ver detalhes"),
            )
          ],
        ),
      ),
    );
  }
}