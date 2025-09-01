import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/product.dart';

class ProductEditScreen extends StatefulWidget {
  final Product product;
  const ProductEditScreen({super.key, required this.product});

  @override
  State<ProductEditScreen> createState() => _ProductEditScreenState();
}

class _ProductEditScreenState extends State<ProductEditScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController nameController;
  late TextEditingController priceController;
  late TextEditingController stockController;
  late TextEditingController imageController;
  bool isLoading = false;
  String previewImage = "";

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.product.name);
    priceController = TextEditingController(
      text: widget.product.price.toString(),
    );
    stockController = TextEditingController(
      text: widget.product.stock.toString(),
    );
    imageController = TextEditingController(text: widget.product.image);
    previewImage = widget.product.image;
  }

  Future<void> updateProduct() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => isLoading = true);

    final res = await ApiService.updateProduct(
      id: widget.product.id,
      name: nameController.text,
      price: double.tryParse(priceController.text) ?? 0,
      stock: int.tryParse(stockController.text) ?? 0,
      imageUrl:
          imageController.text.trim().isNotEmpty
              ? imageController.text.trim()
              : null,
    );

    setState(() => isLoading = false);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(res['message'] ?? '')));

    if (res['status'] == true) {
      Navigator.pop(context, true);
    }
  }

  void refreshPreview() {
    setState(() {
      previewImage = imageController.text.trim();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Produk"),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFFFE0B2), Color(0xFFFFCC80)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Nama Produk
              TextFormField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: "Nama Produk",
                  prefixIcon: const Icon(Icons.add_shopping_cart),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (value) => value!.isEmpty ? "Wajib diisi" : null,
              ),
              const SizedBox(height: 16),

              // Harga Produk
              TextFormField(
                controller: priceController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Harga Produk",
                  prefixIcon: const Icon(Icons.credit_card),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (value) => value!.isEmpty ? "Wajib diisi" : null,
              ),
              const SizedBox(height: 16),

              // Stock Produk
              TextFormField(
                controller: stockController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Stock Produk",
                  prefixIcon: const Icon(Icons.storage),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (value) => value!.isEmpty ? "Wajib diisi" : null,
              ),
              const SizedBox(height: 16),

              // Link Gambar + Tombol Cek
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: imageController,
                      decoration: InputDecoration(
                        labelText: "Link Gambar",
                        prefixIcon: const Icon(Icons.link),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      keyboardType: TextInputType.url,
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(Icons.visibility, color: Colors.brown),
                    tooltip: "Cek Gambar",
                    onPressed: refreshPreview,
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Preview Gambar
              Center(
                child:
                    previewImage.isEmpty
                        ? Container(
                          height: 150,
                          width: 150,
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.brown, width: 1),
                          ),
                          child: const Icon(
                            Icons.image,
                            size: 80,
                            color: Colors.grey,
                          ),
                        )
                        : ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.network(
                            previewImage,
                            height: 150,
                            width: 150,
                            fit: BoxFit.cover,
                            errorBuilder:
                                (ctx, error, stack) => Container(
                                  height: 150,
                                  width: 150,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: Colors.grey[300],
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: Colors.brown,
                                      width: 1,
                                    ),
                                  ),
                                  child: const Icon(
                                    Icons.broken_image,
                                    size: 60,
                                    color: Colors.red,
                                  ),
                                ),
                          ),
                        ),
              ),
              const SizedBox(height: 24),

              // Tombol Update
              ElevatedButton(
                onPressed: isLoading ? null : updateProduct,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child:
                    isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                          "Update Produk",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
