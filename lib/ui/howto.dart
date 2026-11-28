import 'package:flutter/material.dart';

import '../game_state.dart';
import '../l10n.dart';
import 'common.dart';
import 'settings.dart';

/// "Nasıl oynanır" metni: `# ` ile başlayan satır başlık, boş satır aralık, diğerleri paragraf / madde.
class HowToBody extends StatelessWidget {
  const HowToBody({super.key});

  @override
  Widget build(BuildContext context) {
    final w = sw(context);
    final rows = <Widget>[];
    var skip = false; // "#@ " ile başlayan bölüm reklam kilidine özeldir: kilit kapalıyken gösterilmez
    for (final line in tr('howToLong').split('\n')) {
      var t = line.trimRight();
      if (t.startsWith('#@ ')) {
        skip = !Game.adLocks;
        t = '# ${t.substring(3)}';
      } else if (t.startsWith('# ')) {
        skip = false;
      }
      if (skip) continue;
      if (t.isEmpty) {
        rows.add(SizedBox(height: w * 0.02));
      } else if (t.startsWith('# ')) {
        rows.add(Padding(
          padding: EdgeInsets.only(top: w * 0.035, bottom: w * 0.012),
          child: Text(t.substring(2), style: ts(w * 0.05, weight: 700)),
        ));
      } else {
        final bullet = t.startsWith('• ') || RegExp(r'^\d+\. ').hasMatch(t);
        rows.add(Padding(
          padding: EdgeInsets.only(left: bullet ? w * 0.03 : 0, bottom: w * 0.012),
          child: Text(t, style: ts(w * 0.04, weight: 500, height: 1.32)),
        ));
      }
    }
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: rows);
  }
}

class HowToScreen extends StatelessWidget {
  const HowToScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final w = sw(context);
    void back() => go(context, const SettingsScreen());
    return DuyPage(
      onBack: back,
      child: Column(
        children: [
          DuyHeader(onBack: back, logoWidth: 0.34),
          SizedBox(height: w * 0.04),
          trText(context, 'howTo', size: 0.07),
          SizedBox(height: w * 0.02),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(w * 0.08, 0, w * 0.08, w * 0.08),
              child: const HowToBody(),
            ),
          ),
        ],
      ),
    );
  }
}

/// İlk açılışta gösterilen "Nasıl oynanır" penceresi.
Future<void> showHowToDialog(BuildContext context) {
  final w = sw(context), h = sh(context);
  return showDialog<void>(
    context: context,
    barrierColor: const Color(0x99000000),
    builder: (ctx) => Dialog(
      backgroundColor: kAmber,
      insetPadding: EdgeInsets.symmetric(horizontal: w * 0.06, vertical: h * 0.06),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(w * 0.05)),
      child: Padding(
        padding: EdgeInsets.all(w * 0.05),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(tr('howTo'), style: ts(w * 0.062, weight: 700)),
            SizedBox(height: w * 0.02),
            const Flexible(child: SingleChildScrollView(child: HowToBody())),
            SizedBox(height: w * 0.04),
            DuyButton(width: w * 0.5, height: w * 0.13, fontSize: w * 0.048, text: tr('gotIt'), onTap: () => Navigator.of(ctx).pop()),
          ],
        ),
      ),
    ),
  );
}
