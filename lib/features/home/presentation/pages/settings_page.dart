import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_order/core/app_cubit/app_cubit.dart';
import 'package:my_order/core/constants/locales.dart';
import 'package:my_order/core/constants/strings.dart';
import 'package:my_order/core/widgets/my_app_bar.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    AppCubit appCubit = context.read();

    return Scaffold(
      appBar: myAppBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Text(STR.theme(), style: theme.primaryTextTheme.bodyLarge),
              RadioGroup(
                onChanged: (ThemeMode? themeMode) =>
                    appCubit.setTheme(themeMode!),
                groupValue: appCubit.state.appTheme,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Radio(value: ThemeMode.light),
                    Text(STR.light()),
                    Radio(value: ThemeMode.dark),
                    Text(STR.dark()),
                    Radio(value: ThemeMode.system),
                    Text(STR.system()),
                  ],
                ),
              ),
              SizedBox(height: 50),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(STR.language(), style: theme.primaryTextTheme.bodyLarge),
                  DropdownButton<Locale>(
                    hint: Text(context.locale.languageCode),
                    value: context.locale,
                    items: [
                      DropdownMenuItem(
                        value: locales[0],
                        child: Text(locales[0].languageCode),
                      ),
                      DropdownMenuItem(
                        value: locales[1],
                        child: Text(locales[1].languageCode),
                      ),
                    ],
                    onChanged: (t) {
                      context.setLocale(t!);
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
