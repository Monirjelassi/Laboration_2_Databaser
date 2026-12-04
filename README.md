# Inlämningsuppgift 2 – Veterinärklinik

## Del A

### Uppgift 1

Det finns upprepning på flera ställen i tabellen. Ett av dem är
telefonnumren. Anna Bergs telefonnummer (070-111 11 11) står på tre
rader, en för varje besök och djur hon har. Det blir ett problem om hon
byter telefonnummer, eftersom vi då måste ändra datan på alla tre
ställena. Om vi skulle glömma någon rad vet vi inte längre vilket nummer
som är rätt.

## Del B

### Uppgift 5

**Brott mot FOREIGN KEY:**

```text
[23000][1452] Cannot add or update a child row: a foreign key
constraint fails (`vetclinic`.`pet`, CONSTRAINT `pet_ibfk_1`
FOREIGN KEY (`owner_id`) REFERENCES `owner` (`owner_id`))
```

**Brott mot UNIQUE:**

```text
[23000][1062] Duplicate entry '070-111 11 11' for key 'owner.phone'
```

## Del C

### Uppgift 7

**SQL från JDBC:**

Här skrev jag SQL:en själv i koden.

```sql
SELECT pet_id, name, species, owner_id FROM pet
```

**SQL från JPA/Hibernate:**

Här skrev jag ingen SQL. Jag skrev bara `FROM Pet`. Hibernate
skapade SQL:en själv. Jag hittade den i konsolen genom att slå på
SQL-loggning (`hibernate.show_sql`).

```sql
select
    p1_0.pet_id,
    p1_0.name,
    p1_0.owner_id,
    p1_0.species
from
    pet p1_0
```

**Skillnader:**

- I JDBC skriver jag SQL:en själv. I JPA gör Hibernate det åt mig.
- Hibernate lägger till ett alias, `p1_0`, framför kolumnerna.
- Kolumnerna kommer i en annan ordning.
- JDBC ger mig rader som jag läser ut själv. JPA ger mig
  färdiga `Pet`-objekt.

## Miljövariabler

`MYSQL_URL`, `MYSQL_USER` och `MYSQL_PASS`

