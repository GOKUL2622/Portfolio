import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../utils/constants.dart';
import '../utils/animations.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({Key? key}) : super(key: key);
  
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
                  'Projects',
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
              
              // Projects Grid
              LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth < 768) {
                    // Mobile: Single column
                    return Column(
                      children: ResumeData.projects.asMap().entries.map((entry) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 24),
                          child: SlideInAnimation(
                            delay: Duration(milliseconds: 400 + (entry.key * 100)),
                            child: _ProjectCard(
                              name: entry.value['name'],
                              link: entry.value['link'],
                              description: entry.value['description'],
                              techStack: List<String>.from(entry.value['techStack']),
                              onLinkTap: () => _launchURL(entry.value['link']),
                            ),
                          ),
                        );
                      }).toList(),
                    );
                  } else {
                    // Desktop: Two columns
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: ResumeData.projects.asMap().entries.map((entry) {
                        return Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(
                              right: entry.key == 0 ? 16 : 0,
                              left: entry.key == 1 ? 16 : 0,
                            ),
                            child: SlideInAnimation(
                              delay: Duration(milliseconds: 400 + (entry.key * 100)),
                              child: _ProjectCard(
                                name: entry.value['name'],
                                link: entry.value['link'],
                                description: entry.value['description'],
                                techStack: List<String>.from(entry.value['techStack']),
                                onLinkTap: () => _launchURL(entry.value['link']),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProjectCard extends StatefulWidget {
  final String name;
  final String link;
  final String description;
  final List<String> techStack;
  final VoidCallback onLinkTap;
  
  const _ProjectCard({
    required this.name,
    required this.link,
    required this.description,
    required this.techStack,
    required this.onLinkTap,
  });
  
  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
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
        height: isMobile ? null : 400,
        padding: EdgeInsets.all(isMobile ? 20 : 28),
        decoration: BoxDecoration(
          gradient: _isHovered
              ? LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.secondary.withOpacity(0.1),
                    AppColors.accent.withOpacity(0.05),
                  ],
                )
              : null,
          color: _isHovered ? null : AppColors.bgMedium,
          borderRadius: BorderRadius.circular(AppConstants.borderRadiusLarge),
          border: Border.all(
            color: _isHovered ? AppColors.accent : AppColors.bgLight,
            width: 2,
          ),
          boxShadow: _isHovered
              ? [
                  BoxShadow(
                    color: AppColors.accent.withOpacity(0.3),
                    blurRadius: 30,
                    offset: const Offset(0, 15),
                  ),
                ]
              : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Project Icon and Name
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [AppColors.primary, AppColors.accentCyan],
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.folder_rounded,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
                
                const SizedBox(width: 12),
                
                Expanded(
                  child: Text(
                    widget.name.split(':')[0],
                    style: GoogleFonts.poppins(
                      fontSize: isMobile ? 18 : 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                
                // GitHub Link
                GestureDetector(
                  onTap: widget.onLinkTap,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.bgLight,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const FaIcon(
                      FontAwesomeIcons.github,
                      size: 20,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 16),
            
            // Subtitle
            if (widget.name.contains(':'))
              Text(
                widget.name.split(':')[1].trim(),
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.accentCyan,
                ),
              ),
            
            const SizedBox(height: 16),
            
            // Description
            Expanded(
              child: Text(
                widget.description,
                style: GoogleFonts.inter(
                  fontSize: isMobile ? 14 : 15,
                  height: 1.6,
                  color: AppColors.textSecondary,
                ),
                maxLines: isMobile ? null : 6,
                overflow: isMobile ? null : TextOverflow.ellipsis,
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Tech Stack
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: widget.techStack
                  .map((tech) => Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.accent.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          tech,
                          style: GoogleFonts.inter(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: AppColors.accent,
                          ),
                        ),
                      ))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
