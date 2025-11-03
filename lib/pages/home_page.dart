import 'package:flutter/material.dart';
import '../widgets/menu_popup.dart';

class HomePage extends StatelessWidget {
  final double horizontalPadding = 16.0;

  const HomePage({super.key});

  // AppBar dengan logo dan tombol menu
  Widget _buildGradientAppBarContent(BuildContext context) {
    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8.0, right: 12.0),
          child: Image.asset('images/logo.png', width: 42, height: 42),
        ),
        const Expanded(
          child: Text(
            'Inaklug',
            style: TextStyle(
              color: Colors.white,
              fontSize: 19,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.3,
            ),
          ),
        ),
        IconButton(
          icon: const Icon(Icons.menu, color: Colors.white),
          onPressed: () {
            MenuPopup.show(context);
          },
        ),
      ],
    );
  }

  // Kartu layanan persegi
  Widget serviceCard(BuildContext context, String image, String label) {
    final double cardWidth =
        MediaQuery.of(context).size.width - (horizontalPadding * 2);
    return Container(
      width: cardWidth,
      height: cardWidth,
      margin: const EdgeInsets.symmetric(vertical: 10.0),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(image),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color(0xFF6A11CB).withOpacity(0.6),
              const Color(0xFF6A11CB).withOpacity(0.4),
              Colors.transparent,
            ],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            stops: const [0.0, 0.5, 1.0],
          ),
        ),
        child: Align(
          alignment: Alignment.bottomLeft,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.3,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Artikel persegi panjang
  Widget articleTile(BuildContext context, String image, String title) {
    final double fullWidth =
        MediaQuery.of(context).size.width - (horizontalPadding * 2);
    final double articleWidth = fullWidth;
    final double articleHeight = articleWidth * 3 / 4;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: articleWidth,
          height: articleHeight,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(image),
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: articleWidth,
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 13.5,
              color: Colors.black87,
              height: 1.4,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // FIXED GRADIENT APPBAR
          SliverAppBar(
            pinned: true,
            expandedHeight: 120,
            backgroundColor: Colors.transparent,
            flexibleSpace: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xCC2F80ED), // biru semi-transparan
                    Color(0xCC6A11CB), // ungu semi-transparan
                  ],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
              ),
              child: FlexibleSpaceBar(
                titlePadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                title: Builder(
                  builder: (context) => _buildGradientAppBarContent(context),
                ),
              ),
            ),
          ),

          // Konten utama
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: horizontalPadding,
                    vertical: 12,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset(
                        'images/university.png',
                        height: 160,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                      const SizedBox(height: 12),

                      const Center(
                        child: Text(
                          'Tentang Kami',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'INAKLUG adalah Konsultan Pendidikan Internasional di Indonesia yang sudah memberangkatkan lebih dari 3000 mahasiswa Indonesia yang ingin studi ke luar negeri.',
                        textAlign: TextAlign.justify,
                        style: TextStyle(fontSize: 13.5, height: 1.5),
                      ),
                      const SizedBox(height: 18),

                      const Center(
                        child: Text(
                          'Layanan Kami',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          serviceCard(context, 'images/studi_s1.png',
                              'Studi S1 Bachelor'),
                          serviceCard(context, 'images/studi_s2.png',
                              'Studi S2 Master'),
                          serviceCard(context, 'images/caregiver.jpg',
                              'Perawat/Caregiver'),
                          serviceCard(context, 'images/kursus_bahasa2.png',
                              'Kursus Bahasa Asing'),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // MULAI KONSULTASI
                      Center(
                        child: Container(
                          width: 250,
                          height: 250,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            gradient: const LinearGradient(
                              colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                'GRATIS\nKONSELING\nSTUDI DI LUAR NEGERI',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16,
                                  height: 1.3,
                                ),
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                'Konsultasi seputar\nKuliah/bekerja di luar negeri',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 13.5,
                                  height: 1.4,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Center(
                                child: OutlinedButton(
                                  onPressed: () {},
                                  style: OutlinedButton.styleFrom(
                                    backgroundColor: Colors.transparent,
                                    side:
                                    const BorderSide(color: Colors.white),
                                    shape: const StadiumBorder(),
                                    foregroundColor: Colors.white,
                                  ),
                                  child: const Text(
                                    'Mulai Konsultasi  ⌄',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 13.5,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      const Center(
                        child: Text(
                          'Artikel Terbaru',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          articleTile(context, 'images/artikel1.jpg',
                              'Belajar Bahasa Jerman melalui Goethe Institute'),
                          const SizedBox(height: 16),
                          articleTile(context, 'images/artikel2.jpg',
                              'Jerman targetkan pariwisata pada tahun 2022 meningkat pada kuartal I'),
                        ],
                      ),

                      const SizedBox(height: 20),
                      Center(
                        child: OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            shape: const StadiumBorder(),
                            side: const BorderSide(color: Colors.black54),
                          ),
                          child: const Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 16.0, vertical: 8.0),
                            child: Text(
                              'ARTIKEL LAINNYA',
                              style: TextStyle(fontSize: 13.5),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 90),

                      const Center(
                        child: Text(
                          'Hubungi Kami',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Center(
                        child: Text(
                          'Kantor Pusat\nMULA BY GALERIA JAKARTA, CILANDAK TOWN SQUARE, LT. BASEMENT\nPhone: 085267654052',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 13.5, height: 1.5),
                        ),
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),

                // ✅ FOOTER FULL WIDTH
                Container(
                  width: double.infinity,
                  padding:
                  const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF2F80ED), Color(0xFF6A11CB)],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                  ),
                  child: const Center(
                    child: Text(
                      'Copyright 2022 - Inaklug Indonesia\nHak Cipta dilindungi Undang-undang',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),

                const SizedBox(height: 0),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
