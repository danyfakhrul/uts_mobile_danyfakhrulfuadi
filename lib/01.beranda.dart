import 'package:flutter/material.dart';
import 'main.dart';
import '02.pesanan_kosong.dart';
import '03.pesanan.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [

            Row(
              children: [
                const CircleAvatar(
                  radius: 22,
                  backgroundColor: Color(0xFFCFE6EC),
                  child: Icon(Icons.person, color: kTeal, size: 28),
                ),
                const Spacer(),
                tombolBulat(Icons.notifications_none),
                const SizedBox(width: 10),
                tombolBulat(Icons.search),
              ],
            ),
            const SizedBox(height: 20),

            // --- Banner warung ---
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: kTeal,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Warung  \nPemuda kalcer',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const PesananKosongPage(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            minimumSize: const Size(0, 32),
                          ),
                          child: const Text(
                            'Book Now',
                            style: TextStyle(
                                fontSize: 12, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Icon(Icons.storefront, color: Colors.white, size: 90),
                ],
              ),
            ),
            const SizedBox(height: 10),

            // --- Titik indikator banner ---
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 20,
                  height: 4,
                  decoration: BoxDecoration(
                    color: kTeal,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 4),
                titikAbu(),
                const SizedBox(width: 4),
                titikAbu(),
              ],
            ),
            const SizedBox(height: 20),

            // --- Judul daftar ---
            const Row(
              children: [
                Text(
                  'Menu Tersedia',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Spacer(),
                Text('See All', style: TextStyle(color: kAbu, fontSize: 12)),
              ],
            ),
            const SizedBox(height: 12),

            // --- Daftar makanan ---
            const KartuMenu(
              emoji: '🍲',
              nama: 'Bakso Urat',
              harga: 'Rp. 18000',
              rating: '4.8',
              keterangan: 'Terjual 120 porsi',
            ),
            const KartuMenu(
              emoji: '🍛',
              nama: 'Soto Betawi',
              harga: 'Rp. 22000',
              rating: '4.8',
              keterangan: 'Terjual 95 porsi',
            ),
            const KartuMenu(
              emoji: '🥥',
              nama: 'Es Kelapa Muda',
              harga: 'Rp. 8000',
              rating: '4.8',
              keterangan: 'Terjual 80 porsi',
            ),
          ],
        ),
      ),
    );
  }


  Widget tombolBulat(IconData ikon) {
    return Container(
      width: 42,
      height: 42,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: Icon(ikon, size: 22),
    );
  }

  Widget titikAbu() {
    return Container(
      width: 6,
      height: 4,
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }
}


class KartuMenu extends StatelessWidget {
  final String emoji;
  final String nama;
  final String harga;
  final String rating;
  final String keterangan;

  const KartuMenu({
    super.key,
    required this.emoji,
    required this.nama,
    required this.harga,
    required this.rating,
    required this.keterangan,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: const Color(0xFFDDEEF2),
                child: Text(emoji, style: const TextStyle(fontSize: 24)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      nama,
                      style: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 2),
                    Text(harga,
                        style: const TextStyle(color: kAbu, fontSize: 12)),
                  ],
                ),
              ),
              const Icon(Icons.more_vert),
            ],
          ),
          const Divider(height: 24),
          Row(
            children: [
              const Icon(Icons.star, color: Colors.amber, size: 18),
              const SizedBox(width: 4),
              Text(rating,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(width: 10),
              Text(keterangan,
                  style: const TextStyle(color: kAbu, fontSize: 12)),
              const Spacer(),
              // Tombol keranjang -> buka halaman pesanan
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const PesananPage(),
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.add_shopping_cart, size: 18),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
