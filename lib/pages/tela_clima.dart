import 'package:flutter/material.dart';
import '../models/cidade_clima.dart';
import '../widgets/area_cidades.dart';
import '../widgets/painel_informacoes.dart';

class TelaClima extends StatelessWidget {
  const TelaClima({super.key});

  List<CidadeClima> get cidades => [
        CidadeClima(
          nome: "Belo Horizonte",
          temperatura: 28,
          condicao: "Ensolarado",
          icone: "☀️",
          imagem: "https://cdn-icons-png.flaticon.com/512/869/869869.png",
        ),
        CidadeClima(
          nome: "Curitiba",
          temperatura: 17,
          condicao: "Chuvoso",
          icone: "🌧️",
          imagem: "https://cdn-icons-png.flaticon.com/512/3351/3351979.png",
        ),
        CidadeClima(
          nome: "São Paulo",
          temperatura: 22,
          condicao: "Nublado",
          icone: "☁️",
          imagem: "https://cdn-icons-png.flaticon.com/512/1163/1163624.png",
        ),
        CidadeClima(
          nome: "Rio de Janeiro",
          temperatura: 30,
          condicao: "Ensolarado",
          icone: "☀️",
          imagem: "https://cdn-icons-png.flaticon.com/512/869/869869.png",
        ),
        CidadeClima(
          nome: "Salvador",
          temperatura: 31,
          condicao: "Quente",
          icone: "🔥",
          imagem: "https://cdn-icons-png.flaticon.com/512/869/869869.png",
        ),
        CidadeClima(
          nome: "Porto Alegre",
          temperatura: 16,
          condicao: "Frio",
          icone: "❄️",
          imagem: "https://cdn-icons-png.flaticon.com/512/642/642102.png",
        ),
      ];

  String tipoDispositivo(double largura) {
    if (largura < 600) return "Celular";
    if (largura < 900) return "Tablet";
    return "Desktop";
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final largura = constraints.maxWidth;
        final dispositivo = tipoDispositivo(largura);

        int colunas = 1;

        if (largura >= 600 && largura < 900) {
          colunas = 2;
        } else if (largura >= 900) {
          colunas = 3;
        }

        List<CidadeClima> listaExibida = cidades;

        if (dispositivo == "Celular") {
          listaExibida = cidades.take(4).toList();
        }

        return Scaffold(
          appBar: AppBar(
            title: const Text("Clima Agora"),
          ),
          body: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  height: 160,
                  width: double.infinity,
                  color: Colors.blue,
                  child: FittedBox(
                    fit: BoxFit.cover,
                    child: Column(
                      children: const [
                        Text(
                          "Clima Agora",
                          style: TextStyle(
                            fontSize: 28,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                Text("Largura: ${largura.toInt()} px"),
                Text("Dispositivo: $dispositivo"),

                const SizedBox(height: 10),

                Wrap(
                  spacing: 8,
                  children: const [
                    Chip(label: Text("Ensolarado")),
                    Chip(label: Text("Chuvoso")),
                    Chip(label: Text("Frio")),
                    Chip(label: Text("Quente")),
                    Chip(label: Text("Nublado")),
                    Chip(label: Text("Vento Forte")),
                    Chip(label: Text("Tempestade")),
                  ],
                ),

                const SizedBox(height: 10),

                if (dispositivo == "Tablet")
                  ElevatedButton(
                    onPressed: () {},
                    child: const Text("Ver previsão para 7 dias"),
                  ),

                const SizedBox(height: 10),

                if (dispositivo == "Desktop")
                  const Text(
                    "🌎 Dados climáticos atualizados em tempo real.",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),

                const SizedBox(height: 10),

                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: AreaCidades(
                    cidades: listaExibida,
                    colunas: colunas,
                  ),
                ),

                const SizedBox(height: 10),

                const PainelInformacoes(),
              ],
            ),
          ),
        );
      },
    );
  }
}