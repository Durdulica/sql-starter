# sql-starter

MySQL 8.4 în Docker, cu 6 baze de date (5 pentru exerciții, plus `examples_db` pentru exemple), descrise în `pdf/`.

| Modul | Bază | Fișierul tău |
|---|---|---|
| 1. SQL Basics | `library_db` | `rezolvari/01-sql-basics.sql` |
| 2. Reporting cu SQL | `sales_db` | `rezolvari/02-reporting.sql` |
| 3. Interogări pe mai multe tabele | `university_db` | `rezolvari/03-querying.sql` |
| 4. Modificarea datelor | `cinema_db` | `rezolvari/04-modifying.sql` |
| 5. Obiecte de schemă | `hr_db` | `rezolvari/05-schema-objects.sql` |

`db/` și `conf/` conțin schemele, datele și setările clientului; nu le editezi.

În `pdf/` fiecare modul are trei fișe: `NN-…-TEORIE.pdf`, `NN-…-EXERCITII.pdf` și `NN-…-EXEMPLE.pdf`. Exemplele rulează în baza `examples_db` (încărcată la pornire): `USE examples_db;`.

## Pornire

```
docker compose up -d --wait
```

## Conectare

```
docker compose exec mysql mysql -uroot -proot -t
```

## DataGrip

MySQL pornește din `compose.yaml` (pasul „Pornire”); DataGrip doar se conectează la el.

1. `+` → Data Source → MySQL.
2. Host `localhost`, Port `3310`, User `root`, Password `root`, Database gol.
3. Download missing driver files (prima dată), apoi Test Connection → OK.
4. Tab-ul Schemas: bifezi `library_db`, `sales_db`, `university_db`, `cinema_db`, `hr_db`, `examples_db`.
5. Deschizi fișierul din `rezolvari/`, alegi sursa și baza din colțul dreapta-sus a editorului, rulezi cu Ctrl+Enter.

După un reset (`down -v`), în DataGrip dai Refresh pe sursă.

## Rulezi un fișier (PowerShell)

```
Get-Content rezolvari/01-sql-basics.sql | docker compose exec -T mysql mysql -uroot -proot -t --force
```

La modulele 4 și 5 exercițiile modifică datele: fișierul îl rulezi o singură dată, după reset.

## Reset

```
docker compose down -v && docker compose up -d --wait
```

Șterge volumul și recreează toate cele 6 baze din `db/`.
