import 'package:flutter/material.dart';
import '../widgets/menu_popup.dart';

class CompanyProfilePage extends StatelessWidget {
  const CompanyProfilePage({super.key});

  // Header gradient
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

          // Tentang Kami
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Gambar Tentang Kami
                Stack(
                  children: [
                    Image.asset(
                      'images/dresden2.jpg',
                      height: 180,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                    Container(
                      height: 180,
                      color: Colors.black.withOpacity(0.4),
                    ),
                    const Positioned(
                      left: 16,
                      bottom: 16,
                      child: Text(
                        'Tentang Kami',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                // PROFIL
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'PROFIL',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Didirikan pada tahun 2018, ini membuktikan bahwa INAKLUG merupakan konsultan pendidikan internasional yang berpengalaman, terpercaya dan juga memiliki jaringan lembaga tinggi untuk melayani para anak-anak muda Indonesia untuk menuntut ilmu di berbagai negara maju dunia.',
                        textAlign: TextAlign.justify,
                        style: TextStyle(fontSize: 13.5, height: 1.5),
                      ),
                      const SizedBox(height: 12),
                      Image.asset(
                        'images/visi.png',
                        fit: BoxFit.cover,
                      ),
                    ],
                  ),
                ),

                // VISI
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Visi',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Membangun Sumber Daya Indonesia yang mempunyai daya saing tinggi, tangguh secara internasional untuk menghadapi persaingan di era globalisasi serta membangun karakter pemimpin Indonesia masa depan yang tangguh, mandiri, dan profesional.',
                        textAlign: TextAlign.justify,
                        style: TextStyle(fontSize: 13.5, height: 1.5),
                      ),
                      const SizedBox(height: 12),
                      Image.asset(
                        'images/misi.png',
                        fit: BoxFit.cover,
                      ),
                    ],
                  ),
                ),

                // MISI
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Misi',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Membangun Sumber Daya Indonesia yang mempunyai daya saing tinggi, tangguh secara internasional untuk menghadapi persaingan di era globalisasi serta membangun karakter pemimpin Indonesia masa depan yang tangguh, mandiri, dan profesional.',
                        textAlign: TextAlign.justify,
                        style: TextStyle(fontSize: 13.5, height: 1.5),
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Layanan Kami
                Center(
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.grey),
                      shape: const StadiumBorder(),
                    ),
                    child: const Padding(
                      padding:
                      EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                      child: Text('Layanan Kami'),
                    ),
                  ),
                ),

                const SizedBox(height: 90),

                // Hubungi Kami
                Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        'Hubungi Kami',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 12),
                      Text(
                        'Kantor Pusat\nMULA BY GALERIA JAKARTA, CILANDAK TOWN SQUARE, LT. BASEMENT\nPhone: 085267654052',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 13.5, height: 1.5),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 8),

                // Lokasi & Kirim Pesan
                Padding(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4),
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        height: 45,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          gradient: const LinearGradient(
                            colors: [Color(0xFF6A11CB), Color(0xFF2F80ED)],
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                          ),
                        ),
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          child: const Text(
                            'LOKASI KAMI',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          side: const BorderSide(color: Colors.grey),
                          minimumSize: const Size(double.infinity, 45),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: const Text(
                          'KIRIM PESAN',
                          style: TextStyle(
                            color: Color(0xFF7B3FC8),
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Footer
                Container(
                  width: double.infinity,
                  padding:
                  const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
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
              ],
            ),
          ),
        ],
      ),
    );
  }
}
