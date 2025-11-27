import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/constants.dart';
import '../utils/animations.dart';

class EducationSection extends StatelessWidget {
  const EducationSection({Key? key}) : super(key: key);
  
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
                  'Education',
                  style: GoogleFonts.poppins(
                    fontSize: isMobile ? 36 : 48,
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
              
              // Education Timeline
              Column(
                children: [
                  SlideInAnimation(
                    delay: const Duration(milliseconds: 400),
                    child: _EducationCard(
                      degree: ResumeData.btech,
                      institution: ResumeData.btechCollege,
                      duration: ResumeData.btechDuration,
                      details: ResumeData.btechCGPA,
                      isPrimary: true,
                    ),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  SlideInAnimation(
                    delay: const Duration(milliseconds: 500),
                    child: _EducationCard(
                      degree: ResumeData.highSchool,
                      institution: ResumeData.highSchoolName,
                      duration: ResumeData.highSchoolYear,
                      details: ResumeData.highSchoolPercent,
                      isPrimary: false,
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

class _EducationCard extends StatefulWidget {
  final String degree;
  final String institution;
  final String duration;
  final String details;
  final bool isPrimary;
  
  const _EducationCard({
    required this.degree,
    required this.institution,
    required this.duration,
    required this.details,
    required this.isPrimary,
  });
  
  @override
  State<_EducationCard> createState() => _EducationCardState();
}

class _EducationCardState extends State<_EducationCard> {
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
          color: AppColors.bgMedium,
          borderRadius: BorderRadius.circular(AppConstants.borderRadiusLarge),
          border: Border.all(
            color: _isHovered 
                ? AppColors.primary 
                : AppColors.bgLight,
            width: 2,
          ),
          boxShadow: _isHovered
              ? [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.2),
                    blurRadius: 20,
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
                      ? [AppColors.primary, AppColors.secondary]
                      : [AppColors.accentCyan, AppColors.primary],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                widget.isPrimary ? Icons.school : Icons.auto_stories,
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
                    widget.degree,
                    style: GoogleFonts.poppins(
                      fontSize: isMobile ? 18 : 22,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  
                  const SizedBox(height: 8),
                  
                  Text(
                    widget.institution,
                    style: GoogleFonts.inter(
                      fontSize: isMobile ? 14 : 16,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  
                  const SizedBox(height: 12),
                  
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.accent.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          widget.duration,
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: AppColors.accent,
                          ),
                        ),
                      ),
                      
                      const SizedBox(width: 12),
                      
                      Text(
                        widget.details,
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ],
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
