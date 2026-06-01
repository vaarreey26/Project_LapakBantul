import 'package:flutter/material.dart';
import 'detail_sppt_page.dart';
import 'detail2_sppt_page.dart';

class Pbb2Page extends StatelessWidget {
  const Pbb2Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff4f4f4),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          "PBB",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 🔍 SEARCH
            Container(
              height: 45,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  icon: Icon(Icons.search, color: Colors.grey),
                  hintText: "Masukkan NOP",
                  border: InputBorder.none,
                ),
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Detail2SpptPage(),
                        ),
                      );
                    },
                    child: const PbbCard(
                      tahun: "SPPT 2021",
                      njop: "035. Ngleng - Imogiri RT03/RW01",
                      harga: "200.000",
                      status: "Belum Lunas",
                      isLunas: false,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const DetailSpptPage(),
                        ),
                      );
                    },
                    child: const PbbCard(
                      tahun: "SPPT 2020",
                      njop: "035. Ngleng - Imogiri RT03/RW01",
                      harga: "376.000",
                      status: "Lunas",
                      isLunas: true,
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

class PbbCard extends StatelessWidget {
  final String tahun;
  final String njop;
  final String harga;
  final String status;
  final bool isLunas;

  const PbbCard({
    super.key,
    required this.tahun,
    required this.njop,
    required this.harga,
    required this.status,
    required this.isLunas,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // HEADER
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(tahun, style: const TextStyle(fontWeight: FontWeight.bold)),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: isLunas ? Colors.green : Colors.red,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  status,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // LOKASI
          Row(
            children: [
              const Icon(Icons.location_on, size: 16, color: Colors.grey),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  njop,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // NJOP + ICON + HARGA
          Row(
            children: [
              const Icon(Icons.attach_money, size: 16, color: Colors.black54),
              const SizedBox(width: 6),

              const Text(
                "NJOP Bumi dan Bangunan",
                style: TextStyle(fontSize: 13),
              ),

              const SizedBox(width: 12),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: Color(0xFF0E3A5D),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  harga,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // DETAIL
          const Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("Lihat Detail", style: TextStyle(color: Colors.grey)),
                SizedBox(width: 4),
                Icon(Icons.arrow_forward_ios, size: 12, color: Colors.grey),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
