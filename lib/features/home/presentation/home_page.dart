import 'package:flexi/app/config/app_config.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final config = context.read<AppConfig>();

    return Scaffold(
      appBar: AppBar(title: const Text('Flexi')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Welcome to Flexi'),
            const SizedBox(height: 16),
            Text('Flavor: ${config.flavor.name}'),
            Text('API: ${config.apiUrl}'),
          ],
        ),
      ),
    );
  }
}
