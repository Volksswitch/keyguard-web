"""Draw the "photo" of a tablet in its case that the User Manual's figure of Case opening
from a photo opens, and how-to video 2.7 too (Documents/video-pictures/tablet-in-case.jpg).

    python scripts/doc-generators/draw-case-photo.py

A drawing, so that nobody's own photo is published. It is to scale: an iPad 9th generation
(the sample project's tablet) in a molded case whose opening is 239 x 163 mm, the size in the
sample design, with a cut-out for the home button and one for the camera. It is seen from
12 inches above the middle of the screen, a little off square, as a hand-held phone sees it.
"""
import os

import numpy as np
from PIL import Image, ImageDraw, ImageFilter

HERE = os.path.dirname(os.path.abspath(__file__))
PX, W, H = 12, 290, 214                 # pixels per mm while drawing, and the area drawn (mm)
SCREEN = (207.4, 155.5)                 # iPad 9th generation's screen
OPENING, RADIUS = (239, 163), 9
RISE = 1 / (1 - 5 / 305)                # the opening's edge is 5 mm nearer the camera


def pt(x, y, k=1.0):
    return ((W / 2 + x * k) * PX, (H / 2 + y * k) * PX)


def rounded(d, w, h, r, fill, k=1.0):
    d.rounded_rectangle([pt(-w / 2, -h / 2, k), pt(w / 2, h / 2, k)], r * k * PX, fill=fill)


def opening(mask):
    d = ImageDraw.Draw(mask)
    rounded(d, *OPENING, RADIUS, 255, RISE)
    e = OPENING[0] / 2
    for s in (-1, 1):                   # the cut-outs: camera at the left, home button at the right
        half, inner, deep = (13, 8, 5) if s == 1 else (10, 6, 4.5)
        d.polygon([pt(s * (e - 1), -half - 1, RISE), pt(s * e, -half, RISE), pt(s * (e + deep), -inner, RISE),
                   pt(s * (e + deep), inner, RISE), pt(s * e, half, RISE), pt(s * (e - 1), half + 1, RISE)], fill=255)


size = (W * PX, H * PX)
tablet = Image.new('RGB', size, (28, 29, 32))
d = ImageDraw.Draw(tablet)
sw, sh = SCREEN
d.rectangle([pt(-sw / 2, -sh / 2), pt(sw / 2, sh / 2)], fill=(238, 240, 243))
for i in range(9):                      # a light page with a few pale lines of text
    y = -sh / 2 + 16 + i * 15
    d.rounded_rectangle([pt(-sw / 2 + 14, y), pt(-sw / 2 + 60 + (i * 37) % 85, y + 3)], 1.4 * PX, fill=(203, 207, 214))
d.ellipse([pt(108.5, -5.2), pt(118.9, 5.2)], fill=(20, 21, 23), outline=(74, 76, 80), width=6)
d.ellipse([pt(-115.6, -1.4), pt(-112.8, 1.4)], fill=(52, 62, 84))

case = Image.new('RGB', size, (214, 206, 194))                              # the table
shade = Image.new('L', size, 0)
rounded(ImageDraw.Draw(shade), 272, 196, 18, 120)
case.paste((90, 84, 76), mask=shade.filter(ImageFilter.GaussianBlur(4 * PX)))
d = ImageDraw.Draw(case)
rounded(d, 268, 192, 16, (38, 92, 150))
rounded(d, 262, 186, 14, (52, 112, 174))
hole = Image.new('L', size, 0)
opening(hole)
# The edge of the case catches the light, and throws a soft shadow on the tablet.
wide = hole.filter(ImageFilter.MaxFilter(13))
case.paste((92, 150, 206), mask=wide)
dark = Image.fromarray(np.uint8((255 - np.asarray(hole.filter(ImageFilter.GaussianBlur(1.1 * PX)))) * .55))
tablet.paste((0, 0, 0), mask=dark)
case.paste(tablet, mask=hole)

# A little off square, a little soft, a little grainy: what a phone gives.
w, h = size
src = [(0, 0), (w, 0), (w, h), (0, h)]
dst = [(26, 8), (w - 6, 30), (w - 34, h - 12), (4, h - 40)]
A = []
for (x, y), (u, v) in zip(dst, src):
    A += [[x, y, 1, 0, 0, 0, -u * x, -u * y], [0, 0, 0, x, y, 1, -v * x, -v * y]]
co = np.linalg.solve(np.array(A, float), np.array([c for p in src for c in p], float))
img = case.transform(size, Image.PERSPECTIVE, co, Image.BICUBIC, fillcolor=(196, 188, 176))
img = img.resize((2000, round(2000 * h / w)), Image.LANCZOS).filter(ImageFilter.GaussianBlur(.8))
a = np.asarray(img, float)
yy, xx = np.mgrid[0:a.shape[0], 0:a.shape[1]]
light = 1.03 - .13 * (xx / a.shape[1]) * (yy / a.shape[0])
a = a * light[..., None] + np.random.default_rng(1).normal(0, 2.2, a.shape)
Image.fromarray(np.uint8(np.clip(a, 0, 255))).save(os.path.join(HERE, '..', '..', 'Documents', 'video-pictures', 'tablet-in-case.jpg'), quality=88)
print('drew Documents/video-pictures/tablet-in-case.jpg')
