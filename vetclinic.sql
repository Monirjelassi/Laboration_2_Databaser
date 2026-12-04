-- Del A, uppgift 2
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

-- Del A, uppgift 3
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

SELECT COUNT(*) FROM owner;  -- 4
SELECT COUNT(*) FROM pet;    -- 5
SELECT COUNT(*) FROM visit;  -- 6

-- Del B, uppgift 4
ALTER TABLE pet MODIFY name VARCHAR(255) NOT NULL;
ALTER TABLE owner ADD UNIQUE (phone);
ALTER TABLE visit ADD CHECK (fee >= 0);

-- Del B, uppgift 5.1
-- INSERT INTO pet (name, species, owner_id)
-- VALUES ('Barbro', 'Hund', 99);
/* Ger felmeddelande:
[23000][1452] Cannot add or update a child row: a foreign key
constraint fails (`vetclinic`.`pet`, CONSTRAINT `pet_ibfk_1`
FOREIGN KEY (`owner_id`) REFERENCES `owner` (`owner_id`))
*/

-- Del B, uppgift 5.2
-- INSERT INTO owner (name, phone)
-- VALUES ('Captain America', '070-111 11 11');
/* Ger felmeddelande:
   [23000][1062] Duplicate entry '070-111 11 11' for key 'owner.phone'
*/

-- Del B, uppgift 6
START TRANSACTION;
INSERT INTO owner (name, phone)
VALUES ('Oscar Krusnell', '070-555 55 55');
UPDATE pet SET owner_id = LAST_INSERT_ID() WHERE pet_id = 4;
COMMIT;