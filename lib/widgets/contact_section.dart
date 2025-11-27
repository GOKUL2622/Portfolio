import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../utils/constants.dart';
import '../utils/animations.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({Key? key}) : super(key: key);
  
  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }
  
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;
    
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? AppConstants.paddingLarge : AppConstants.paddingXXL,
        vertical: AppConstants.paddingXXL * 2,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.bgDark,
            AppColors.primary.withOpacity(0.1),
          ],
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppConstants.maxContentWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Section Title
              FadeInAnimation(
                delay: const Duration(milliseconds: 200),
                child: Text(
                  'Get In Touch',
                  style: GoogleFonts.poppins(
                    fontSize: isMobile ? 36 : 48,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              
              const SizedBox(height: 16),
              
              FadeInAnimation(
                delay: const Duration(milliseconds: 300),
                child: Text(
                  'Let\'s connect and create something amazing together!',
                  style: GoogleFonts.inter(
                    fontSize: isMobile ? 16 : 18,
                    color: AppColors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              
              const SizedBox(height: 48),
              
              // Contact Methods
              SlideInAnimation(
                delay: const Duration(milliseconds: 400),
                child: Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  alignment: WrapAlignment.center,
                  children: [
                    _ContactButton(
                      icon: FontAwesomeIcons.envelope,
                      label: 'Email',
                      value: ResumeData.email,
                      onTap: () => _launchURL('mailto:${ResumeData.email}'),
                    ),
                    _ContactButton(
                      icon: FontAwesomeIcons.phone,
                      label: 'Phone',
                      value: ResumeData.phone,
                      onTap: () => _launchURL('tel:${ResumeData.phone}'),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Social Links
              SlideInAnimation(
                delay: const Duration(milliseconds: 500),
                child: Wrap(
                  spacing: 20,
                  runSpacing: 20,
                  alignment: WrapAlignment.center,
                  children: [
                    _SocialIconButton(
                      icon: FontAwesomeIcons.github,
                      label: 'GitHub',
                      onTap: () => _launchURL(ResumeData.github),
                    ),
                    _SocialIconButton(
                      icon: FontAwesomeIcons.linkedin,
                      label: 'LinkedIn',
                      onTap: () => _launchURL(ResumeData.linkedin),
                    ),
                    _SocialIconButton(
                      icon: FontAwesomeIcons.code,
                      label: 'Codedlio',
                      onTap: () => _launchURL(ResumeData.codedlio),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 64),
              
              // Footer
              Container(
                padding: const EdgeInsets.symmetric(vertical: 24),
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(
                      color: AppColors.bgLight,
                      width: 1,
                    ),
                  ),
                ),
                child: Column(
                  children: [
                    Text(
                      '© 2024 ${ResumeData.name}',
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        color: AppColors.textMuted,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Built with Flutter 💙',
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ContactButton extends StatefulWidget {
  final IconData icon;
  final String label;
  final String value;
  final VoidCallback onTap;
  
  const _ContactButton({
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
  });
  
  @override
  State<_ContactButton> createState() => _ContactButtonState();
}

class _ContactButtonState extends State<_ContactButton> {
  bool _isHovered = false;
  
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          decoration: BoxDecoration(
            gradient: _isHovered
                ? LinearGradient(
                    colors: [AppColors.primary, AppColors.secondary],
                  )
                : null,
            color: _isHovered ? null : AppColors.bgMedium,
            borderRadius: BorderRadius.circular(AppConstants.borderRadius),
            border: Border.all(
              color: _isHovered ? Colors.transparent : AppColors.primary,
              width: 2,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              FaIcon(
                widget.icon,
                color: AppColors.textPrimary,
                size: 20,
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.label,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: AppColors.textMuted,
                    ),
                  ),
                  Text(
                    widget.value,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SocialIconButton extends StatefulWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  
  const _SocialIconButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });
  
  @override
  State<_SocialIconButton> createState() => _SocialIconButtonState();
}

class _SocialIconButtonState extends State<_SocialIconButton> {
  bool _isHovered = false;
  
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: _isHovered
                ? LinearGradient(
                    colors: [AppColors.accentCyan, AppColors.primary],
                  )
                : null,
            color: _isHovered ? null : AppColors.bgLight,
            shape: BoxShape.circle,
            boxShadow: _isHovered
                ? [
                    BoxShadow(
                      color: AppColors.accentCyan.withOpacity(0.4),
                      blurRadius: 20,
                      offset: const Offset(0, 5),
                    ),
                  ]
                : [],
          ),
          child: FaIcon(
            widget.icon,
            color: AppColors.textPrimary,
            size: 24,
          ),
        ),
      ),
    );
  }
}
