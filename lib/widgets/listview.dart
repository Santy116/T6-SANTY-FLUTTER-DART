// lib/widgets/listview.dart
import 'package:flutter/material.dart';
// Ganti import ini:
// import 'package:p6/models/produk_model.dart';
// Menjadi:
import 'package:t6_santy/models/produk_model.dart';
// dan
// import 'package:p6/Screens/detail_produk.dart';
// Menjadi:
import 'package:t6_santy/Screens/detail_produk.dart';

Widget buildListView() {
  // Ganti cara ini:
  // Produk data = Produk();
  // Menjadi:
  List<Produk> data = Produk.getProdukData(); // Gunakan fungsi static
  return ListView.builder(
    itemCount: data.length, // Gunakan panjang list
    itemBuilder: (context, index) {
      final item = data[index]; // Ambil item dari list
      return Card(
        margin: EdgeInsets.all(10),
        child: ListTile(
          leading: Image.network(
            item.gambar, // Gunakan property objek
            width: 100,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return const Icon(Icons.error, size: 50, color: Colors.red);
            },
          ),
          title: Text(item.nama), // Gunakan property objek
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
        ),
      );
    },
  );
}
