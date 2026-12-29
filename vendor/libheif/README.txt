libheif, for opening iPhone and iPad photos (HEIC)
==================================================

libheif-bundle.js is a copy, unchanged, of libheif-wasm/libheif-bundle.js from the npm
package libheif-js, version 1.23.7. It holds libheif and the video decoder it uses,
libde265, compiled to run in a browser.

License: GNU Lesser General Public License, version 3 (LGPL-3.0). The full text, with the
GNU General Public License it refers to, is in LICENSE.txt. This library is NOT in the
public domain: the Keyguard Designer's CC0 dedication does not cover the files in this
folder.

Source code:
  libheif      https://github.com/strukturag/libheif
  libde265     https://github.com/strukturag/libde265
  libheif-js   https://github.com/catdad-experiments/libheif-js (how this file is built)

To use another version, put its libheif-bundle.js here in place of this one. Only
heic-worker.js, beside app.html, loads it.
