# Nädal 4: SQL agregatsioon – koondnumbrid juhatuse koosolekuks

**Meeskond:** UrbanStyle-ladu  |  **Tegelased:** Anna Mets (turundusjuht), Kristi Tamm (CEO)

## Ülesanne

Anna Mets: *„Kristi tahab juhatuse koosolekuks numbreid. Keskmine tellimusväärtus, top kategooriad, müügitrendid — KIIRESTI! Iga domeen peab andma oma koondnumbrid.“*

Iga meeskonnaliige koostas oma domeeni koondnumbrid, kasutades `GROUP BY`, `HAVING` ja CTE-sid. Kõik päringud tehti puhastatud andmetel (sales 10 118 rida, 12 linna).

## Rollid

| Roll | Ülesanne | Tööriistad | Liige |
|------|----------|------------|-------|
| A | Müügi koondandmed: kuud, kategooriad, kuised trendid | GROUP BY, HAVING, CTE + LAG() | Vaiko Vainola |
| B | Kliendigruppide analüüs: segmendid, TOP kliendid | CTE, CASE WHEN, HAVING | Gertrud Kaupmees |
| C | Inventuuristatistika: kategooriad, müüdud vs laos | GROUP BY, HAVING, ROW_NUMBER() | Sten Tomingas |

## Peamised leiud

### Roll A – Müügi koondandmed
- **2024. aasta käive oli 1 470 358 €** – 5 137 tellimust, keskmine tellimus 286 €.
- **Trend on tõusev:** II poolaasta käive oli 22,6% suurem kui I poolaastal; detsembri käive oli jaanuari omast ligi kaks korda suurem.
- **Parim kuu oli detsember** (550 tellimust, 170 623 €, +54,3% novembrist), nõrgim jaanuar (85 619 €).
- **Suurim langus oli septembris** (−24,6%) – pärast suvehooaega, mil käive püsis ~145 000 € kuus.
- **Jalanõud ja meesterõivad toovad kokku 52% käibest** (774 035 € + 749 799 €); lasteriided on väikseim kategooria (305 844 €).
- **Tähelepanek:** kaardi päring (`sale_date >= '2024-01-01'`) annab 12 kuu asemel 21 rida, sh 7 vigast tulevikukuud (2025-12…2026-06). Lisatud ülempiir `< '2025-01-01'`.

### Roll B – Kliendigruppide analüüs
### Kokkuvõte Annale: klientide segmentatsioon (VIP > 3000 €, Regular > 1028 €)

**Segmendid**
- **VIP:** 44 klienti, keskmine käive 9 916 €
- **Regular:** 856 klienti, keskmine käive 1 583 €
- **Uus:** 1651 klienti, keskmine käive 504 €

**Asukoht**
- VIP-kliente on kõige rohkem Tallinnas (18), Pärnus (8) ja Tartus (7).
- Järgnevad Viljandi ja Jõhvi (mõlemas 3).

**Mida Kristile raporteerida**
- VIP-segment on kõige väiksem (44 klienti), aga selle keskmine käive on mitmekordne Regular- ja Uue segmendi omast.
- Uus segment on suurim grupp (1651 klienti), kus keskmine käive on madalaim.

**Soovitused**
- Kaasa VIP-d personaalsetesse pakkumistesse ja lojaalsusprogrammi.
- Suuna Uue segmendi klientidele korduvostu kampaaniad.

### Roll C – Inventuuristatistika

- **Meesteriided olid suurima müügimahuga kategooria** – 4 121 müüdud ühikut.
- **Lasteriietel oli kõrgeim keskmine müük toote kohta** – 54,21 ühikut, kuigi kategooria keskmine hind oli madalaim (85,30 €).
- **Jalanõudel oli kõrgeim keskmine tootehind** – 214,10 €.
- **Aksessuaaride müügimaht oli väikseim** – 3 231 ühikut.
- **Tähelepanek:** üks kolmest kõige kallimast aksessuaarist ei müünud üldse (0 ühikut), mistõttu tasub selle toote nõudlust ja hinnastust uurida.

## Kristile: TOP koondnumbrid

1. **Müük:** 2024. aasta käive 1 470 358 €, parim kuu detsember (+54,3%).
2. **Kliendid:** [täida]
3. **Inventuur:** Meesteriided olid suurima müügimahuga kategooria (4 121 ühikut), lasteriietel oli kõrgeim keskmine müük toote kohta (54,21 ühikut). Üks kolmest kõige kallimast aksessuaarist ei müünud üldse.
4. **Kogu UrbanStyle:** [täida]

## Suurim üllatus

[täida meeskonnaga]

## Soovitus Annale ja Kristile

[täida meeskonnaga]

## Puuduvad andmed

[täida meeskonnaga]

## Demo kokkuvõte

- **Peamine järeldus:** [täida]
- **Mis otsus muutuks:** [täida]
- **Mis üllatas:** [täida]

## Failid

| Fail | Sisu |
|------|------|
| [week4_roll_a_myyk_aggregation.sql](week4_roll_a_myyk_aggregation.sql) | Roll A – müügi koondandmed (Vaiko Vainola) |
| [täida] | Roll B – kliendigruppide analüüs (Gertrud Kaupmees) |
| [week4_roll_c_aggregation.sql](week4_roll_c_aggregation.sql) | Roll C – inventuuristatistika (Sten Tomingas) |

Iga liikme individuaalsed päringud on tema isiklikus portfoolios.
