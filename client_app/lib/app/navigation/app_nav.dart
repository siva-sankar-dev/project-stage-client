import 'package:declar_ui/declar_ui.dart';
import 'package:flutter/foundation.dart';
import 'mobile_nav.dart';
import 'web_nav.dart';

class AppNav extends StatelessWidget {
  const AppNav({super.key});

  static const double webBreakpoint = 800;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWebLayout = kIsWeb || constraints.maxWidth >= webBreakpoint;

        return When(
          condition: isWebLayout,
          then: const WebNav(),
          otherwise: const MobileNav(),
        );
      },
    );
  }
}
