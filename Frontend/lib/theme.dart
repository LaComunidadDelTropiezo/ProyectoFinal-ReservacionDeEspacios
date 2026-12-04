import 'package:catppuccin_flutter/catppuccin_flutter.dart';
import 'package:material_ui/material_ui.dart';

ThemeData catppuccinTheme(Flavor flavor) {
  Color primaryColor = flavor.teal;
  Color secondaryColor = flavor.pink;
  Color tertiaryColor = flavor.rosewater;

  Color darken(Color color, [double amount = .1]) {
  assert(amount >= 0 && amount <= 1);

  final hsl = HSLColor.fromColor(color);
  final hslDark = hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0));

  return hslDark.toColor();
}

Color lighten(Color color, [double amount = .1]) {
  assert(amount >= 0 && amount <= 1);

  final hsl = HSLColor.fromColor(color);
  final hslLight = hsl.withLightness((hsl.lightness + amount).clamp(0.0, 1.0));

  return hslLight.toColor();
}

Color desaturate(Color color, [double amount = .1]) {
  assert(amount >= 0 && amount <= 1);

  final hsl = HSLColor.fromColor(color);
  final hslLight = hsl.withSaturation((hsl.saturation - amount).clamp(0.0, 1.0));

  return hslLight.toColor();
}

  return ThemeData(
      useMaterial3: true,
      appBarTheme: AppBarTheme(
          elevation: 0,
          titleTextStyle: TextStyle(
              color: flavor.text, fontSize: 20, fontWeight: FontWeight.bold),
          backgroundColor: flavor.crust,
          foregroundColor: flavor.mantle),
      colorScheme: ColorScheme(
        brightness: Brightness.light,
        error: flavor.red,
        onError: flavor.crust,
        primary: primaryColor,
        onPrimary: flavor.crust,
        primaryContainer: darken(desaturate(primaryColor, 0.2)),
        onSecondary: flavor.crust,
        secondary: secondaryColor,
        secondaryContainer: darken(desaturate(secondaryColor, 0.5)),
        onTertiary: flavor.crust,
        tertiary: tertiaryColor,
        tertiaryContainer: darken(desaturate(tertiaryColor, 0.2)),
        surface: flavor.crust,
        onSurface: flavor.text,
        surfaceBright: flavor.surface0,
        surfaceContainer: flavor.surface1,
        surfaceContainerLow: flavor.surface2
      ),
      primaryColor: primaryColor,
      primaryColorDark: darken(primaryColor, .1),
      primaryColorLight: lighten(primaryColor),
      textTheme: const TextTheme().apply(
        bodyColor: flavor.text,
        displayColor: primaryColor,
      ),
      buttonTheme: ButtonThemeData(
        buttonColor: flavor.text,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        elevation: 0,
      ));
}