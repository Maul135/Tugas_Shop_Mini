// MyShop Mini - main.dart
// Acuan soal: INF23531_soal_uts_33_16041.pdf
// Referensi soal tersimpan: fileciteturn0file0

/*
  Deskripsi singkat:
  - HomeScreen: menampilkan 3 kategori (Makanan, Minuman, Elektronik)
  - ProductListScreen: menampilkan produk sesuai kategori dalam Grid (2 kolom)
  - ProductDetailScreen: menampilkan ikon produk, nama, dan harga

  Widget utama yang digunakan dan fungsinya:
  - MaterialApp: root aplikasi, routing
  - Scaffold: layout dasar setiap screen (AppBar, body)
  - AppBar: judul layar
  - Column / Row: layout vertikal / horizontal
  - Card: kartu untuk kategori & produk
  - GridView.count: menampilkan grid produk
  - GestureDetector / InkWell: menangani onTap
  - Navigator.push: navigasi antar layar
  - Icon / Text: menampilkan ikon dan teks
  - Center: memusatkan konten
*/

import 'package:flutter/material.dart';

void main() {
  runApp(MyShopMiniApp());
}

class MyShopMiniApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyShop Mini',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0xFFD7C097), background: Color(0xFFE7DEAF)),
        scaffoldBackgroundColor: Color(0xFFE7DEAF),
        appBarTheme: AppBarTheme(backgroundColor: Color(0xFFD7C097)),
        useMaterial3: true,
      ),
      home: HomeScreen(),
    );
  }
}

// ===== Model sederhana =====
class Category {
  final String id;
  final String name;
  final IconData icon;

  Category({required this.id, required this.name, required this.icon});
}

class Product {
  final String id;
  final String name;
  final int price;
  final IconData icon;
  final String categoryId;

  Product({required this.id, required this.name, required this.price, required this.icon, required this.categoryId});
}

// ===== Sample data =====
final categories = <Category>[
  Category(id: 'makanan', name: 'Makanan', icon: Icons.fastfood),
  Category(id: 'minuman', name: 'Minuman', icon: Icons.local_cafe),
  Category(id: 'elektronik', name: 'Elektronik', icon: Icons.phone_android),
];

final products = <Product>[
  Product(id: 'p1', name: 'Nasi Goreng', price: 15000, icon: Icons.ramen_dining, categoryId: 'makanan'),
  Product(id: 'p2', name: 'Sate Ayam', price: 20000, icon: Icons.set_meal, categoryId: 'makanan'),
  Product(id: 'p3', name: 'Es Teh', price: 5000, icon: Icons.icecream, categoryId: 'minuman'),
  Product(id: 'p4', name: 'Kopi Latte', price: 12000, icon: Icons.local_cafe, categoryId: 'minuman'),
  Product(id: 'p5', name: 'Headphone', price: 250000, icon: Icons.headphones, categoryId: 'elektronik'),
  Product(id: 'p6', name: 'Smartphone', price: 2500000, icon: Icons.smartphone, categoryId: 'elektronik'),
];

// ===== HomeScreen =====
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('MyShop Mini')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Kategori', style: Theme.of(context).textTheme.titleLarge),
            SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: categories.map((cat) => Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6.0),
                  child: CategoryCard(category: cat, onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => ProductListScreen(category: cat)),
                    );
                  }),
                ),
              )).toList(),
            ),
            SizedBox(height: 20),
            Text('Rekomendasi', style: Theme.of(context).textTheme.titleMedium),
            SizedBox(height: 8),
            // Simple horizontal list for demo
            SizedBox(
              height: 120,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: products.length,
                separatorBuilder: (_, __) => SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final p = products[index];
                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => ProductDetailScreen(product: p)),
                      );
                    },
                    child: Card(
                      child: Container(
                        width: 140,
                        padding: EdgeInsets.all(8),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(p.icon, size: 36),
                            SizedBox(height: 8),
                            Text(p.name, textAlign: TextAlign.center),
                            SizedBox(height: 4),
                            Text('Rp ${p.price}', style: TextStyle(fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CategoryCard extends StatelessWidget {
  final Category category;
  final VoidCallback onTap;

  const CategoryCard({required this.category, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(category.icon, size: 32),
              SizedBox(height: 8),
              Text(category.name),
            ],
          ),
        ),
      ),
    );
  }
}

// ===== ProductListScreen =====
class ProductListScreen extends StatelessWidget {
  final Category category;

  const ProductListScreen({required this.category});

  @override
  Widget build(BuildContext context) {
    final list = products.where((p) => p.categoryId == category.id).toList();

    return Scaffold(
      appBar: AppBar(title: Text(category.name)),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(category.name, style: Theme.of(context).textTheme.titleLarge),
            SizedBox(height: 12),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                children: list.map((p) => ProductCard(product: p, onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => ProductDetailScreen(product: p)),
                  );
                })).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;

  const ProductCard({required this.product, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: Icon(product.icon, size: 48)),
              Spacer(),
              Text(product.name, style: TextStyle(fontWeight: FontWeight.w600)),
              SizedBox(height: 6),
              Text('Rp ${product.price}'),
            ],
          ),
        ),
      ),
    );
  }
}

// ===== ProductDetailScreen =====
class ProductDetailScreen extends StatelessWidget {
  final Product product;

  const ProductDetailScreen({required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(product.icon, size: 120),
            SizedBox(height: 16),
            // Deskripsi produk ditambahkan di sini
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Text(
                'Deskripsi: Produk ${product.name} adalah item berkualitas dengan harga terjangkau dan cocok untuk kebutuhan Anda.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
            ),
            SizedBox(height: 16),
            Text(product.name, style: Theme.of(context).textTheme.headlineSmall),
            SizedBox(height: 8),
            Text('Rp ${product.price}', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {
                // aksi tombol beli
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Produk berhasil dibeli!')),
                );
              },
              icon: Icon(Icons.shopping_cart),
              label: Text('Beli'),
            )
          ],
        ),
      ),
    );
  }
}
