// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_blog/data/repository/user_repository.dart';

void main() async {
  UserRepository repo = UserRepository.instance;
  await repo.login("ssar", "1234");
  await repo.autoLogin('eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzUxMiJ9.eyJpbWdVcmwiOiIvaW1hZ2VzLzEucG5nIiwic3ViIjoibWV0YWNvZGluZyIsImlkIjoxLCJleHAiOjE3NzgzNzI2MTAsInVzZXJuYW1lIjoic3NhciJ9.qYS7Mp65e2B5YXR-yNA25HDKEEx6IgeL5d6uJRdfD5Ga5UGoBCYW6TF2W5mf_s_-XT8JQXLIPeS0lRK72PgmQw');
}
