import 'package:firebase_auth/firebase_auth.dart';
import 'package:flexi/features/auth/data/datasources/firebase_auth_datasource.dart';
import 'package:flexi/features/auth/data/repos/auth_repo_impl.dart';
import 'package:flexi/features/auth/domain/repos/auth_repo.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppDependencies extends StatelessWidget {
  final Widget child;

  const AppDependencies({required this.child, super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<AuthenticationRepository>(
      create: (_) {
        final dataSource = FirebaseAuthDataSource(FirebaseAuth.instance);

        return AuthenticationRepositoryImpl(dataSource);
      },
      child: child,
    );
  }
}
