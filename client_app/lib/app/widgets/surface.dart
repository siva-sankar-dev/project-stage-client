import 'package:flutter/material.dart';

class Surface extends StatefulWidget {
  const Surface({
    super.key,
    this.appBar,
    required this.body,
    this.floatingActionButton,
    this.floatingActionButtonLocation,
    this.bottomNavigationBar,
    this.drawer,
    this.endDrawer,
    this.primaryColor,
    this.secondaryColor,
    this.resizeToAvoidBottomInset = true,
  });

  // Scaffold parts
  final PreferredSizeWidget? appBar;
  final Widget body;
  final Widget? floatingActionButton;
  final FloatingActionButtonLocation? floatingActionButtonLocation;
  final Widget? bottomNavigationBar;
  final Widget? drawer;
  final Widget? endDrawer;
  final bool resizeToAvoidBottomInset;

  // Gradient colors
  final Color? primaryColor;
  final Color? secondaryColor;

  @override
  State<Surface> createState() => _SurfaceState();
}

class _SurfaceState extends State<Surface> {
  /// 0.0 → full gradient
  /// 1.0 → solid bottom color
  double _scrollFactor = 0.0;

  void _handleScroll(double offset) {
    // Change 120 to control how fast gradient disappears
    final value = (offset / 120).clamp(0.0, 1.0);

    if (value != _scrollFactor) {
      setState(() {
        _scrollFactor = value;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    final topColor = widget.primaryColor ?? scheme.surfaceBright;
    final bottomColor = widget.secondaryColor ?? scheme.surface;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOut,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            // Top color fades into bottom color while scrolling
            Color.lerp(topColor, bottomColor, _scrollFactor)!,
            bottomColor,
          ],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        resizeToAvoidBottomInset: widget.resizeToAvoidBottomInset,
        appBar: widget.appBar,
        floatingActionButton: widget.floatingActionButton,
        floatingActionButtonLocation: widget.floatingActionButtonLocation,
        bottomNavigationBar: widget.bottomNavigationBar,
        drawer: widget.drawer,
        endDrawer: widget.endDrawer,

        /// Listen to scroll events from ANY scrollable inside body
        body: NotificationListener<ScrollNotification>(
          onNotification: (notification) {
            if (notification.metrics.axis == Axis.vertical) {
              _handleScroll(notification.metrics.pixels);
            }
            return false;
          },
          child: widget.body,
        ),
      ),
    );
  }
}
