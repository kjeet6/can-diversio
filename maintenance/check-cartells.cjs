// Referència dels dos cartells aprovats. Revisa-la només amb autorització comercial.
// Ús: node check-cartells.cjs page-9.tpl [index.html]
function checkPosters(source) {
  const standard = 'una beguda (refresc o cervesa) i sabates incloses.';
  const vip = 'beguda, bossa de patates i sabates incloses.';
  const expected = [
    ['Dimarts a dijous', '4,50', '11,50', '5,90', '16,50', vip],
    ['Divendres a diumenge', '5,90', '12,90', '7,90', '19,50', standard],
  ];
  const sections = [...source.replace(/<!--[\s\S]*?-->/g, '').matchAll(
    /<section\b[^>]*\sid=["']preus-bolera["'][^>]*>([\s\S]*?)<\/section>/gi
  )];
  if (sections.length !== 1) throw new Error('Bloc de tarifes absent o duplicat');
  const header = sections[0][1].match(/<header\b[^>]*>([\s\S]*?)<\/header>/i)?.[1] || '';
  const notes = [...header.matchAll(/<p\b[^>]*>([\s\S]*?)<\/p>/gi)];
  const label = notes[0]?.[1].replace(/<[^>]*>/g, '').replace(/&nbsp;|&#160;/gi, ' ')
    .replace(/’|&#39;|&apos;|&rsquo;|&#8217;/gi, "'").replace(/\s+/g, ' ').trim();
  if (notes.length !== 1 || label?.toLowerCase() !== "oferta d'obertura de la bolera.") {
    throw new Error("Revisa l'avís d'oferta d'obertura de la bolera");
  }
  const lists = [...sections[0][1].matchAll(/<div\b[^>]*\sclass=["']bo-pricelist["'][^>]*>([\s\S]*?)<\/div>/gi)];
  if (lists.length !== expected.length) throw new Error('Nombre de períodes incorrecte');

  function offer(one, two, extras) {
    return '1 partida ' + one + ' € 2 partides ' + two +
      ' € 1 partida: +1 € de sabates. 2 partides: ' + extras;
  }
  expected.forEach(([days, one, two, vipOne, vipTwo, extras], i) => {
    const reference = days + ' Pista ' + offer(one, two, standard) +
      ' Zona VIP ' + offer(vipOne, vipTwo, extras);
    const actual = lists[i][1].replace(/<[^>]*>/g, ' ').replace(/&nbsp;|&#160;/gi, ' ')
      .replace(/&euro;|&#8364;/gi, '€').replace(/\s+/g, ' ').trim();
    if (actual.toLowerCase() !== reference.toLowerCase()) {
      throw new Error('Revisa les tarifes i els complements de ' + days.toLowerCase());
    }
  });
}

const files = process.argv.slice(2);
if (!files.length) throw new Error('Indica la plantilla o el fitxer HTML');
for (const file of files) checkPosters(require('node:fs').readFileSync(file, 'utf8'));
console.log('Les tarifes coincideixen amb els cartells aprovats.');
