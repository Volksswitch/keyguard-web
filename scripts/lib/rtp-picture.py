"""rtp-picture.py - draws the top-down pictures for "build the ready-to-print files".

Called by scripts/build-rtp-files.mjs with a JSON list of pictures to draw. For each: the
keyguard's top-surface height and thickness maps (two float32 layers, written by the
render), the screen's size in mm (swm x shm, from the keyguard file's __KG_DIMS__ echo),
and the screenshot. Draws the screenshot centered on the screen and stretched to its size,
as the app's 3D view does, then the keyguard over it in the app's turquoise, lit from the
upper left, with a thin dark edge so it reads against a busy screenshot. Openings show the
screenshot through them. Drawn finely (0.15 mm a pixel) and then shrunk to WIDTH pixels
wide, a web size (Ken, 13 Dec 2026: about 1,000 pixels).

Prints a JSON object to stdout: png path -> {width, height, stretch}, where stretch is how
much the screenshot's shape had to change to fit the screen (1.0 = not at all).
"""
import json
import os
import sys

import numpy as np
from PIL import Image, ImageOps

TURQUOISE = np.array([0x40, 0xE0, 0xD0], dtype=np.float32)
BACKGROUND = np.array([245, 245, 245], dtype=np.float32)
LIGHT = np.array([-1.0, 1.0, 2.0]) / np.sqrt(6.0)
WIDTH = 1000


def draw(job):
    nx, ny, cell = job["nx"], job["ny"], job["cell"]
    raw = np.fromfile(job["map"], dtype=np.float32)
    top = raw[: nx * ny].reshape(ny, nx)
    thick = raw[nx * ny:].reshape(ny, nx)
    mask = thick > 0.05
    top = np.where(mask, top, job["zlo"])

    # The canvas covers the keyguard and the screen, whichever reaches further.
    x0, y0 = job["x0"], job["y0"]
    x1, y1 = x0 + nx * cell, y0 + ny * cell
    swm, shm = job.get("swm"), job.get("shm")
    if swm and shm:
        x0, y0 = min(x0, -swm / 2 - 2), min(y0, -shm / 2 - 2)
        x1, y1 = max(x1, swm / 2 + 2), max(y1, shm / 2 + 2)
    W, H = int(round((x1 - x0) / cell)), int(round((y1 - y0) / cell))
    canvas = np.empty((H, W, 3), dtype=np.float32)
    canvas[:] = BACKGROUND

    # Picture rows run downward; the model's y runs upward.
    def rows_cols(xa, ya, w, h):
        c = int(round((xa - x0) / cell))
        r = H - int(round((ya - y0) / cell)) - h
        return r, c

    info = {"width": W, "height": H, "stretch": None}
    if swm and shm:
        img = ImageOps.exif_transpose(Image.open(job["shot"])).convert("RGB")
        info["stretch"] = round((img.width / img.height) / (swm / shm), 4)
        w, h = int(round(swm / cell)), int(round(shm / cell))
        img = np.asarray(img.resize((w, h), Image.LANCZOS), dtype=np.float32)
        r, c = rows_cols(-swm / 2, -shm / 2, w, h)
        canvas[r:r + h, c:c + w] = img

    # The keyguard, lit from the upper left.
    gy, gx = np.gradient(top, cell)
    n = np.stack([-gx, -gy, np.ones_like(top)], axis=-1)  # in the model's frame (y up)
    n /= np.linalg.norm(n, axis=-1, keepdims=True)
    lit = np.clip(n @ LIGHT, 0, 1)
    shade = 0.45 + 0.55 * lit / (LIGHT[2])                 # a flat top is the plain color
    color = np.clip(TURQUOISE[None, None, :] * np.clip(shade, 0, 1.15)[..., None], 0, 255)
    edge = mask & ~(np.roll(mask, 1, 0) & np.roll(mask, -1, 0) & np.roll(mask, 1, 1) & np.roll(mask, -1, 1))
    color[edge] *= 0.55
    color, maskf = color[::-1], mask[::-1]                  # model y up -> picture rows down
    r, c = rows_cols(job["x0"], job["y0"], nx, ny)
    region = canvas[r:r + ny, c:c + nx]
    region[maskf] = color[maskf]

    os.makedirs(os.path.dirname(job["png"]), exist_ok=True)
    pic = Image.fromarray(canvas.astype(np.uint8))
    pic = pic.resize((WIDTH, round(H * WIDTH / W)), Image.LANCZOS)
    info["width"], info["height"] = pic.size
    pic.save(job["png"], optimize=True)
    return info


def main():
    jobs = json.load(open(sys.argv[1], encoding="utf-8"))
    out = {}
    for j in jobs:
        out[j["png"]] = draw(j)
    json.dump(out, sys.stdout)


if __name__ == "__main__":
    main()
