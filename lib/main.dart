import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'store.dart';

Future<void> main() async {
  // Inicializar Flutter.
  WidgetsFlutterBinding.ensureInitialized();

  try {
    // Inicializar Hive.
    await Hive.initFlutter();

    // Abrir las cajas de almacenamiento.
    final movements =
    await Hive.openBox<dynamic>('movements_v1');

    final settings =
    await Hive.openBox<dynamic>('settings_v1');

    // Ejecutar la aplicación.
    runApp(
      FinanceApp(
        store: FinanceStore(movements, settings),
      ),
    );
  } catch (_) {
    // Mostrar un mensaje si ocurre un error.
    runApp(
      const MaterialApp(
        home: Scaffold(
          body: Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Text(
                'No se pudieron abrir los datos locales. '
                    'Cierra y vuelve a abrir la aplicación.',
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class FinanceApp extends StatelessWidget {
  const FinanceApp({
    super.key,
    required this.store,
  });

  final FinanceStore store;

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Mis finanzas',
    debugShowCheckedModeBanner: false,

    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.teal,
      ),
      useMaterial3: true,
    ),

    // Pantalla temporal para la lección 3.
    home: const Scaffold(
      body: Center(
        child: Text('Hive listo'),
      ),
    ),
  );
}
