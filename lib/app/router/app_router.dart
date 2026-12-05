import 'package:flexi/features/home/presentation/home_page.dart' show HomePage;
import 'package:go_router/go_router.dart';

final GoRouter appRouter = GoRouter(
  routes: [GoRoute(path: '/', builder: (context, state) => const HomePage())],
);
