import 'package:flutter/material.dart';
import '../models/product.dart';

class CartScreen extends StatefulWidget {
  final List<Product> sepet;
  final void Function(int i) sil;

  const CartScreen({
    super.key,
    required this.sepet,
    required this.sil,
  });

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  double get toplam =>
      widget.sepet.fold(0, (t, p) => t + p.price);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Sepet")),
      body: widget.sepet.isEmpty
          ? const Center(child: Text("Sepet boş"))
          : Column(
        children: [
          Expanded(
            child: ListView.separated(
              itemCount: widget.sepet.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, i) {
                final p = widget.sepet[i];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    leading: Image.asset(
                      p.img,
                      width: 60,
                      height: 60,
                      fit: BoxFit.contain,
                    ),
                    title: Text(
                      p.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    subtitle: Text(
                      "${p.price.toStringAsFixed(2)} ₺",
                      style: const TextStyle(fontSize: 14),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        setState(() {
                          widget.sil(i);
                        });

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("${p.title} silindi")),
                        );
                      },
                    ),
                  ),
                );

              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Toplam",
                    style: TextStyle(fontWeight: FontWeight.w600)),
                Text("${toplam.toStringAsFixed(2)} ₺",
                    style: const TextStyle(fontWeight: FontWeight.w600)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
