// Prova de l'HTML estàtic de la branca 6824bfb. No envia formularis.
// node check-portades.cjs dist/index.html dist/es/index.html
function checkHome(html, lang) {
  const book = ['/contacteu-nos/', 'Reserva ara', 'Reserva ahora'];
  const expected = [
    ['/content/9-bolera/', 'Descobreix la bolera', 'Descubre la bolera'],
    ['/contacteu-nos/?activitat=parc', 'Descobreix el parc', 'Descubre el parque'],
    ['/content/9-bolera/#arcade', 'Descobreix l’arcade', 'Descubre la zona arcade'],
    ['/contacteu-nos/?activitat=festa', 'Organitza la seva festa', 'Organiza su fiesta'],
    book, book
  ];
  const source = html.replace(/<!--[\s\S]*?-->|<script\b[^>]*>[\s\S]*?<\/script>/gi, '');
  const actual = [...source.matchAll(/<a\b([^>]*)>([\s\S]*?)<\/a>/gi)]
    .filter(([, attrs]) => attrs.match(/\sclass="([^"]*)"/i)?.[1].split(/\s+/).includes('cd-btn'));
  if (actual.length !== expected.length) throw new Error(lang + ' · recompte de botons incorrecte');
  actual.forEach(([, attrs, body], i) => {
    const href = attrs.match(/\shref="([^"]*)"/i)?.[1];
    const label = body.replace(/<[^>]*>/g, '').replace(/&rsquo;|&#8217;/g, '’').replace(/\s+/g, ' ').trim();
    if (href !== expected[i][0] || label !== expected[i][lang === 'es' ? 2 : 1]) {
      throw new Error(lang + ' · revisa el text i la destinació del botó ' + (i + 1));
    }
  });
}

const files = process.argv.slice(2);
if (files.length !== 2) throw new Error('Calen les portades catalana i castellana, en aquest ordre');
files.forEach((file, i) => checkHome(require('node:fs').readFileSync(file, 'utf8'), i ? 'es' : 'ca'));
console.log('Dotze botons comprovats.');
