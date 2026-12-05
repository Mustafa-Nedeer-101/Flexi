import 'package:flexi/app/app.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flexi/app/config/app_config.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  final config = AppConfig.fromEnvironment();

  runApp(RepositoryProvider.value(value: config, child: const FlexiApp()));
}
