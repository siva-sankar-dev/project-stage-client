// ------------------------------------------------------------ //
//  splash_view.dart
//
//  Created by Siva Sankar on 2026-01-13.
// ------------------------------------------------------------ //

import 'package:client_app/app/utils/router.dart';
import 'package:client_app/app/utils/ui_manager.dart';
import 'package:client_app/app/widgets/surface.dart';
import 'package:client_app/modules/onboarding/presentation/cubit/splash_cubit.dart';
import 'package:declar_ui/declar_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  late SplashCubit _cubit;

  @override
  void initState() {
    _cubit = context.read<SplashCubit>();
    _cubit.validateSession();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SplashCubit, SplashState>(
      listener: (context, state) {
        final action = state.ui.action;
        if (action is NavigateTo) {
          context.pushReplacementTo(action.route);
        }
      },
      child: Surface(
        body: Center(
          child:
              Container(
                    child: Text("S")
                        .color(context.colorScheme.surface)
                        .size(context.textTheme.displayLarge?.fontSize ?? 0)
                        .center(),
                  )
                  .circle()
                  .size(
                    width: context.maxWidth * 0.5,
                    height: context.maxWidth * 0.5,
                  )
                  .backgroundColor(context.colorScheme.primary),
        ),
      ),
    );
  }
}
