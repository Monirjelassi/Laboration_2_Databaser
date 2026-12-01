DROP DATABASE IF EXISTS vetclinic;
CREATE DATABASE vetclinic;
USE vetclinic;

CREATE TABLE owner
(
    owner_id INT PRIMARY KEY AUTO_INCREMENT,
    name     VARCHAR(255),
    phone    VARCHAR(255)
);

CREATE TABLE pet
(
    pet_id   INT PRIMARY KEY AUTO_INCREMENT,
    name     VARCHAR(255),
    species  VARCHAR(255),
    owner_id INT,
    FOREIGN KEY (owner_id) REFERENCES owner (owner_id)
);

CREATE TABLE visit
(
    visit_id   INT PRIMARY KEY AUTO_INCREMENT,
    visit_date DATE,
    diagnosis  VARCHAR(255),
    fee        DECIMAL(10, 2),
    pet_id     INT,
    FOREIGN KEY (pet_id) REFERENCES pet (pet_id)
);

INSERT INTO owner (name, phone)
VALUES ('Anna Berg', '070-111 11 11');
INSERT INTO owner (name, phone)
VALUES ('Erik Holm', '070-222 22 22');
INSERT INTO owner (name, phone)
VALUES ('Sara Lind', '070-333 33 33');
INSERT INTO owner (name, phone)
VALUES ('Monir Jelassi', '070-444 44 44');

INSERT INTO pet (name, species, owner_id)
VALUES ('Rex', 'Hund', 1),
       ('Misse', 'Katt', 1);
INSERT INTO pet (name, species, owner_id)
VALUES ('Bella', 'Hund', 2);
INSERT INTO pet (name, species, owner_id)
VALUES ('Pelle', 'Kanin', 3);
INSERT INTO pet (name, species, owner_id)
VALUES ('Branca', 'Hund', 4);

INSERT INTO visit (visit_date, diagnosis, fee, pet_id)
VALUES ('2026-01-10', 'Vaccination', 450, 1),
       ('2026-03-02', 'Klokklippning', 150, 1);
INSERT INTO visit (visit_date, diagnosis, fee, pet_id)
VALUES ('2026-02-14', 'Öroninflammation', 600, 2);
INSERT INTO visit (visit_date, diagnosis, fee, pet_id)
VALUES ('2026-01-20', 'Hälta', 800, 3),
       ('2026-04-05', 'Kontroll', 300, 3);
INSERT INTO visit (visit_date, diagnosis, fee, pet_id)
VALUES ('2026-02-28', 'Tandkontroll', 350, 4);

SELECT COUNT(*) FROM owner;
SELECT COUNT(*) FROM pet;
SELECT COUNT(*) FROM visit;

