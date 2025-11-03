import 'package:flutter/material.dart';
import '../pages/home_page.dart';
import '../pages/company_profile_page.dart';

class MenuPopup {
  static void show(BuildContext context) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: '',
      barrierColor: Colors.black.withOpacity(0.2),
      transitionDuration: const Duration(milliseconds: 250),
      pageBuilder: (context, anim1, anim2) {
        return const SizedBox.shrink();
      },
      transitionBuilder: (context, anim1, anim2, child) {
        final height = MediaQuery.of(context).size.height;

        return Stack(
          children: [
            // Tutup popup jika klik di luar
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(color: Colors.black.withOpacity(0.2)),
            ),

            // Popup putih
            Transform.translate(
              offset: Offset(0, (-1 + anim1.value) * height * 0.33),
              child: Align(
                alignment: Alignment.topCenter,
                child: Material(
                  color: Colors.transparent,
                  child: Container(
                    width: double.infinity,
                    height: height * 0.33, // sepertiga layar
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(12),
                        bottomRight: Radius.circular(12),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(top: 40, left: 20, right: 10),
                      child: SingleChildScrollView( // supaya tidak overflow
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Header: Logo + tombol close
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Image.asset(
                                  'images/logo.png',
                                  width: 48,
                                  height: 48,
                                ),
                                IconButton(
                                  icon: const Icon(Icons.close, size: 28),
                                  onPressed: () => Navigator.pop(context),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),

                            // Menu
                            _MenuText(
                              'HOME',
                              onTap: () {
                                Navigator.pop(context);
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const HomePage()),
                                );
                              },
                            ),
                            _MenuText(
                              'TENTANG KAMI',
                              onTap: () {
                                Navigator.pop(context);
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) =>
                                      const CompanyProfilePage()),
                                );
                              },
                            ),
                            _MenuText('LAYANAN KAMI', onTap: () {}),
                            _MenuText('ARTIKEL', onTap: () {}),
                            _MenuText('HUBUNGI KAMI', onTap: () {}),
                            const SizedBox(height: 8),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

// Widget teks menu individual
class _MenuText extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;
  const _MenuText(this.title, {this.onTap, super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
        child: Text(
          title,
          textAlign: TextAlign.left,
          style: const TextStyle(
            fontSize: 16,
            color: Colors.black87,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.3,
          ),
        ),
      ),
    );
  }
}
