import 'package:declar_ui/declar_ui.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(DSpacing.medium),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: DSpacing.medium,
        crossAxisSpacing: DSpacing.medium,
        childAspectRatio: 0.75,
      ),
      itemCount: 10,
      itemBuilder: (context, index) {
        return _DummyEventCard(index: index);
      },
    );
  }
}

class _DummyEventCard extends StatelessWidget {
  final int index;

  const _DummyEventCard({required this.index});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        decoration: BoxDecoration(
          borderRadius: DRadius.mediumRadius,
          color: Colors.transparent,
          border: Border.all(color: context.colorScheme.outline),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, [
          // 🖼️ Image placeholder
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(12),
                ),
                color: context.colorScheme.surfaceContainer,
              ),
              child: const Center(child: Icon(Icons.event, size: 40)),
            ),
          ),

          // 📄 Content
          Padding(
            padding: const EdgeInsets.all(DSpacing.small),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, [
              Text(
                'Event Title ${index + 1}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textTheme.titleSmall,
              ),
              const SizedBox(height: 4),
              Text(
                'Location • Date',
                style: context.textTheme.bodySmall?.copyWith(
                  color: context.colorScheme.onSurface.withValues(alpha: 0.6),
                ),
              ),
            ]),
          ),
        ]),
      ),
    );
  }
}
