import 'package:flutter_test/flutter_test.dart';
import 'package:tareasuni/utils/validators.dart';

void main() {
  group('validateEmail', () {
    test('rechaza correo vacío', () {
      expect(validateEmail(''), 'Ingresa tu correo electrónico');
    });

    test('acepta correo válido', () {
      expect(validateEmail('estudiante@universidad.edu'), isNull);
    });

    test('rechaza correo sin dominio', () {
      expect(validateEmail('estudiante@'), 'Ingresa un correo válido');
    });
  });

  group('validateTaskTitle', () {
    test('rechaza título vacío', () {
      expect(validateTaskTitle('   '), 'El título es obligatorio');
    });

    test('acepta título de 80 caracteres', () {
      expect(validateTaskTitle('A' * 80), isNull);
    });

    test('rechaza título mayor a 80 caracteres', () {
      expect(validateTaskTitle('A' * 81), 'El título no puede superar 80 caracteres');
    });
  });
}
