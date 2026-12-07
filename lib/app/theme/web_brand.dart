import 'package:flutter/material.dart';

/// Web palette from the approved Hati brand tokens.
abstract final class WebBrand {
  static const green = Color(0xFF0B5D4B);
  static const mint = Color(0xFF4EC19A);
  static const softMint = Color(0xFFE6F7F1);
  static const ink = Color(0xFF0D1F1A);
  static const white = Color(0xFFFFFFFF);
  static const lightCanvas = Color(0xFFF5F5F7);
  static const darkCanvas = Color(0xFF101211);
  static const lightDebt = Color(0xFFBF3737);
  static const darkDebt = Color(0xFFFF7773);
  static const lightPending = Color(0xFF805400);
  static const darkPending = Color(0xFFE8B65C);
  static const lightPendingSurface = Color(0xFFFFF4D6);
  static const darkPendingSurface = Color(0xFF3B3020);

  static Color canvas(Brightness brightness) =>
      brightness == Brightness.dark ? darkCanvas : lightCanvas;

  static ColorScheme scheme(ColorScheme base) {
    if (base.brightness == Brightness.dark) {
      return base.copyWith(
        primary: mint,
        onPrimary: darkCanvas,
        primaryContainer: const Color(0xFF203B32),
        onPrimaryContainer: softMint,
        secondary: softMint,
        onSecondary: ink,
        secondaryContainer: const Color(0xFF303632),
        onSecondaryContainer: softMint,
        tertiary: mint,
        onTertiary: ink,
        tertiaryContainer: const Color(0xFF203B32),
        onTertiaryContainer: softMint,
        errorContainer: const Color(0xFF402725),
        surface: const Color(0xFF1B1E1C),
        onSurface: lightCanvas,
        onSurfaceVariant: const Color(0xFFA1ABA5),
        surfaceContainerLowest: const Color(0xFF101211),
        surfaceContainerLow: const Color(0xFF1B1E1C),
        surfaceContainer: const Color(0xFF202422),
        surfaceContainerHigh: const Color(0xFF252927),
        surfaceContainerHighest: const Color(0xFF303632),
        outline: const Color(0xFF78847D),
        outlineVariant: const Color(0xFF303632),
        inverseSurface: softMint,
        onInverseSurface: ink,
        inversePrimary: green,
      );
    }

    return base.copyWith(
      primary: green,
      onPrimary: white,
      primaryContainer: softMint,
      onPrimaryContainer: green,
      secondary: const Color(0xFF626A66),
      onSecondary: white,
      secondaryContainer: const Color(0xFFF0F2F1),
      onSecondaryContainer: ink,
      tertiary: green,
      onTertiary: white,
      tertiaryContainer: softMint,
      onTertiaryContainer: green,
      error: const Color(0xFFB42318),
      errorContainer: const Color(0xFFFDECEA),
      surface: white,
      onSurface: const Color(0xFF141816),
      onSurfaceVariant: const Color(0xFF626A66),
      surfaceContainerLowest: white,
      surfaceContainerLow: lightCanvas,
      surfaceContainer: const Color(0xFFF0F2F1),
      surfaceContainerHigh: const Color(0xFFE8EBE9),
      surfaceContainerHighest: const Color(0xFFE2E5E3),
      outline: const Color(0xFF737D77),
      outlineVariant: const Color(0xFFE2E5E3),
      inverseSurface: ink,
      onInverseSurface: white,
      inversePrimary: mint,
    );
  }
}
