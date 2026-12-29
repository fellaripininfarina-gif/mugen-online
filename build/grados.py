"""Agrega a content/data/fight.sff las letras de calificación de la victoria (grupo 150: E D C B A S Z).
Es idempotente. Uso: python3 build/grados.py"""
import io, struct, sys
from PIL import Image, ImageDraw, ImageFont

GRUPO, LETRAS = 150, "EDCBASZ"
COLORES = ["#9aa0a6", "#c98a55", "#5fd068", "#4db5ff", "#c77dff", "#ffd23f"]
W, H = 30, 34

def letra(i, fuente):
    mask = Image.new("L", (W, H), 0)
    ImageDraw.Draw(mask).text((W / 2, H / 2), LETRAS[i], font=fuente, fill=255, anchor="mm")
    borde = Image.new("RGBA", (W, H), (0, 0, 0, 0))
    ImageDraw.Draw(borde).text((W / 2, H / 2), LETRAS[i], font=fuente, fill="#101018", anchor="mm", stroke_width=2, stroke_fill="#101018")
    color = Image.new("RGBA", (W, H), COLORES[i] if i < len(COLORES) else "#ffffff")
    if LETRAS[i] == "Z":  # multicolor, como el tier Z
        arco = ["#ff4d4d", "#ffa53f", "#ffe53f", "#4dff7a", "#4dd2ff", "#8a6bff", "#ff5fd2"]
        d = ImageDraw.Draw(color)
        for x in range(W):
            d.line([(x, 0), (x, H)], fill=arco[max(0, min(len(arco) - 1, (x - 4) * len(arco) // (W - 8)))])
    borde.paste(color, (0, 0), mask)
    return borde

def main(ruta="content/data/fight.sff", ttf="/usr/share/fonts/truetype/google-fonts/Poppins-Bold.ttf"):
    d = bytearray(open(ruta, "rb").read())
    spr_ofs, nspr, _, _, _, _, t_ofs, t_len = struct.unpack_from("<8I", d, 36)
    tabla = [bytes(d[spr_ofs + 28 * k: spr_ofs + 28 * (k + 1)]) for k in range(nspr)]
    if any(struct.unpack_from("<H", s)[0] == GRUPO for s in tabla):
        sys.exit("fight.sff ya tiene las letras")
    fuente = ImageFont.truetype(ttf, 30)
    for i in range(len(LETRAS)):
        png = io.BytesIO()
        letra(i, fuente).save(png, "PNG")
        datos = struct.pack("<I", W * H * 4) + png.getvalue()
        ofs = len(d) - t_ofs
        d += datos
        tabla.append(struct.pack("<HHHHhhHBBIIHH", GRUPO, i, W, H, W // 2, H // 2, 0, 12, 32, ofs, len(datos), 0, 1))
    nueva_tabla = len(d)
    d += b"".join(tabla)
    struct.pack_into("<II", d, 36, nueva_tabla, len(tabla))
    struct.pack_into("<I", d, 36 + 28, len(d) - t_ofs)
    open(ruta, "wb").write(d)
    print(len(tabla), "sprites,", len(d), "bytes")

if __name__ == "__main__":
    main()
