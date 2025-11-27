import 'package:flutter/material.dart';
import '../widgets/hero_section.dart';
import '../widgets/about_section.dart';
import '../widgets/education_section.dart';
import '../widgets/experience_section.dart';
import '../widgets/projects_section.dart';
import '../widgets/skills_section.dart';
import '../widgets/positions_section.dart';
import '../widgets/achievements_section.dart';
import '../widgets/contact_section.dart';

class PortfolioHome extends StatelessWidget {
  const PortfolioHome({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: const [
            HeroSection(),
            AboutSection(),
            EducationSection(),
            ExperienceSection(),
            ProjectsSection(),
            SkillsSection(),
            PositionsSection(),
            AchievementsSection(),
            ContactSection(),
          ],
        ),
      ),
    );
  }
}
