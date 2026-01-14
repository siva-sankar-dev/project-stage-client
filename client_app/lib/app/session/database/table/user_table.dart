import 'package:drift/drift.dart';

class Users extends Table {
  TextColumn get email => text().nullable()();
  TextColumn get phone => text().nullable()();

  TextColumn get fullName => text().nullable()();

  TextColumn get dob => text().nullable()();
  TextColumn get gender => text().nullable()();
  TextColumn get address => text().nullable()();

  TextColumn get role =>
      text().withDefault(const Constant('customer'))();

  BoolColumn get onBoardingSkipped =>
      boolean().withDefault(const Constant(false))();

  BoolColumn get isActive =>
      boolean().withDefault(const Constant(true))();

  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
}
