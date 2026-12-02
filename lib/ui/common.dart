import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../l10n.dart';
import 'vector_art.g.dart';

const kAmber = Color(0xFFFFC000);
const kInk = Colors.black;

/// Kazanan takım satırının rengi (koyu kırmızı).
const kRed = Color(0xFF8C0D0D);

/// Son saniyelerde sayacın rengi.
const kAlarm = Color(0xFFD90D0D);

const _bgColors = [Color(0xFFE2AD0F), Color(0xFFE2AD0F), Color(0xFFFFD209), Color(0xFFD5B62B), Color(0xFFFAD614)];
const _bgStops = [0.0, 0.2664609, 0.5483539, 0.968107, 1.0];

/// Yerleşim genişliği. Tasarım telefon oranında (1290×2796); tablet gibi geniş ekranlarda
/// genişlik yüksekliğin [kMaxAspect] katıyla sınırlanır ve sayfa ortada bu genişlikte bir
/// sütun olarak çizilir. Böylece genişliğe göre büyüyen logo ve düğmeler birbirine binmez.
double sw(BuildContext c) => math.min(MediaQuery.sizeOf(c).width, sh(c) * kMaxAspect);

const kMaxAspect = 0.6;

/// Ekranın kullanılabilir yüksekliği: çentik ve alt çubuk payları düşülür. Yerleşimler
/// SafeArea içinde bu yüksekliğe göre yapılır; yoksa alttaki düğmeler ekranın dışına taşar.
double sh(BuildContext c) => MediaQuery.sizeOf(c).height - MediaQuery.paddingOf(c).vertical;

TextStyle ts(double size, {int weight = 400, Color color = kInk, double? height}) => TextStyle(
      fontFamily: 'OpenSans',
      fontSize: size,
      color: color,
      fontWeight: FontWeight.values[(weight ~/ 100) - 1],
      fontVariations: [ui.FontVariation('wght', weight.toDouble())],
      height: height,
      decoration: TextDecoration.none,
    );

/// Çapraz sarı gradyan zemin. Gradyan birim kareye çizilip ekrana gerilir (Godot'taki
/// GradientTexture2D gibi), böylece bantlar her ekran oranında aynı görünür.
class _BackgroundPainter extends CustomPainter {
  const _BackgroundPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final shader = ui.Gradient.linear(
      Offset.zero,
      const Offset(1, 1),
      _bgColors,
      _bgStops,
      TileMode.clamp,
      Matrix4.diagonal3Values(size.width, size.height, 1).storage,
    );
    canvas.drawRect(Offset.zero & size, Paint()..shader = shader);
  }

  @override
  bool shouldRepaint(_BackgroundPainter old) => false;
}

/// Her ekranın iskeleti: gradyan zemin ve Android geri tuşu davranışı.
/// [onBack] null ise geri tuşu uygulamadan çıkar.
class DuyPage extends StatelessWidget {
  const DuyPage({super.key, required this.child, this.onBack});
  final Widget child;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: onBack == null,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) onBack?.call();
      },
      child: Scaffold(
        backgroundColor: kAmber,
        body: Stack(
          fit: StackFit.expand,
          children: [
            const CustomPaint(painter: _BackgroundPainter()),
            SafeArea(child: Center(child: SizedBox(width: sw(context), child: child))),
          ],
        ),
      ),
    );
  }
}

/// Ekranlar arası kısa geçiş (eski sürümdeki gibi sahne değiştirir, geri yığını tutmaz).
void go(BuildContext context, Widget page) {
  Navigator.of(context).pushReplacement(
    PageRouteBuilder<void>(
      pageBuilder: (_, _, _) => page,
      transitionDuration: const Duration(milliseconds: 160),
      reverseTransitionDuration: Duration.zero,
      transitionsBuilder: (_, a, _, child) => FadeTransition(opacity: a, child: child),
    ),
  );
}

class Logo extends StatelessWidget {
  const Logo({super.key, required this.width});
  final double width;

  @override
  Widget build(BuildContext context) => VectorArt('logo', width: width);
}

/// PNG'den çıkarılmış vektör çizim ([vectorArt]); her ekran boyutunda keskin kalır.
/// Yalnız [width] verilirse yükseklik çizimin oranından hesaplanır.
class VectorArt extends StatelessWidget {
  const VectorArt(this.name, {super.key, this.width, this.height, this.color = kInk});
  final String name;
  final double? width, height;
  final Color color;

  static final Map<String, Path> _cache = {};

  @override
  Widget build(BuildContext context) {
    final (aw, ah, build) = vectorArt[name]!;
    final path = _cache.putIfAbsent(name, build);
    return LayoutBuilder(builder: (_, c) {
      var w = width ?? (c.hasBoundedWidth ? c.maxWidth : aw);
      var h = height ?? (width == null && c.hasBoundedHeight ? c.maxHeight : w * ah / aw);
      return SizedBox(width: w, height: h, child: CustomPaint(painter: _VectorPainter(path, aw, ah, color)));
    });
  }
}

class _VectorPainter extends CustomPainter {
  const _VectorPainter(this.path, this.aw, this.ah, this.color);
  final Path path;
  final double aw, ah;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final k = math.min(size.width / aw, size.height / ah);
    canvas.translate((size.width - aw * k) / 2, (size.height - ah * k) / 2);
    canvas.scale(k);
    canvas.drawPath(path, Paint()..color = color..isAntiAlias = true);
  }

  @override
  bool shouldRepaint(_VectorPainter old) => old.path != path || old.color != color;
}

