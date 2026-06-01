import 'package:flutter/material.dart';
import 'pbb_page.dart';
import 'pbb2_page.dart';

class LayananKelilingPage extends StatefulWidget {
  const LayananKelilingPage({super.key});

  @override
  State<LayananKelilingPage> createState() =>
      _LayananKelilingPageState();
}

class _LayananKelilingPageState
    extends State<LayananKelilingPage> {

  // INDEX TANGGAL AKTIF
  int selectedDateIndex = 0;

  // LIST TANGGAL
  final List<String> dates = [
    "21/01/2026",
    "22/01/2026",
    "23/01/2026",
    "24/01/2026",
    "25/01/2026",
    "26/01/2026",
    "27/01/2026",
    "28/01/2026",
    "29/01/2026",
    "30/01/2026",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,

      // ================= APP BAR =================
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,

        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: Colors.black,
          onPressed: () {
            Navigator.pop(context);
          },
        ),

        title: const Text(
          "Layanan Keliling",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),

        centerTitle: true,
      ),

      // ================= BODY =================
      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            // ================= TANGGAL =================
            SizedBox(
              height: 50,

              child: ListView.separated(
                scrollDirection: Axis.horizontal,

                itemCount: dates.length,

                separatorBuilder: (_, __) =>
                    const SizedBox(width: 10),

                itemBuilder: (context, index) {

                  final bool isActive =
                      selectedDateIndex == index;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedDateIndex = index;
                      });
                    },

                    child: AnimatedContainer(
                      duration: const Duration(
                        milliseconds: 250,
                      ),

                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                      ),

                      decoration: BoxDecoration(
                        color: isActive
                            ? const Color(0xFF0E3A5D)
                            : Colors.white,

                        borderRadius:
                            BorderRadius.circular(12),

                        border: Border.all(
                          color: isActive
                              ? const Color(0xFF0E3A5D)
                              : Colors.grey.shade300,
                        ),

                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 5,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),

                      child: Row(
                        children: [

                          // ICON KALENDER KUNING
                          const Icon(
                            Icons.calendar_today,
                            size: 16,
                            color: Colors.amber,
                          ),

                          const SizedBox(width: 8),

                          // TEXT TANGGAL
                          Text(
                            dates[index],

                            style: TextStyle(
                              color: isActive
                                  ? Colors.white
                                  : Colors.black,

                              fontWeight: FontWeight.w600,

                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 25),

            // ================= TEXT HARI =================
            Text(
              "Hari ini, ${dates[selectedDateIndex]}",
              style: const TextStyle(
                fontSize: 13,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 15),

            // ================= CARD 1 =================
            LayananCard(
              mobil: "Mobil 01",
              lokasi: "Mangir lor & Manager tengah, sendang",
              jam: "08:00 - 16:00",

              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const Pbb2Page(),
                  ),
                );
              },
            ),

            const SizedBox(height: 12),

            // ================= CARD 2 =================
            LayananCard(
              mobil: "Mobil 02",
              lokasi: "Mangir lor & Manager tengah, sendang",
              jam: "08:00 - 16:00",

              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const PbbPage(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ================= CARD =================
class LayananCard extends StatelessWidget {
  final String mobil;
  final String lokasi;
  final String jam;
  final VoidCallback onTap;

  const LayananCard({
    super.key,
    required this.mobil,
    required this.lokasi,
    required this.jam,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [

        // ================= CARD =================
        Container(
          padding: const EdgeInsets.all(14),

          decoration: BoxDecoration(
            color: Colors.white,

            borderRadius: BorderRadius.circular(14),

            border: Border.all(
              color: Colors.grey.shade300,
            ),

            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 5,
                offset: const Offset(0, 3),
              ),
            ],
          ),

          child: Row(
            mainAxisAlignment:
                MainAxisAlignment.spaceBetween,

            children: [

              // ================= KIRI =================
              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [

                    // MOBIL
                    Text(
                      mobil,

                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),

                    const SizedBox(height: 8),

                    // LOKASI
                    Row(
                      children: [

                        const Icon(
                          Icons.location_on_outlined,
                          size: 16,
                          color: Colors.grey,
                        ),

                        const SizedBox(width: 5),

                        Expanded(
                          child: Text(
                            lokasi,

                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // ================= PANAH =================
              Material(
                color: Colors.transparent,

                child: InkWell(
                  borderRadius:
                      BorderRadius.circular(30),

                  onTap: onTap,

                  child: Container(
                    padding: const EdgeInsets.all(8),

                    decoration: BoxDecoration(
                      color: const Color(0xFF0E3A5D)
                          .withOpacity(0.1),

                      borderRadius:
                          BorderRadius.circular(30),
                    ),

                    child: const Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: Color(0xFF0E3A5D),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        // ================= JAM =================
        Positioned(
          top: 10,
          right: 45,

          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 4,
            ),

            decoration: BoxDecoration(
              color: const Color(0xFF0E3A5D),

              borderRadius:
                  BorderRadius.circular(20),
            ),

            child: Text(
              jam,

              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
              ),
            ),
          ),
        ),
      ],
    );
  }
}