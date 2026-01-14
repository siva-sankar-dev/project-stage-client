import 'package:client_app/app/session/session.dart';
import 'package:client_app/modules/onboarding/onboarding.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

void init() {
  registerSession(sl);
  registerOnboarding(sl);
}
