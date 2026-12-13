# ROADMAP – Warcraft Lore

**Mål: 1000 downloads på CurseForge.**
Nå: **227** (2026-12-03, v1.2.0). Siden: https://www.curseforge.com/wow/addons/rts-veterans

Status: [x] ferdig · [~] delvis · [ ] gjenstår · ★ = størst effekt på downloads.

> Addonen har allerede mer innhold enn de fleste lore-addons (168 veteraner, 441 gjenstander, journal,
> 59 achievements, kartnåler, minnesmerker, to temaer, tre språk, Forever og Classic Era). Det som stopper veksten nå er **synlighet og publikum**,
> ikke funksjoner. Derfor kommer markedsføring og flere spillklienter før nye funksjoner i denne planen.
>
> Merk: CurseForge teller hver nedlasting av en fil, også når appen oppdaterer addonen for en eksisterende
> bruker. Jevne, ekte oppdateringer (f.eks. annenhver uke) gir derfor både flere tellinger og plass på
> «Recently updated». Ikke lag tomme versjoner bare for tellingens skyld.

## Neste gang (lagt inn 2026-12-03, før leggetid)

Arbeidet på grenen `claude/story-style-c` ble sluppet som v1.4.0 (2026-12-14).
v1.3 (target-pill + chatlenker) er PR #34 og venter på spilltest.

- [~] **Story i stil C («kroken først») for alle veteraner.** Håkon valgte stil C. Pilot med 8 er gjort:
      Thrall, Gazlowe, The Baron, Mug'thol, Gordo, Draz'Zilb, Ramstein og Apothecary Keever.
      Første setning er den mest overraskende biten, så sammenhengen, så hva de gjør i WoW. Kun fakta som
      allerede står i oppføringen (story, appearances, books); 3–6 setninger (validatoren).
      *Gjenstår:* Håkon sier om de 8 leser bra → de andre ~160 i samme stil, med arbeidere + kritiker mot kildene.
- [x] **MET IN øverst i lore-vinduet** (på grenen): de første 4 oppdragene i spillfarge + «+N more below»;
      bok-veteraner får READ ABOUT IN med boktitlene.
- [x] **Kilder som kan klikkes** (på grenen): lesbare navn («warcraft.wiki.gg · To Tame a Land») og klikk åpner
      et kopi-vindu med adressen markert. Nettleseren kan ikke åpnes direkte fra en addon.
- [~] **README og CurseForge-beskrivelsen lover for mye om WC1/WC2.** (CurseForge-beskrivelsen rettet i v1.4.0; README gjenstår.) Ingen veteran man kan møte er med i
      Warcraft 1 eller 2 (Uther/Gregory ble fjernet: bare Season of Discovery). WC1/WC2 finnes bare via
      18 minnesmerker og 16 bokopptredener fra romanene. Skriv om åpningen («…in a Warcraft II mission») og
      spill-listen, f.eks. «Warcraft III and the novels», med WC1/WC2 via minnesmerkene og bøkene.
- [ ] **Lange navn kuttes i lore-vinduets overskrift** («Warchief Rend Blackha…»): mindre skrift eller to linjer.

## Måling

Skriv inn tallet fra CurseForge-siden hver mandag.

| Dato       | Downloads | Versjon | Hva skjedde siden sist |
|------------|----------:|---------|------------------------|
| 2026-10-15 |        59 | v0.8.0  | Utgangspunkt           |
| 2026-10-20 |        69 | v0.8.1  | Ny beskrivelse og nye skjermbilder; v0.8.1 (minnesmerke-filtre, Ansirem) |
| 2026-12-03 |       227 | v1.2.0  | v0.9–v1.2: bibliotek, Classic Era, Forever 1.0-lansering, rolige varsler, gjenstander. ~3,6 nedlastinger/dag siden 20.10 |

## Milepæl 1 – Butikkvinduet (59 → 100)

Folk som finner siden skal forstå addonen på fem sekunder. Billig, og må gjøres først.

- [x] ★ **Oppdater CurseForge-beskrivelsen** (`media/curseforge-description.md`): skrevet om 2026-10-15 med
      v0.7 og v0.8 (Journal, achievements, minnesmerker, tysk/fransk, WC2-temaet). Limt inn på CurseForge.
