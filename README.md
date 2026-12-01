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

```sql
-- Klistra in SQL här
```

**SQL från JPA/Hibernate:**

```sql
-- Klistra in SQL här
```

**Skillnader:**

<!-- Beskriv skillnaderna här -->
