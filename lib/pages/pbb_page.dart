import 'package:flutter/material.dart';
import 'pbb2_page.dart';

class PbbPage extends StatefulWidget {
  const PbbPage({super.key});

  @override
  State<PbbPage> createState() => _PbbPageState();
}

class _PbbPageState extends State<PbbPage> {

  // CONTROLLER INPUT
  final TextEditingController nopController =
      TextEditingController();

  // FUNCTION PINDAH HALAMAN
  void goToPbb2Page() {

    // AMBIL INPUT
    String nop = nopController.text.trim();

    // JIKA INPUT TIDAK KOSONG
    if (nop.isNotEmpty) {

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const Pbb2Page(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),

      // ================= APP BAR =================
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: true,

        iconTheme: const IconThemeData(
          color: Colors.black,
        ),

        title: const Text(
          'PBB',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // ================= BODY =================
      body: SafeArea(
        child: Column(
          children: [

            const SizedBox(height: 12),

            // ================= SEARCH =================
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
              ),

              child: Container(
                height: 50,

                decoration: BoxDecoration(
                  color: const Color(0xFFEDEDED),

                  borderRadius:
                      BorderRadius.circular(10),

                  border: Border.all(
                    color: Colors.grey.shade400,
                  ),
                ),

                child: TextField(
                  controller: nopController,

                  keyboardType: TextInputType.number,

                  textInputAction:
                      TextInputAction.search,

                  // ENTER KEYBOARD
                  onSubmitted: (value) {
                    goToPbb2Page();
                  },

                  decoration: const InputDecoration(
                    hintText: 'Masukkan NOP...',

                    prefixIcon: Icon(
                      Icons.search,
                      size: 20,
                    ),

                    border: InputBorder.none,
                  ),
                ),
              ),
            ),

            // ================= CONTENT =================
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,

                  children: [

                    // ICON
                    SizedBox(
                      width: 70,
                      height: 70,

                      child: Stack(
                        alignment: Alignment.center,

                        children: [

                          Icon(
                            Icons.description_outlined,
                            size: 55,
                            color: const Color(0xFF2F5D9F),
                          ),

                          Positioned(
                            bottom: 0,
                            right: 0,

                            child: Icon(
                              Icons.search,
                              size: 24,
                              color: const Color(0xFF2F5D9F),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    // TEXT
                    const Column(
                      children: [

                        Text(
                          'Masukkan NOP untuk melihat',

                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.black54,
                          ),
                        ),

                        Text(
                          'rincian pajak',

                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}