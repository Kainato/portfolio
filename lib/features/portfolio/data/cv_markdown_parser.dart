import '../domain/entities/cv_profile.dart';

/// Parses the Markdown resume at `assets/cv.md` into a structured [CvProfile].
class CvMarkdownParser {
  const CvMarkdownParser._();

  static CvProfile parse(String markdown) {
    final lines = markdown.replaceAll('\r\n', '\n').split('\n');

    var fullName = '';
    var headline = '';
    var currentSection = '';

    final headerLines = <String>[];
    final sectionLines = <String, List<String>>{};

    for (final rawLine in lines) {
      final line = rawLine.trimRight();
      if (line.startsWith('# ') && fullName.isEmpty) {
        fullName = _stripMarkdown(line.substring(2).trim());
        continue;
      }

      if (line.startsWith('## ')) {
        final heading = _stripMarkdown(line.substring(3).trim());
        if (headline.isEmpty && currentSection.isEmpty && !_isKnownSection(heading)) {
          headline = heading;
          continue;
        }
        currentSection = _normalizeSectionKey(heading);
        sectionLines.putIfAbsent(currentSection, () => <String>[]);
        continue;
      }

      if (currentSection.isEmpty) {
        headerLines.add(line);
      } else {
        sectionLines[currentSection]!.add(line);
      }
    }

    final contact = _parseContactInfo(headerLines);
    final summary = _parseParagraph(sectionLines['resumo'] ?? const []);
    final experiences = _parseExperiences(sectionLines['experiencia'] ?? const []);
    final projects = _parseProjects(sectionLines['projetos'] ?? const []);
    final technicalSkills =
        _parseTechnicalSkills(sectionLines['competencias'] ?? const []);
    final softSkills = _parseSoftSkills(sectionLines['comportamentais'] ?? const []);
    final education = _parseEducation(sectionLines['formacao'] ?? const []);
    final certificationGroups =
        _parseCertifications(sectionLines['cursos'] ?? const []);
    final languages = _parseLanguages(sectionLines['idiomas'] ?? const []);

    final metrics = _extractHighlights(
      summary: summary,
      experiences: experiences,
    );

    return CvProfile(
      fullName: fullName,
      shortName: _buildShortName(fullName),
      headline: headline,
      contact: contact,
      summary: summary,
      metrics: metrics,
      experiences: experiences,
      projects: projects,
      technicalSkills: technicalSkills,
      softSkills: softSkills,
      education: education,
      certificationGroups: certificationGroups,
      languages: languages,
    );
  }

  static bool _isKnownSection(String heading) {
    final upper = heading.toUpperCase();
    return upper.contains('RESUMO') ||
        upper.contains('EXPERIÊNCIA') ||
        upper.contains('EXPERIENCIA') ||
        upper.contains('PROJETOS') ||
        upper.contains('COMPETÊNCIAS') ||
        upper.contains('COMPETENCIAS') ||
        upper.contains('HABILIDADES') ||
        upper.contains('FORMAÇÃO') ||
        upper.contains('FORMACAO') ||
        upper.contains('CURSOS') ||
        upper.contains('IDIOMAS');
  }

  static String _normalizeSectionKey(String heading) {
    final upper = heading.toUpperCase();
    if (upper.contains('RESUMO')) return 'resumo';
    if (upper.contains('EXPERIÊNCIA') || upper.contains('EXPERIENCIA')) {
      return 'experiencia';
    }
    if (upper.contains('PROJETOS')) return 'projetos';
    if (upper.contains('COMPETÊNCIAS') || upper.contains('COMPETENCIAS')) {
      return 'competencias';
    }
    if (upper.contains('HABILIDADES')) return 'comportamentais';
    if (upper.contains('FORMAÇÃO') || upper.contains('FORMACAO')) {
      return 'formacao';
    }
    if (upper.contains('CURSOS')) return 'cursos';
    if (upper.contains('IDIOMAS')) return 'idiomas';
    return upper.toLowerCase();
  }

  static String _buildShortName(String fullName) {
    final parts = fullName.split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
    if (parts.length >= 2) {
      return '${parts[0]} ${parts[1]}';
    }
    return fullName;
  }

