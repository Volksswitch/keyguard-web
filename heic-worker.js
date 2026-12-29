// heic-worker.js - opens an iPhone or iPad photo (HEIC), which Chrome and Edge on Windows
// can't. Used by "Case opening from a photo" in app.html. It has a thread of its own
// because a photo takes a second or more, and the page must not freeze meanwhile.
//
// The decoder is libheif (LGPL-3.0, see vendor/libheif/README.txt), kept in its own file,
// unchanged. Nothing here uses the network beyond loading that file from beside the app.
//
//   postMessage(ArrayBuffer of the photo)
//   -> postMessage({ bitmap }, [bitmap])   the photo the right way up, as the phone shows it
//   -> postMessage({ error })
importScripts('./vendor/libheif/libheif-bundle.js');

onmessage = async e => {
  try {
    // The bundle is a function that makes the library, or the library itself, by version.
    const lib = typeof libheif === 'function' ? await libheif() : libheif;
    if (lib.ready) await lib.ready;
    const all = new lib.HeifDecoder().decode(new Uint8Array(e.data));
    const photo = all.find(i => i.is_primary && i.is_primary()) || all[0];
    if (!photo) throw new Error('no picture in it');
    const width = photo.get_width(), height = photo.get_height(), into = new ImageData(width, height);
    await new Promise((res, rej) => photo.display(into, out => out ? res() : rej(new Error('the picture could not be read'))));
    const bitmap = await createImageBitmap(into);
    postMessage({ bitmap }, [bitmap]);
  } catch (err) {
    postMessage({ error: String(err && err.message || err) });
  }
};
