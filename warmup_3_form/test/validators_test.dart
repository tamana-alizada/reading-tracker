import 'package:flutter_test/flutter_test.dart';
import 'package:warmup_3_form/validators.dart';

void main() {
  group('validateName', () {
    test('rejects empty names', () {
      expect(validateName('  '), 'Enter your name');
    });

    test('rejects one-character names', () {
      expect(validateName('A'), 'Name must contain at least 2 characters');
    });

    test('accepts a valid name', () {
      expect(validateName('Tamana'), isNull);
    });
  });

  group('validateEmail', () {
    test('rejects empty email', () {
      expect(validateEmail(''), 'Enter your email');
    });

    test('rejects malformed email', () {
      expect(validateEmail('not-an-email'), 'Enter a valid email address');
    });

    test('accepts a valid email', () {
      expect(validateEmail('student@example.com'), isNull);
    });
  });
}
