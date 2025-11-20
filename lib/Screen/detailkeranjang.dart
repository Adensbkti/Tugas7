import 'package:flutter/material.dart';
import 'package:pertemuan7/Model/produk.dart';
import 'package:provider/provider.dart';

class HalamanKeranjang extends StatelessWidget {
  const HalamanKeranjang({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        title: const Text('Katalog Keranjang'),
        centerTitle: true,
      ),

      body: Consumer<Keranjang>(
        builder: (context, keranjang, child) {
          if (keranjang.item.isEmpty) {
            return const Center(
              child: Text(
                "Ewuh Nanaon",
                style: TextStyle(fontSize: 20),
              ),
            );
          }

          return ListView.builder(
            itemCount: keranjang.item.length,
            itemBuilder: (context, index) {
              final produk = keranjang.item[index];

              return Card(
                child: ListTile(
                  title: Text(produk.nama),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      keranjang.dellete(produk);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("${produk.nama} dihapus dari keranjang"),
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
