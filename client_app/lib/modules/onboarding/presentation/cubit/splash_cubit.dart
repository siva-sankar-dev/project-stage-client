import 'package:client_app/app/utils/ui_manager.dart';
import 'package:client_app/modules/onboarding/domain/services/session_service.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// MARK: - State
class SplashState extends Equatable {
  final UI ui;
  const SplashState({required this.ui});

  factory SplashState.initial() => const SplashState(ui: UI());

  SplashState copyWith({UI? ui}) {
    return SplashState(ui: ui ?? this.ui);
  }

  @override
  List<Object?> get props => [ui];
}

// MARK: - Cubit
class SplashCubit extends Cubit<SplashState> {
  final SessionService _service;
  SplashCubit(this._service) : super(SplashState.initial());

  Future<void> validateSession() async {
    final result = await _service.validateSession();
    result.fold((ok) {
      if (ok.isAuthenticated) {
        emit(state.copyWith(ui: state.ui.navigateTo(.app)));
        return;
      }
      if (ok.onboardingSkipped) {
        emit(state.copyWith(ui: state.ui.navigateTo(.app)));
        return;
      }

      emit(state.copyWith(ui: state.ui.navigateTo(.onboarding)));
      return;
    }, (err) {});
  }
}
