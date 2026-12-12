import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:settings_ui/settings_ui.dart';

import 'common.dart';
import 'consts.dart';
import 'desktop/widgets/refresh_wrapper.dart';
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
    DarkdeskPreset('indigo', 'İndigo', Color(0xFF0A0B1A),
        Color(0xFF14172E), Color(0xFF6366F1)),
    DarkdeskPreset('sapphire', 'Safir', Color(0xFF06101F),
        Color(0xFF0E1C33), Color(0xFF2563EB)),
    DarkdeskPreset('arctic', 'Kutup', Color(0xFF0A1116),
        Color(0xFF131F27), Color(0xFF38BDF8)),
    DarkdeskPreset('teal', 'Turkuaz', Color(0xFF041412),
        Color(0xFF0B2420), Color(0xFF0D9488)),
    DarkdeskPreset('forest', 'Orman', Color(0xFF0A1109),
        Color(0xFF141F12), Color(0xFF4D9A45)),
    DarkdeskPreset('lime', 'Misket', Color(0xFF0E1205),
        Color(0xFF1B210D), Color(0xFF6E9E12)),
    DarkdeskPreset('gold', 'Altın', Color(0xFF100D05),
        Color(0xFF1F1A0C), Color(0xFFB8901F)),
    DarkdeskPreset('copper', 'Bakır', Color(0xFF130D0A),
        Color(0xFF231812), Color(0xFFC0704A)),
    DarkdeskPreset('coffee', 'Kahve', Color(0xFF110D0B),
        Color(0xFF201915), Color(0xFFA67C5B)),
    DarkdeskPreset('ruby', 'Yakut', Color(0xFF140509),
        Color(0xFF250B12), Color(0xFFBE123C)),
    DarkdeskPreset('lava', 'Lav', Color(0xFF130706),
        Color(0xFF240F0C), Color(0xFFDC2626)),
    DarkdeskPreset('coral', 'Mercan', Color(0xFF140B0B),
        Color(0xFF251616), Color(0xFFEF6461)),
    DarkdeskPreset('magenta', 'Macenta', Color(0xFF120616),
        Color(0xFF210D28), Color(0xFFC026D3)),
    DarkdeskPreset('lavender', 'Lavanta', Color(0xFF100E17),
        Color(0xFF1D1A29), Color(0xFF9D8BD9)),
    DarkdeskPreset('plum', 'Erik', Color(0xFF110811),
        Color(0xFF20101F), Color(0xFFA23B8E)),
    DarkdeskPreset('wine', 'Şarap', Color(0xFF12070B),
        Color(0xFF200E15), Color(0xFF9F2D4F)),
    DarkdeskPreset('steel', 'Çelik', Color(0xFF0C1014),
        Color(0xFF171D24), Color(0xFF5B7C99)),
    DarkdeskPreset('carbon', 'Karbon', Color(0xFF090909),
        Color(0xFF161616), Color(0xFF6B7280)),
    DarkdeskPreset('nebula', 'Nebula', Color(0xFF0B0814),
        Color(0xFF17112A), Color(0xFF7C3AED)),
    DarkdeskPreset('matrix', 'Matrix', Color(0xFF000802),
        Color(0xFF07140A), Color(0xFF15A34A)),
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
    // Get.changeTheme would fill the light slot here, so rebuild the app, which
    // reads current() again.
    final context = Get.context;
    if (context != null) RefreshWrapper.of(context)?.rebuild();
  }

  static ThemeData current() {
    final p = selected();
    if (p == null) return MyTheme.darkTheme;
    final base = MyTheme.darkTheme;
    final rounded =
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(14));
    final cardShape = RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: const BorderSide(color: Colors.white10));
    final switchColor = MaterialStateProperty.resolveWith<Color?>((states) =>
        states.contains(MaterialState.selected) ? p.accent : null);
    OutlineInputBorder field(Color color) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: color, width: 1.5),
        );
    return base.copyWith(
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        isDense: true,
        fillColor: Color.lerp(p.background, Colors.black, 0.3),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        border: field(p.accent.withOpacity(0.35)),
        enabledBorder: field(p.accent.withOpacity(0.35)),
        focusedBorder: field(p.accent),
      ),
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
      cardTheme: CardTheme(color: p.surface, elevation: 0, shape: cardShape),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: p.surface, elevation: 0),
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

  /// The preset in effect for this context, null in light or stock dark mode.
  static DarkdeskPreset? of(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? selected() : null;

  static BoxDecoration hero(BuildContext context) {
    final p = of(context);
    final accent = p?.accent ?? MyTheme.accent;
    final surface = p?.surface ?? const Color(0xFF24252B);
    return BoxDecoration(
      borderRadius: BorderRadius.circular(22),
      border: Border.all(color: Colors.white24),
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color.lerp(Colors.black, accent, 0.8)!,
          Color.lerp(surface, accent, 0.22)!,
        ],
      ),
    );
  }

  /// A sunken box for text input: darker at the top, lit rim, soft shadow.
  static BoxDecoration well(BuildContext context, {bool focused = false}) {
    final accent = Theme.of(context).colorScheme.secondary;
    final background = Theme.of(context).scaffoldBackgroundColor;
    return BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      border: Border.all(
          width: 1.5,
          color: focused ? accent : accent.withOpacity(0.35)),
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color.lerp(background, Colors.black, 0.45)!,
          Color.lerp(background, Colors.white, 0.04)!,
        ],
      ),
      boxShadow: [
        BoxShadow(
          color: focused
              ? accent.withOpacity(0.35)
              : Colors.black.withOpacity(0.45),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }

  static Widget iconTile(BuildContext context, IconData icon) {
    final accent = Theme.of(context).colorScheme.secondary;
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: accent.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, size: 20, color: accent),
    );
  }

  /// Small grey heading above a card.
  static Widget label(Widget title) => Padding(
        padding: const EdgeInsets.fromLTRB(18, 22, 18, 0),
        child: DefaultTextStyle.merge(
          style: const TextStyle(
            fontSize: 12,
            letterSpacing: 0.8,
            fontWeight: FontWeight.bold,
            color: Color(0xFF8D96AA),
          ),
          child: title,
        ),
      );

  static Widget card(BuildContext context, List<Widget> rows) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 0),
      child: Material(
        color: Theme.of(context).cardColor,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: const BorderSide(color: Colors.white10),
        ),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          for (var i = 0; i < rows.length; i++) ...[
            if (i > 0)
              const Divider(
                  height: 1,
                  indent: 16,
                  endIndent: 16,
                  color: Colors.white10),
            rows[i],
          ],
        ]),
      ),
    );
  }

  static Widget _row(BuildContext context, SettingsTile tile) {
    final isSwitch = tile.tileType == SettingsTileType.switchTile;
    final toggle = tile.enabled ? tile.onToggle : null;
    final press = tile.enabled ? tile.onPressed : null;
    final subtitle = tile.description ?? tile.value;
    final accent = Theme.of(context).colorScheme.secondary;
    VoidCallback? onTap;
    if (press != null) {
      onTap = () => press(context);
    } else if (isSwitch && toggle != null) {
      onTap = () => toggle(!(tile.initialValue ?? false));
    }
    return Opacity(
      opacity: tile.enabled ? 1 : 0.5,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(children: [
            Container(
              width: 38,
              height: 38,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: accent.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: IconTheme(
                data: IconThemeData(color: accent, size: 20),
                child: tile.leading ?? const Icon(Icons.tune),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DefaultTextStyle.merge(
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w600),
                    child: tile.title,
                  ),
                  if (subtitle != null)
                    DefaultTextStyle.merge(
                      style: const TextStyle(
                          fontSize: 12, color: Color(0xFF8D96AA)),
                      child: subtitle,
                    ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            if (isSwitch)
              Switch(
                  value: tile.initialValue ?? false, onChanged: toggle)
            else if (tile.trailing != null)
              tile.trailing!
            else if (press != null)
              const Icon(Icons.chevron_right, color: Color(0xFF8D96AA)),
          ]),
        ),
      ),
    );
  }

  /// Draws a settings section as a heading and a rounded card of rows.
  static AbstractSettingsSection section(
      BuildContext context, AbstractSettingsSection section) {
    if (of(context) == null || section is! SettingsSection) return section;
    final title = section.title;
    return CustomSettingsSection(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) label(title),
          card(context, [
            for (final tile in section.tiles)
              tile is SettingsTile ? _row(context, tile) : tile,
          ]),
        ],
      ),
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

