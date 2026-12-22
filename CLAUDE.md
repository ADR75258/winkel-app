# Winkel en menu — werken in Claude Code

Web-app voor een gezin van 4 (Arsene en partner): recepten, weekmenu en winkellijst die samenwerken, plus Claude die de Colruyt Collect&Go-kar vult. Taal van de app en van alle antwoorden: Nederlands (Vlaams).

## Waar wat staat
- `bron/winkel-en-menu.html`: **de broncode van de app**, één bestand (HTML + CSS + JS, geen build). Dit is de bron van waarheid voor code.
- `index.html`, `manifest.webmanifest`, `sw.js`, `icons/`: installeerbare launcher op GitHub Pages (https://adr75258.github.io/winkel-app/). Stuurt enkel door naar de Claude-artifact.
- `pi/installeer.sh`: Raspberry Pi die de app altijd open houdt in Chromium.
- `logo-voorstellen/`: logo-ontwerpen (gekozen: 1-mandje).

## Hoe de app draait
De app draait als Claude-artifact **"Winkel en menu"**, slug `QEbgcMoBRFDyp3j1aFsKwW` (https://claude.ai/artifact/QEbgcMoBRFDyp3j1aFsKwW). Ze gebruikt de artifact-runtime en werkt dus niet als gewone losse webpagina:
- **Database** (artifact-db) met paden `recepten`, `menu`, `lijst`, `inbox`, `bofrost`, `bofrostArt`, `categorieen`, `config/app`. `categorieen` en `config` zijn enkel schrijfbaar voor de eigenaar; de partner mag de rest gebruiken. De gegevens zitten in die db, niet in deze repo.
- **Uploads** (`assets`) voor receptfoto's.
- **MCP**: `Claude Code Remote → fire_trigger` (knoppen in de app starten de routine "Winkel-app: meteen starten vanuit de app", trigger-id staat in `config/app`) en `Firecrawl → firecrawl_scrape` (Bofrost).

## Een wijziging uitrollen
1. Pas `bron/winkel-en-menu.html` aan en commit.
2. Publiceer hetzelfde bestand als `index.html` van artifact `QEbgcMoBRFDyp3j1aFsKwW` (claude-artifacts `publish_files` of `publish_version`, met de live versie als `base_version`). Behoud de bestaande capabilities (db-regels, uploads, MCP-tools hierboven).
3. Leg ook een kopie in de projectmap `/mnt/project-files/app/index.html` als die er is.
Wie rechtstreeks in de artifact wijzigt, zet daarna de nieuwe versie terug in `bron/`.

## Regels van het gezin
- Weekmenu stuurt de winkellijst: ingeplande maaltijd zet ingrediënten op de lijst (herberekend per aantal personen), en haalt ze weg als de maaltijd verdwijnt.
- Huismerken eerst (Everyday, Boni). Stuks altijd in hele aantallen.
- Recepten nooit automatisch wissen.
- Claude betaalt nooit, plaatst nooit een bestelling en kiest geen afhaalmoment zonder bevestiging.
- Voortgang van de kar: de starttaak schrijft in het inbox-doc (type `winkelkar`) `gedaan`, `bezigMet`, `meldingen` en `resultaat`; het scherm "Nakijken" toont die. Zonder die velden toont de app geen cijfers, nooit verzinnen.
- Toevoegen en schrappen gebeurt in één venster (`leesBalk`, elke regel telt apart); een geschrapt artikel blijft 15 s staan met "Ongedaan maken".
- Zelfde gerecht op opeenvolgende dagen = één blok in het weekmenu (`reeks`); ingrediënten tellen één keer, verdeeld over de dagen in `aandeel`.
- Op Android: compacte eigen keuzelijsten, geen native selects.
- Huidige stijl: Android Auto-stijl (CSS-laag achteraan de style, Roboto Flex), munt/glas, donkere modus.
