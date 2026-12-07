import 'package:flexi/app/di/app_deps.dart';
import 'package:material_ui/material_ui.dart';

import 'router/app_router.dart';

class FlexiApp extends StatelessWidget {
  const FlexiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AppDependencies(child: MaterialApp.router(routerConfig: appRouter));
  }
}
