import 'package:uuid/v7monotonic.dart';

String generateUuidV7String() {
  final generator = UuidV7Monotonic();
  return generator.generate();
}
