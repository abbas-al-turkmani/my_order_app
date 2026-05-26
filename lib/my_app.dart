import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_order/core/dependency_injection/service_locator.dart';
import 'package:my_order/core/theme/light_theme.dart';

import 'core/app_cubit/app_cubit.dart';
import 'core/app_cubit/app_state.dart';
import 'core/theme/dark_theme.dart';
import 'features/auth/presentation/signup_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AppCubit(getItInstance()),
      child: BlocBuilder<AppCubit, AppState>(
        buildWhen: (previous, current) => previous.appTheme != current.appTheme,
        builder: (context, state) => MaterialApp(
          debugShowCheckedModeBanner: false,
          locale: context.locale,
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          title: 'My Order',
          themeMode: state.appTheme,
          theme: lightTheme,
          darkTheme: darkTheme,
          home: SignupPage(),
        ),
      ),
    );
  }
}
