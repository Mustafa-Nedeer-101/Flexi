import 'package:flexi/app/config/app_config.dart';
import 'package:flexi/features/home/presentation/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(
    RepositoryProvider<AppConfig>(
      create: (_) =>
          AppConfig(flavor: Flavor.dev, apiUrl: 'https://api.dev.example.com'),
      child: MaterialApp(home: const HomePage()),
    ),
  );
}
