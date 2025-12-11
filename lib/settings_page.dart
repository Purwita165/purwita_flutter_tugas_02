import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'theme_bloc.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeCubit>().state;

    return Scaffold(
      body: Center(
        child: SwitchListTile(
          title: const Text("Dark Mode", style: TextStyle(fontSize: 20)),
          value: theme == ThemeMode.dark,
          onChanged: (value) {
            context.read<ThemeCubit>().toggleTheme();
          },
        ),
      ),
    );
  }
}
