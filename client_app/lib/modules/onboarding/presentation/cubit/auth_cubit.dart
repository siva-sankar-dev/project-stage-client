import 'package:client_app/app/utils/ui_manager.dart';
import 'package:client_app/modules/onboarding/domain/services/session_service.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// MARK: - State
class AuthState extends Equatable {
  final UI ui;
  const AuthState({required this.ui});
  factory AuthState.initial() => const AuthState(ui: UI());
  AuthState copyWith({UI? ui}) {
    return AuthState(ui: ui ?? this.ui);
  }

  @override
  List<Object?> get props => [ui];
}

//*------------------------------------------------------------------------------------------------------------------------*//

// MARK: - Cubit
class AuthCubit extends Cubit<AuthState> {
  final SessionService sessionService;
  AuthCubit({required this.sessionService}) : super(.initial());
  Future<void> skipOnboarding() async {
    emit(state.copyWith(ui: state.ui.startLoading()));
    final res = await sessionService.skipOnboarding();
    res.fold((ok) {
      emit(state.copyWith(ui: state.ui.stopLoading()));
      emit(state.copyWith(ui: state.ui.navigateTo(.app)));
    }, (err) {});
  }
}
