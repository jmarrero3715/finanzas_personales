import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:finanzas_personales/main.dart';
import 'package:finanzas_personales/store.dart';

void main() {
  late Directory directory;
  late FinanceStore store;

  // Preparar una base de datos temporal.
  setUp(() async {
    directory = await Directory.systemTemp.createTemp('finanzas_ui_');

    Hive.init(directory.path);

    store = FinanceStore(
      await Hive.openBox('ui_movements'),
      await Hive.openBox('ui_settings'),
    );
  });

  // Limpiar los datos temporales.
  tearDown(() async {
    await Hive.close();
    await directory.delete(recursive: true);
  });

  testWidgets('Registra un gasto y permite editarlo desde el historial', (
    tester,
  ) async {
    // Construir la aplicación.
    await tester.pumpWidget(FinanceApp(store: store));

    // Abrir el formulario.
    await tester.tap(find.byTooltip('Nuevo movimiento'));

    await tester.pumpAndSettle();

    // Escribir la cantidad.
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Cantidad en USD'),
      '85.00',
    );

    // Escribir la descripción.
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Descripción (opcional)'),
      'Compra',
    );

    // Guardar y esperar el cambio en Hive.
    await tester.runAsync(() async {
      final changed = store.movements.watch().first;

      await tester.tap(find.text('Guardar'));

      await changed;
      await store.movements.flush();
    });

    await tester.pumpAndSettle();

    // Comprobar que se guardó el gasto.
    expect(store.all.single.cents, 8500);

    // Abrir el historial.
    await tester.tap(find.text('Historial'));

    await tester.pumpAndSettle();

    // Seleccionar el movimiento existente.
    await tester.tap(find.text('Alimentación · \$85.00'));

    await tester.pumpAndSettle();

    expect(find.text('Editar movimiento'), findsOneWidget);

    // Modificar la cantidad.
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Cantidad en USD'),
      '90.00',
    );

    // Guardar la edición.
    await tester.runAsync(() async {
      final changed = store.movements.watch().first;

      await tester.tap(find.text('Guardar'));

      await changed;
      await store.movements.flush();
    });

    await tester.pumpAndSettle();

    // Verificar que se actualizó el gasto.
    expect(store.all.single.cents, 9000);

    // Verificar que no se duplicó.
    expect(store.all.length, 1);

    // Retirar la interfaz antes de cerrar Hive.
    await tester.pumpWidget(const SizedBox());
  });
}
