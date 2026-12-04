import 'package:flutter/foundation.dart';

/// Complete structured representation parsed from `assets/cv.md`.
@immutable
class CvProfile {
  const CvProfile({
    required this.fullName,
    required this.shortName,
    required this.headline,
    required this.contact,
    required this.summary,
    required this.metrics,
    required this.experiences,
    required this.projects,
    required this.technicalSkills,
    required this.softSkills,
    required this.education,
    required this.certificationGroups,
    required this.languages,
  });

  final String fullName;
  final String shortName;
  final String headline;
  final CvContactInfo contact;
  final String summary;
  final CvHighlights metrics;
  final List<CvExperience> experiences;
  final List<CvProject> projects;
  final List<CvSkillCategory> technicalSkills;
  final List<CvSoftSkill> softSkills;
  final List<CvEducation> education;
  final List<CvCertificationGroup> certificationGroups;
  final List<CvLanguage> languages;
}

@immutable
class CvContactInfo {
  const CvContactInfo({
    required this.location,
    required this.phone,
    required this.email,
    required this.linkedInUrl,
    required this.linkedInEnUrl,
    required this.githubUrl,
    required this.portfolioUrl,
    required this.availability,
  });

  final String location;
  final String phone;
  final String email;
  final String linkedInUrl;
  final String linkedInEnUrl;
  final String githubUrl;
  final String portfolioUrl;
  final String availability;

  String get githubHandle {
    final uri = Uri.tryParse(githubUrl);
    final segments = uri?.pathSegments.where((s) => s.isNotEmpty).toList();
    if (segments != null && segments.isNotEmpty) {
      return '@${segments.first}';
    }
    return '@Kainato';
  }

  String get portfolioDisplay {
    return portfolioUrl
        .replaceFirst(RegExp(r'^https?://'), '')
        .replaceAll(RegExp(r'/$'), '');
  }
}

/// Key numeric highlights derived from `assets/cv.md` for the HUD status cards.
@immutable
class CvHighlights {
  const CvHighlights({
    required this.yearsExperience,
    required this.playStoreDownloads,
    required this.activeClinics,
    required this.activeProfiles,
  });

  final String yearsExperience;
  final String playStoreDownloads;
  final String activeClinics;
  final String activeProfiles;

  String get levelBadge =>
      'LV. ${yearsExperience.replaceAll('+', '').padLeft(2, '0')}+';
}

@immutable
class CvExperience {
  const CvExperience({
    required this.role,
    required this.company,
    required this.period,
    required this.bullets,
    required this.isActive,
  });

  final String role;
  final String company;
  final String period;
  final List<String> bullets;
  final bool isActive;
}

@immutable
class CvProject {
  const CvProject({
    required this.title,
    required this.stack,
    required this.url,
    required this.summary,
    required this.bullets,
  });

  final String title;
  final String stack;
  final String url;
  final String summary;
  final List<String> bullets;

  String get combinedDescription {
    if (summary.isNotEmpty && bullets.isEmpty) return summary;
    if (summary.isEmpty) return bullets.join(' ');
    return '$summary ${bullets.join(' ')}'.trim();
  }
}

@immutable
class CvSkillCategory {
  const CvSkillCategory({
    required this.category,
    required this.items,
  });

  final String category;
  final List<String> items;
}

@immutable
class CvSoftSkill {
  const CvSoftSkill({
    required this.title,
    required this.description,
  });

  final String title;
  final String description;
}

@immutable
class CvEducation {
  const CvEducation({
    required this.rawText,
  });

  final String rawText;
}

@immutable
class CvCertificationGroup {
  const CvCertificationGroup({
    required this.title,
    required this.items,
  });

  final String title;
  final List<String> items;
}

@immutable
class CvLanguage {
  const CvLanguage({
    required this.name,
    required this.level,
  });

  final String name;
  final String level;
}
