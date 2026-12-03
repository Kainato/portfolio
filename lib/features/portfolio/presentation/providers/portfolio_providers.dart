import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/cv_repository.dart';
import '../../domain/entities/cv_profile.dart';
import '../../domain/repositories/cv_repository.dart';

final cvRepositoryProvider = Provider<CvRepository>((ref) {
  return AssetCvRepository();
});

final cvProfileProvider = FutureProvider<CvProfile>((ref) async {
  return ref.read(cvRepositoryProvider).loadProfile();
});

/// Overridden in `main.dart` with the loaded PT → EN CV map.
final cvEnTranslationsProvider = Provider<Map<String, String>>(
  (ref) => const {},
);
