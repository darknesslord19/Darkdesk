import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:settings_ui/settings_ui.dart';

import 'common.dart';
import 'models/platform_model.dart';

const String kOptionDarkdeskTheme = 'darkdesk-theme';

class DarkdeskPreset {
  const DarkdeskPreset(
      this.id, this.name, this.background, this.surface, this.accent);

  final String id;
  final String name;
  final Color background;
  final Color surface;
  final Color accent;
}

class DarkdeskTheme {
  static const presets = [
    DarkdeskPreset('midnight', 'Gece Mavisi', Color(0xFF0B0F19),
        Color(0xFF151B2B), Color(0xFF4C8DFF)),
    DarkdeskPreset('amoled', 'AMOLED Siyah', Color(0xFF000000),
        Color(0xFF101010), Color(0xFF3D9BFF)),
    DarkdeskPreset('emerald', 'Zümrüt', Color(0xFF07120E), Color(0xFF10211A),
        Color(0xFF10A874)),
    DarkdeskPreset('crimson', 'Kızıl', Color(0xFF12080A), Color(0xFF211014),
        Color(0xFFE5405E)),
    DarkdeskPreset('violet', 'Mor Ötesi', Color(0xFF0F0A18),
        Color(0xFF1C142C), Color(0xFF8B5CF6)),
    DarkdeskPreset('amber', 'Kehribar', Color(0xFF12100A), Color(0xFF201C11),
        Color(0xFFD98E04)),
    DarkdeskPreset('ocean', 'Okyanus', Color(0xFF061216), Color(0xFF0D2127),
        Color(0xFF0A9DBB)),
    DarkdeskPreset('rose', 'Gül', Color(0xFF130A11), Color(0xFF231320),
        Color(0xFFDB4F9B)),
    DarkdeskPreset('graphite', 'Grafit', Color(0xFF121316),
        Color(0xFF1E2025), Color(0xFF7C8AA5)),
    DarkdeskPreset('sunset', 'Gün Batımı', Color(0xFF140C09),
        Color(0xFF251610), Color(0xFFEA6A2E)),
  ];

  static DarkdeskPreset? selected() {
    if (!(isAndroid || isIOS)) return null;
    final id = bind.mainGetLocalOption(key: kOptionDarkdeskTheme);
    // Fresh installs start with the first preset; 'none' means stock dark.
    if (id.isEmpty) return presets.first;
    for (final p in presets) {
      if (p.id == id) return p;
    }
    return null;
  }

  static Future<void> select(String id) async {
    await bind.mainSetLocalOption(key: kOptionDarkdeskTheme, value: id);
    Get.changeTheme(current());
  }

  static ThemeData current() {
    final p = selected();
    if (p == null) return MyTheme.darkTheme;
    final base = MyTheme.darkTheme;
    final rounded =
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(14));
    final switchColor = MaterialStateProperty.resolveWith<Color?>((states) =>
        states.contains(MaterialState.selected) ? p.accent : null);
    return base.copyWith(
      primaryColor: p.accent,
      scaffoldBackgroundColor: p.background,
      canvasColor: p.surface,
      cardColor: p.surface,
      dialogBackgroundColor: p.surface,
      dialogTheme: base.dialogTheme.copyWith(backgroundColor: p.surface),
      appBarTheme: AppBarTheme(
        color: p.background,
        elevation: 0,
        shadowColor: Colors.transparent,
      ),
      cardTheme: CardTheme(color: p.surface, elevation: 0, shape: rounded),
      bottomNavigationBarTheme:
          BottomNavigationBarThemeData(backgroundColor: p.surface),
      colorScheme: base.colorScheme.copyWith(
          primary: p.accent,
          secondary: p.accent,
          surface: p.surface,
          background: p.surface),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: p.accent,
          foregroundColor: Colors.white,
          shape: rounded,
        ),
      ),
      switchTheme: base.switchTheme.copyWith(
        thumbColor: switchColor,
        trackColor: MaterialStateProperty.resolveWith<Color?>((states) =>
            states.contains(MaterialState.selected)
                ? p.accent.withOpacity(0.5)
                : null),
      ),
      radioTheme: base.radioTheme.copyWith(fillColor: switchColor),
    );
  }

  static SettingsThemeData? settings() {
    final p = selected();
    if (p == null) return null;
    return SettingsThemeData(
      settingsListBackground: p.background,
      settingsSectionBackground: p.surface,
      titleTextColor: p.accent,
      leadingIconsColor: p.accent,
      settingsTileTextColor: Colors.white,
      tileDescriptionTextColor: Colors.white70,
      dividerColor: Colors.white12,
    );
  }
}
