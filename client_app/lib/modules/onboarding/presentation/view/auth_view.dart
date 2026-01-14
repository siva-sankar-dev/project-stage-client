// ------------------------------------------------------------ //
//  auth_view.dart
//
//  Created by Siva Sankar on 2026-01-13.
// ------------------------------------------------------------ //

import 'package:client_app/app/utils/constants.dart';
import 'package:client_app/app/utils/router.dart';
import 'package:client_app/app/utils/ui_manager.dart';
import 'package:client_app/app/widgets/surface.dart';
import 'package:client_app/modules/onboarding/presentation/cubit/auth_cubit.dart';
import 'package:client_app/modules/onboarding/presentation/widgets/auth_field.dart';
import 'package:declar_ui/declar_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthView extends StatefulWidget {
  const AuthView({super.key});

  @override
  State<AuthView> createState() => _AuthViewState();
}

class _AuthViewState extends State<AuthView> {
  late AuthCubit _cubit;

  @override
  void initState() {
    _cubit = context.read<AuthCubit>();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: _handleListener,
      builder: (context, state) {
        return Surface(
          appBar: AppBar(
            actions: [
              TextButton(
                onPressed: () {
                  _cubit.skipOnboarding();
                },
                child: Text("Skip").color(context.colorScheme.primary),
              ),
            ],
          ),
          body:
              Column([
                    Text("Spotlight")
                        .color(context.colorScheme.primary)
                        .size(context.textTheme.displayLarge?.fontSize ?? 0)
                        .center(),
                    Space.large(),
                    Text("Log into your account"),
                    AuthPhoneField(onChanged: (value) {}),
                    MaterialButton(
                      minWidth: .infinity,
                      height: 40,
                      shape: RoundedRectangleBorder(
                        borderRadius: DRadius.mediumRadius,
                      ),
                      color: context.colorScheme.primary,
                      onPressed: () {},
                      child: Text("Login"),
                    ).center(),
                    Row([
                      Expanded(
                        child: Divider(color: context.colorScheme.outline),
                      ),
                      const SizedBox(width: DSpacing.small),
                      Text(
                        "or continue with",
                        style: context.textTheme.bodySmall,
                      ),
                      const SizedBox(width: DSpacing.small),
                      Expanded(
                        child: Divider(color: context.colorScheme.outline),
                      ),
                    ]).mainAlign(.center),

                    Row([
                      Column([
                        MaterialButton(
                          minWidth: 64,
                          height: 64,
                          onPressed: () {},

                          padding: EdgeInsets.all(DSpacing.medium),
                          shape: RoundedRectangleBorder(
                            borderRadius: .circular(DRadius.button),
                          ),
                          child: Image.asset(
                            Assets.googleIcon,
                          ).frame(height: 40, width: 40),
                        ),
                        Text("Google"),
                      ]),
                    ]).mainAlign(.center),

                    Space.extraLarge(),
                  ])
                  .align(main: .center, cross: .start)
                  .spacing(DSpacing.medium)
                  .padding(all: DSpacing.medium),
        );
      },
    );
  }

  void _handleListener(BuildContext context, AuthState state) {
    final action = state.ui.action;
    if (action is NavigateTo) {
      if (action.replace) {
        context.pushReplacementTo(action.route);
      } else {
        context.pushTo(action.route);
      }
    }
  }
}
