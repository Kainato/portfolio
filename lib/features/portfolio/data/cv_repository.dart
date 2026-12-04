import 'package:flutter/services.dart';

import '../domain/entities/cv_profile.dart';
import '../domain/repositories/cv_repository.dart';
import 'cv_markdown_parser.dart';

/// Loads and parses the resume markdown asset (`assets/cv.md`).
class AssetCvRepository implements CvRepository {
  AssetCvRepository({AssetBundle? bundle, this.assetPath = 'assets/cv.md'})
    : _bundle = bundle ?? rootBundle;

  final AssetBundle _bundle;
  final String assetPath;

  @override
  Future<CvProfile> loadProfile() async {
    final rawMarkdown = await _bundle.loadString(assetPath);
    return CvMarkdownParser.parse(rawMarkdown);
  }
}
