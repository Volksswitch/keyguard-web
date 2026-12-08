#!/usr/bin/env node
// Reads style-config.txt and injects the parsed STYLE_CONFIG block into app.html,
// then lists, for each kind of style, the settings it carries in the current
// dev keyguard.scad. That list is the documentation of what a style copies.
//
// Usage: node scripts/apply-style-config.mjs
// Trigger phrase: "apply style config".
//
// The app resolves sections against the CLINICIAN'S own keyguard file at run
// time, so a setting added to a section later joins that section's styles
// without a new app release. The listing here only reports and warns: a name in
// style-config.txt that the dev keyguard.scad does not have is almost always a
// typo, and it would silently copy nothing.

import { readFileSync, writeFileSync, existsSync } from 'node:fs';
import { fileURLToPath } from 'node:url';
import { dirname, join, resolve } from 'node:path';

const root = resolve(dirname(fileURLToPath(import.meta.url)), '..');
const configPath = join(root, 'style-config.txt');
const appPath = join(root, 'app.html');
const SCAD_ROOT = process.env.KEYGUARD_DESIGNER_ROOT
  || resolve(root, '..', 'My SCAD files', 'keyguard designer');
const scadPath = join(SCAD_ROOT, 'keyguard.scad');

const CONCEPTS = ['tablet', 'app', 'case', 'layout', 'design'];

// ── Parse style-config.txt ────────────────────────────────────────────────

const styles = {};    // { 'tablet-app': ['tablet', 'app'], ... }
const sections = {};  // { 'Section Name': 'concept' }
const params = {};    // { 'param_name': 'concept' }
let block = null;

const lines = readFileSync(configPath, 'utf8').split(/\r?\n/);
lines.forEach((rawLine, i) => {
  const line = rawLine.trim();
  if (line === '' || line.startsWith('#')) return;
  const where = `style-config.txt line ${i + 1}`;
  const hdr = line.match(/^\[(.+)\]$/);
  if (hdr) {
    block = hdr[1].trim();
    if (!['styles', 'sections', 'params'].includes(block)) {
      throw new Error(`${where}: unknown block [${block}]`);
    }
    return;
  }
  if (!block) throw new Error(`${where}: a line before any [block]`);
  const eq = line.indexOf('=');
  if (eq < 0) throw new Error(`${where}: expected "name = value", got: ${line}`);
  const key = line.slice(0, eq).trim();
  const value = line.slice(eq + 1).trim();
  if (block === 'styles') {
    const list = value.split(',').map(s => s.trim()).filter(Boolean);
    for (const c of list) {
      if (!CONCEPTS.includes(c)) throw new Error(`${where}: unknown concept "${c}"`);
    }
    styles[key] = list;
    return;
  }
  if (!CONCEPTS.includes(value)) throw new Error(`${where}: unknown concept "${value}"`);
  const map = block === 'sections' ? sections : params;
  if (key in map) throw new Error(`${where}: "${key}" is listed twice`);
  map[key] = value;
});

if (!Object.keys(styles).length) throw new Error('style-config.txt has no [styles] block');

// ── Generate the JS block ─────────────────────────────────────────────────

const jsStr = s => "'" + String(s).replace(/\\/g, '\\\\').replace(/'/g, "\\'") + "'";
const objLines = map => Object.entries(map).map(([k, v]) => `    ${jsStr(k)}: ${jsStr(v)},`);

const block_ = [
  '// @@STYLE_CONFIG_START@@',
  'const STYLE_CONFIG = {',
  '  styles: {',
  ...Object.entries(styles).map(([k, v]) => `    ${jsStr(k)}: [${v.map(jsStr).join(', ')}],`),
  '  },',
  '  sections: {',
  ...objLines(sections),
  '  },',
  '  params: {',
  ...objLines(params),
  '  },',
  '};',
  '// @@STYLE_CONFIG_END@@',
].join('\n');

let html = readFileSync(appPath, 'utf8');
const START = '// @@STYLE_CONFIG_START@@', END = '// @@STYLE_CONFIG_END@@';
const s = html.indexOf(START), e = html.indexOf(END);
if (s < 0 || e < 0) throw new Error('STYLE_CONFIG markers not found in app.html');
const next = html.slice(0, s) + block_ + html.slice(e + END.length);
if (next !== html) {
  writeFileSync(appPath, next, 'utf8');
  console.log('app.html updated from style-config.txt');
} else {
  console.log('app.html already matches style-config.txt');
}

// ── List what each style carries in the dev keyguard.scad ─────────────────

if (!existsSync(scadPath)) {
  console.log(`\n(keyguard.scad not found at ${scadPath}; skipped the listing.` +
    ' Set KEYGUARD_DESIGNER_ROOT if it lives elsewhere.)');
  process.exit(0);
}

// The Customizer's own reading of the file: /*[Section]*/ headers, then
// `name = value;` lines at the start of a line, up to [Hidden].
const scadSections = [];   // [{ name, params: [] }]
let cur = null;
for (const raw of readFileSync(scadPath, 'utf8').split(/\r?\n/)) {
  const h = raw.match(/^\s*\/\*\s*\[([^\]]+)\]\s*\*\//);
  if (h) {
    if (h[1].trim() === 'Hidden') break;
    cur = { name: h[1].trim(), params: [] };
    scadSections.push(cur);
    continue;
  }
  const p = cur && raw.match(/^([A-Za-z_]\w*)\s*=/);
  if (p) cur.params.push(p[1]);
}

const known = new Set(scadSections.flatMap(x => x.params));
const knownSections = new Set(scadSections.map(x => x.name));
let warnings = 0;
for (const name of Object.keys(sections)) {
  if (!knownSections.has(name)) { console.log(`WARNING: no section "${name}" in keyguard.scad`); warnings++; }
}
for (const name of Object.keys(params)) {
  if (!known.has(name)) { console.log(`WARNING: no setting "${name}" in keyguard.scad`); warnings++; }
}

const conceptOf = (sec, p) => params[p] || sections[sec] || 'design';
for (const [style, concepts] of Object.entries(styles)) {
  console.log(`\n${style} (${concepts.join(' + ')}):`);
  for (const sec of scadSections) {
    const mine = sec.params.filter(p => concepts.includes(conceptOf(sec.name, p)));
    if (mine.length) console.log(`  [${sec.name}] ${mine.join(', ')}`);
  }
}
console.log(warnings ? `\n${warnings} warning(s).` : '\nEvery name matches keyguard.scad.');
