import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      debugPrint('Tidak dapat membuka $url');
    }
  }

  // Fungsi untuk membuka WhatsApp
  Future<void> _launchWhatsApp(String phoneNumber) async {
    // Hapus semua karakter non-digit
    String formatted = phoneNumber.replaceAll(RegExp(r'[^\d]'), '');
    // Jika diawali 0, ganti dengan 62 (kode Indonesia)
    if (formatted.startsWith('0')) {
      formatted = '62${formatted.substring(1)}';
    }
    final url = 'https://wa.me/$formatted';
    await _launchURL(url);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: Card(
          elevation: 8,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircleAvatar(
                  radius: 70,
                  backgroundImage: AssetImage('assets/images/ceo.jpeg'),
                ),
                const SizedBox(height: 20),
                Text(
                  'Dio Lutvi Andre',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.primaryColor,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(
                    color: theme.primaryColor.withAlpha(25),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Sistem Informasi',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: theme.primaryColor),
                  ),
                ),
                const SizedBox(height: 16),
                Card(
                  color: theme.cardColor,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Text(
                          '📌 Status',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: theme.textTheme.bodyLarge?.color),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'AI Engineer',
                          style: TextStyle(fontSize: 14, color: theme.textTheme.bodyMedium?.color),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '💻 Semangat berdampak dan berinovasi!',
                          style: TextStyle(fontSize: 12, color: theme.textTheme.bodySmall?.color?.withAlpha(179)),
                        ),
                      ],
                    ),
                  ),
                ),
                const Divider(),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: [
                    // Email bisa diklik -> buka mailto
                    _buildInfoChip(Icons.email, 'Email', theme,
                        onTap: () => _launchURL('mailto:diolutviandre1412@gmail.com')),
                    // Telepon bisa diklik -> buka WhatsApp
                    _buildInfoChip(Icons.phone, 'Telepon', theme,
                        onTap: () => _launchWhatsApp('0895375174700')),
                    // LinkedIn
                    _buildInfoChip(Icons.link, 'LinkedIn', theme,
                        onTap: () => _launchURL('https://linkedin.com/in/diolutviandre')),
                    // Instagram
                    _buildInfoChip(Icons.camera_alt, 'Instagram', theme,
                        onTap: () => _launchURL('https://instagram.com/_dla99')),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoChip(IconData icon, String label, ThemeData theme, {VoidCallback? onTap}) {
    if (onTap != null) {
      return ActionChip(
        avatar: Icon(icon, size: 18, color: theme.primaryColor),
        label: Text(label, style: TextStyle(color: theme.textTheme.bodyMedium?.color)),
        backgroundColor: theme.cardColor,
        side: BorderSide(color: theme.dividerColor),
        onPressed: onTap,
      );
    } else {
      return Chip(
        avatar: Icon(icon, size: 18, color: theme.primaryColor),
        label: Text(label, style: TextStyle(color: theme.textTheme.bodyMedium?.color)),
        backgroundColor: theme.cardColor,
        side: BorderSide(color: theme.dividerColor),
      );
    }
  }
}