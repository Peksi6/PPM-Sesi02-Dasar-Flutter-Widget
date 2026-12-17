import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

// Format harga rupiah
String rupiah(int value) {
  return 'Rp${value.toString().replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+(?!\d))'), (match) => '${match[1]}.')}';
}

// Widget utama aplikasi
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PPM Sesi 2',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF18120E),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFF97316),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

// Halaman utama
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF9A3412),
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'PPM Sesi 2 - Dimas Budi Santoso (20240040002)',
          style: TextStyle(fontSize: 14),
          maxLines: 2,
        ),
      ),
      body: const SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ProfileCard(),
              SizedBox(height: 16),
              PromoBanner(),
              SizedBox(height: 16),
              ProductCard(),
            ],
          ),
        ),
      ),
    );
  }
}

// Kartu profil menggunakan StatelessWidget
class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF30231B),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const CircleAvatar(
              radius: 32,
              backgroundColor: Color(0xFF9A3412),
              child: Icon(Icons.person, size: 40, color: Color(0xFFFED7AA)),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Dimas Budi Santoso',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                  const Text('NIM: 20240040002'),
                  const Text('Prodi: Teknik Informatika'),
                  const SizedBox(height: 8),

                  // Lima ikon bintang
                  Row(
                    children: List.generate(
                      5,
                      (index) =>
                          const Icon(Icons.star, color: Colors.amber, size: 22),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Banner promo menggunakan Stack dan Positioned
class PromoBanner extends StatelessWidget {
  const PromoBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 110,
      decoration: BoxDecoration(
        color: const Color(0xFFC2410C),
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Stack(
        children: [
          Positioned(
            right: 12,
            top: 15,
            child: Icon(
              Icons.card_giftcard,
              size: 75,
              color: Color(0xFFFDBA74),
            ),
          ),
          Positioned(
            left: 16,
            right: 95,
            top: 22,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'PROMO SPESIAL',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Temukan produk pilihanmu!',
                  style: TextStyle(color: Color(0xFFFED7AA)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Kartu produk menggunakan StatefulWidget
class ProductCard extends StatefulWidget {
  const ProductCard({super.key});

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  bool isFavorite = false;
  int likes = 0;
  int quantity = 1;

  final int price = 150000;

  // Mengubah status Favorite
  void toggleFavorite() {
    setState(() {
      isFavorite = !isFavorite;

      if (isFavorite) {
        likes++;
      } else {
        likes--;
      }
    });
  }

  // Menambah jumlah produk
  void incrementQuantity() {
    setState(() {
      quantity++;
    });
  }

  // Mengurangi jumlah produk
  void decrementQuantity() {
    if (quantity > 1) {
      setState(() {
        quantity--;
      });
    }
  }

  // Menampilkan SnackBar
  void addToCart() {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '$quantity Headphone Wireless berhasil '
          'ditambahkan ke keranjang! '
          'Total: ${rupiah(price * quantity)}',

          // Perbaikan warna teks SnackBar
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        backgroundColor: const Color(0xFF9A3412),

        // Durasi notifikasi diperpanjang
        duration: const Duration(seconds: 5),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    int totalPrice = price * quantity;

    return Card(
      color: const Color(0xFF30231B),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Placeholder gambar produk
            Container(
              height: 150,
              decoration: BoxDecoration(
                color: const Color(0xFF473025),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.headphones,
                size: 100,
                color: Color(0xFFF97316),
              ),
            ),

            const SizedBox(height: 16),

            // Informasi produk dan Favorite
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Headphone Wireless',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text(
                        'Kategori: Elektronik',
                        style: TextStyle(color: Color(0xFFFDBA74)),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        rupiah(price),
                        style: const TextStyle(
                          fontSize: 18,
                          color: Color(0xFFF97316),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                // Tombol Favorite
                Column(
                  children: [
                    IconButton(
                      onPressed: toggleFavorite,
                      icon: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: isFavorite ? Colors.redAccent : Colors.white,
                        size: 30,
                      ),
                    ),
                    Text('$likes Like'),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 12),
            const Divider(),

            // Tombol minus dan plus
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Jumlah', style: TextStyle(fontSize: 16)),
                Row(
                  children: [
                    // Tombol minus
                    IconButton(
                      onPressed: quantity > 1 ? decrementQuantity : null,
                      icon: const Icon(Icons.remove_circle),
                      color: const Color(0xFFF97316),
                    ),

                    // Jumlah produk
                    Text(
                      '$quantity',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    // Tombol plus
                    IconButton(
                      onPressed: incrementQuantity,
                      icon: const Icon(Icons.add_circle),
                      color: const Color(0xFFF97316),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Total harga
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Total Harga', style: TextStyle(fontSize: 16)),
                Text(
                  rupiah(totalPrice),
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFFDBA74),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Tombol tambah ke keranjang
            ElevatedButton.icon(
              onPressed: addToCart,
              icon: const Icon(Icons.shopping_cart),
              label: const Text('Tambah ke Keranjang'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFEA580C),
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 48),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