  static CvContactInfo _parseContactInfo(List<String> lines) {
    var location = '';
    var phone = '';
    var email = '';
    var linkedInUrl = '';
    var linkedInEnUrl = '';
    var githubUrl = '';
    var portfolioUrl = '';
    var availability = '';

    for (final raw in lines) {
      final trimmed = raw.trim();
      if (!trimmed.startsWith('- ')) continue;
      final content = _stripMarkdown(trimmed.substring(2).trim());

      if (content.contains('|') && content.contains('@')) {
        final parts = content.split('|').map((p) => p.trim()).toList();
        if (parts.isNotEmpty) location = parts[0];
        if (parts.length > 1) phone = parts[1];
        if (parts.length > 2) email = parts[2];
        continue;
      }

      final colonIndex = content.indexOf(':');
      if (colonIndex > 0) {
        final key = content.substring(0, colonIndex).trim().toLowerCase();
        final value = content.substring(colonIndex + 1).trim();
        if (key == 'linkedin') {
          linkedInUrl = _ensureHttps(value);
        } else if (key == 'linkedin-en') {
          linkedInEnUrl = _ensureHttps(value);
        } else if (key == 'github') {
          githubUrl = _ensureHttps(value);
        } else if (key.startsWith('portf')) {
          portfolioUrl = _ensureHttps(value);
        }
        continue;
      }

      if (content.toLowerCase().contains('disponível') ||
          content.toLowerCase().contains('disponivel')) {
        availability = content;
      }
    }

    return CvContactInfo(
      location: location,
      phone: phone,
      email: email,
      linkedInUrl: linkedInUrl,
      linkedInEnUrl: linkedInEnUrl.isNotEmpty ? linkedInEnUrl : linkedInUrl,
      githubUrl: githubUrl,
      portfolioUrl: portfolioUrl,
      availability: availability,
    );
  }

  static String _parseParagraph(List<String> lines) {
    return lines
        .map((l) => _stripMarkdown(l.trim()))
        .where((l) => l.isNotEmpty)
        .join(' ');
  }

  static List<CvExperience> _parseExperiences(List<String> lines) {
    final result = <CvExperience>[];
    String? role;
    String? company;
    String? period;
    var bullets = <String>[];

    void flush() {
      if (role != null) {
        result.add(
          CvExperience(
            role: role,
            company: company ?? '',
            period: period ?? '',
            bullets: List.unmodifiable(bullets),
            isActive: (period ?? '').toLowerCase().contains('atual'),
          ),
        );
      }
    }

    for (final raw in lines) {
      final trimmed = raw.trim();
      if (trimmed.isEmpty) continue;

      if (trimmed.startsWith('### ')) {
        flush();
        bullets = <String>[];
        final header = _stripMarkdown(trimmed.substring(4).trim());
        final parts = header.split('|').map((p) => p.trim()).toList();
        role = parts.isNotEmpty ? parts[0] : header;
        company = parts.length > 1 ? parts[1] : '';
        period = parts.length > 2 ? parts[2] : '';
      } else if (trimmed.startsWith('- ')) {
        bullets.add(_stripMarkdown(trimmed.substring(2).trim()));
      } else if (bullets.isNotEmpty) {
        bullets[bullets.length - 1] =
            '${bullets.last} ${_stripMarkdown(trimmed)}';
      }
    }
    flush();

    return List.unmodifiable(result);
  }

  static List<CvProject> _parseProjects(List<String> lines) {
    final result = <CvProject>[];
    String? title;
    String? stack;
    String? url;
    final summaryLines = <String>[];
    var bullets = <String>[];

    void flush() {
      if (title != null) {
        result.add(
          CvProject(
            title: title,
            stack: stack ?? '',
            url: url ?? '',
            summary: summaryLines.join(' ').trim(),
            bullets: List.unmodifiable(bullets),
          ),
        );
      }
    }

    for (final raw in lines) {
      final trimmed = raw.trim();
      if (trimmed.isEmpty) continue;

      if (trimmed.startsWith('### ')) {
        flush();
        summaryLines.clear();
        bullets = <String>[];
        final header = _stripMarkdown(trimmed.substring(4).trim());
        final parts = header.split('|').map((p) => p.trim()).toList();
        title = parts.isNotEmpty ? parts[0] : header;
        stack = parts.length > 1 ? parts[1] : '';
        url = parts.length > 2 ? _ensureHttps(parts[2]) : '';
      } else if (trimmed.startsWith('- ')) {
        bullets.add(_stripMarkdown(trimmed.substring(2).trim()));
      } else if (bullets.isNotEmpty) {
        bullets[bullets.length - 1] =
            '${bullets.last} ${_stripMarkdown(trimmed)}';
      } else {
        summaryLines.add(_stripMarkdown(trimmed));
      }
    }
    flush();

    return List.unmodifiable(result);
  }

  static List<CvSkillCategory> _parseTechnicalSkills(List<String> lines) {
    final result = <CvSkillCategory>[];
    for (final raw in lines) {
      final trimmed = raw.trim();
      if (!trimmed.startsWith('- ')) continue;
      final content = _stripMarkdown(trimmed.substring(2).trim());
      final colonIndex = content.indexOf(':');
      if (colonIndex <= 0) continue;
      final category = content.substring(0, colonIndex).trim();
      final rest = content.substring(colonIndex + 1).trim();
      final items = _splitSkillItems(rest);
      result.add(CvSkillCategory(category: category, items: items));
    }
    return List.unmodifiable(result);
  }

  static List<String> _splitSkillItems(String text) {
    final items = <String>[];
    final buffer = StringBuffer();
    var depth = 0;

    for (var i = 0; i < text.length; i++) {
      final char = text[i];
      if (char == '(') depth++;
      if (char == ')' && depth > 0) depth--;

      if (char == ',' && depth == 0) {
        final item = buffer.toString().trim();
        if (item.isNotEmpty) items.add(item);
        buffer.clear();
      } else {
        buffer.write(char);
      }
    }

    final tail = buffer.toString().trim();
    if (tail.isNotEmpty) items.add(tail);
    return List.unmodifiable(items);
  }

