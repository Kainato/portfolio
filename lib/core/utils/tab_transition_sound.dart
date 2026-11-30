import 'tab_transition_sound_stub.dart'
    if (dart.library.html) 'tab_transition_sound_web.dart' as platform;

/// Plays a short transition cue where browser audio is available.
void playTabTransitionSound() => platform.playTabTransitionSound();
