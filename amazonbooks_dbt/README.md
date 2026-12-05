# AmazonBooks – ELT pipeline (PostgreSQL + dbt)

Vrstvy: **bronze** (surové CSV cez `\COPY`) → **silver** (čistenie, dbt views) → **gold** (dimenzie a fakt) → **reporting** (agregácie).

## Dimenzionálny model (STAR)

![ERD](erd/amazonbooks_star.png)

Zvolená je hviezda: povolanie a vzdelanie sú priamo v `dim_user`, takže dotazy potrebujú menej spojení.

| Tabuľka | SCD | Dôvod |
|---|---|---|
| `dim_user` | 2 (vek, povolanie, vzdelanie), 1 (meno, pohlavie) | tieto údaje sa časom menia a hodnotenie má patriť k stavu platnému v čase hodnotenia; meno a pohlavie sa len opravujú |
| `dim_book` | 1 | údaje o knihe sa menia iba pri opravách |
| `dim_date`, `dim_time` | 0 | kalendár a čas sa nemenia |
| `fact_rating` | – | 1 riadok = 1 hodnotenie |

História používateľov sa ukladá cez snapshot `snap_users`. Prvá verzia platí od 1900-01-01, aby sa na ňu naviazali aj hodnotenia spred prvého behu.

## Čistenie dát (silver)

- ISBN doplnené úvodnými nulami na 10 znakov (v CSV chýbali).
- `books.csv` má zmiešané kódovanie: načíta sa ako LATIN1 a dekóduje v `stg_books`, vrátane dvojito zakódovaných znakov.
- Chybová hodnota z Excelu v 4 názvoch, zástupné hodnoty (`Unknown`, `Not Applicable`) a neplatné roky (0, budúce) sú nahradené NULL.
- HTML entity (`&amp;` a pod.) opravené.
- Duplicitné ISBN (líšia sa veľkosťou písmen) zlúčené: 271 379 → 271 064 kníh.
- Hodnotenia nemajú ID, `rating_id` sa vytvára v `stg_ratings`.

## Spustenie

1. `psql -U postgres -c "CREATE DATABASE amazonbooks_dbt"`
2. `cd ingestion` a `psql -U postgres -d amazonbooks_dbt -f 1_ingestion.sql`
3. V koreni projektu: profil `amazonbooks_dbt` (schéma `dbt`) v `~/.dbt/profiles.yml`, potom `dbt build`

Treba použiť `dbt build` (spúšťa aj snapshot a testy).

## Vizualizácie

![Dashboard](dashboard/dashboard.png)

Dotazy sú v `analyses/charts.sql`.

1. **Po mesiacoch:** 236 až 330 hodnotení mesačne, bez výrazného trendu.
2. **Autori:** najviac hodnotení má Agatha Christie (27), potom William Shakespeare (22). Počty sú nízke, lebo 10 000 hodnotení sa delí medzi 9 804 kníh.
3. **Dekáda vydania:** najviac sa hodnotia knihy z 90. rokov (4 670), potom z rokov 2000 – 2009 (2 724) a 80. rokov (1 902).
4. **Vek:** priemer je vo všetkých skupinách približne 3 (2,97 – 3,05), vek teda hodnotenie takmer neovplyvňuje.