  static List<CvSoftSkill> _parseSoftSkills(List<String> lines) {
    final result = <CvSoftSkill>[];
    for (final raw in lines) {
      final trimmed = raw.trim();
      if (trimmed.startsWith('- ')) {
        final content = _stripMarkdown(trimmed.substring(2).trim());
        final colonIndex = content.indexOf(':');
        if (colonIndex > 0) {
          result.add(
            CvSoftSkill(
              title: content.substring(0, colonIndex).trim(),
              description: content.substring(colonIndex + 1).trim(),
            ),
          );
        }
      } else if (trimmed.isNotEmpty && result.isNotEmpty) {
        final last = result.last;
        result[result.length - 1] = CvSoftSkill(
          title: last.title,
          description: '${last.description} ${_stripMarkdown(trimmed)}',
        );
      }
    }
    return List.unmodifiable(result);
  }

  static List<CvEducation> _parseEducation(List<String> lines) {
    return List.unmodifiable(
      lines
          .map((l) => l.trim())
          .where((l) => l.startsWith('- '))
          .map((l) => CvEducation(rawText: _stripMarkdown(l.substring(2).trim())))
          .toList(),
    );
  }

  static List<CvCertificationGroup> _parseCertifications(List<String> lines) {
    final groups = <CvCertificationGroup>[];
    String? currentTitle;
    var items = <String>[];

    void flush() {
      if (currentTitle != null) {
        groups.add(
          CvCertificationGroup(
            title: currentTitle,
            items: List.unmodifiable(items),
          ),
        );
      }
    }

    for (final raw in lines) {
      final trimmed = raw.trim();
      if (trimmed.isEmpty) continue;

      final isNestedBullet =
          (raw.startsWith('  ') || raw.startsWith('\t')) && trimmed.startsWith('- ');
      if (isNestedBullet) {
        items.add(_stripMarkdown(trimmed.substring(2).trim()));
      } else if (trimmed.startsWith('- ')) {
        flush();
        currentTitle = _stripMarkdown(trimmed.substring(2).trim());
        items = <String>[];
      } else if (items.isNotEmpty) {
        items[items.length - 1] = '${items.last} ${_stripMarkdown(trimmed)}';
      }
    }
    flush();

    return List.unmodifiable(groups);
  }

  static List<CvLanguage> _parseLanguages(List<String> lines) {
    final result = <CvLanguage>[];
    for (final raw in lines) {
      final trimmed = raw.trim();
      if (!trimmed.startsWith('- ')) continue;
      final content = _stripMarkdown(trimmed.substring(2).trim());
      final colonIndex = content.indexOf(':');
      if (colonIndex <= 0) continue;
      result.add(
        CvLanguage(
          name: content.substring(0, colonIndex).trim(),
          level: content.substring(colonIndex + 1).trim(),
        ),
      );
    }
    return List.unmodifiable(result);
  }

  static CvHighlights _extractHighlights({
    required String summary,
    required List<CvExperience> experiences,
  }) {
    final allExperienceText =
        experiences.expand((e) => e.bullets).join(' ');

    final yearsMatch = RegExp(r'(\d+)\s+anos').firstMatch(summary);
    final years = yearsMatch != null ? '${yearsMatch.group(1)}+' : '6+';

    final downloadsMatch =
        RegExp(r'(\d+)\s*mil\s+downloads', caseSensitive: false)
            .firstMatch(summary);
    final downloads =
        downloadsMatch != null ? '${downloadsMatch.group(1)}K+' : '5K+';

    final clinicsMatch =
        RegExp(r'(\d+)\s+unidades', caseSensitive: false).firstMatch(summary);
    final clinics = clinicsMatch != null ? clinicsMatch.group(1)! : '9';

    final profilesMatch =
        RegExp(r'([\d.]+)\s+perfis', caseSensitive: false)
            .firstMatch(allExperienceText);
    var profiles = '3K+';
    if (profilesMatch != null) {
      final numeric =
          int.tryParse(profilesMatch.group(1)!.replaceAll('.', ''));
      if (numeric != null && numeric >= 1000) {
        profiles = '${numeric ~/ 1000}K+';
      } else if (numeric != null) {
        profiles = '$numeric+';
      }
    }

    return CvHighlights(
      yearsExperience: years,
      playStoreDownloads: downloads,
      activeClinics: clinics,
      activeProfiles: profiles,
    );
  }

  static String _stripMarkdown(String input) {
    return input.replaceAll('**', '').trim();
  }

  static String _ensureHttps(String url) {
    final clean = _stripMarkdown(url);
    if (clean.isEmpty) return clean;
    if (clean.startsWith('http://') || clean.startsWith('https://')) {
      return clean;
    }
    return 'https://$clean';
  }
}
