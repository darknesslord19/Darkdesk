import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'common.dart';
import 'common/formatter/id_formatter.dart';
import 'darkdesk_theme.dart';
import 'desktop/widgets/popup_menu.dart';
import 'models/peer_model.dart';

const _muted = Color(0xFF8D96AA);
const _danger = Color(0xFFF87171);

/// The peer menu as a bottom drawer. It renders the same entries as the popup
/// menu, so every action keeps its original behaviour.
void showDarkdeskPeerSheet(BuildContext context, Peer peer,
    List<MenuEntryBase<String>> entries) {
  final groups = <List<MenuEntryBase<String>>>[[]];
  for (final e in entries) {
    if (e is MenuEntryDivider<String>) {
      groups.add([]);
    } else {
      groups.last.add(e);
    }
  }
  groups.removeWhere((g) => g.isEmpty);

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    builder: (sheetContext) {
      final theme = Theme.of(sheetContext);
      final name = peer.alias.isNotEmpty
          ? peer.alias
          : peer.hostname.isNotEmpty
              ? peer.hostname
              : formatID(peer.id);

      void run(MenuEntryButton<String> e) {
        Navigator.of(sheetContext).pop();
        e.dismissCallback?.call();
        e.proc();
      }

      // The first group holds the ways to connect: show them as big tiles.
      final quick = groups.isNotEmpty &&
              groups.first.every((e) => e is MenuEntryButton<String>)
          ? groups.first.cast<MenuEntryButton<String>>()
          : <MenuEntryButton<String>>[];
      final rest = quick.isEmpty ? groups : groups.sublist(1);

      return ConstrainedBox(
        constraints: BoxConstraints(
            maxHeight: MediaQuery.of(sheetContext).size.height * 0.9),
        child: Material(
          color: theme.scaffoldBackgroundColor,
          clipBehavior: Clip.antiAlias,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
            side: BorderSide(color: Colors.white10),
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(top: 10, bottom: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: _muted,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 8, 4),
                  child: Row(children: [
                    DarkdeskTheme.iconTile(
                        sheetContext,
                        peer.platform == 'Android'
                            ? Icons.smartphone
                            : Icons.computer),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                  fontSize: 17, fontWeight: FontWeight.bold)),
                          Text(formatID(peer.id),
                              style: const TextStyle(
                                  fontSize: 12, color: _muted)),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, color: _muted),
                      onPressed: () => Navigator.of(sheetContext).pop(),
                    ),
                  ]),
                ),
                if (quick.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 6, 12, 0),
                    child: LayoutBuilder(builder: (context, constraints) {
                      final width = (constraints.maxWidth - 24) / 4;
                      return Wrap(spacing: 8, runSpacing: 8, children: [
                        for (var i = 0; i < quick.length; i++)
                          SizedBox(
                            width: width,
                            child: _tile(sheetContext, quick[i], i == 0,
                                () => run(quick[i])),
                          ),
                      ]);
                    }),
                  ),
                for (final group in rest)
                  DarkdeskTheme.card(sheetContext, [
                    for (final e in group) _entry(sheetContext, e, run),
                  ]),
              ],
            ),
          ),
        ),
      );
    },
  );
}

String _label(MenuEntryButton<String> e) {
  final child = e.childBuilder(null);
  // Delete is the only Android entry drawn as a row instead of plain text.
  return child is Text ? child.data ?? '' : translate('Delete');
}

IconData _iconFor(String label) {
  if (label.startsWith(translate('Connect'))) return Icons.link;
  if (label == translate('Transfer file')) return Icons.folder_outlined;
  if (label == translate('View camera')) return Icons.videocam_outlined;
  if (label.startsWith(translate('Terminal'))) return Icons.terminal;
  if (label == translate('Rename')) return Icons.edit_outlined;
  if (label == translate('Add to Favorites')) return Icons.star_border;
  if (label == translate('Remove from Favorites')) return Icons.star;
  if (label == translate('Add to address book')) return Icons.book_outlined;
  if (label == translate('Forget Password')) return Icons.lock_reset;
  if (label == translate('WOL')) return Icons.power_settings_new;
  if (label == translate('Delete')) return Icons.delete_outline;
  return Icons.tune;
}

Widget _tile(BuildContext context, MenuEntryButton<String> e, bool primary,
    VoidCallback onTap) {
  final accent = Theme.of(context).colorScheme.secondary;
  var label = _label(e);
  final icon = _iconFor(label);
  if (primary) label = translate('Connect');
  return Material(
    color: primary ? accent : Theme.of(context).cardColor,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(18),
      side: const BorderSide(color: Colors.white10),
    ),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: onTap,
      child: SizedBox(
        height: 82,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: primary ? Colors.white : accent),
            const SizedBox(height: 6),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Text(label,
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: primary ? Colors.white : null)),
            ),
          ],
        ),
      ),
    ),
  );
}

Widget _icon(Color color, IconData icon) => Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, size: 20, color: color),
    );

Widget _entry(BuildContext context, MenuEntryBase<String> e,
    void Function(MenuEntryButton<String>) run) {
  final accent = Theme.of(context).colorScheme.secondary;
  const style = TextStyle(fontSize: 15, fontWeight: FontWeight.w600);
  const padding = EdgeInsets.symmetric(horizontal: 16, vertical: 10);

  if (e is MenuEntryButton<String>) {
    final label = _label(e);
    final delete = label == translate('Delete');
    final color = delete ? _danger : accent;
    return InkWell(
      onTap: e.enabled?.value == false ? null : () => run(e),
      child: Padding(
        padding: padding,
        child: Row(children: [
          _icon(color, _iconFor(label)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(label,
                style: delete ? style.copyWith(color: _danger) : style),
          ),
          if (!delete) const Icon(Icons.chevron_right, color: _muted),
        ]),
      ),
    );
  }
  if (e is MenuEntrySwitchBase<String>) {
    return Padding(
      padding: padding,
      child: Row(children: [
        _icon(accent, Icons.swap_horiz),
        const SizedBox(width: 12),
        Expanded(child: Text(e.text, style: style)),
        Obx(() => Switch(
              value: e.curOption.value,
              onChanged: (v) => e.setOption(v),
            )),
      ]),
    );
  }
  if (e is MenuEntrySubMenu<String>) {
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
        leading: _icon(accent, Icons.how_to_reg_outlined),
        title: Text(e.text, style: style),
        children: [for (final sub in e.entries) _entry(context, sub, run)],
      ),
    );
  }
  return const SizedBox.shrink();
}
