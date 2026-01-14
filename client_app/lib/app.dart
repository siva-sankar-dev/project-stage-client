import 'package:client_app/di.dart';
import 'package:client_app/modules/onboarding/presentation/cubit/auth_cubit.dart';
import 'package:client_app/modules/onboarding/presentation/cubit/splash_cubit.dart';
import 'package:declar_ui/declar_ui.dart';
import 'package:client_app/app/utils/router.dart';
import 'package:client_app/app/utils/themes.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<SplashCubit>()),
        BlocProvider(create: (_) => sl<AuthCubit>()),
      ],
      child: MaterialApp()
          .routerConfig(goRouter)
          .theme(lightTheme)
          .darkTheme(darkTheme),
    );
  }
}
