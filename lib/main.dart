import 'package:flutter/material.dart';

void main() => runApp(const KosFinderMini());

class Kos {
  const Kos(this.nama, this.lokasi, this.harga);
  final String nama;
  final String lokasi;
  final int harga;
}

class KosFinderMini extends StatelessWidget {
  const KosFinderMini({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'KosFinder Mini',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
      home: const KosListPage(),
    );
  }
}

class KosListPage extends StatelessWidget {
  const KosListPage({super.key});

  static const daftar = [
    Kos('Kos Melati', 'Singaraja', 750000),
    Kos('Kos Kenanga', 'Sukasada', 650000),
    Kos('Kos Cempaka', 'Singaraja', 850000),
    Kos('Kos Anggrek', 'Buleleng', 700000),
    Kos('Kos Mawar', 'Singaraja', 950000),
    Kos('Kos Teratai', 'Sukasada', 600000),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('KosFinder Mini')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: daftar.length,
        itemBuilder: (context, index) {
          final kos = daftar[index];
          return Card(
            child: ListTile(
              title: Text(kos.nama),
              subtitle: Text('${kos.lokasi} • Rp${kos.harga}/bulan'),
            ),
          );
        },
      ),
    );
  }
}
