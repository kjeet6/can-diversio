# Publicar Can Diversió

Obre **aquesta carpeta arrel** a VS Code. El repositori principal té la branca `production`.

Abans d'activar el hook, confirma amb el proveïdor que `ftp.candiversio.cat` admet FTPS explícit al port 21 amb un certificat vàlid per a aquest nom i un canal de dades privat (`PROT P`). Si la negociació falla, el publicador s'atura sense recórrer a FTP en clar. La tasca de configuració del Clauer conserva el nom existent.

Executa `python3 -B -m unittest discover -s tests` per comprovar el comportament amb un servidor simulat. La prova no verifica la compatibilitat del servidor real.

1. Una sola vegada, executa `Terminal → Run Task… → Can Diversió: configurar FTP` i escriu la contrasenya FTP de cdmon (`candiver39`) al terminal. Es desa al Clauer de macOS, no al projecte.
2. Edita el tema a `prestashop/themes/can-diversio/` i comprova els canvis en local.
3. Quan vulguis publicar, fes el commit dels canvis des de Source Control de VS Code **a la branca `production`**. El hook genera la web estàtica amb el PrestaShop local i puja els fitxers a `/web` de `candiversio.cat`.

També pots executar `Can Diversió: publicar production` des de `Terminal → Run Task…` per tornar-ho a provar sense fer cap altre commit. Aquesta tasca comprova la branca i no publica des d'altres branques.

El procés necessita Docker Desktop actiu. El PrestaShop local es serveix a `http://localhost:8092/`. No elimina fitxers del servidor; actualitza els fitxers generats a `sites/can-diversio-preview/dist`. Si la publicació falla, el commit es conserva i el terminal mostra l'error.
