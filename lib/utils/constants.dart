import 'package:flutter/material.dart';

// Color Constants
class AppColors {
  // Primary Colors
  static const primary = Color(0xFF6366F1);
  static const primaryDark = Color(0xFF4F46E5);
  static const secondary = Color(0xFF8B5CF6);
  static const accent = Color(0xFFEC4899);
  static const accentCyan = Color(0xFF06B6D4);
  
  // Background Colors
  static const bgDark = Color(0xFF0F172A);
  static const bgMedium = Color(0xFF1E293B);
  static const bgLight = Color(0xFF334155);
  
  // Text Colors
  static const textPrimary = Color(0xFFFFFFFF);
  static const textSecondary = Color(0xFFCBD5E1);
  static const textMuted = Color(0xFF94A3B8);
  
  // Gradient
  static const gradientStart = Color(0xFF6366F1);
  static const gradientMiddle = Color(0xFF8B5CF6);
  static const gradientEnd = Color(0xFFEC4899);
}

// Resume Data
class ResumeData {
  static const String name = 'GOKUL GUPTA';
  static const String title = 'Computer Science Major & Software Developer';
  static const String email = 'gokulgupta875@gmail.com';
  static const String altEmail = 'guptagv@rknec.edu';
  static const String phone = '+91-8082761788';
  static const String github = 'https://github.com/gokulgupta';
  static const String linkedin = 'https://linkedin.com/in/gokulgupta';
  static const String codedlio = 'https://codedlio.com/gokulgupta';
  
  static const String summary = 
    'A proactive Computer Science major with a solid understanding of fundamental concepts and an enthusiasm for applying '
    'knowledge to real-world problems. Eager to contribute to web or mobile development. Interested in seeking an internship '
    'or entry-level position to get hands-on experience, hone technical skills, and help develop innovative tech solutions.';
  
  // Education
  static const String btech = 'Bachelor of Technology in Computer Science and Engineering';
  static const String btechCollege = 'Shri Ramdeobaba College of Engineering and Management, Nagpur';
  static const String btechDuration = '2022 - 2026';
  static const String btechCGPA = 'CGPA: 7.19 (till 6th semester)';
  
  static const String highSchool = 'Higher Secondary School';
  static const String highSchoolName = 'K.C. International School, Jammu and Kashmir';
  static const String highSchoolYear = '2022';
  static const String highSchoolPercent = 'Percentage: 87.2';
  
  // Work Experience
  static const String workCompany = 'THE ALGORITHM';
  static const String workRole = 'Software Development Intern';
  static const String workDescription = 
    'Developed a cross-platform food delivery mobile application using Flutter and Firebase, featuring real-time order '
    'tracking with Google Maps integration, multi-screen navigation architecture, user authentication, and cloud-based data management.';
  
  // Projects
  static const List<Map<String, dynamic>> projects = [
    {
      'name': 'VOX.ELL: The Voice Assistant',
      'link': 'https://github.com/gokulgupta/voxell',
      'description': 'A VOX.ELL is a voice assistant powered by Google Gemini API, enabling natural voice interactions. It features speech-to-text, text-to-speech, dark/light mode, and secure API key storage. A lightweight, intuitive assistant for hands-free communication.',
      'techStack': ['Flutter', 'Gemini API', 'speech_to_text', 'flutter_tts', 'shared_preferences'],
    },
    {
      'name': 'SpringChat: Real-time chat application',
      'link': 'https://github.com/gokulgupta/springchat',
      'description': 'Developed a real-time chat application using Spring Boot and WebSocket for seamless communication. The frontend leverages Bootstrap for responsive design, while the backend uses STOMP over WebSocket for message brokering. Users can join rooms, send messages, and receive instant updates in an intuitive interface.',
      'techStack': ['Spring Boot', 'WebSocket', 'HTML', 'CSS', 'Bootstrap', 'JavaScript', 'STOMP.js'],
    },
  ];
  
  // Skills
  static const Map<String, List<String>> skills = {
    'Technical Skills': [
      'Flutter',
      'Python',
      'SQL',
      'Java',
      'HTML',
      'CSS',
      'Machine Learning',
      'Artificial Intelligence',
      'Figma',
    ],
    'Soft Skills': [
      'Excellent communication',
      'Customer-Centric Approach',
      'Problem-solving',
      'Flexibility',
      'Resilience',
      'Integrity',
      'Willingness to work in a team',
    ],
  };
  
  // Positions of Responsibility
  static const List<Map<String, String>> positions = [
    {
      'title': 'Students\' Representative Council',
      'organization': 'Ramdeobaba University, Nagpur',
      'description': 'Led an event as part of the organizing committee for "Pratishran," the annual college fest. Assisted in facilitating activities, ensuring a supportive and inclusive environment for children with disabilities during the event.',
    },
    {
      'title': 'Dance Club Coordinator',
      'organization': 'Dance Club, Ramdeobaba University, Nagpur',
      'description': 'Led the college dance team at Mood Indigo 2024, IIT Bombay\'s cultural fest; coordinated rehearsals, managed team and represented the institution in national-level performances. Won the college dance team in Ala Danse (VNIT Nagpur), winning first place at VNIT in 2024.',
    },
  ];
  
  // Achievements
  static const List<String> achievements = [
    'Received LoA/Letter of Appreciation from Students\' Representative Council for the academic year 2024-2025.',
    'Qualified for the second round in college Hackathon Innovathaa \'25.',
    'Winner of various inter college dance competitions organized by various colleges in Nagpur: VNIT, IIT, Symbiosis etc.',
  ];
}

// Text Styles
class AppTextStyles {
  static TextStyle heading1(BuildContext context) {
    return const TextStyle(
      fontSize: 48,
      fontWeight: FontWeight.bold,
      color: AppColors.textPrimary,
      height: 1.2,
    );
  }
  
  static TextStyle heading2(BuildContext context) {
    return const TextStyle(
      fontSize: 36,
      fontWeight: FontWeight.bold,
      color: AppColors.textPrimary,
      height: 1.3,
    );
  }
  
  static TextStyle heading3(BuildContext context) {
    return const TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.w600,
      color: AppColors.textPrimary,
      height: 1.4,
    );
  }
  
  static TextStyle bodyLarge(BuildContext context) {
    return const TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.normal,
      color: AppColors.textSecondary,
      height: 1.6,
    );
  }
  
  static TextStyle body(BuildContext context) {
    return const TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.normal,
      color: AppColors.textSecondary,
      height: 1.6,
    );
  }
  
  static TextStyle caption(BuildContext context) {
    return const TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.normal,
      color: AppColors.textMuted,
      height: 1.5,
    );
  }
}

// App Constants
class AppConstants {
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXL = 32.0;
  static const double paddingXXL = 48.0;
  
  static const double borderRadius = 12.0;
  static const double borderRadiusLarge = 20.0;
  
  static const double maxContentWidth = 1200.0;
}
