import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';
import '../theme/app_colors.dart';
import 'radio_logo.dart';
import 'sleep_timer_sheet.dart';

class PremiumDrawer extends StatelessWidget {
  final int? activeTimerMinutes;
  final Function(int?) onTimerSelected;

  const PremiumDrawer({
    super.key,
    this.activeTimerMinutes,
    required this.onTimerSelected,
  });

  Future<void> _launchURL(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  void _handleMenuItemTap(String item) {
    switch (item) {
      case 'About Us':
        // Handle About Us navigation
        break;
      case 'Website':
        _launchURL('https://supremeradio.com'); // Replace with actual URL
        break;
      case 'Instagram':
        _launchURL('https://instagram.com/supremeradio'); // Replace with actual URL
        break;
      case 'YouTube':
        _launchURL('https://youtube.com/@supremeradio'); // Replace with actual URL
        break;
      case 'Facebook':
        _launchURL('https://facebook.com/supremeradio'); // Replace with actual URL
        break;
      case 'TikTok':
        _launchURL('https://tiktok.com/@supremeradio'); // Replace with actual URL
        break;
      case 'Timer':
        // Timer handled via callback
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.maroon,
              const Color(0xFF1A0000),
              Colors.black,
            ],
            stops: const [0.0, 0.5, 1.0],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Premium Header Section
              Container(
                padding: EdgeInsets.all(AppTheme.spacingLG),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColors.maroon.withOpacity(0.3),
                      Colors.transparent,
                    ],
                  ),
                ),
                child: Column(
                  children: [
                    // Logo
                    SizedBox(
                      width: 80,
                      height: 80,
                      child: Image.asset(
                        'assets/images/logo.jpeg',
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            decoration: BoxDecoration(
                              color: AppColors.gold.withOpacity(0.2),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.radio,
                              color: AppColors.gold,
                              size: 40,
                            ),
                          );
                        },
                      ),
                    ),
                    SizedBox(height: AppTheme.spacingMD),
                    // Title
                    Text(
                      'SUPREME RADIO',
                      style: AppTheme.headingMedium.copyWith(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.5,
                      ),
                    ),
                    SizedBox(height: AppTheme.spacingXS),
                    // Subtitle
                    Text(
                      'Your Premium Radio Experience',
                      style: AppTheme.bodyMedium.copyWith(
                        color: AppColors.gold.withOpacity(0.9),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: AppTheme.spacingMD),

              // Menu Items
              Expanded(
                child: ListView(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppTheme.spacingMD,
                    vertical: AppTheme.spacingSM,
                  ),
                  children: [
                    _buildMenuItem(
                      context: context,
                      icon: Icons.info_outline_rounded,
                      title: 'About Us',
                      onTap: () => _handleMenuItemTap('About Us'),
                    ),
                    SizedBox(height: AppTheme.spacingSM),
                    _buildMenuItem(
                      context: context,
                      icon: Icons.language_rounded,
                      title: 'Website',
                      onTap: () => _handleMenuItemTap('Website'),
                    ),
                    SizedBox(height: AppTheme.spacingSM),
                    _buildMenuItem(
                      context: context,
                      icon: Icons.camera_alt_outlined,
                      title: 'Instagram',
                      onTap: () => _handleMenuItemTap('Instagram'),
                    ),
                    SizedBox(height: AppTheme.spacingSM),
                    _buildMenuItem(
                      context: context,
                      icon: Icons.play_circle_outline_rounded,
                      title: 'YouTube',
                      onTap: () => _handleMenuItemTap('YouTube'),
                    ),
                    SizedBox(height: AppTheme.spacingSM),
                    _buildMenuItem(
                      context: context,
                      icon: Icons.facebook_outlined,
                      title: 'Facebook',
                      onTap: () => _handleMenuItemTap('Facebook'),
                    ),
                    SizedBox(height: AppTheme.spacingSM),
                    _buildMenuItem(
                      context: context,
                      icon: Icons.music_note_outlined,
                      title: 'TikTok',
                      onTap: () => _handleMenuItemTap('TikTok'),
                    ),
                    SizedBox(height: AppTheme.spacingSM),
                    _buildMenuItem(
                      context: context,
                      icon: Icons.timer_outlined,
                      title: 'Timer',
                      skipPop: true, // Don't auto-pop, we'll handle it manually
                      onTap: () {
                        // Get the root navigator context before closing drawer
                        final rootContext = Navigator.of(context, rootNavigator: true).context;
                        // Close drawer
                        Navigator.pop(context);
                        // Show bottom sheet after drawer closes (using root context)
                        Future.delayed(const Duration(milliseconds: 300), () {
                          if (rootContext.mounted) {
                            showModalBottomSheet(
                              context: rootContext,
                              isScrollControlled: true,
                              backgroundColor: Colors.transparent,
                              builder: (sheetContext) => SleepTimerSheet(
                                activeTimerMinutes: activeTimerMinutes,
                                onTimerSelected: onTimerSelected,
                              ),
                            );
                          }
                        });
                      },
                    ),
                  ],
                ),
              ),

              // Footer
              Padding(
                padding: EdgeInsets.all(AppTheme.spacingLG),
                child: Text(
                  '© 2024 Supreme Radio',
                  style: AppTheme.labelSmall.copyWith(
                    color: Colors.white.withOpacity(0.5),
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItem({
    required BuildContext context,
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool skipPop = false,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          if (!skipPop) {
            Navigator.pop(context);
          }
          onTap();
        },
        borderRadius: BorderRadius.circular(AppTheme.radiusMD),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppTheme.spacingMD,
            vertical: AppTheme.spacingMD,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppTheme.radiusMD),
            border: Border.all(
              color: Colors.white.withOpacity(0.1),
              width: 1,
            ),
            color: Colors.white.withOpacity(0.05),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.gold.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(AppTheme.radiusSM),
                ),
                child: Icon(
                  icon,
                  color: AppColors.gold,
                  size: 22,
                ),
              ),
              SizedBox(width: AppTheme.spacingMD),
              Expanded(
                child: Text(
                  title,
                  style: AppTheme.bodyLarge.copyWith(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                color: Colors.white.withOpacity(0.4),
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
