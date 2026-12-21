# Publicació de Can Diversió des del mòbil

El flux manual de GitHub Actions funciona des del navegador del telèfon després de configurar-lo i integrar-lo a production. Fer un commit local deixa de publicar automàticament. Les tasques FTP antigues de VS Code són incompatibles amb SFTP. No les utilitzis en paral·lel.

## Preparació única

1. Confirma la quota de GitHub Actions i bloqueja despesa addicional. Revisa els permisos d'escriptura del repositori privat abans de confiar-hi secrets. Limita la branca de publicació i revisa els canvis de workflows.
2. Confirma una còpia restaurable del web amb cdmon. Programa el canvi a SFTP amb autorització perquè substitueix FTP. Obté el nom del servidor, port i clau pública del servidor per un canal de confiança del proveïdor.
3. Comprova que el compte SFTP té /web i una carpeta privada /deploy-backups fora de /web amb permisos 0700. Verifica la compatibilitat de posix-rename entre ambdues carpetes en proves. Cal espai per a les còpies. No es purguen automàticament.
4. A Settings → Secrets and variables → Actions, desa CDMON_HOST, CDMON_PORT, CDMON_USER, CDMON_PASSWORD i CDMON_KNOWN_HOSTS com a secrets. L'últim té format OpenSSH amb host, tipus i clau pública verificats. Per a port especial usa [host]:port. No enganxis secrets al xat, als logs ni al repositori.
5. Prova primer en un allotjament aïllat amb la mateixa estructura i una còpia verificada. Desa els cinc secrets equivalents amb el prefix STAGING_ per a un compte independent, sense accés a producció. Afegeix la variable STAGING_URL amb l’origen HTTPS de proves sense barra final. Conserva els canonical originals. Selecciona proves en les dues execucions del flux abans de repetir-les amb la destinació production. Verifica recuperació i absència de canvis comercials. Integra només després de revisar el diff.

## Safari → GitHub Actions

1. Prepara en una branca el fitxer mobile/changes.json. Cada operació indica file (ruta relativa), before (fragment exacte únic) i after (substitució). Exemple fictici per a una pàgina de prova

       [{"file":"index.html","before":"<p>Text anterior</p>","after":"<p>Text revisat</p>"}]

   Revisa i integra la proposta a production. Mantén sincronitzades les fonts del tema per evitar perdre canvis en exportacions futures. El flux mòbil només aplica les substitucions indicades als fitxers estàtics existents. No interpreta Smarty ni publica automàticament una PR de plantilles. No hi incloguis informació privada ni canvis comercials sense autorització.
2. A Actions → Publicar des del mòbil → Run workflow, selecciona la branca production, tria la destinació i deixa el codi buit. Revisa els fragments al registre i copia el codi del resum. Si falla, no continuïs.
3. Repeteix Run workflow amb el codi. El codi identifica el commit i els fitxers abans i després. Una discrepància bloqueja la publicació. El codi evita errors, el control d'accés correspon a GitHub.
4. Revisa el resultat i les pàgines públiques. Es comproven 7 pàgines, robots i sitemap per HTTPS. Els actius amb memòria cau llarga poden requerir versionat. No hi ha enviaments de formularis.
5. Per revertir des del mòbil, crea una proposta amb les substitucions inverses en ordre invers i repeteix la revisió. Si falla una comprovació durant la pujada, el procés intenta recuperar els originals sense sobreescriure canvis posteriors. La substitució és atòmica per fitxer. Si es talla la connexió o es cancel·la el runner, comprova el manifest privat /deploy-backups/RUN_ID-ATTEMPT/manifest.json i els fitxers .old abans de recuperar-los per SFTP. Evita cancel·lar una publicació en curs.

## Prova opcional de PrestaShop

Només per reconstruir el tema complet. Requereix una release privada cloud-seed amb seed.sql.gz de contingut públic i configuració depurada, sense clients, transaccions, dades personals ni secrets. Ha de ser compatible amb l'esquema i el prefix de la instal·lació neta i conservar les credencials efímeres. Registra el SHA-256 aprovat a la variable SEED_SHA256. El flux genera site.tar per revisar. No el publica. No cal aquesta release per al flux mòbil.

## Proves locals

python3 -m unittest discover -s tools -p test_cloud.py
