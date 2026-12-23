import 'package:flutter/material.dart';

/// ShopList's palette, shared by the Material theme and custom widgets.
abstract final class AppColors {
  static const lime = Color(0xFFC8F45D);
  static const onLime = Color(0xFF202419);
  static const fresh = Color(0xFFD8F78B);
  static const progress = Color(0xFFA1D43E);

  static const cream = Color(0xFFF8F7EE);
  static const paper = Color(0xFFFFFEF9);
  static const soft = Color(0xFFF0F1E2);
  static const ink = Color(0xFF212419);
  static const mutedInk = Color(0xFF53594A);
  static const outline = Color(0xFF282B20);
  static const divider = Color(0xFFDBDDCD);
  static const track = Color(0xFFEDF0DF);
  static const accentInk = Color(0xFF4C691E);

  static const darkCanvas = Color(0xFF1C2119);
  static const darkPaper = Color(0xFF262D22);
  static const darkSoft = Color(0xFF333B2D);
  static const darkInk = Color(0xFFF7F8EB);
  static const darkMutedInk = Color(0xFFC0C9B6);
  static const darkOutline = Color(0xFFA5B392);
  static const darkDivider = Color(0xFF505A45);
  static const darkTrack = Color(0xFF3E4935);

  // Category chips use dark ink even when the app is in dark mode.
  static const produce = Color(0xFFDFF3B0);
  static const dairy = Color(0xFFDCE9FF);
  static const pantry = Color(0xFFFFE2B8);
  static const meat = Color(0xFFFFDAD5);
  static const bakery = Color(0xFFFFE5B0);
  static const drinks = Color(0xFFE9DEFF);
  static const other = Color(0xFFE7EBDA);

  static ColorScheme get lightScheme =>
      ColorScheme.fromSeed(seedColor: lime).copyWith(
        primary: lime,
        onPrimary: onLime,
        primaryContainer: fresh,
        onPrimaryContainer: onLime,
        surface: paper,
        onSurface: ink,
        onSurfaceVariant: mutedInk,
        surfaceContainerLow: cream,
        surfaceContainer: soft,
        outline: outline,
        outlineVariant: divider,
      );

  static ColorScheme get darkScheme =>
      ColorScheme.fromSeed(
        seedColor: lime,
        brightness: Brightness.dark,
      ).copyWith(
        primary: lime,
        onPrimary: onLime,
        primaryContainer: fresh,
        onPrimaryContainer: onLime,
        surface: darkPaper,
        onSurface: darkInk,
        onSurfaceVariant: darkMutedInk,
        surfaceContainerLow: darkCanvas,
        surfaceContainer: darkSoft,
        outline: darkOutline,
        outlineVariant: darkDivider,
      );
}
