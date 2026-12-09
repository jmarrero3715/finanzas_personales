import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:finanzas_personales/domain.dart';
import 'package:finanzas_personales/store.dart';

void main() {
  late Directory directory;
  late FinanceStore store;

  // Preparar Hive antes de cada prueba.
  setUp(() async {
    directory = await Directory.systemTemp.createTemp(
      'finanzas_test_',
    );

    Hive.init(directory.path);

    store = FinanceStore(
      await Hive.openBox('movements'),
      await Hive.openBox('settings'),
    );
  });

  // Limpiar los datos después de cada prueba.
  tearDown(() async {
    await Hive.close();
    await directory.delete(recursive: true);
  });

  // PRUEBA 1: CRUD y persistencia de datos.
  test(
    'CRUD y persistencia después de cerrar y volver a abrir Hive',
        () async {
      // Crear un gasto de $85.00.
      await store.save(
        Movement(
          type: 'gasto',
          cents: 8500,
          category: 'Alimentación',
          date: DateTime(2026, 11, 2),
          note: 'Compra',
        ),
      );

      // Obtener el identificador generado por Hive.
      final id = store.all.single.id!;

      // Editar el gasto a $90.00 conservando su ID.
      await store.save(
        Movement(
          id: id,
          type: 'gasto',
          cents: 9000,
          category: 'Alimentación',
          date: DateTime(2026, 11, 2),
          note: 'Editada',
        ),
      );

      // Añadir una categoría.
      await store.addCategory('Mascotas');

      // Guardar un presupuesto de $600.00.
      await store.saveBudget(DateTime(2026, 11), 60000);

      // Cerrar Hive.
      await Hive.close();

      // Volver a abrir las cajas.
      store = FinanceStore(
        await Hive.openBox('movements'),
        await Hive.openBox('settings'),
      );

      // Comprobar que los datos permanecen guardados.
      expect(store.all.single.cents, 9000);
      expect(store.all.single.id, id);
      expect(store.categories, contains('Mascotas'));

      // Comprobar los presupuestos por mes.
      expect(store.budget(DateTime(2026, 11)), 60000);
      expect(store.budget(DateTime(2026, 12)), 0);

      // Eliminar el movimiento y el presupuesto.
      await store.delete(id);
      await store.removeBudget(DateTime(2026, 11));

      // Comprobar que fueron eliminados.
      expect(store.all, isEmpty);
      expect(store.budget(DateTime(2026, 11)), 0);
    },
  );

  // PRUEBA 2: Validación de categorías.
  test(
    'Rechaza categorías duplicadas y el nombre reservado',
        () async {
      await expectLater(
        store.addCategory(' alimentación '),
        throwsArgumentError,
      );

      await expectLater(
        store.addCategory('Todas'),
        throwsArgumentError,
      );

      await expectLater(
        store.addCategory(''),
        throwsArgumentError,
      );
    },
  );
}