/// Theme picker that slides up from the bottom, so the settings list stays short.
void showDarkdeskThemeDrawer(BuildContext context, VoidCallback onChanged) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    builder: (sheetContext) {
      final selected = DarkdeskTheme.selected()?.id ?? 'none';

      Future<void> apply(ThemeMode mode, [String? id]) async {
        Navigator.of(sheetContext).pop();
        await MyTheme.changeDarkMode(mode);
        if (id != null) await DarkdeskTheme.select(id);
        onChanged();
      }

      Widget swatch(DarkdeskPreset? p) {
        final accent = p?.accent ?? MyTheme.accent;
        final active = selected == (p?.id ?? 'none');
        return InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => apply(ThemeMode.dark, p?.id ?? 'none'),
          child: Column(children: [
            Container(
              width: 56,
              height: 56,
              alignment: Alignment.bottomCenter,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: p?.surface ?? const Color(0xFF24252B),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                    width: 2, color: active ? accent : Colors.white24),
              ),
              child: Container(
                height: 9,
                decoration: BoxDecoration(
                  color: accent,
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
            const SizedBox(height: 4),
            Text(p?.name ?? 'Klasik',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 10)),
          ]),
        );
      }

      return DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.55,
        maxChildSize: 0.92,
        builder: (context, controller) => Material(
          color: Theme.of(context).cardColor,
          borderRadius:
              const BorderRadius.vertical(top: Radius.circular(28)),
          child: ListView(
            controller: controller,
            padding: const EdgeInsets.fromLTRB(18, 10, 18, 24),
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              const Text('Temalar',
                  style:
                      TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Wrap(spacing: 8, children: [
                for (final m in const [
                  (ThemeMode.light, 'Light'),
                  (ThemeMode.dark, 'Dark'),
                  (ThemeMode.system, 'Follow System'),
                ])
                  ChoiceChip(
                    label: Text(translate(m.$2)),
                    selected: MyTheme.getThemeModePreference() == m.$1,
                    onSelected: isOptionFixed(kCommConfKeyTheme)
                        ? null
                        : (_) => apply(m.$1),
                  ),
              ]),
              const SizedBox(height: 14),
              GridView.count(
                crossAxisCount: 4,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 10,
                childAspectRatio: 0.9,
                children: [
                  swatch(null),
                  for (final p in DarkdeskTheme.presets) swatch(p),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}
