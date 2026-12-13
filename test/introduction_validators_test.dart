import 'package:flutter_test/flutter_test.dart';
import 'package:cat_shelter/utils/introduction_validators.dart';

void main() {
  group('validateName', () {
    test('returns null for valid name', () {
      expect(validateName('Anna'), null);
    });

    test('returns error message for empty name', () {
      expect(validateName(''), 'Некорректное имя');
    });

    test('returns error message for name with only spaces', () {
      expect(validateName('   '), 'Некорректное имя');
    });

    test('returns error message for name with one letter', () {
      expect(validateName('A'), 'Некорректное имя');
    });

    test('returns error message for null name', () {
      expect(validateName(null), 'Некорректное имя');
    });
  });

  group('validateEmail', () {
    test('returns null for valid email', () {
      expect(validateEmail('anna@example.com'), null);
    });

    test('returns error message for empty email', () {
      expect(validateEmail(''), 'Некорректный email');
    });

    test('returns error message for simple string', () {
      expect(validateEmail('hello'), 'Некорректный email');
    });

    test('returns error message for email with missing local part', () {
      expect(validateEmail('@example.com'), 'Некорректный email');
    });

    test('returns error message for email with two @ symbols', () {
      expect(validateEmail('anna@exaple@com'), 'Некорректный email');
    });
  });
}
