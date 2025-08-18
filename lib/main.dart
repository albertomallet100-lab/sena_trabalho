import 'package:flutter/material.dart';

void main() {
  runApp(const MeuAppLista());
}

class MeuAppLista extends StatelessWidget {
  const MeuAppLista({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(title: 'Navegação com Lista', home: TelaDeLogin());
  }
}



class TelaDeLogin extends StatelessWidget {
  const TelaDeLogin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Center(
        child: ElevatedButton(
          child: const Text('Entrar'),
          onPressed: () {
            Navigator.pushReplacement<void, void>(
              context,
              MaterialPageRoute<void>(
                builder: (BuildContext context) => const TelaDeLista(),
              ),
            );
          },
        ),
      ),
    );
  }
}

class TelaDeLista extends StatelessWidget {
  const TelaDeLista({super.key});

  // Nossa fonte de dados. Em um app real, isso poderia vir de uma API.
  final List<String> topicos = const <String>[
    'Widgets Básicos',
    'Gerência de Estado',
    'Navegação',
    'Consumo de API',
    'Testes',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tópicos de Estudo')),
      body: ListView.builder(
        itemCount: topicos.length,
        itemBuilder: (BuildContext context, int index) {
          final String topico = topicos[index];

          return ListTile(
            title: Text(topico),
            leading: const Icon(Icons.school),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push<void>(
                context,
                MaterialPageRoute<void>(
                  builder: (BuildContext context) =>
                      TelaDeDetalhes(nomeDoTopico: topico),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class TelaDeDetalhes extends StatelessWidget {
  final String nomeDoTopico;

  const TelaDeDetalhes({super.key, required this.nomeDoTopico});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(nomeDoTopico)),
      body: Center(
        child: Text(
          'Detalhes sobre: $nomeDoTopico',
          style: const TextStyle(fontSize: 22),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}