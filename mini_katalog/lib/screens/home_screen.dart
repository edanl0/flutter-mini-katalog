import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import 'cart_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int sepetAdet = 0;

  List<Product> sepet = [];

  List<Product> urunler = [];
  List<Product> filtreliUrunler = [];

  bool yukleniyor = true;

  @override
  void initState() {
    super.initState();
    verileriYukle();
  }

  Future<void> verileriYukle() async {
    final jsonString =
    await rootBundle.loadString('assets/products.json');
    final List<dynamic> jsonData = jsonDecode(jsonString);

    final liste = jsonData
        .map((e) => Product.fromJson(e as Map<String, dynamic>))
        .toList();

    setState(() {
      urunler = liste;
      filtreliUrunler = liste;
      yukleniyor = false;
    });
  }


  void ara(String kelime) {
    final sonuc = urunler
        .where((u) =>
        u.title.toLowerCase().contains(kelime.toLowerCase()))
        .toList();

    setState(() {
      filtreliUrunler = sonuc;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mini Katalog"),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CartScreen(
                    sepet: sepet,
                    sil: (i) => sepet.removeAt(i),
                  ),
                ),
              );

              setState(() {}); // geri dönünce sepet sayısını güncelle
            },


          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Center(
              child: Text("Sepet: ${sepet.length}"),
            ),
          ),
        ],

      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              onChanged: ara,
              decoration: const InputDecoration(
                hintText: "Ürün ara...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Expanded(
            child: yukleniyor
                ? const Center(child: CircularProgressIndicator())
                : filtreliUrunler.isEmpty
                ? const Center(
              child: Text(
                "Sonuç bulunamadı",
                style: TextStyle(fontSize: 16),
              ),
            )
                : Padding(
              padding:
              const EdgeInsets.symmetric(horizontal: 12),
              child: GridView.builder(
                itemCount: filtreliUrunler.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.65,
                ),

                itemBuilder: (context, i) {
                  final p = filtreliUrunler[i];

                  return ProductCard(
                    p: p,
                    onTap: () async {
                      final sonuc = await Navigator.pushNamed(
                        context,
                        '/detail',
                        arguments: p,
                      );

                      if (sonuc is Product) {
                        setState(() {
                          sepet.add(sonuc);
                        });

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("${sonuc.title} sepete eklendi")),
                        );
                      }
                    },

                  );
                },
              ),
            ),
          ),

        ],
      ),
    );
  }
}

