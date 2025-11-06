import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_morty/core/cubit/cubit/settings_cubit.dart';
import 'package:rick_morty/features/settings/presentation/widgets/widgets.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  @override
  Widget build(BuildContext context) {
    final brightness = context.watch<SettingsCubit>().state.brightness;

    return Scaffold(
      appBar: AppBar(title: Text('Settings Page'), centerTitle: true),
      body: Column(
        children: [
          SettingsTile(
            icon: Icons.dark_mode_outlined,
            iconColor: Colors.purple,
            title: 'Dark Theme',

            trailing: CupertinoSwitch(
              value: brightness == Brightness.dark,
              onChanged: (bool value) {
                _darkThemeSwitch(context, value);
              },
            ),
          ),
        ],
      ),
    );
  }

  void _darkThemeSwitch(BuildContext context, bool value) {
    context.read<SettingsCubit>().setTheme(
      value ? Brightness.dark : Brightness.light,
    );
  }
}
