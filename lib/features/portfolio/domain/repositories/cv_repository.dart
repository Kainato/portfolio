import '../entities/cv_profile.dart';

/// Contract for loading the portfolio profile, independent of its source.
abstract class CvRepository {
  Future<CvProfile> loadProfile();
}
