"""PNG logo/ikonlarını potrace ile vektöre çevirip lib/ui/vector_art.g.dart üretir.

Kurulum: python3 -m venv .venv && .venv/bin/pip install potracer pillow numpy
Çalıştırma: .venv/bin/python tool/trace_art.py lib/ui/vector_art.g.dart
"""
import sys
import numpy as np
import potrace
from PIL import Image

SRC = __import__('os').path.join(__import__('os').path.dirname(__file__), '..', 'assets', 'images') + '/'
UP = 1
BLUR = 0.6


def mask(name, mode):
    im = Image.open(SRC + name)
    if mode == 'alpha':
        a = im.convert('RGBA').split()[3]
    else:  # koyu çizgi, açık zemin
        g = im.convert('RGBA')
        bg = Image.new('RGBA', g.size, (255, 255, 255, 255))
        bg.alpha_composite(g)
        a = Image.eval(bg.convert('L'), lambda v: 255 - v)
    w, h = a.size
    from PIL import ImageFilter
    big = a.resize((w * UP, h * UP), Image.BICUBIC).filter(ImageFilter.GaussianBlur(BLUR))
    # potracer koyu (False/0) pikselleri şekil sayar: şekil = alfa yüksek olanlar -> ters çevir
    return ~(np.array(big) > 127), w, h


def f(v):
    return f'{v / UP:.2f}'


def dart_path(fn, bits, w, h):
    plist = potrace.Bitmap(bits).trace(turdsize=4, alphamax=1.25, opticurve=True, opttolerance=0.5)
    out = [f'Path {fn}() {{', '  final p = Path()..fillType = PathFillType.evenOdd;']
    for curve in plist:
        s = curve.start_point
        out.append(f'  p.moveTo({f(s.x)}, {f(s.y)});')
        for seg in curve.segments:
            if seg.is_corner:
                out.append(f'  p.lineTo({f(seg.c.x)}, {f(seg.c.y)});')
                out.append(f'  p.lineTo({f(seg.end_point.x)}, {f(seg.end_point.y)});')
            else:
                out.append(f'  p.cubicTo({f(seg.c1.x)}, {f(seg.c1.y)}, {f(seg.c2.x)}, {f(seg.c2.y)}, {f(seg.end_point.x)}, {f(seg.end_point.y)});')
        out.append('  p.close();')
    out.append('  return p;')
    out.append('}')
    return '\n'.join(out), len(plist)


items = [('logo.png', 'alpha', '_logoPath', 'logo'), ('splash.png', 'alpha', '_splashPath', 'splash'), ('sozluk_ikon.png', 'dark', '_sozlukPath', 'sozluk')]
parts = []
sizes = []
for name, mode, fn, key in items:
    bits, w, h = mask(name, mode)
    code, n = dart_path(fn, bits, w, h)
    parts.append(code)
    sizes.append((key, fn, w, h))
    print(name, w, h, 'curves', n, file=sys.stderr)

hdr = '''// ÜRETİLMİŞ DOSYA: assets/images altındaki PNG'lerden potrace ile çıkarıldı (tool/trace_art.py).
// Elle düzenleme; görseller değişirse yeniden üret.
import 'dart:ui';

/// Vektör çizimler: ad -> (genişlik, yükseklik, yol). Koordinatlar kaynak PNG piksel ölçüsünde.
final Map<String, (double, double, Path Function())> vectorArt = {
'''
hdr += ''.join(f"  '{k}': ({w}.0, {h}.0, {fn}),\n" for k, fn, w, h in sizes) + '};\n\n'
open(sys.argv[1], 'w').write(hdr + '\n\n'.join(parts) + '\n')
