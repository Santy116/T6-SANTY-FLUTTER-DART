// lib/widgets/gridview.dart
import 'package:flutter/material.dart';
import 'package:t6_santy/models/produk_model.dart';
import 'package:t6_santy/Screens/detail_produk.dart';

Widget buildGridview() {
  List<Produk> data = Produk.getProdukData();

  return GridView.builder(
    padding: const EdgeInsets.all(10),
    itemCount: data.length,
    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      crossAxisSpacing: 10,
      mainAxisSpacing: 5,
    ),
    itemBuilder: (context, index) {
      final item = data[index];
      return GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailProdukScreen(
                nama: item.nama,
                gambar: item.gambar,
                deskripsi: item.deskripsi,
                harga: item.harga,
                kategori: item.kategori,
                stok: item.stok,
              ),
            ),
          );
        },
        child: Card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Image.network(
                  item.gambar, // Gunakan property objek
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(Icons.error, size: 50, color: Colors.red);
                  },
                ),
              ),
              Text(item.nama, textAlign: TextAlign.center),
            ],
          ),
        ),
      );
    },
  );
}
