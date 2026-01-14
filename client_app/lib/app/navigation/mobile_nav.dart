import 'dart:ui';

import 'package:client_app/app/utils/router.dart';
import 'package:client_app/app/widgets/surface.dart';
import 'package:client_app/modules/events/presentation/view/events_view.dart';
import 'package:client_app/modules/home/presentation/view/home_view.dart';
import 'package:client_app/modules/profile/presentation/view/profile_view.dart';
import 'package:declar_ui/declar_ui.dart';

class MobileNav extends StatefulWidget {
  const MobileNav({super.key});

  @override
  State<MobileNav> createState() => _MobileNavState();
}

class _MobileNavState extends State<MobileNav>
    with SingleTickerProviderStateMixin {
  int _currentIndex = 0;
  int _previousIndex = 0;
  late AnimationController _slideController;
  late Animation<double> _slideAnimation;
  bool _isActionPressed = false;

  static const List<_NavItem> _navItems = [
    _NavItem(label: "Home", icon: Icons.home, view: HomeView()),
    _NavItem(label: "Events", icon: Icons.event, view: EventsView()),
    _NavItem(label: "Profile", icon: Icons.person, view: ProfileView()),
  ];

  @override
  void initState() {
    super.initState();
    _slideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _slideAnimation = CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  void dispose() {
    _slideController.dispose();
    super.dispose();
  }

  void _onItemTapped(int index) {
    if (_currentIndex == index) return;

    setState(() {
      _previousIndex = _currentIndex;
      _currentIndex = index;
    });

    _slideController.forward(from: 0);
  }

  void _onActionButtonTapped() {
    context.pushTo(.tickets);
  }

  @override
  Widget build(BuildContext context) {
    return Surface(
      body: Stack([
        // 🔹 Main content
        Positioned.fill(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 0),
            child: _buildBody(),
          ),
        ),

        // 🔹 Floating Bottom Nav
        Positioned(
          left: 0,
          right: 0,
          bottom: DSpacing.large,
          child: Row([
            _buildBottomNav(context).expanded(),
            _buildActionButton(context),
          ]).padding(horizontal: DSpacing.small),
        ),
      ]),
    );
  }

  Widget _buildBody() {
    return _navItems[_currentIndex].view;
  }

  Widget _buildBottomNav(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: DSpacing.medium),
      child: ClipRRect(
        borderRadius: DRadius.chipRadius,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
          child: Container(
            height: 64,
            decoration: BoxDecoration(
              borderRadius: DRadius.chipRadius,
              // Semi-transparent glass surface
              color: context.colorScheme.surfaceContainerHigh.withValues(
                alpha: 0.5,
              ),
              border: Border.all(color: context.colorScheme.outline),
              boxShadow: [
                BoxShadow(
                  color: context.colorScheme.onSurface.withValues(alpha: 0.1),
                  blurRadius: 24,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: Stack([
              _SlidingIndicator(
                currentIndex: _currentIndex,
                previousIndex: _previousIndex,
                itemCount: _navItems.length,
                animation: _slideAnimation,
                color: context.colorScheme.surfaceContainer.withValues(
                  alpha: 0.7,
                ),
                borderColor: context.colorScheme.outline.withValues(alpha: 0.5),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                List.generate(
                  _navItems.length,
                  (index) => _NavBarItem(
                    key: ValueKey(index),
                    item: _navItems[index],
                    index: index,
                    currentIndex: _currentIndex,
                    animation: _slideAnimation,
                    onTap: _onItemTapped,
                  ),
                ),
              ),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isActionPressed = true),
      onTapUp: (_) {
        setState(() => _isActionPressed = false);
        _onActionButtonTapped();
      },
      onTapCancel: () => setState(() => _isActionPressed = false),
      child: AnimatedScale(
        scale: _isActionPressed ? 0.9 : 1.0,
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeInOut,
        child: ClipOval(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeInOut,
              height: 64,
              width: 64,
              decoration: BoxDecoration(
                color: context.colorScheme.surfaceContainerHigh.withValues(
                  alpha: 0.5,
                ),
                borderRadius: DRadius.fullRadius,
                border: .all(
                  color: _isActionPressed
                      ? context.colorScheme.primary
                      : context.colorScheme.outline,
                  width: _isActionPressed ? 2.0 : 1.0,
                ),
                boxShadow: [
                  BoxShadow(
                    color: _isActionPressed
                        ? context.colorScheme.primary.withValues(alpha: 0.3)
                        : Colors.black.withValues(alpha: 0.1),
                    blurRadius: _isActionPressed ? 12 : 20,
                    offset: _isActionPressed
                        ? const Offset(0, 4)
                        : const Offset(0, 8),
                  ),
                ],
              ),
              child: Column([
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeInOut,
                  child: Icon(
                    Icons.confirmation_num,
                    color: _isActionPressed
                        ? context.colorScheme.primary
                        : context.colorScheme.onSurface,
                    size: 24,
                  ),
                ),
                const SizedBox(height: 4),
                AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeInOut,
                  style: TextStyle(
                    color: _isActionPressed
                        ? context.colorScheme.primary
                        : context.colorScheme.onSurface,
                    fontSize: 12,
                    fontWeight: _isActionPressed
                        ? FontWeight.w700
                        : FontWeight.w600,
                    height: 1,
                  ),
                  child: const Text("Tickets"),
                ),
              ]).mainAlign(.center),
            ),
          ),
        ),
      ),
    );
  }
}

