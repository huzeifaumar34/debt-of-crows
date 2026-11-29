# Gera o icone do app (pixel art 32x32) em todas as densidades.
# Uso: python3 tools/make_icon.py
from PIL import Image, ImageDraw
BG, MOON, MOON_D = (26, 26, 31), (176, 24, 24), (107, 16, 16)
CROW, BRANCH, EYE = (10, 10, 12), (74, 74, 85), (224, 64, 64)
S = 32
im = Image.new("RGB", (S, S), BG)
d = ImageDraw.Draw(im)
d.ellipse((6, 3, 26, 23), fill=MOON)              # lua
d.ellipse((17, 6, 26, 15), fill=MOON_D)           # sombra da lua
d.line((3, 26, 29, 26), fill=BRANCH, width=2)     # ramo
d.ellipse((9, 14, 25, 24), fill=CROW)             # corpo
d.ellipse((6, 11, 14, 19), fill=CROW)             # cabeca
d.polygon([(7, 14), (1, 16), (7, 18)], fill=CROW) # bico
d.polygon([(22, 17), (30, 21), (29, 25), (21, 22)], fill=CROW)  # cauda
d.line((14, 23, 14, 26), fill=CROW, width=1)      # patas
d.line((18, 23, 18, 26), fill=CROW, width=1)
d.point((9, 14), fill=EYE)                        # olho
im.save("android/icons/icon32.png")
for name, px in [("mdpi", 48), ("hdpi", 72), ("xhdpi", 96), ("xxhdpi", 144), ("xxxhdpi", 192)]:
    im.resize((px, px), Image.NEAREST).save(f"android/icons/{name}.png")
im.resize((512, 512), Image.NEAREST).save("android/icons/preview512.png")
