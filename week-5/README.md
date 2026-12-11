# Nädal 5: Visualiseerimise disain – stakeholder'ite dashboard'id

**Meeskond:** UrbanStyle-ladu  |  **Tegelased:** Kristi Tamm (CEO), Anna Mets (turundusjuht), Liis Koppel (operatsioonide juht)

## Ülesanne

Kristi Tamm: *„Investorid tulevad. Ma tahan ühte lehte, mis ütleb mulle kõik. Aga Anna tahab detaile. Liis tahab teist asja. AIDAKE!“*

Kolm stakeholder'it vajavad erinevat vaadet samadele andmetele. Iga meeskonnaliige tegi dashboard'i ühele stakeholder'ile ja lõpuks panime kokku investorite koondvaate. Kõik numbrid põhinevad puhastatud andmetel (sales 10 118 rida; dashboard'idel kuupäevad kuni 28.02.2025).

## Rollid

| Roll | Stakeholder | Küsimus | Tööriist | Liige |
|------|-------------|---------|----------|-------|
| A | Kristi (CEO) | „Kas me kasvame?“ | Power BI | Sten Tomingas |
| B | Anna (turundus) | „Kas turundus töötab?“ | Power BI | Vaiko Vainola |
| C | Liis (operatsioonid) + koondvaade | „Kas meil on piisavalt kaupa?“ | Power BI | Gertrud Kaupmees |

## Peamised leiud

### Roll A – CEO dashboard (Kristi)
- **Kogumüügitulu:** ligikaudu 2,90 miljonit eurot perioodil 01.01.2023–28.02.2025.
- **Klientide arv:** andmebaasis on kokku 3 150 registreeritud klienti, kellest 2 551 on teinud vähemalt ühe ostu. 599 klienti ei ole veel ostu sooritanud.
- **Müügitulu kasv:** 2024. aasta müügitulu kasvas võrreldes 2023. aastaga ligikaudu 19,1%.
- **Müügitulu trend:** 2024. aastal oli müügitulu suurem kui 2023. aastal. Tugevamad müügikuud olid suvel ja detsembris, aasta algus oli nõrgem.
- **Andmete kvaliteet:** pärast 2025. aasta veebruari esines andmetes ebatavaliselt suuri langusi, mistõttu jäeti hilisem periood analüüsist välja.

### Roll B – Marketing dashboard (Anna)
- **Pood toob 2/3 müügitulust:** pood 1,90 M € (65,4 %) ja 2 277 klienti, online 1,00 M € (34,6 %) ja 1 704 klienti.
- **Kanalid täiendavad teineteist:** kanalite klientide summa (3 981) on suurem kui ostjate arv (2 551) – paljud ostavad mõlemas kanalis.
- **Alates 2024. aastast lisandub ~57 uut klienti kuus**, kuid trend on langev (~67 → ~51 → ~42 kuus).
2023. aasta uute klientide arv on üle hinnatud, sest andmed algavad 01.2023.

### Roll C – Operations dashboard (Liis) + koondvaade
- Asukohtade lõikes müügist Tallinn moodustab 38% müügist ja Online 35% müügist, mis on mõlemad suuremad kui Pärnu ja Tartu müük perioodil kokku.  
- Hetke laoseisud näitavad, et laovarude suurusjärgud ei ole korrelatsioonis tavapärase top müüdavate kategooriate struktuuriga.
- Analüüs viitab laste riiete suurele laoseisule, mis müükgist on kõige väiksem osa (odavad tooted).
- Naisteriiete osakaal laos on oluliselt väiksem, kuigi nende osakaal müüdavatest toodetest on suhteliselt suur.

## Koondvaade (investoritele)

[Google slide](https://docs.google.com/presentation/d/1med6Z3s4qsx3J2q0_on8OumsBJYs0gM_hfPyP_L2VBU/edit?slide=id.p1#slide=id.p1)

## Suurim üllatus

- Pärnu ja Tartu füüsiliste poodid osakaal müügist on väga väikesed.
- Laste riiete laoseis on suur, kuigi müügitulu nendelt on väikseim.

## Soovitus Kristile

- Arvestades, et suurima käibega kliendid on meil varasema info põhjal Pärnust on kindlasti potensiaalikas antud turgudel laieneda ja end aktiivsemalt turundada.
- Kalkuleerida laste riiete müügi kasumlikkus arvestades nende käitlemise kulusid, kas oleks asjakohane hindu tõsta või nende laoseisu vähendad. 

## Puuduvad andmed

- Kampaania- ja reklaamikulud puuduvad – turunduse ROI-d ega kliendihankimise kulu ei saa arvutada (roll B).
- Teostada laovarudes seisvate toodete ja toodete kasumlikkuse analüüs detailsemal tasemel, et effektiivselt laopindu kautada. 

## Demo kokkuvõte

- **Peamine järeldus:** [täida]
- **Mis otsus muutuks:** [täida]
- **Mis üllatas:** [täida]

## Failid

| Fail | Sisu |
|------|------|
| [urbanstyle_week5_dashboard_sten_CEO.pbix](https://github.com/vvaiko1/UrbanStyle-ladu/blob/main/week-5/urbanstyle_week5_dashboard_sten_CEO.pbix) | Roll A – CEO dashboard |
| [urbanstyle_week5_dashboard_sten_CEO.png](https://github.com/vvaiko1/UrbanStyle-ladu/blob/main/week-5/urbanstyle_week5_dashboard_sten_CEO.png) | Roll A – dashboard'i ekraanipilt |
| [week5_roll_b_turundus.sql](week5_roll_b_turundus.sql) | Roll B – turundusdashboard'i päringud (Vaiko Vainola) |
| [urbanstyle_week5_dashboard_vaiko.png](urbanstyle_week5_dashboard_vaiko.png) | Roll B – dashboard'i ekraanipilt (Vaiko Vainola) |
| [urbanstyle_week5_dashboard_gertrud.png](urbanstyle_week5_dashboard_gertrud.png) | Roll C – operations dashboard + koondvaade (Gertrud Kaupmees) |

Iga liikme dashboard'i fail (.pbix / app.py) ja täielik kirjeldus on tema isiklikus portfoolios.
