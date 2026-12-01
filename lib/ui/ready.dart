import 'dart:async';

import 'package:flutter/material.dart';

import '../game_state.dart';
import '../l10n.dart';
import '../sfx.dart';
import 'common.dart';
import 'game_screen.dart';
import 'menu.dart';

/// Takımlar arası "Hazır mısınız?" ekranı. BAŞLA'ya basınca 3-2-1 sayılır, sonra tur başlar.
class ReadyScreen extends StatefulWidget {
  const ReadyScreen({super.key});

  @override
  State<ReadyScreen> createState() => _ReadyScreenState();
}

class _ReadyScreenState extends State<ReadyScreen> with SingleTickerProviderStateMixin {
  final game = Game.instance;
  late final AnimationController _pop = AnimationController(vsync: this, duration: const Duration(milliseconds: 400));
  String _count = '';
  bool _counting = false;
  bool _left = false;
  bool _quitAsk = false;

  @override
  void initState() {
    super.initState();
    // Kelime sözlüğünü arka planda hazırla: oyun içinde "anlamı" anında açılsın.
    game.preload().ignore();
  }

  @override
  void dispose() {
    _pop.dispose();
    super.dispose();
  }

  /// Geri: maç başlamadıysa doğrudan menüye döner; bir takım oynadıysa ya da sayım sürüyorsa önce sorar.
  void _back() {
    if (game.results.isEmpty && !_counting) {
      _leave();
      return;
    }
    setState(() => _quitAsk = !_quitAsk);
  }

  void _leave() {
    _left = true;
    game.running = false;
    go(context, const MenuScreen());
  }

  /// Çıkış sorusu açıkken sayım bekler.
  Future<void> _waitWhileAsking() async {
    while (_quitAsk && !_left && mounted) {
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }
  }

  Future<void> _start() async {
    if (_counting) return;
    setState(() => _counting = true);
    for (final n in [3, 2, 1]) {
      await _waitWhileAsking();
      if (_left || !mounted) return;
      setState(() => _count = '$n');
      _pop.forward(from: 0);
      Sfx.play('tik');
      Sfx.vibrate(40);
      await Future<void>.delayed(const Duration(seconds: 1));
    }
    await _waitWhileAsking();
    if (_left || !mounted) return;
    Sfx.play('son');
    go(context, const GameScreen());
  }

  @override
  Widget build(BuildContext context) {
    final w = sw(context), h = sh(context);
    var team = '${tr('team')} ${game.currentTeam}';
    if (game.teams > 1) team += '  (${game.currentTeam}/${game.teams})';
    return DuyPage(
      onBack: _back,
      child: Stack(
        children: [
          Positioned(top: 0, left: 0, right: 0, child: Center(child: Padding(padding: EdgeInsets.only(top: w * 0.07), child: Logo(width: w * 0.27)))),
          Positioned(top: w * 0.04, left: w * 0.05, child: DuyBackButton(onTap: _back)),
          Positioned(top: h * 0.2, left: 0, right: 0, child: Center(child: Text(team, style: ts(w * 0.078, weight: 500)))),
          Positioned(top: h * 0.355, left: 0, right: 0, child: Center(child: Text(tr('ready'), style: ts(w * 0.078, weight: 500)))),
          Positioned(
            top: h * 0.425,
            left: 0,
            right: 0,
            child: Center(
              child: ScaleTransition(
                scale: Tween(begin: 1.6, end: 1.0).animate(CurvedAnimation(parent: _pop, curve: Curves.easeOutBack)),
                child: Text(_count, style: ts(w * 0.2, weight: 700)),
              ),
            ),
          ),
          Positioned(
            top: h * 0.6,
            left: w * 0.05,
            right: w * 0.05,
            child: Column(
              children: [
                Text(
                  '${game.pack.name}  ·  ${levelName(game.level)}  ·  ${game.duration} ${tr('sec')}',
                  textAlign: TextAlign.center,
                  style: ts(w * 0.047, weight: 500),
                ),
                SizedBox(height: w * 0.04),
                Text(tr('explainer'), textAlign: TextAlign.center, style: ts(w * 0.042)),
              ],
            ),
          ),
          if (!_counting)
            Positioned(
              top: h * 0.76,
              left: 0,
              right: 0,
              child: Center(child: DuyButton(width: w * 0.48, height: w * 0.16, fontSize: w * 0.056, text: tr('start'), onTap: _start)),
            ),
          if (_quitAsk) _quitPanel(w),
        ],
      ),
    );
  }

  Widget _quitPanel(double w) {
    return Positioned.fill(
      child: GestureDetector(
        onTap: () => setState(() => _quitAsk = false),
        child: ColoredBox(
          color: const Color(0x99000000),
          child: Center(
            child: GestureDetector(
              onTap: () {},
              child: Container(
                width: w * 0.8,
                padding: EdgeInsets.fromLTRB(w * 0.06, w * 0.08, w * 0.06, w * 0.09),
                decoration: BoxDecoration(color: kAmber, borderRadius: BorderRadius.circular(w * 0.06)),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(tr('quitAsk'), textAlign: TextAlign.center, style: ts(w * 0.06, weight: 500, height: 1.2)),
                    SizedBox(height: w * 0.08),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        DuyButton(width: w * 0.28, height: w * 0.14, fontSize: w * 0.05, text: tr('no'), onTap: () => setState(() => _quitAsk = false)),
                        SizedBox(width: w * 0.07),
                        DuyButton(width: w * 0.28, height: w * 0.14, fontSize: w * 0.05, text: tr('yes'), onTap: _leave),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
