import 'package:flutter/material.dart';
import 'main.dart';

class BerhasilPage extends StatelessWidget {
  const BerhasilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFCFE6EC), kLatar],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Spacer(),
                // Ilustrasi struk + tanda centang
                const Center(
                  child: SizedBox(
                    width: 180,
                    height: 180,
                    child: Stack(
                      children: [
                        Icon(Icons.receipt_long,
                            size: 160, color: Color(0xFF9FCFDB)),
                        Positioned(
                          right: 0,
                          bottom: 10,
                          child: CircleAvatar(
                            radius: 34,
                            backgroundColor: kTeal,
                            child: Icon(Icons.check,
                                color: Colors.white, size: 40),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                const Text(
                  'Pembayaran',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                const Text(
                  'Berhasil',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: kTeal,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Total bayar : Rp 44000 (3 item)',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                ),
                const Spacer(),

                // Tombol Kembali -> balik ke beranda
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.popUntil(context, (route) => route.isFirst);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text('Kembali'),
                  ),
                ),
                const SizedBox(height: 12),


                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kTeal,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text('Lihat ringkasan order'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
