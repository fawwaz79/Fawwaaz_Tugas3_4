import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    const bg = Color(0xFFF3F6FB); // background elegan (abu kebiruan)
    const titleColor = Color(0xFF0F2A55); // navy cakep

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg, // biar nyatu sama background
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Putra Jaya Travel',
          style: TextStyle(
            color: titleColor,
            fontWeight: FontWeight.w900,
            letterSpacing: 0.2,
          ),
        ),
        iconTheme: const IconThemeData(color: titleColor),
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Padding(
            // top kecil supaya card dekat ke judul
            padding: const EdgeInsets.fromLTRB(18, 10, 18, 18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _MenuCard(
                  title: 'Info Rute',
                  subtitle: 'Lihat rute, jam operasional, dan tarif',
                  icon: Icons.route_outlined,
                  accent: const Color(0xFF1E40AF), // biru elegan
                  borderColor: cs.outlineVariant,
                  onTap: () => Navigator.pushNamed(context, '/route'),
                ),
                const SizedBox(height: 10), // jarak antar card lebih rapat
                _MenuCard(
                  title: 'Cek Jadwal',
                  subtitle: 'Pilih rute & hari, lalu tampilkan jadwal',
                  icon: Icons.schedule_outlined,
                  accent: const Color(0xFF1E40AF),
                  borderColor: cs.outlineVariant,
                  onTap: () => Navigator.pushNamed(context, '/schedule'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color accent;
  final Color borderColor;
  final VoidCallback onTap;

  const _MenuCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accent,
    required this.borderColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: borderColor),
          boxShadow: [
            BoxShadow(
              blurRadius: 16,
              offset: const Offset(0, 10),
              color: Colors.black.withOpacity(0.06),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: accent.withOpacity(0.10),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: accent, size: 26),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 16.5,
                      letterSpacing: 0.2,
                      color: Color(0xFF0F2A55),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: Colors.black.withOpacity(0.62),
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                      height: 1.25,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              color: Colors.black.withOpacity(0.40),
              size: 28,
            ),
          ],
        ),
      ),
    );
  }
}
