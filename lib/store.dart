import 'package:hive_flutter/hive_flutter.dart';
import 'domain.dart';

class FinanceStore {
  // Constructor del repositorio.
  FinanceStore(this.movements, this.settings);

  // Cajas de almacenamiento de Hive.
  final Box<dynamic> movements;
  final Box<dynamic> settings;

  // Obtener todos los movimientos ordenados por fecha e ID.
  List<Movement> get all => movements.keys
      .map((key) => Movement.fromMap(
    key as int,
    movements.get(key) as Map,
  ))
      .toList()
    ..sort((a, b) {
      final byDate = b.date.compareTo(a.date);

      return byDate != 0
          ? byDate
          : b.id!.compareTo(a.id!);
    });

  // Obtener las categorías existentes o predeterminadas.
  List<String> get categories =>
      List<String>.from(
        settings.get(
          'categories',
          defaultValue: <String>[
            'Alimentación',
            'Transporte',
            'Vivienda',
            'Salud',
            'Entretenimiento',
            'Salario',
            'Otros',
          ],
        ) as List,
      );

  // Añadir una nueva categoría.
  Future<void> addCategory(String name) async {
    final clean = name.trim();

    // Validar la longitud del nombre.
    if (clean.isEmpty || clean.length > 40) {
      throw ArgumentError('Usa entre 1 y 40 caracteres.');
    }

    final current = categories;

    // Validar el nombre reservado.
    if (clean.toLowerCase() == 'todas') {
      throw ArgumentError(
        'Todas es un nombre reservado para los filtros.',
      );
    }

    // Evitar categorías duplicadas.
    if (current.any(
          (c) => c.toLowerCase() == clean.toLowerCase(),
    )) {
      throw ArgumentError('La categoría ya existe.');
    }

    // Guardar la lista actualizada.
    await settings.put('categories', [...current, clean]);
  }

  // Crear o editar un movimiento.
  Future<void> save(Movement item) async {
    // Validar los datos del movimiento.
    if (!['ingreso', 'gasto'].contains(item.type) ||
        item.cents <= 0 ||
        !categories.contains(item.category)) {
      throw ArgumentError('Movimiento inválido.');
    }

    if (item.id == null) {
      // Crear un movimiento nuevo.
      await movements.add(item.toMap());
    } else {
      // Actualizar un movimiento existente.
      await movements.put(item.id, item.toMap());
    }
  }

  // Eliminar un movimiento por su identificador.
  Future<void> delete(int id) => movements.delete(id);

  // Consultar el presupuesto de un mes.
  int budget(DateTime month) =>
      settings.get(
        'budget:${monthKey(month)}',
        defaultValue: 0,
      ) as int;

  // Guardar el presupuesto mensual.
  Future<void> saveBudget(DateTime month, int cents) async {
    if (cents <= 0) {
      throw ArgumentError('El presupuesto debe ser positivo.');
    }

    await settings.put('budget:${monthKey(month)}', cents);
  }

  // Eliminar el presupuesto de un mes.
  Future<void> removeBudget(DateTime month) =>
      settings.delete('budget:${monthKey(month)}');
}
