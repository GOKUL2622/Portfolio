import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../utils/constants.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({Key? key}) : super(key: key);
  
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
      height: MediaQuery.of(context).size.height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.bgDark,
            AppColors.bgMedium,
            AppColors.primary.withOpacity(0.1),
          ],
        ),
      ),
      child: Stack(
        children: [
          // Animated background circles
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: 400,
              height: 400,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.primary.withOpacity(0.2),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -150,
            left: -150,
            child: Container(
              width: 500,
              height: 500,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.accent.withOpacity(0.15),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          
          // Content
          Center(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? AppConstants.paddingLarge : AppConstants.paddingXXL,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Name
                  ShaderMask(
                    shaderCallback: (bounds) => LinearGradient(
                      colors: [
                        AppColors.gradientStart,
                        AppColors.gradientMiddle,
                        AppColors.gradientEnd,
                      ],
                    ).createShader(bounds),
                    child: Text(
                      ResumeData.name,
                      style: GoogleFonts.poppins(
                        fontSize: isMobile ? 40 : 72,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 2,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Title
                  Text(
                    ResumeData.title,
                    style: GoogleFonts.inter(
                      fontSize: isMobile ? 18 : 24,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  
                  const SizedBox(height: 32),
                  
                  // Animated tagline
                  SizedBox(
                    height: 60,
                    child: AnimatedTextKit(
                      animatedTexts: [
                        TypewriterAnimatedText(
                          'Building innovative tech solutions',
                          textStyle: GoogleFonts.inter(
                            fontSize: isMobile ? 16 : 20,
                            fontWeight: FontWeight.w400,
                            color: AppColors.accentCyan,
                          ),
                          speed: const Duration(milliseconds: 100),
                        ),
                        TypewriterAnimatedText(
                          'Passionate about mobile development',
                          textStyle: GoogleFonts.inter(
                            fontSize: isMobile ? 16 : 20,
                            fontWeight: FontWeight.w400,
                            color: AppColors.accent,
                          ),
                          speed: const Duration(milliseconds: 100),
                        ),
                        TypewriterAnimatedText(
                          'Eager to learn and innovate',
                          textStyle: GoogleFonts.inter(
                            fontSize: isMobile ? 16 : 20,
                            fontWeight: FontWeight.w400,
                            color: AppColors.secondary,
                          ),
                          speed: const Duration(milliseconds: 100),
                        ),
                      ],
                      repeatForever: true,
                      pause: const Duration(milliseconds: 1000),
                    ),
                  ),
                  
                  const SizedBox(height: 48),
                  
                  // Social Links
                  Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    alignment: WrapAlignment.center,
                    children: [
                      _SocialButton(
                        icon: FontAwesomeIcons.github,
                        label: 'GitHub',
                        onTap: () => _launchURL(ResumeData.github),
                      ),
                      _SocialButton(
                        icon: FontAwesomeIcons.linkedin,
                        label: 'LinkedIn',
                        onTap: () => _launchURL(ResumeData.linkedin),
                      ),
                      _SocialButton(
                        icon: FontAwesomeIcons.code,
                        label: 'Codedlio',
                        onTap: () => _launchURL(ResumeData.codedlio),
                      ),
                      _SocialButton(
                        icon: FontAwesomeIcons.envelope,
                        label: 'Email',
                        onTap: () => _launchURL('mailto:${ResumeData.email}'),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 64),
                  
                  // Scroll indicator
                  Column(
                    children: [
                      Text(
                        'Scroll to explore',
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          color: AppColors.textMuted,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Icon(
                        Icons.keyboard_arrow_down,
                        color: AppColors.textMuted,
                        size: 32,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SocialButton extends StatefulWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  
  const _SocialButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });
  
  @override
  State<_SocialButton> createState() => _SocialButtonState();
}

class _SocialButtonState extends State<_SocialButton> {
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
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: BoxDecoration(
            gradient: _isHovered
                ? LinearGradient(
                    colors: [AppColors.primary, AppColors.secondary],
                  )
                : null,
            border: Border.all(
              color: _isHovered ? Colors.transparent : AppColors.primary,
              width: 2,
            ),
            borderRadius: BorderRadius.circular(30),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              FaIcon(
                widget.icon,
                color: AppColors.textPrimary,
                size: 18,
              ),
              const SizedBox(width: 8),
              Text(
                widget.label,
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
