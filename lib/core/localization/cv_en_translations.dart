import 'dart:convert';

import 'package:flutter/services.dart';

const cvEnTranslationsAssetPath = 'assets/cv_en.json';

/// Loads the PT → EN map for CV content from [cvEnTranslationsAssetPath].
Future<Map<String, String>> loadCvEnTranslations([AssetBundle? bundle]) async {
  final raw = await (bundle ?? rootBundle).loadString(
    cvEnTranslationsAssetPath,
  );
  final decoded = jsonDecode(raw) as Map<String, dynamic>;
  return decoded.map((key, value) => MapEntry(key, value as String));
}
