import 'package:flutter/services.dart';

import '../domain/entities/cv_profile.dart';
import 'cv_markdown_parser.dart';

/// Loads and parses the resume markdown asset (`assets/cv.md`).
class CvRepository {
  CvRepository({
    AssetBundle? bundle,
    this.assetPath = 'assets/cv.md',
  }) : _bundle = bundle ?? rootBundle;

  final AssetBundle _bundle;
  final String assetPath;

  Future<CvProfile> loadProfile() async {
    final rawMarkdown = await _bundle.loadString(assetPath);
    return CvMarkdownParser.parse(rawMarkdown);
  }
}
