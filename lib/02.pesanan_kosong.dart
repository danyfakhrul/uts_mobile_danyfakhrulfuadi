import 'package:flutter/material.dart';
import 'main.dart';
import '04_pembayaran_berhasil.dart';

class PesananKosongPage extends StatelessWidget {
  const PesananKosongPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const KerangkaPesanan(
      totalBiaya: 'Rp.0',
      tombolAktif: false,
      isi: Padding(
        padding: EdgeInsets.symmetric(vertical: 40),
        child: Column(
          children: [
            Icon(Icons.shopping_basket_outlined,
                size: 140, color: Color(0xFFBFE3EC)),
            SizedBox(height: 16),
            Text(
              'Keranjang masih kosong',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 6),
            Text(
              'Yuk, tambahkan makanan atau minuman favoritmu!',
              style: TextStyle(color: Colors.white70, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}


class KerangkaPesanan extends StatelessWidget {
  final Widget isi;
  final String totalBiaya;
  final bool tombolAktif;

  const KerangkaPesanan({
    super.key,
    required this.isi,
    required this.totalBiaya,
    required this.tombolAktif,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [

          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: kTeal,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 30),
                child: Column(
                  children: [
                    // Judul + tombol kembali
                    Row(
                      children: [
                        InkWell(
                          onTap: () => Navigator.pop(context),
                          child: const CircleAvatar(
                            radius: 20,
                            backgroundColor: Colors.white,
                            child: Icon(Icons.arrow_back, color: Colors.black),
                          ),
                        ),
                        const Expanded(
                          child: Text(
                            'Pesanan',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white, fontSize: 18),
                          ),
                        ),
                        const SizedBox(width: 40), // agar judul tetap di tengah
                      ],
                    ),
                    const SizedBox(height: 24),
                    isi,
                  ],
                ),
              ),
            ),
          ),

          // --- Total biaya ---
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 30, 24, 0),
            child: Row(
              children: [
                const Text('Total Biaya',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                const Spacer(),
                Text(totalBiaya,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          const Spacer(),

          // --- Tombol bayar ---
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: tombolAktif
                      ? () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const BerhasilPage(),
                      ),
                    );
                  }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kTeal,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: kTealMuda,
                    disabledForegroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text('Bayar Sekarang'),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
