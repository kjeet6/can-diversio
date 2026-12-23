// Des de l'arrel del projecte, passa la plantilla aprovada i l'HTML exportat com a arguments.
function checkBowlingPrices(template, html) {
  function prices(source) {
    const sections = [...source.matchAll(/<section\b[^>]*\bid=["']preus-bolera["'][^>]*>([\s\S]*?)<\/section>/gi)];
    if (sections.length !== 1) throw new Error("Bloc de tarifes absent o duplicat");
    const body = sections[0][1].replace(/<!--[\s\S]*?-->/g, "");
    const lists = [...body.matchAll(/<div\b[^>]*class=["']bo-pricelist["'][^>]*>([\s\S]*?)<\/div>/gi)];
    if (lists.length !== 2) throw new Error("Calen els dos períodes de tarifes");
    return lists.map(([, list]) => {
      if ((list.match(/<li\b/gi) || []).length !== 4) throw new Error("Calen quatre tarifes per període");
      return list.replace(/<[^>]*>/g, " ").replace(/&nbsp;|&#160;/gi, " ")
        .replace(/&euro;|&#8364;/gi, "€").replace(/\s+/g, " ").trim();
    });
  }
  if (JSON.stringify(prices(template)) !== JSON.stringify(prices(html))) {
    throw new Error("Les tarifes o els complements no coincideixen amb la plantilla aprovada");
  }
}

const { readFileSync } = require("node:fs");
const [template, html] = process.argv.slice(2);
if (!template || !html) throw new Error("Ús: node check-bolera.cjs page-9.tpl index.html");
checkBowlingPrices(readFileSync(template, "utf8"), readFileSync(html, "utf8"));
console.log("Els dos períodes i els vuit preus coincideixen amb la plantilla.");