/// Amber yuvarlak düğme. Eski Godot sürümündeki kabarık görünüm: düğmenin altında koyu altın
/// rengi belirgin bir gölge bandı (BUTONSTYL: gölge 30 px, kayma 25 px; basılıyken 50 / 30 px
/// ve köşe 25 px; ölçüler 1290 px genişlikteki tasarıma göre). Basınca %15 büyür.
class DuyButton extends StatefulWidget {
  const DuyButton({super.key, required this.width, required this.height, required this.onTap, this.text, this.fontSize, this.child});
  final double width, height;
  final VoidCallback? onTap;
  final String? text;
  final double? fontSize;
  final Widget? child;

  @override
  State<DuyButton> createState() => _DuyButtonState();
}

class _DuyButtonState extends State<DuyButton> {
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    final u = sw(context) / 1290; // Godot tasarımındaki 1 px
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => setState(() => _down = true),
      onTapCancel: () => setState(() => _down = false),
      onTapUp: (_) => setState(() => _down = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _down ? 1.15 : 1.0,
        duration: const Duration(milliseconds: 110),
        child: Container(
          width: widget.width,
          height: widget.height,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: _down ? const Color(0xDAFFB600) : kAmber,
            borderRadius: BorderRadius.circular(math.min(widget.height * 0.16, u * (_down ? 25 : 40))),
            boxShadow: [
              BoxShadow(
                color: _down ? const Color(0xB7815E12) : const Color(0xB7AC7F1E),
                offset: Offset(0, u * (_down ? 30 : 25)),
                spreadRadius: u * (_down ? 25 : 15),
                blurRadius: u * (_down ? 30 : 18),
              ),
            ],
          ),
          child: widget.child ??
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: widget.width * 0.06),
                  child: Text(widget.text ?? '', style: ts(widget.fontSize ?? widget.height * 0.34)),
                ),
              ),
        ),
      ),
    );
  }
}

/// Sol üstteki küçük "<" düğmesi.
class DuyBackButton extends StatelessWidget {
  const DuyBackButton({super.key, required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final s = sw(context) * 0.117;
    return DuyButton(
      width: s,
      height: s,
      onTap: onTap,
      child: Text('<', style: ts(s * 0.5)),
    );
  }
}

/// Üstte ortalanmış küçük logo ve solda geri düğmesi olan sayfa başlığı.
class DuyHeader extends StatelessWidget {
  const DuyHeader({super.key, this.onBack, this.logoWidth = 0.3});
  final VoidCallback? onBack;
  final double logoWidth;

  @override
  Widget build(BuildContext context) {
    final w = sw(context);
    return SizedBox(
      width: w,
      height: w * logoWidth * 0.72 + w * 0.03,
      child: Stack(
        children: [
          Positioned(top: w * 0.03, left: 0, right: 0, child: Center(child: Logo(width: w * logoWidth))),
          if (onBack != null) Positioned(top: w * 0.04, left: w * 0.05, child: DuyBackButton(onTap: onBack!)),
        ],
      ),
    );
  }
}

/// Kazanan satırının yıldızı (yazı tipinde ★ olmadığı için çizilir).
class StarMark extends StatelessWidget {
  const StarMark({super.key, required this.size, this.color = kRed});
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) => CustomPaint(size: Size.square(size), painter: _StarPainter(color));
}

class _StarPainter extends CustomPainter {
  const _StarPainter(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size s) {
    final c = s.center(Offset.zero), r = s.width / 2, p = Path();
    for (var i = 0; i < 10; i++) {
      final a = -3.14159265 / 2 + i * 3.14159265 / 5;
      final rr = i.isEven ? r : r * 0.42;
      final pt = Offset(c.dx + rr * _cos(a), c.dy + rr * _sin(a));
      i == 0 ? p.moveTo(pt.dx, pt.dy) : p.lineTo(pt.dx, pt.dy);
    }
    canvas.drawPath(p..close(), Paint()..color = color);
  }

  static double _cos(double a) => math.cos(a);
  static double _sin(double a) => math.sin(a);

  @override
  bool shouldRepaint(_StarPainter old) => old.color != color;
}

/// Dilin anahtarını okuyup yazıyı çizen kısa yol.
Text trText(BuildContext context, String key, {double size = 0.07, int weight = 500, Color color = kInk, TextAlign align = TextAlign.center}) =>
    Text(tr(key), textAlign: align, style: ts(sw(context) * size, weight: weight, color: color));

/// Amber zeminli onay penceresi. Onaylanırsa true döner.
Future<bool> duyConfirm(BuildContext context, {required String title, required String message, required String yes, required String no, IconData? icon}) async {
  final w = sw(context);
  final r = await showDialog<bool>(
    context: context,
    barrierColor: const Color(0x99000000),
    builder: (ctx) => Dialog(
      backgroundColor: kAmber,
      insetPadding: EdgeInsets.symmetric(horizontal: w * 0.09),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(w * 0.05)),
      child: Padding(
        padding: EdgeInsets.all(w * 0.06),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) Icon(icon, size: w * 0.13, color: kInk),
            Text(title, textAlign: TextAlign.center, style: ts(w * 0.056, weight: 700)),
            SizedBox(height: w * 0.03),
            Text(message, textAlign: TextAlign.center, style: ts(w * 0.042, weight: 500, height: 1.3)),
            SizedBox(height: w * 0.06),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                DuyButton(width: w * 0.3, height: w * 0.125, fontSize: w * 0.04, text: no, onTap: () => Navigator.of(ctx).pop(false)),
                DuyButton(width: w * 0.36, height: w * 0.125, fontSize: w * 0.04, text: yes, onTap: () => Navigator.of(ctx).pop(true)),
              ],
            ),
          ],
        ),
      ),
    ),
  );
  return r ?? false;
}
