import 'dart:html' as html;

/// Plays the portfolio's lightweight, locally bundled tab transition sound.
void playTabTransitionSound() {
  final sound = html.AudioElement(
    Uri.base.resolve('assets/assets/home/tab_transition.wav').toString(),
  )..volume = .62;
  sound.load();
  sound.play().catchError((_) {});
}
