import 'package:material_ui/material_ui.dart';

// All animation timings in one place, so the whole app moves the same way.
// Only built-in Flutter animations are used, no animation package.
class AppMotion {
  static const Duration small = Duration(milliseconds: 180); // taps, chips
  static const Duration card = Duration(milliseconds: 300); // cards appear
  static const Duration page = Duration(milliseconds: 350); // new screens
  static const Duration tab = Duration(milliseconds: 250); // tab change
  static const Duration splash = Duration(milliseconds: 900); // splash logo

  static const Curve curve = Curves.easeOutCubic;

  // true when the phone asks for less motion (an accessibility setting).
  // Then the animations are skipped.
  static bool reduced(BuildContext context) {
    return MediaQuery.maybeDisableAnimationsOf(context) ?? false;
  }
}

// Fades a widget in and slides it up a little the first time it is shown.
// delay: wait a bit first, so items can come in one after another.
class FadeSlideIn extends StatelessWidget {
  final Widget child;
  final Duration delay;

  const FadeSlideIn({
    super.key,
    required this.child,
    this.delay = Duration.zero,
  });

  @override
  Widget build(BuildContext context) {
    if (AppMotion.reduced(context)) return child;

    int total = AppMotion.card.inMilliseconds + delay.inMilliseconds;
    double start = delay.inMilliseconds / total;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: total),
      // Nothing happens during the delay, then it moves
      curve: Interval(start, 1, curve: AppMotion.curve),
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 16 * (1 - value)),
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}

// Makes a card or button shrink a little while a finger presses it.
// It only listens, so the tap still goes to the widget inside.
class PressScale extends StatefulWidget {
  final Widget child;

  const PressScale({super.key, required this.child});

  @override
  State<PressScale> createState() => _PressScaleState();
}

class _PressScaleState extends State<PressScale> {
  bool pressed = false;

  void setPressed(bool value) {
    if (pressed != value) {
      setState(() {
        pressed = value;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (AppMotion.reduced(context)) return widget.child;

    return Listener(
      onPointerDown: (event) => setPressed(true),
      onPointerUp: (event) => setPressed(false),
      onPointerCancel: (event) => setPressed(false),
      child: AnimatedScale(
        scale: pressed ? 0.97 : 1.0,
        duration: AppMotion.small,
        curve: Curves.easeInOut,
        child: widget.child,
      ),
    );
  }
}

// How a new screen comes in (Navigator.push):
// it fades in and slides up a little. Used for every screen in the app,
// so the navigation code itself does not change.
class FadeSlidePageTransitionsBuilder extends PageTransitionsBuilder {
  const FadeSlidePageTransitionsBuilder();

  @override
  Duration get transitionDuration => AppMotion.page;

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    if (AppMotion.reduced(context)) return child;

    Animation<double> curved = CurvedAnimation(
      parent: animation,
      curve: AppMotion.curve,
      reverseCurve: Curves.easeInCubic,
    );

    return FadeTransition(
      opacity: curved,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.04),
          end: Offset.zero,
        ).animate(curved),
        child: child,
      ),
    );
  }
}
