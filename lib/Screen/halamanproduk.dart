import 'package:flutter/material.dart';
import 'package:pertemuan7/Model/produk.dart';
import 'package:pertemuan7/Screen/detailkeranjang.dart';
import 'package:provider/provider.dart';

class HalamanProduk extends StatelessWidget {
  const HalamanProduk({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<Keranjang>().p;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        title: Text('Katalog hui hui an'),
        centerTitle: true,
        actions: [
          Consumer<Keranjang>(
            builder: (context, value, child) {
              return Badge(
                label: Text('${value.total}'),
                isLabelVisible: value.total > 0,
                child: 
                IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => HalamanKeranjang()),
              );
            },
            icon: Icon(Icons.shopping_cart),
          ),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: p.length,
        itemBuilder: (context, index) {
          final item = p[index];
          return Card(
            child: ListTile(
              title: Text(item.nama),
              trailing: IconButton(
                onPressed: () {
                  Provider.of<Keranjang>(context, listen: false).add(item);
                },
                icon: Icon(Icons.add_shopping_cart),
              ),
            ),
          );
        },
      ),
    );
  }
}