/// 🔹 Optimized sliding indicator - only rebuilds on animation changes
class _SlidingIndicator extends AnimatedWidget {
  final int currentIndex;
  final int previousIndex;
  final int itemCount;
  final Color color;
  final Color borderColor;

  const _SlidingIndicator({
    required this.currentIndex,
    required this.previousIndex,
    required this.itemCount,
    required Animation<double> animation,
    required this.color,
    required this.borderColor,
  }) : super(listenable: animation);

  Animation<double> get _animation => listenable as Animation<double>;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _NavIndicatorPainter(
        currentIndex: currentIndex,
        previousIndex: previousIndex,
        itemCount: itemCount,
        progress: _animation.value,
        color: color,
        borderColor: borderColor,
      ),
      size: Size.infinite,
    );
  }
}

/// 🔹 Optimized nav item - only rebuilds when state changes
class _NavBarItem extends StatelessWidget {
  final _NavItem item;
  final int index;
  final int currentIndex;
  final Animation<double> animation;
  final ValueChanged<int> onTap;

  const _NavBarItem({
    super.key,
    required this.item,
    required this.index,
    required this.currentIndex,
    required this.animation,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool isActive = index == currentIndex;

    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => onTap(index),
        child: Container(
          height: 64,
          alignment: Alignment.center,
          child: AnimatedBuilder(
            animation: animation,
            builder: (context, child) {
              // Only animate scale during transition
              final double scale = isActive
                  ? 1.0 + (animation.value * 0.15)
                  : 1.0;

              return Transform.scale(scale: scale, child: child);
            },
            child: Column([
              Icon(
                item.icon,
                color: isActive
                    ? context.colorScheme.primary
                    : context.colorScheme.onSurface,
                size: 24,
              ),
              const SizedBox(height: 4),
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeInOut,
                style: TextStyle(
                  color: isActive
                      ? context.colorScheme.primary
                      : context.colorScheme.onSurface,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  height: 1,
                ),
                child: Text(
                  item.label,
                  maxLines: 1,
                  overflow: TextOverflow.clip,
                ),
              ),
            ]).size(.min),
          ),
        ),
      ),
    );
  }
}

/// 🔹 Optimized custom painter with interpolation between indices
class _NavIndicatorPainter extends CustomPainter {
  final int currentIndex;
  final int previousIndex;
  final int itemCount;
  final double progress;
  final Color color;
  final Color borderColor;

  _NavIndicatorPainter({
    required this.currentIndex,
    required this.previousIndex,
    required this.itemCount,
    required this.progress,
    required this.color,
    required this.borderColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final itemWidth = size.width / itemCount;
    final indicatorWidth = itemWidth * 0.7;
    final indicatorHeight = size.height * 0.85;

    // Interpolate between previous and current position
    final double startPos = (previousIndex + 0.5) * itemWidth;
    final double endPos = (currentIndex + 0.5) * itemWidth;
    final double centerX = startPos + (endPos - startPos) * progress;

    final left = centerX - (indicatorWidth / 2);
    final top = (size.height - indicatorHeight) / 2;

    final rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(left, top, indicatorWidth, indicatorHeight),
      const Radius.circular(24),
    );

    // Draw background with anti-aliasing
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;
    canvas.drawRRect(rect, paint);

    // Draw border
    final borderPaint = Paint()
      ..color = borderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..isAntiAlias = true;
    canvas.drawRRect(rect, borderPaint);
  }

  @override
  bool shouldRepaint(_NavIndicatorPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.currentIndex != currentIndex ||
        oldDelegate.previousIndex != previousIndex;
  }

  @override
  bool shouldRebuildSemantics(_NavIndicatorPainter oldDelegate) => false;
}

/// 🔹 Nav item model (immutable)
class _NavItem {
  final String label;
  final IconData icon;
  final Widget view;
  const _NavItem({required this.label, required this.icon, required this.view});
}
