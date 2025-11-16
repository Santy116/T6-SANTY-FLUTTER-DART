// lib/Screens/detail_produk.dart
import 'package:flutter/material.dart';

class DetailProdukScreen extends StatelessWidget {
  final String nama;
  final String gambar;
  final String deskripsi;
  final String harga;
  final String kategori;
  final String stok;

  const DetailProdukScreen({
    Key? key,
    required this.nama,
    required this.gambar,
    required this.deskripsi,
    required this.harga,
    required this.kategori,
    required this.stok,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(nama),
        backgroundColor: const Color.fromARGB(255, 187, 213, 226),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.network(
                gambar,
                width: 300,
                height: 300,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.error, size: 50, color: Colors.red);
                },
              ),
            ),
            const SizedBox(height: 20),
            Text('Nama Produk', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(nama, style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 10),
            Text('Deskripsi', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(deskripsi, style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 10),
            Text('Harga', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(harga, style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 10),
            Text('Kategori', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(kategori, style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 10),
            Text(
              'Stok Tersedia',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(stok, style: Theme.of(context).textTheme.bodyLarge),
          ],
        ),
      ),
    );
  }
}
