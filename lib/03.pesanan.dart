import 'package:flutter/material.dart';
import '02.pesanan_kosong.dart';

class PesananPage extends StatelessWidget {
  const PesananPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const KerangkaPesanan(
      totalBiaya: 'Rp. 44000',
      tombolAktif: true,
      isi: Column(
        children: [
          ItemPesanan(emoji: '🍲', nama: 'Bakso Urat', harga: 'Rp. 18000'),
          ItemPesanan(emoji: '🍛', nama: 'Soto Betawi', harga: 'Rp. 22000'),
          ItemPesanan(emoji: '🥥', nama: 'Es Kelapa Muda', harga: 'Rp. 8000'),
        ],
      ),
    );
  }
}


class ItemPesanan extends StatelessWidget {
  final String emoji;
  final String nama;
  final String harga;

  const ItemPesanan({
    super.key,
    required this.emoji,
    required this.nama,
    required this.harga,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          // Gambar makanan
          Container(
            width: 70,
            height: 60,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xFFDDEEF2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(emoji, style: const TextStyle(fontSize: 34)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(nama),
                const SizedBox(height: 6),
                Text(harga,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          // Tombol jumlah: - 1 +
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              children: [
                Icon(Icons.remove, size: 16),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: Text('1'),
                ),
                Icon(Icons.add, size: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
