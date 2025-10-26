/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: directives_ordering,unnecessary_import,implicit_dynamic_list_literal,deprecated_member_use

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart' as _svg;
import 'package:vector_graphics/vector_graphics.dart' as _vg;

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/android.png
  AssetGenImage get android => const AssetGenImage('assets/images/android.png');

  /// File path: assets/images/apple.png
  AssetGenImage get apple => const AssetGenImage('assets/images/apple.png');

  /// File path: assets/images/apple_shop.png
  AssetGenImage get appleShop =>
      const AssetGenImage('assets/images/apple_shop.png');

  /// File path: assets/images/cinemax.png
  AssetGenImage get cinemax => const AssetGenImage('assets/images/cinemax.png');

  /// File path: assets/images/dart.png
  AssetGenImage get dart => const AssetGenImage('assets/images/dart.png');

  /// File path: assets/images/farahoush.png
  AssetGenImage get farahoush =>
      const AssetGenImage('assets/images/farahoush.png');

  /// File path: assets/images/firebase.png
  AssetGenImage get firebase =>
      const AssetGenImage('assets/images/firebase.png');

  /// File path: assets/images/flutter.png
  AssetGenImage get flutter => const AssetGenImage('assets/images/flutter.png');

  /// File path: assets/images/instagram-clone.png
  AssetGenImage get instagramClone =>
      const AssetGenImage('assets/images/instagram-clone.png');

  /// File path: assets/images/kotlin.png
  AssetGenImage get kotlin => const AssetGenImage('assets/images/kotlin.png');

  /// File path: assets/images/minimal-messenger.png
  AssetGenImage get minimalMessenger =>
      const AssetGenImage('assets/images/minimal-messenger.png');

  /// File path: assets/images/my_photo.png
  AssetGenImage get myPhoto =>
      const AssetGenImage('assets/images/my_photo.png');

  /// File path: assets/images/python.png
  AssetGenImage get python => const AssetGenImage('assets/images/python.png');

  /// File path: assets/images/shaking_hand.png
  AssetGenImage get shakingHand =>
      const AssetGenImage('assets/images/shaking_hand.png');

  /// File path: assets/images/shayan-gold.png
  AssetGenImage get shayanGold =>
      const AssetGenImage('assets/images/shayan-gold.png');

  /// File path: assets/images/spotify-clone.png
  AssetGenImage get spotifyClone =>
      const AssetGenImage('assets/images/spotify-clone.png');

  /// File path: assets/images/sql.png
  AssetGenImage get sql => const AssetGenImage('assets/images/sql.png');

  /// List of all assets
  List<AssetGenImage> get values => [
        android,
        apple,
        appleShop,
        cinemax,
        dart,
        farahoush,
        firebase,
        flutter,
        instagramClone,
        kotlin,
        minimalMessenger,
        myPhoto,
        python,
        shakingHand,
        shayanGold,
        spotifyClone,
        sql,
      ];
}

class $AssetsSvgGen {
  const $AssetsSvgGen();

  /// File path: assets/svg/arrow_down_large.svg
  SvgGenImage get arrowDownLarge =>
      const SvgGenImage('assets/svg/arrow_down_large.svg');

  /// File path: assets/svg/arrow_down_med.svg
  SvgGenImage get arrowDownMed =>
      const SvgGenImage('assets/svg/arrow_down_med.svg');

  /// File path: assets/svg/arrow_right.svg
  SvgGenImage get arrowRight => const SvgGenImage('assets/svg/arrow_right.svg');

  /// File path: assets/svg/arrow_right_filled.svg
  SvgGenImage get arrowRightFilled =>
      const SvgGenImage('assets/svg/arrow_right_filled.svg');

  /// File path: assets/svg/clock.svg
  SvgGenImage get clock => const SvgGenImage('assets/svg/clock.svg');

  /// File path: assets/svg/download.svg
  SvgGenImage get download => const SvgGenImage('assets/svg/download.svg');

  /// File path: assets/svg/github.svg
  SvgGenImage get github => const SvgGenImage('assets/svg/github.svg');

  /// File path: assets/svg/instagram.svg
  SvgGenImage get instagram => const SvgGenImage('assets/svg/instagram.svg');

  /// File path: assets/svg/linkedin.svg
  SvgGenImage get linkedin => const SvgGenImage('assets/svg/linkedin.svg');

  /// File path: assets/svg/quote.svg
  SvgGenImage get quote => const SvgGenImage('assets/svg/quote.svg');

  /// File path: assets/svg/star_large.svg
  SvgGenImage get starLarge => const SvgGenImage('assets/svg/star_large.svg');

  /// File path: assets/svg/star_med.svg
  SvgGenImage get starMed => const SvgGenImage('assets/svg/star_med.svg');

  /// File path: assets/svg/telegram.svg
  SvgGenImage get telegram => const SvgGenImage('assets/svg/telegram.svg');

  /// List of all assets
  List<SvgGenImage> get values => [
        arrowDownLarge,
        arrowDownMed,
        arrowRight,
        arrowRightFilled,
        clock,
        download,
        github,
        instagram,
        linkedin,
        quote,
        starLarge,
        starMed,
        telegram,
      ];
}

class Assets {
  const Assets._();

  static const $AssetsImagesGen images = $AssetsImagesGen();
  static const $AssetsSvgGen svg = $AssetsSvgGen();
}

class AssetGenImage {
  const AssetGenImage(this._assetName, {this.size, this.flavors = const {}});

  final String _assetName;

  final Size? size;
  final Set<String> flavors;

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

class SvgGenImage {
  const SvgGenImage(this._assetName, {this.size, this.flavors = const {}})
      : _isVecFormat = false;

  const SvgGenImage.vec(this._assetName, {this.size, this.flavors = const {}})
      : _isVecFormat = true;

  final String _assetName;
  final Size? size;
  final Set<String> flavors;
  final bool _isVecFormat;

  _svg.SvgPicture svg({
    Key? key,
    bool matchTextDirection = false,
    AssetBundle? bundle,
    String? package,
    double? width,
    double? height,
    BoxFit fit = BoxFit.contain,
    AlignmentGeometry alignment = Alignment.center,
    bool allowDrawingOutsideViewBox = false,
    WidgetBuilder? placeholderBuilder,
    String? semanticsLabel,
    bool excludeFromSemantics = false,
    _svg.SvgTheme? theme,
    ColorFilter? colorFilter,
    Clip clipBehavior = Clip.hardEdge,
    @deprecated Color? color,
    @deprecated BlendMode colorBlendMode = BlendMode.srcIn,
    @deprecated bool cacheColorFilter = false,
  }) {
    final _svg.BytesLoader loader;
    if (_isVecFormat) {
      loader = _vg.AssetBytesLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
      );
    } else {
      loader = _svg.SvgAssetLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
        theme: theme,
      );
    }
    return _svg.SvgPicture(
      loader,
      key: key,
      matchTextDirection: matchTextDirection,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      allowDrawingOutsideViewBox: allowDrawingOutsideViewBox,
      placeholderBuilder: placeholderBuilder,
      semanticsLabel: semanticsLabel,
      excludeFromSemantics: excludeFromSemantics,
      colorFilter: colorFilter ??
          (color == null ? null : ColorFilter.mode(color, colorBlendMode)),
      clipBehavior: clipBehavior,
      cacheColorFilter: cacheColorFilter,
    );
  }

  String get path => _assetName;

  String get keyName => _assetName;
}