- [~] ★ **Nye skjermbilder i WC2-temaet** (lagt inn 2026-10-20) + én kort GIF (gjenstår) (target Thrall → tooltip → lore-vindu → achievement-banner).
      Hovedbildet er det første folk ser i søket. De seks bildene i galleriet viser det gamle utseendet.
- [~] **Kategorier og tagger på CurseForge**: «Roleplay», «Quests & Leveling» og «Tooltip» er på (sjekket 2026-12-03).
      Gjenstår: «Achievements» og «Map & Minimap» (Manage Project → Categories), så addonen dukker opp i flere lister.
- [x] **Forklar `/wcl auto`** og hvordan man slår av alerts på siden (avsnittet «Too chatty?» i beskrivelsen).
- [ ] **Spilltest-gjelden** (se TODO.md og TASKS.md): alert-pill, minimapknapp, toast-teksturer, `/wcl list`, WC2-temaet.
      Én Lua-feil i første økt gir avinstallasjon og en dårlig kommentar.

## Milepæl 2 – Bli funnet (100 → 250)

- [~] ★ **Lore-innlegg der Forever-spillerne er**: Forever-subreddit og Discord. *6 ferdige utkast i
      `media/lore-posts.md` (2026-12-03), med kortversjon for Discord. Håkon poster selv, maks ett i uka.*
      Ikke «sjekk ut addonen min», men «Visste du at denne NPC-en i Barrens var med i et Warcraft III-oppdrag?»
      med et skjermbilde, og lenken nederst. Én historie per innlegg; 130 veteraner = mange innlegg.
- [ ] ⏰ **PÅMINNELSE TIL HÅKON (lagt inn 2026-12-03): Last opp til Wago Addons og WoWInterface.**
      Workflowen er klar (v1.3): `release.yml` sender `WAGO_API_TOKEN` og `WOWI_API_TOKEN`, og packageren hopper
      over sidene til ID-ene står i .toc. Det som gjenstår krever kontoene dine (ca. 20 min):
      1. **Wago:** logg inn på addons.wago.io med GitHub, lag prosjektet «Warcraft Lore», kopier prosjekt-ID-en.
         Lag en API-nøkkel under kontoinnstillingene.
      2. **WoWInterface:** lag konto, last opp første zip for hånd (siden må finnes før API-et virker),
         noter tallet i adressen (`/downloads/info<ID>`). Lag en API-token i filkontrollpanelet.
      3. Legg nøklene inn som GitHub-secrets `WAGO_API_TOKEN` og `WOWI_API_TOKEN`
         (repo → Settings → Secrets and variables → Actions).
      4. Gi meg de to ID-ene, så legger jeg `## X-Wago-ID:` og `## X-WoWI-ID:` i begge .toc-filene.
      Teller ikke mot CurseForge-målet, men gir nye brukere (mange Classic-spillere bruker Wago-appen).
- [ ] **Gjør GitHub-repoet offentlig** og lenk til det fra CurseForge (Source/Issues). Gir tillit og bidragsytere.
- [ ] **Svar på hver kommentar** på CurseForge innen et døgn, og nevn rettelsen i changelogen.

## Milepæl 3 – Større publikum (250 → 1000)

Forever er en liten klient. De store publikumene er Classic Era/Anniversary og Retail.

- [x] ★★ **Classic Era-bygg** (`WarcraftLore_Vanilla.toc`, v0.10.0): samme nedlasting, nivåtak 60, Forever-only
      oppføringer filtreres bort. CurseForge viser nå både Forever (1.60.1) og Classic (1.15.9).
- [ ] ★ **Retail-bygg** (`WarcraftLore_Mainline.toc`). Samme API som Forever, men mange NPC-er har ny ID, nytt sted
      eller er borte etter Cataclysm. Krever en egen gjennomgang av dataene, sone for sone. Gjør Classic Era først.
- [x] **Delbare veterankort i chatten** (v1.3): `[Warcraft Lore: Thrall]` sendes som ren tekst; med addonen blir det
      en klikkbar lenke (`garrmission:wcl` + hook på `SetItemRef`). Andre spillere ser teksten og spør hva det er.
      *Må testes i spillet: lenke i guild/say, klikk, shift-klikk.*
