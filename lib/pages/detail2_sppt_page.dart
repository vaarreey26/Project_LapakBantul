import 'package:flutter/material.dart';

class Detail2SpptPage extends StatelessWidget {
  const Detail2SpptPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ================= APP BAR =================
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }
          },
        ),
        title: const Text(
          "Detail SPPT",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      // ================= BODY =================
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ===== NOP =====
              const Text(
                "No. NOP",
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
              const SizedBox(height: 4),
              const Text(
                "987654321",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),

              const SizedBox(height: 16),

              // ===== NAMA =====
              const Text(
                "AHMAD NABIL BAHROIN ROGER SUMATRA",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 6),

              // ===== ALAMAT =====
              RichText(
                text: const TextSpan(
                  style: TextStyle(color: Colors.black, fontSize: 14),
                  children: [
                    TextSpan(
                      text: "Alamat Lengkap WP : ",
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    TextSpan(
                      text:
                          "Kab Bantul, Kec. Sewon, DS.Ngireng-ireng, RT01/RW01",
                      style: TextStyle(fontWeight: FontWeight.normal),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),
              const Divider(),

              // ===== LOKASI =====
              buildSection("Lokasi", "DS.Ngireng-ireng, RT01/RW01"),

              const SizedBox(height: 12),

              // ===== STATUS =====
              const Text("Status", style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  "Belum Lunas",
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),

              const Divider(height: 30),

              // ===== DETAIL VERTIKAL =====
              buildItemVertical("Denda", "Rp 0"),
              buildItemVertical("NJOP Bumi", "Rp 300.000"),
              buildItemVertical("NJOP Bangunan", "Rp 0"),
              buildItemVertical("Luas Bumi", "120 m²"),
              buildItemVertical("Luas Bangunan", "90 m²"),

              const SizedBox(height: 20),

              // ===== TOTAL =====
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Column(
                  children: [
                    Text(
                      "Total Pajak Terutang",
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "Rp 1.250.000",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ===== BUTTON =====
              SizedBox(
                width: double.infinity,
                height: 45,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {},
                  child: const Text(
                    "Bayar Sekarang",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // ================= ITEM VERTIKAL =================
  static Widget buildItemVertical(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),

        Text(title, style: const TextStyle(color: Colors.grey, fontSize: 13)),

        const SizedBox(height: 4),

        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),

        const SizedBox(height: 12),

        Divider(color: Colors.grey.shade300, thickness: 1),
      ],
    );
  }

  // ================= SECTION =================
  static Widget buildSection(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(color: Colors.grey)),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
      ],
    );
  }
}
