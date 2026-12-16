import 'package:flutter_test/flutter_test.dart';

import '../lib/domain.dart';

void main() {
  test('Convierte cantidades válidas a centavos', () {
    expect(parseCents('12.35'), 1235);
    expect(parseCents('12,35'), 1235);
    expect(parseCents('12.5'), 1250);
    expect(parseCents('100'), 10000);
  });

  test('Rechaza cantidades inválidas', () {
    expect(parseCents('-5'), isNull);
    expect(parseCents('0'), isNull);
    expect(parseCents('2.345'), isNull);
    expect(parseCents('1,000.50'), isNull);
  });

  test('Muestra correctamente las cantidades', () {
    expect(money(1235), '\$12.35');
    expect(money(5), '\$0.05');
    expect(money(-500), '-\$5.00');
  });

  test('Genera correctamente la clave del mes', () {
    expect(monthKey(DateTime(2026, 11)), '2026-11');
    expect(monthKey(DateTime(2027, 1)), '2027-01');
  });

  test('Muestra correctamente la fecha', () {
    expect(shortDate(DateTime(2026, 12, 7)), '07/12/2026');
  });
}
