import 'package:client_app/app/utils/constants.dart';
import 'package:client_app/app/utils/router.dart';
import 'package:client_app/app/widgets/surface.dart';
import 'package:declar_ui/declar_ui.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  bool isLastSlide = false;
  final PageController _controller = PageController();
  final _slides = [
    _OnboardingSlide(
      title: "Welcome to Spotlight",
      description: "The best way to manage your events",
      image: Assets.onboarding1,
    ),
    _OnboardingSlide(
      title: "Create Events",
      description: "Create and manage your events with ease",
      image: Assets.onboarding2,
    ),
    _OnboardingSlide(
      title: "Join Events",
      description: "Join events created by others",
      image: Assets.onboarding3,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Surface(
      body: SafeArea(
        child: Stack([
          PageView.builder(
            controller: _controller,
            itemCount: _slides.length,
            onPageChanged: (value) {
              setState(() {
                isLastSlide = value == _slides.length - 1;
              });
            },
            itemBuilder: (context, index) {
              final slide = _slides[index];
              return Column([
                Image.asset(slide.image).frame(width: context.maxHeight * 0.3),
                Text(slide.title, style: context.textTheme.titleLarge),
                Text(slide.description, style: context.textTheme.bodyMedium),
              ]).mainAlign(.center);
            },
          ),
          Positioned(
            top: 0,
            right: 0,
            child: When(
              condition: isLastSlide == true,
              then: MaterialButton(
                shape: RoundedRectangleBorder(borderRadius: DRadius.chipRadius),
                onPressed: () {
                  context.pushReplacementTo(.auth);
                },
                color: context.colorScheme.primary,
                child: Text("Continue"),
              ),
              otherwise: TextButton(
                onPressed: () {
                  context.pushReplacementTo(.auth);
                },
                child: Text("Skip"),
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: SmoothPageIndicator(
              effect: WormEffect(
                activeDotColor: context.colorScheme.primary,
                dotColor: context.colorScheme.surfaceContainerHigh,
              ),
              controller: _controller,
              count: _slides.length,
            ).center(),
          ),
        ]),
      ).padding(all: DSpacing.medium),
    );
  }
}

class _OnboardingSlide {
  final String title;
  final String description;
  final String image;

  _OnboardingSlide({
    required this.title,
    required this.description,
    required this.image,
  });
}