- [ ] **Flere språk**: esES og ruRU (store CurseForge-publikum), senere ptBR, koKR, zhCN.
      `L`-tabellen fra v0.7 finnes; koreansk og kinesisk trenger `STANDARD_TEXT_FONT`.

## Milepæl 4 – Folk kommer tilbake (holder tallet oppe)

- [ ] **Nye soner når level cap stiger** i Forever: Mount Hyjal (Renewed), Dalaran, Shen'dralas, Riverglades,
      Zephras Isle (se TODO.md). Hver sone = en oppdatering med en nyhet å poste om.
- [ ] **Spor en veteran med pil** via TomTom (`TomTom:AddWaypoint`) ved høyreklikk på en kartnål.
- [ ] **Lore-stier**: guidede tråder som «Thrall til Orgrimmar», en kort tekst per stopp, TomTom mellom stegene.
- [ ] **Lore Week**: dobbel møtt-teller én uke (`C_DateAndTime.GetCurrentCalendarTime()`) – en grunn til å poste.
- [ ] **Fulltekstsøk** i lore-tekstene (ordindeks bygget første gang søket brukes).
- [ ] **Raskere lister** med 350+ oppføringer: bygg ved åpning, gjenbruk rader, cache på NPC-ID.
- [ ] **Bidragsformat** for nye NPC-er og rettelser: GitHub issue-mal + `tests/validate_db.py` i Actions på hver PR.

## Ferdig (v0.1–v1.3)

- [x] Tooltip-linje, lore-vindu med 3D-portrett, «Through the ages» og «Related» (v0.1–v0.5)
- [x] Nærhetsvarsel med samlede varsler i byer, `/wcl test`, `/wcl why` (v0.1–v0.5)
- [x] Veteranliste med søk (ignorerer apostrof), filtre og sone-atlas (v0.3–v0.6)
- [x] Kontodekkende møtt-teller med antall og første møte; eksport/import (v0.5–v0.6)
- [x] Kartnåler på verdenskartet (v0.6)
- [x] Innstillingsside, schema-versjon med migreringer, vern mot API-endringer i patcher (v0.4–v0.5)
- [x] Lore Journal med 41 achievements og banner (v0.7)
- [x] Minnesmerker: 12 graver, plaketter og monumenter (v0.7)
- [x] Tysk og fransk grensesnitt (v0.7)
- [x] Warcraft II-tema som standard, med bryter til klassisk utseende (v0.8)
- [x] Automatisk utgivelse til CurseForge ved tag (`.github/workflows/release.yml`)
- [x] Bibliotek: 18 History of Warcraft-bøker, 16 veteraner i høynivå-dungeons/raids/AV, full kvalitetssjekk (v0.9)
- [x] Classic Era-støtte (v0.10), 1.0 for Forever-lanseringen (v1.0), rolige varsler bare for nye veteraner (v1.1)
- [x] Gjenstander med lore i tooltips: 441 gjenstander hos 118 veteraner (v1.2)
- [x] Target-pillen bare for nye veteraner, veteranlenker i chatten (v1.3)

## Anbefalt rekkefølge

*Oppdatert 2026-12-03.*

1. Gi ut v1.3 (chatlenker) og test lenkene i spillet.
2. Post det første lore-innlegget (`media/lore-posts.md`, forslag: Gordo eller The Baron) samme uke.
3. Legg til de to manglende CurseForge-kategoriene (5 minutter).
4. Wago + WoWInterface når du har tid (påminnelsen i Milepæl 2).
5. Deretter én synlig nyhet per oppdatering (språk, TomTom-pil, nye soner), hver med et eget innlegg.
   Retail-bygget er det neste store løftet når veksten flater ut.

Bakgrunn: den simulerte tidslinjen «Sagaen om Warcraft Lore» (`simulering/story.js`,
https://claude.ai/artifact/2hq7XRetf3PKrCvDYLs2WC) var kilden til mange av funksjonsønskene over.
API-navn i forslagene må sjekkes med `/wcl debug` eller i spillet før de tas i bruk.
