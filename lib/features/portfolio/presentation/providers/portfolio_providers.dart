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
