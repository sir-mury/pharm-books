import 'dart:convert';
import 'package:argon2id/argon2id.dart';

class AuthService {
  // Generate a cryptographically secure random salt of 16 bytes for password hashing

  String hashPassword(String password) => Argon2id.hashPassword(
    password,
    associatedData: utf8.encode('pharm_books'),
    memoryKiB: 64 * 1024,
    iterations: 3,
    parallelism: 4,
    hashLength: 32,
  );

  bool verifyPassword(String password, String storedHash) {
    try {
      return Argon2id.verifyPassword(
        password,
        storedHash,
        associatedData: utf8.encode('pharm_books'),
      );
    } on FormatException {
      return false; // malformed/corrupt stored hash = no login, don't crash
    }
  }
}
