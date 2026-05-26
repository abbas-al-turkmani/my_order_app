// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/widgets.dart';

class $AssetsColorGen {
  const $AssetsColorGen();

  /// File path: assets/color/colors.xml
  String get colors => 'assets/color/colors.xml';

  /// List of all assets
  List<String> get values => [colors];
}

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/Burger.jpeg
  AssetGenImage get burger => const AssetGenImage('assets/images/Burger.jpeg');

  /// File path: assets/images/Chocolate_Strawberry_Cake.jpeg
  AssetGenImage get chocolateStrawberryCake =>
      const AssetGenImage('assets/images/Chocolate_Strawberry_Cake.jpeg');

  /// File path: assets/images/Fork.jpeg
  AssetGenImage get fork => const AssetGenImage('assets/images/Fork.jpeg');

  /// File path: assets/images/Strawberry_Shortcake.jpeg
  AssetGenImage get strawberryShortcake =>
      const AssetGenImage('assets/images/Strawberry_Shortcake.jpeg');

  /// File path: assets/images/breade.jpeg
  AssetGenImage get breade => const AssetGenImage('assets/images/breade.jpeg');

  /// File path: assets/images/carrots.jpeg
  AssetGenImage get carrots =>
      const AssetGenImage('assets/images/carrots.jpeg');

  /// File path: assets/images/cup.jpeg
  AssetGenImage get cup => const AssetGenImage('assets/images/cup.jpeg');

  /// File path: assets/images/double_face_mart.jpeg
  AssetGenImage get doubleFaceMart =>
      const AssetGenImage('assets/images/double_face_mart.jpeg');

  /// File path: assets/images/eggs.jpeg
  AssetGenImage get eggs => const AssetGenImage('assets/images/eggs.jpeg');

  /// File path: assets/images/fish.jpeg
  AssetGenImage get fish => const AssetGenImage('assets/images/fish.jpeg');

  /// File path: assets/images/groceries.jpeg
  AssetGenImage get groceries =>
      const AssetGenImage('assets/images/groceries.jpeg');

  /// File path: assets/images/mart.jpeg
  AssetGenImage get mart => const AssetGenImage('assets/images/mart.jpeg');

  /// File path: assets/images/mozzarella_cheese.jpeg
  AssetGenImage get mozzarellaCheese =>
      const AssetGenImage('assets/images/mozzarella_cheese.jpeg');

  /// File path: assets/images/pizza.jpeg
  AssetGenImage get pizza => const AssetGenImage('assets/images/pizza.jpeg');

  /// File path: assets/images/plate.jpeg
  AssetGenImage get plate => const AssetGenImage('assets/images/plate.jpeg');

  /// File path: assets/images/spon.jpeg
  AssetGenImage get spon => const AssetGenImage('assets/images/spon.jpeg');

  /// File path: assets/images/syrian_flag.png
  AssetGenImage get syrianFlag =>
      const AssetGenImage('assets/images/syrian_flag.png');

  /// File path: assets/images/taxi.jpeg
  AssetGenImage get taxi => const AssetGenImage('assets/images/taxi.jpeg');

  /// File path: assets/images/tissue.jpeg
  AssetGenImage get tissue => const AssetGenImage('assets/images/tissue.jpeg');

  /// File path: assets/images/toilet_tissue.jpg
  AssetGenImage get toiletTissue =>
      const AssetGenImage('assets/images/toilet_tissue.jpg');

  /// File path: assets/images/white_cheese.jpeg
  AssetGenImage get whiteCheese =>
      const AssetGenImage('assets/images/white_cheese.jpeg');

  /// List of all assets
  List<AssetGenImage> get values => [
    burger,
    chocolateStrawberryCake,
    fork,
    strawberryShortcake,
    breade,
    carrots,
    cup,
    doubleFaceMart,
    eggs,
    fish,
    groceries,
    mart,
    mozzarellaCheese,
    pizza,
    plate,
    spon,
    syrianFlag,
    taxi,
    tissue,
    toiletTissue,
    whiteCheese,
  ];
}

class $AssetsTranslationsGen {
  const $AssetsTranslationsGen();

  /// File path: assets/translations/ar-SY.json
  String get arSY => 'assets/translations/ar-SY.json';

  /// File path: assets/translations/en-US.json
  String get enUS => 'assets/translations/en-US.json';

  /// List of all assets
  List<String> get values => [arSY, enUS];
}

class Assets {
  const Assets._();

  static const AssetGenImage appLogo = AssetGenImage('assets/app_logo.png');
  static const $AssetsColorGen color = $AssetsColorGen();
  static const $AssetsImagesGen images = $AssetsImagesGen();
  static const AssetGenImage logo = AssetGenImage('assets/logo.png');
  static const AssetGenImage myOrder = AssetGenImage('assets/my_order.png');
  static const $AssetsTranslationsGen translations = $AssetsTranslationsGen();

  /// List of all assets
  static List<AssetGenImage> get values => [appLogo, logo, myOrder];
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
    this.animation,
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;
  final AssetGenImageAnimation? animation;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({AssetBundle? bundle, String? package}) {
    return AssetImage(_assetName, bundle: bundle, package: package);
  }

  String get path => _assetName;

  String get keyName => _assetName;
}

class AssetGenImageAnimation {
  const AssetGenImageAnimation({
    required this.isAnimation,
    required this.duration,
    required this.frames,
  });

  final bool isAnimation;
  final Duration duration;
  final int frames;
}
