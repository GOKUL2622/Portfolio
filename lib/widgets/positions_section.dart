import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/constants.dart';
import '../utils/animations.dart';

class PositionsSection extends StatelessWidget {
  const PositionsSection({Key? key}) : super(key: key);
  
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
      color: AppColors.bgDark,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppConstants.maxContentWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Section Title
              FadeInAnimation(
                delay: const Duration(milliseconds: 200),
                child: Text(
                  'Positions of Responsibility',
                  style: GoogleFonts.poppins(
                    fontSize: isMobile ? 32 : 48,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              
              const SizedBox(height: 8),
              
              FadeInAnimation(
                delay: const Duration(milliseconds: 300),
                child: Container(
                  width: 80,
                  height: 4,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [AppColors.primary, AppColors.accent],
                    ),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              
              const SizedBox(height: 48),
              
              // Positions List
              ...ResumeData.positions.asMap().entries.map((entry) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: SlideInAnimation(
                    delay: Duration(milliseconds: 400 + (entry.key * 150)),
                    child: _PositionCard(
                      title: entry.value['title']!,
                      organization: entry.value['organization']!,
                      description: entry.value['description']!,
                      isPrimary: entry.key == 0,
                    ),
                  ),
                );
              }).toList(),
            ],
          ),
        ),
      ),
    );
  }
}

class _PositionCard extends StatefulWidget {
  final String title;
  final String organization;
  final String description;
  final bool isPrimary;
  
  const _PositionCard({
    required this.title,
    required this.organization,
    required this.description,
    required this.isPrimary,
  });
  
  @override
  State<_PositionCard> createState() => _PositionCardState();
}

class _PositionCardState extends State<_PositionCard> {
  bool _isHovered = false;
  
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;
    
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: EdgeInsets.all(isMobile ? 20 : 28),
        decoration: BoxDecoration(
          gradient: _isHovered
              ? LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.accentCyan.withOpacity(0.1),
                    AppColors.primary.withOpacity(0.05),
                  ],
                )
              : null,
          color: _isHovered ? null : AppColors.bgMedium,
          borderRadius: BorderRadius.circular(AppConstants.borderRadiusLarge),
          border: Border.all(
            color: _isHovered ? AppColors.accentCyan : AppColors.bgLight,
            width: 2,
          ),
          boxShadow: _isHovered
              ? [
                  BoxShadow(
                    color: AppColors.accentCyan.withOpacity(0.2),
                    blurRadius: 25,
                    offset: const Offset(0, 10),
                  ),
                ]
              : [],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: widget.isPrimary
                      ? [AppColors.accentCyan, AppColors.primary]
                      : [AppColors.accent, AppColors.secondary],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                widget.isPrimary ? Icons.groups : Icons.music_note,
                color: Colors.white,
                size: 24,
              ),
            ),
            
            const SizedBox(width: 20),
            
            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.title,
                    style: GoogleFonts.poppins(
                      fontSize: isMobile ? 18 : 22,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  
                  const SizedBox(height: 8),
                  
                  Text(
                    widget.organization,
                    style: GoogleFonts.inter(
                      fontSize: isMobile ? 14 : 15,
                      fontWeight: FontWeight.w500,
                      color: AppColors.accentCyan,
                    ),
                  ),
                  
                  const SizedBox(height: 12),
                  
                  Text(
                    widget.description,
                    style: GoogleFonts.inter(
                      fontSize: isMobile ? 14 : 16,
                      height: 1.6,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
