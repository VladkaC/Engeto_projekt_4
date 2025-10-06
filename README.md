
# Analýza vývoje mezd, cen potravin a makroekonomických ukazatelů


## Obsah
- [1. Popis datových zdrojů](#1-popis-datových-zdrojů)
- [2. Shrnutí klíčových otázek a mezivýsledků](#2-shrnutí-klíčových-otázek-a-mezivýsledků)
- [3. Informace o výstupních datech a chybějících hodnotách](#3-informace-o-výstupních-datech-a-chybějících-hodnotách)

---

## 1. Popis datových zdrojů

- **t_vladena_ceplechova_project_SQL_primary_final:** Průměrné hrubé mzdy a ceny vybraných potravin v ČR za jednotlivé roky. Obsahuje výpočty dostupnosti potravin.
- [table_1_final.sql](table_1_final.sql)

  Tento dataset obsahuje:
  - value_payroll - s **přepočtenými (reálnými) mzdami**,
  - industry_branch - odvětví,
  - payroll_year - rok,
  - value_price - cena potravin, uvádí celorepublikové hodnoty (bez regionálního členění),
  - category - kategorie potravin,
  - gdp - hdp pro ČR

- **t_vladena_ceplechova_project_SQL_secondary_final:** Makroekonomické ukazatele (HDP, GINI koeficient, počet obyvatel) pro vybrané evropské státy, včetně ČR.
- [table_2_final.sql](table_2_final.sql)

**Oba datasety pokrývají období 2006–2018**, protože pouze v tomto období byla dostupná všechna potřebná data pro propojení a analýzu.

---

## 2. Shrnutí klíčových otázek a mezivýsledků

### a) Rostou v průběhu let mzdy ve všech odvětvích, nebo v některých klesají?
- [query_1_final.sql](query_1_final.sql)

- **Výsledek:** Ve sledovaném období 2006–2018 většina odvětví vykazovala rostoucí trend mezd. Přesto se v některých případech objevily poklesy.

- Nejvíce poklesů bylo zaznamenáno v těchto odvětvích:
  - **Těžba a dobývání** – 4 poklesy
  - **Výroba a rozvod elektřiny, plynu, tepla a klimatizovaného vzduchu** – 3 poklesy

- Odvětví **bez jediného zaznamenaného poklesu mezd**:
  - **Ostatní činnosti**
  - **Zdravotní a sociální péče**
  - **Zpracovatelský průmysl**

- **Závěr:** Mzdy v ČR mezi lety 2006–2018 celkově rostly, ale v některých odvětvích docházelo k občasným meziročním poklesům. Nejvíce kolísání bylo v sektorech těžba nebo energetika, zatímco stabilnější růst mezd byl zaznamenán zejména ve zdravotnictví, zpracovatelském průmyslu a ostatních činnostech.

### b) Kolik je možné si koupit litrů mléka a kilogramů chleba za první a poslední srovnatelné období?
- [query_2_final.sql](query_2_final.sql)

- **Výsledek:** Na základě průměrné mzdy a cen potravin bylo možné v daných letech pořídit následující množství základních potravin:
  
  | Potravina                              | Rok 2006 | Rok 2018 | Změna |
  |---------------------------------------|----------|----------|--------|
  | Chléb konzumní kmínový (kg)           | 1 212 kg | 1 322 kg | +110 kg |
  | Mléko polotučné pasterované (l)       | 1 353 l  | 1 617 l  | +264 l  |

- **Závěr:** Reálná dostupnost obou základních potravin (chléb, mléko) se v období 2006–2018 zlepšila. Díky růstu průměrné mzdy bylo možné koupit výrazně více jak chleba, tak mléka, a to i přes růst jejich cen.

### c) Která kategorie potravin zdražuje nejpomaleji?
- [query_3_final.sql](query_3_final.sql)

- **Výsledek:** Nejnižší (a dokonce záporný) průměrný meziroční cenový vývoj byl zaznamenán u **cukru krystalového**, který v období 2006–2018 **zlevňoval průměrně o 1,92 % ročně**.

### d) Existuje rok, kdy ceny potravin rostly o více než 10 % oproti mzdám?
- [query_4_final.sql](query_4_final.sql)

- **Výsledek:** V žádném z let mezi 2007 a 2018 nebyl zaznamenán případ, kdy by meziroční růst cen potravin **převýšil růst mezd o více než 10 procentních bodů**.

- Nejvyšší kladný rozdíl byl v roce **2013**, kdy ceny potravin rostly o **5,23 % více** než mzdy.

- Největší záporný rozdíl byl v roce **2009**, kdy mzdy rostly o **9,78 % více** než ceny potravin.

- **Závěr:** Ačkoli v některých letech rostly ceny potravin rychleji než mzdy, rozdíl nikdy nepřekročil hranici 10 %. Neexistuje tedy žádný rok ve sledovaném období, kdy by byl růst cen potravin výrazně vyšší než růst mezd.

### e) Má výška HDP vliv na změny ve mzdách a cenách potravin?
- [query_5_final.sql](query_5_final.sql)

- **Výsledek:**

  - Mezi HDP a **mzdami** se v datech ukazuje **celkem zřetelný vztah** – v letech s vyšším růstem HDP často dochází i k vyššímu růstu mezd. Například:
    - **2007:** HDP +5,57 %, mzdy +7,22 %
    - **2015:** HDP +5,39 %, mzdy +3,19 %
    - **2017:** HDP +5,17 %, mzdy +6,74 %
  
  - Vliv HDP na **ceny potravin** je méně přímý. Někdy ceny rostou i při poklesu HDP:
    - **2012:** HDP −0,79 %, ceny potravin +6,73 %
    - **2013:** HDP −0,05 %, ceny +5,10 %
  
  - V jiných letech zase ceny potravin **klesají**, i když HDP silně roste:
    - **2015:** HDP +5,39 %, ceny potravin −0,55 %
    - **2016:** HDP +2,54 %, ceny −1,19 %

- **Závěr:**
  - Růst HDP má **zjevnější vliv na mzdy** – často se projevuje v tomtéž roce, někdy i se zpožděním.
  - **Vliv HDP na ceny potravin není konzistentní** – zdražování potravin může být způsobeno i jinými faktory.
  - Nelze tedy potvrdit jednoduchý přímý vztah mezi růstem HDP a růstem cen potravin.
---

## 3. Informace o výstupních datech a chybějících hodnotách

- **Chybějící hodnoty:**
  - Analýza a zpracování dat probíhala v rozmezí let **2006 až 2018**, protože právě v tomto období jsou dostupné společné a kompatibilní záznamy napříč všemi sledovanými ukazateli.
  - V datasetu o evropských státech nejsou pro všechny země dostupné údaje o GINI koeficientu v každém roce.
  - Chybějící hodnoty v sloupci continent (filtrování evropských států)
  - U záznamů HDP chybí údaj o měně, ve které je hodnota uvedena

- **Úpravy dat:**
- Pro mzdy byly použity **průměry za jednotlivé roky**, které zohledňují celorepubliková data.
- Data byla **vyfiltrována tak, aby obsahovala pouze celorepublikové hodnoty**, bez regionálního rozlišení.
- Pro mzdy byly použity pouze **přepočtené (reálné) mzdy**, tedy mzdy očištěné o inflaci, nikoli fyzické (nominální) mzdy.

---
