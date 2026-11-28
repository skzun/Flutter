import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: GaleriaPage()));
}

class Foto {
  const Foto(this.nome, this.credito, this.caminho);

  final String nome;
  final String credito;
  final String caminho;

  Widget imagem(BoxFit fit) {
    return Image.network(
      'https://upload.wikimedia.org/wikipedia/commons/thumb/$caminho',
      fit: fit,
      semanticLabel: nome,
      webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
      errorBuilder: (context, error, stackTrace) =>
          const Center(child: Icon(Icons.broken_image)),
    );
  }
}

const fotos = [
  Foto(
    'Montanhas da Suíça',
    'Gindegg / Wikimedia Commons (CC BY-SA 4.0)',
    '1/15/Fronalpstock_view.jpg/960px-Fronalpstock_view.jpg',
  ),
  Foto(
    'Rebanho de ovelhas',
    'Keith Weller / Wikimedia Commons (domínio público)',
    '2/2c/Flock_of_sheep.jpg/250px-Flock_of_sheep.jpg',
  ),
  Foto(
    'A Terra vista da Apollo 17',
    'NASA / Wikimedia Commons (domínio público)',
    '9/97/The_Earth_seen_from_Apollo_17.jpg/500px-The_Earth_seen_from_Apollo_17.jpg',
  ),
];

class GaleriaPage extends StatefulWidget {
  const GaleriaPage({super.key});

  @override
  State<GaleriaPage> createState() => _GaleriaPageState();
}

class _GaleriaPageState extends State<GaleriaPage> {
  final _aprovadas = <Foto>{};

  Future<void> _avaliar(Foto foto) async {
    final aprovou = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (context) => AvaliarPage(foto: foto)),
    );

    if (!mounted || aprovou == null) return;

    setState(() {
      if (aprovou) {
        _aprovadas.add(foto);
      } else {
        _aprovadas.remove(foto);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Galeria Wiki')),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 140,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: fotos.length,
        itemBuilder: (context, index) {
          final foto = fotos[index];
          return InkWell(
            onTap: () => _avaliar(foto),
            child: IgnorePointer(child: foto.imagem(BoxFit.cover)),
          );
        },
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: ElevatedButton(
            onPressed: () => Navigator.of(context).push<void>(
              MaterialPageRoute(
                builder: (context) => AprovadasPage(fotos: _aprovadas.toList()),
              ),
            ),
            child: Text('Ver aprovadas (${_aprovadas.length})'),
          ),
        ),
      ),
    );
  }
}

class AvaliarPage extends StatelessWidget {
  const AvaliarPage({super.key, required this.foto});

  final Foto foto;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Avaliar foto')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              SizedBox(
                width: 400,
                height: 280,
                child: foto.imagem(BoxFit.contain),
              ),
              const SizedBox(height: 8),
              Text(foto.nome, textAlign: TextAlign.center),
              Text(foto.credito, textAlign: TextAlign.center),
              const SizedBox(height: 16),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                runSpacing: 8,
                children: [
                  ElevatedButton.icon(
                    onPressed: () => Navigator.pop(context, true),
                    icon: const Icon(Icons.check, color: Colors.green),
                    label: const Text('Aprovar'),
                  ),
                  ElevatedButton.icon(
                    onPressed: () => Navigator.pop(context, false),
                    icon: const Icon(Icons.close, color: Colors.red),
                    label: const Text('Reprovar'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AprovadasPage extends StatelessWidget {
  const AprovadasPage({super.key, required this.fotos});

  final List<Foto> fotos;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Fotos aprovadas')),
      body: fotos.isEmpty
          ? const Center(child: Text('Nenhuma foto aprovada.'))
          : ListView.builder(
              itemCount: fotos.length,
              itemBuilder: (context, index) {
                final foto = fotos[index];
                return ListTile(
                  leading: SizedBox(
                    width: 64,
                    height: 48,
                    child: foto.imagem(BoxFit.cover),
                  ),
                  title: Text(foto.nome),
                );
              },
            ),
    );
  }
}
