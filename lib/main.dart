import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:my_order/core/dependency_injection/service_locator.dart';

import 'core/constants/locales.dart';
import 'my_app.dart';

void main() {
  FlutterNativeSplash.preserve(
    widgetsBinding: WidgetsFlutterBinding.ensureInitialized(),
  );

  EasyLocalization.ensureInitialized();
  initDependencyInjection();

  FlutterNativeSplash.remove();

  return runApp(
    EasyLocalization(
      supportedLocales: locales,
      path: 'assets/translations',
      fallbackLocale: locales[0],
      startLocale: locales[1],
      child: MyApp(),
    ),
  );
}
