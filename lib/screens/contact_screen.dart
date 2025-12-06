import 'package:flutter/material.dart';
import 'package:masjid_notice_board2/services/mock_data_service.dart';
import 'package:masjid_notice_board2/theme/app_theme.dart';
import 'package:url_launcher/url_launcher.dart';

/// Screen displaying masjid contact information
class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  Future<void> _launchURL(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _launchPhone(String phone) async {
    final uri = Uri.parse('tel:$phone');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Future<void> _launchEmail(String email) async {
    final uri = Uri.parse('mailto:$email');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    final masjidInfo = MockDataService.getMasjidInfo();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Contact & Masjid Info'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Masjid name card
              Card(
                color: AppTheme.primaryBlue,
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.mosque,
                        size: 64,
                        color: AppTheme.white,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        masjidInfo.name,
                        style: Theme.of(context)
                            .textTheme
                            .displayMedium
                            ?.copyWith(color: AppTheme.white),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // Contact information
              Text(
                'Contact Information',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 16),
              _buildContactCard(
                context,
                Icons.location_on,
                'Address',
                masjidInfo.address,
                () {
                  if (masjidInfo.googleMapsLink != null) {
                    _launchURL(masjidInfo.googleMapsLink!);
                  }
                },
                showAction: masjidInfo.googleMapsLink != null,
              ),
              _buildContactCard(
                context,
                Icons.phone,
                'Phone',
                masjidInfo.phone,
                () => _launchPhone(masjidInfo.phone),
                showAction: true,
              ),
              _buildContactCard(
                context,
                Icons.email,
                'Email',
                masjidInfo.email,
                () => _launchEmail(masjidInfo.email),
                showAction: true,
              ),
              if (masjidInfo.website != null)
                _buildContactCard(
                  context,
                  Icons.language,
                  'Website',
                  masjidInfo.website!,
                  () => _launchURL('https://${masjidInfo.website}'),
                  showAction: true,
                ),
              const SizedBox(height: 24),
              // Social media
              if (masjidInfo.socialMedia.isNotEmpty) ...[
                Text(
                  'Social Media',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 16),
                ...masjidInfo.socialMedia.entries.map((entry) {
                  return _buildSocialMediaCard(
                    context,
                    entry.key,
                    entry.value,
                  );
                }),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContactCard(
    BuildContext context,
    IconData icon,
    String label,
    String value,
    VoidCallback? onTap, {
    bool showAction = false,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTheme.primaryBlue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: AppTheme.primaryBlue),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      value,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),
              ),
              if (showAction)
                const Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: AppTheme.mediumGray,
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSocialMediaCard(
    BuildContext context,
    String platform,
    String url,
  ) {
    IconData icon;
    Color color;

    switch (platform.toLowerCase()) {
      case 'facebook':
        icon = Icons.facebook;
        color = const Color(0xFF1877F2);
        break;
      case 'twitter':
        icon = Icons.alternate_email;
        color = const Color(0xFF1DA1F2);
        break;
      case 'instagram':
        icon = Icons.camera_alt;
        color = const Color(0xFFE4405F);
        break;
      case 'youtube':
        icon = Icons.play_circle;
        color = const Color(0xFFFF0000);
        break;
      default:
        icon = Icons.link;
        color = AppTheme.primaryBlue;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () => _launchURL(url),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  platform,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: AppTheme.mediumGray,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

