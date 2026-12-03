CREATE TABLE parrain(
id_parrain char(7),
nom_parrain char(20), 
prenom_parrain char(20),
CONSTRAINT pk_idparrain PRIMARY KEY (id_parrain) 
);

CREATE TABLE prestation(
nom_presta char(20), 
description char(50),
CONSTRAINT pk_nompresta PRIMARY KEY (nom_presta) 
);

CREATE TABLE soin(
id_soin char(7), 
type_soin char(20),
CONSTRAINT pk_idsoin PRIMARY KEY (id_soin) 
);

CREATE TABLE zone(
id_zone char(7), 
type_zone char(20),
CONSTRAINT pk_idzone PRIMARY KEY (id_zone)
);

CREATE TABLE personnel(
id_perso char(7), 
type_emploi char(20), 
nom_perso char(20), 
prenom_perso char(20),
mdp char(255), 
manage char(7), 
remplace char(7),
id_zone char(7),
CONSTRAINT pk_perso PRIMARY KEY (id_perso),
CONSTRAINT fk_manage FOREIGN KEY (manage) REFERENCES personnel(id_perso),
CONSTRAINT fk_remplace FOREIGN KEY (remplace) REFERENCES personnel(id_perso),
CONSTRAINT fk_zonepers FOREIGN KEY (id_zone) REFERENCES zone(id_zone)
);

CREATE TABLE espece(
id_espece char(7), 
nom_latin char(50), 
nom_usuel char(20), 
menace char(3),
CONSTRAINT pk_espece PRIMARY KEY (id_espece)
);

CREATE TABLE prestataire(
id_pr char(7), 
nom_entrep char(20),
nom_pr char(20),
CONSTRAINT pk_presta PRIMARY KEY(id_pr)
);

CREATE TABLE animal(
id_rfid integer, 
nom_animal char(20), 
date_naissance date, 
poids number(7,3), 
regime char(50), 
id_espece char(7),
id_enclos char(7),
id_perso char(7),
CONSTRAINT pk_rfid PRIMARY KEY(id_rfid),
CONSTRAINT fk_persoani FOREIGN KEY (id_perso) REFERENCES personnel(id_perso),
CONSTRAINT fk_espani FOREIGN KEY (id_espece) REFERENCES espece(id_espece)
);

CREATE TABLE parent(
id_parent char(7), 
nom_parent char(20), 
sexe char(1), 
pensionnaire char(3),
CONSTRAINT pk_parent PRIMARY KEY(id_parent)
);

CREATE TABLE enclos(
id_enclos char(7), 
latitude number, 
longitude number, 
surface number, 
particularite char(20), 
id_zone char(7),
CONSTRAINT pk_enclos PRIMARY KEY(id_enclos),
CONSTRAINT fk_zoneenc FOREIGN KEY (id_zone) REFERENCES zone(id_zone)
);

CREATE TABLE travaux(
id_travaux char(7), 
nature_t char(50) , 
CONSTRAINT pk_travaux PRIMARY KEY(id_travaux)
);

CREATE TABLE boutique(
nom_boutique char(20), 
type_boutique char(20), 
id_perso char(7), 
id_zone char(7),
CONSTRAINT pk_boutique PRIMARY KEY(nom_boutique),
CONSTRAINT fk_persobou FOREIGN KEY (id_perso) REFERENCES personnel(id_perso),
CONSTRAINT fk_zonebou FOREIGN KEY (id_zone) REFERENCES zone(id_zone)
);

CREATE TABLE ca(
id_ca char(15),
date_ca date,
montant number, 
nom_boutique char(20),
CONSTRAINT pk_ca PRIMARY KEY(id_ca),
CONSTRAINT fk_boutiqueca FOREIGN KEY (nom_boutique) REFERENCES boutique(nom_boutique)
);

CREATE TABLE contrat(
id_contrat char(7),
emploi char(20),
date_debut date, 
salaire number, 
id_perso char(7),
CONSTRAINT pk_contrat PRIMARY KEY(id_contrat),
CONSTRAINT fk_persocon FOREIGN KEY (id_perso) REFERENCES personnel(id_perso)
);

CREATE TABLE possede(
id_rfid integer, 
id_parent char(7),
CONSTRAINT fk_rfidpos FOREIGN KEY (id_rfid) REFERENCES animal(id_rfid),
CONSTRAINT fk_parentpos FOREIGN KEY (id_parent) REFERENCES parent(id_parent),
CONSTRAINT pk_possede PRIMARY KEY(id_rfid,id_parent)
);

CREATE TABLE contribue(
id_rfid integer, 
id_parrain char(7), 
nom_presta char(20), 
niveau char(6), 
date_c date,
CONSTRAINT fk_rfidcon FOREIGN KEY (id_rfid) REFERENCES animal(id_rfid),
CONSTRAINT fk_parraincon FOREIGN KEY (id_parrain) REFERENCES parrain(id_parrain),
CONSTRAINT fk_prestacon FOREIGN KEY (nom_presta) REFERENCES prestation(nom_presta),
CONSTRAINT pk_contribue PRIMARY KEY(id_rfid,id_parrain,nom_presta)
);

CREATE TABLE prodigue(
id_soin char(7),
id_rfid integer,
id_perso char(7),
date_s date,
dose_s number,
CONSTRAINT fk_soinpro FOREIGN KEY (id_soin) REFERENCES soin(id_soin),
CONSTRAINT fk_rfidpro FOREIGN KEY (id_rfid) REFERENCES animal(id_rfid),
CONSTRAINT fk_persopro FOREIGN KEY (id_perso) REFERENCES personnel(id_perso),
CONSTRAINT pk_prodigue PRIMARY KEY(id_soin, id_rfid, id_perso)
);

CREATE TABLE nourrit(
id_rfid integer, 
id_perso char(7), 
date_n date, 
dose_n number, 
aliments char(100),
CONSTRAINT fk_rfidnou FOREIGN KEY (id_rfid) REFERENCES animal(id_rfid),
CONSTRAINT fk_personou FOREIGN KEY (id_perso) REFERENCES personnel(id_perso),
CONSTRAINT pk_nourrit PRIMARY KEY(id_rfid,id_perso,date_n)
);

CREATE TABLE specialise(
id_perso char(7), 
id_espece char(7),
CONSTRAINT fk_persospe FOREIGN KEY (id_perso) REFERENCES personnel(id_perso),
CONSTRAINT fk_especespe FOREIGN KEY (id_espece) REFERENCES espece(id_espece),
CONSTRAINT pk_specialise PRIMARY KEY(id_perso,id_espece)
);

CREATE TABLE travail(
nom_boutique char(20), 
id_perso char(7),
CONSTRAINT fk_boutiquetra FOREIGN KEY (nom_boutique) REFERENCES boutique(nom_boutique),
CONSTRAINT fk_persotra FOREIGN KEY (id_perso) REFERENCES personnel(id_perso),
CONSTRAINT pk_travail PRIMARY KEY(nom_boutique,id_perso)
);

CREATE TABLE accomplit(
id_travaux char(7), 
id_perso char(7),
CONSTRAINT fk_travauxacc FOREIGN KEY (id_travaux) REFERENCES travaux(id_travaux),
CONSTRAINT fk_persoacc FOREIGN KEY (id_perso) REFERENCES personnel(id_perso),
CONSTRAINT pk_accomplit PRIMARY KEY(id_travaux,id_perso) 
);

CREATE TABLE effectue(
id_travaux char(7), 
id_enclos char(7), 
date_travaux date,
CONSTRAINT fk_travauxeff FOREIGN KEY (id_travaux) REFERENCES travaux(id_travaux),
CONSTRAINT fk_encloseff FOREIGN KEY (id_enclos) REFERENCES enclos(id_enclos),
CONSTRAINT pk_effectue PRIMARY KEY(id_travaux,id_enclos)
);

CREATE TABLE supporte(
id_esp1 char(7), 
id_esp2 char(7),
CONSTRAINT fk_esp1 FOREIGN KEY (id_esp1) REFERENCES espece(id_espece),
CONSTRAINT fk_esp2 FOREIGN KEY (id_esp2) REFERENCES espece(id_espece),
CONSTRAINT pk_supporte PRIMARY KEY(id_esp1,id_esp2)
);

CREATE TABLE realise(
id_travaux char(7),  
id_pr char(7),
CONSTRAINT fk_travauxrea FOREIGN KEY (id_travaux) REFERENCES travaux(id_travaux),
CONSTRAINT fk_prestarea FOREIGN KEY (id_pr) REFERENCES prestataire(id_pr),
CONSTRAINT pk_realise PRIMARY KEY(id_travaux,id_pr)
);

INSERT INTO parrain VALUES('PAR0001', 'Akira', 'Yuki');
INSERT INTO parrain VALUES('PAR0002', 'Benali', 'Amine');
INSERT INTO parrain VALUES('PAR0003', 'Dubois', 'Clement');
INSERT INTO parrain VALUES('PAR0004', 'Santos', 'Beatriz');
INSERT INTO parrain VALUES('PAR0005', 'Kowalski', 'Kasandra');
INSERT INTO parrain VALUES('PAR0006', 'Muller', 'Lukas');
INSERT INTO parrain VALUES('PAR0007', 'Chen', 'Wei');
INSERT INTO parrain VALUES('PAR0008', 'Connor', 'Siobhan');
INSERT INTO parrain VALUES('PAR0009', 'Garcia', 'Alejandro');
INSERT INTO parrain VALUES('PAR0010', 'Ndiaye', 'Fatou');
INSERT INTO parrain VALUES('PAR0011', 'Ivanov', 'Dmitry');
INSERT INTO parrain VALUES('PAR0012', 'Ricci', 'Giulia');
INSERT INTO parrain VALUES('PAR0013', 'Kim', 'Jiwon');
INSERT INTO parrain VALUES('PAR0014', 'Lefebvre', 'Oceane');
INSERT INTO parrain VALUES('PAR0015', 'Silva', 'Mateo');
INSERT INTO parrain VALUES('PAR0016', 'Larsson', 'Freja');
INSERT INTO parrain VALUES('PAR0017', 'Hassan', 'Zainab');
INSERT INTO parrain VALUES('PAR0018', 'Moreau', 'Theodore');
INSERT INTO parrain VALUES('PAR0019', 'Yilmaz', 'Emre');
INSERT INTO parrain VALUES('PAR0020', 'Papadopoulos', 'Eleni');
INSERT INTO parrain VALUES('PAR0021', 'Nguyen', 'Khanh');
INSERT INTO parrain VALUES('PAR0022', 'Schmidt', 'Heidi');
INSERT INTO parrain VALUES('PAR0023', 'Oliveira', 'Tiago');
INSERT INTO parrain VALUES('PAR0024', 'Petrov', 'Anastasia');
INSERT INTO parrain VALUES('PAR0025', 'Singh', 'Arjun');
INSERT INTO parrain VALUES('PAR0026', 'Dupont', 'Apolline');
INSERT INTO parrain VALUES('PAR0027', 'Bakari', 'Malik');
INSERT INTO parrain VALUES('PAR0028', 'Johansson', 'Erik');
INSERT INTO parrain VALUES('PAR0029', 'Fernandez', 'Sofia');
INSERT INTO parrain VALUES('PAR0030', 'Taylor', 'Harrison');
INSERT INTO parrain VALUES('PAR0031', 'Wang', 'Liling');
INSERT INTO parrain VALUES('PAR0032', 'Martins', 'Ines');
INSERT INTO parrain VALUES('PAR0033', 'Khoury', 'Rami');
INSERT INTO parrain VALUES('PAR0034', 'Dumont', 'Basile');
INSERT INTO parrain VALUES('PAR0035', 'Sato', 'Haruto');
INSERT INTO parrain VALUES('PAR0036', 'Popescu', 'Dragos');
INSERT INTO parrain VALUES('PAR0037', 'Wagner', 'Greta');
INSERT INTO parrain VALUES('PAR0038', 'Lopez', 'Valentina');
INSERT INTO parrain VALUES('PAR0039', 'Kante', 'Ibrahim');
INSERT INTO parrain VALUES('PAR0040', 'Zielinski', 'Mateusz');
INSERT INTO parrain VALUES('PAR0041', 'Thompson', 'Chloe');
INSERT INTO parrain VALUES('PAR0042', 'Ferreira', 'Rafael');
INSERT INTO parrain VALUES('PAR0043', 'Abebe', 'Zenebech');
INSERT INTO parrain VALUES('PAR0044', 'Nkosi', 'Thabo');
INSERT INTO parrain VALUES('PAR0045', 'Rousseau', 'Camille');
INSERT INTO parrain VALUES('PAR0046', 'Alfayed', 'Layla');
INSERT INTO parrain VALUES('PAR0047', 'Sorensen', 'Mads');
INSERT INTO parrain VALUES('PAR0048', 'Lee', 'Minho');
INSERT INTO parrain VALUES('PAR0049', 'Gomez', 'Esteban');
INSERT INTO parrain VALUES('PAR0050', 'Fontaine', 'Solene');

INSERT INTO prestation VALUES('PHOTO', 'Photo de son animal filleul');
INSERT INTO prestation VALUES('FOND_ECRAN', 'Fond ecran de son filleul');
INSERT INTO prestation VALUES('VISITE', 'Visite gratuite du zoo');
INSERT INTO prestation VALUES('NEWSLETTER', 'Newsletter mensuelle du zoo');
INSERT INTO prestation VALUES('GOODIES', 'Goodies aux couleurs du zoo');
INSERT INTO prestation VALUES('WEBCAM', 'Acces webcam live de son filleul');
INSERT INTO prestation VALUES('RAPPORT', 'Rapport sante annuel du filleul');
INSERT INTO prestation VALUES('RENCONTRE', 'Rencontre avec son filleul');
INSERT INTO prestation VALUES('ADOPTION', 'Certificat adoption symbolique');
INSERT INTO prestation VALUES('VISITE_VIP', 'Visite privee avec un soigneur’);

INSERT INTO soin VALUES('SOI0001', 'Vaccination');
INSERT INTO soin VALUES('SOI0002', 'Vermifugation');
INSERT INTO soin VALUES('SOI0003', 'Pansement');
INSERT INTO soin VALUES('SOI0004', 'Bilan sanguin');
INSERT INTO soin VALUES('SOI0005', 'Detartrage');
INSERT INTO soin VALUES('SOI0006', 'Suture');
INSERT INTO soin VALUES('SOI0007', 'Radio');
INSERT INTO soin VALUES('SOI0008', 'Echographie');
INSERT INTO soin VALUES('SOI0009', 'Anesthesie');
INSERT INTO soin VALUES('SOI0010', 'Traitement antibio');
INSERT INTO soin VALUES('SOI0011', 'Soin oculaire');
INSERT INTO soin VALUES('SOI0012', 'Soin dentaire');
INSERT INTO soin VALUES('SOI0013', 'Antiparasitaire');
INSERT INTO soin VALUES('SOI0014', 'Bilan nutritionnel');
INSERT INTO soin VALUES('SOI0015', 'Coupe griffes');

INSERT INTO zone VALUES('ZON0001', 'Felins');
INSERT INTO zone VALUES('ZON0002', 'Rapaces');
INSERT INTO zone VALUES('ZON0003', 'Primates');
INSERT INTO zone VALUES('ZON0004', 'Reptiles');
INSERT INTO zone VALUES('ZON0005', 'Aquatiques');
INSERT INTO zone VALUES('ZON0006', 'Savane');
INSERT INTO zone VALUES('ZON0007', 'Foret tropicale');
INSERT INTO zone VALUES('ZON0008', 'Polaire');
INSERT INTO zone VALUES('ZON0009', 'Nocturnes');
INSERT INTO zone VALUES('ZON0010', 'Insectes');

INSERT INTO personnel VALUES('PER0060', 'Dirigeant', 'Lemoine', 'Adrien', 'l1e2m3o4', NULL, NULL, NULL);
INSERT INTO personnel VALUES('PER0051', 'Soigneur Chef', 'Zubiri', 'Elena', 'z1u2b3i4', 'PER0060', NULL, 'ZON0001');
INSERT INTO personnel VALUES('PER0052', 'Soigneur Chef', 'Ngom', 'Abdou', 'n1g2o3m4', 'PER0060', NULL, 'ZON0002');
INSERT INTO personnel VALUES('PER0053', 'Soigneur Chef', 'Kovacs', 'Aniko', 'k1o2v3a4', 'PER0060', NULL, 'ZON0003');
INSERT INTO personnel VALUES('PER0054', 'Soigneur Chef', 'Vidal', 'Lucie', 'v1i2d3a4', 'PER0060', NULL, 'ZON0004');
INSERT INTO personnel VALUES('PER0055', 'Soigneur Chef', 'Obi', 'Chidi', 'o1b2i3c4', 'PER0060', NULL, 'ZON0005');
INSERT INTO personnel VALUES('PER0056', 'Soigneur Chef', 'Mbaye', 'Rokhaya', 'm1b2a3y4', 'PER0060', NULL, 'ZON0006');
INSERT INTO personnel VALUES('PER0057', 'Soigneur Chef', 'Reyes', 'Carmen', 'r1e2y3e4', 'PER0060', NULL, 'ZON0007');
INSERT INTO personnel VALUES('PER0058', 'Soigneur Chef', 'Lindqvist', 'Bjorn', 'l1i2n3d4', 'PER0060', NULL, 'ZON0008');
INSERT INTO personnel VALUES('PER0059', 'Soigneur Chef', 'Amara', 'Sidi', 'a1m2a3r4', 'PER0060', NULL, 'ZON0009');
INSERT INTO personnel VALUES('PER0061', 'Soigneur Chef', 'Becker', 'Hanna', 'b1e2c3k4', 'PER0060', NULL, 'ZON0010');
INSERT INTO personnel VALUES('PER0002', 'Soigneur', 'Mora', 'Valentina', 'm0o9r8a7', 'PER0051', NULL, 'ZON0001');
INSERT INTO personnel VALUES('PER0003', 'Soigneur', 'Dubois', 'Cedric', 'd1u2b3o4', 'PER0051', NULL, 'ZON0001');
INSERT INTO personnel VALUES('PER0001', 'Soigneur', 'Sato', 'Kenji', 's1a2t3o4', 'PER0051', 'PER0002', 'ZON0001');
INSERT INTO personnel VALUES('PER0005', 'Soigneur', 'Nguyen', 'Ahn', 'n9g8u7y6', 'PER0052', NULL, 'ZON0002');
INSERT INTO personnel VALUES('PER0006', 'Soigneur', 'Schmidt', 'Hans', 's1c2h3m4', 'PER0052', NULL, 'ZON0002');
INSERT INTO personnel VALUES('PER0004', 'Soigneur', 'Connor', 'Liam', 'o1c2o3n4', 'PER0052', 'PER0005', 'ZON0002');
INSERT INTO personnel VALUES('PER0008', 'Soigneur', 'Popescu', 'Alina', 'p9o8p7e6', 'PER0053', NULL, 'ZON0003');
INSERT INTO personnel VALUES('PER0010', 'Soigneur', 'Yilmaz', 'Emre', 'y1i2l3m4', 'PER0053', NULL, 'ZON0003');
INSERT INTO personnel VALUES('PER0007', 'Soigneur', 'Bakari', 'Malik', 'b1a2k3a4', 'PER0053', 'PER0008', 'ZON0003');
INSERT INTO personnel VALUES('PER0009', 'Soigneur', 'Kim', 'Soomin', 'k1i2m3s4', 'PER0053', 'PER0010', 'ZON0003');
INSERT INTO personnel VALUES('PER0012', 'Soigneur', 'Ferreira', 'Bruno', 'f1e2r3r4', 'PER0054', NULL, 'ZON0004');
INSERT INTO personnel VALUES('PER0011', 'Soigneur', 'Diallo', 'Sekou', 'd1i2a3l4', 'PER0054', 'PER0012', 'ZON0004');
INSERT INTO personnel VALUES('PER0014', 'Soigneur', 'Tanaka', 'Yuki', 't1a2n3a4', 'PER0055', NULL, 'ZON0005');
INSERT INTO personnel VALUES('PER0013', 'Soigneur', 'Lebrun', 'Sophie', 'l9e8b7r6', 'PER0055', 'PER0014', 'ZON0005');
INSERT INTO personnel VALUES('PER0063', 'Soigneur', 'Renard', 'Julie', 'r1e2n3a4', 'PER0056', NULL, 'ZON0006');
INSERT INTO personnel VALUES('PER0062', 'Soigneur', 'Diop', 'Cheikh', 'd1i2o3p4', 'PER0056', 'PER0063', 'ZON0006');
INSERT INTO personnel VALUES('PER0065', 'Soigneur', 'Kone', 'Aminata', 'k1o2n3e4', 'PER0057', NULL, 'ZON0007');
INSERT INTO personnel VALUES('PER0064', 'Soigneur', 'Alves', 'Pedro', 'a1l2v3e4', 'PER0057', 'PER0065', 'ZON0007');
INSERT INTO personnel VALUES('PER0067', 'Soigneur', 'Okafor', 'Ngozi', 'o1k2a3f4', 'PER0058', NULL, 'ZON0008');
INSERT INTO personnel VALUES('PER0066', 'Soigneur', 'Eriksson', 'Lars', 'e1r2i3k4', 'PER0058', 'PER0067', 'ZON0008');
INSERT INTO personnel VALUES('PER0069', 'Soigneur', 'Hussain', 'Tariq', 'h1u2s3s4', 'PER0059', NULL, 'ZON0009');
INSERT INTO personnel VALUES('PER0068', 'Soigneur', 'Blanc', 'Romain', 'b1l2a3n4', 'PER0059', 'PER0069', 'ZON0009');
INSERT INTO personnel VALUES('PER0071', 'Soigneur', 'Traore', 'Moussa', 't1r2a3o4', 'PER0061', NULL, 'ZON0010');
INSERT INTO personnel VALUES('PER0070', 'Soigneur', 'Greco', 'Lucia', 'g1r2e3c4', 'PER0061', 'PER0071', 'ZON0010');
INSERT INTO personnel VALUES('PER0015', 'Veterinaire', 'Ait', 'Yassine', 'a1i2t3y4', 'PER0060', NULL, NULL);
INSERT INTO personnel VALUES('PER0016', 'Veterinaire', 'Larsson', 'Ingrid', 'l1a2r3s4', 'PER0060', NULL, NULL);
INSERT INTO personnel VALUES('PER0017', 'Veterinaire', 'Gomez', 'Mateo', 'g1o2m3e4', 'PER0060', NULL, NULL);
INSERT INTO personnel VALUES('PER0018', 'Veterinaire', 'Kim', 'Daesung', 'k1i2m3d4', 'PER0060', NULL, NULL);
INSERT INTO personnel VALUES('PER0019', 'Veterinaire', 'Petrova', 'Elena', 'p1e2t3r4', 'PER0060', NULL, NULL);
INSERT INTO personnel VALUES('PER0020', 'Entretien', 'Ricci', 'Marco', 'r1i2c3c4', 'PER0060', NULL, 'ZON0001');
INSERT INTO personnel VALUES('PER0021', 'Entretien', 'Smith', 'John', 's1m2i3t4', 'PER0060', NULL, 'ZON0002');
INSERT INTO personnel VALUES('PER0022', 'Entretien', 'Santos', 'Tiago', 's9a8n7t6', 'PER0060', NULL, 'ZON0003');
INSERT INTO personnel VALUES('PER0023', 'Entretien', 'Wang', 'Wei', 'w1a2n3g4', 'PER0060', NULL, 'ZON0004');
INSERT INTO personnel VALUES('PER0024', 'Entretien', 'Nkosi', 'Zanele', 'n5k6o7s8', 'PER0060', NULL, 'ZON0005');
INSERT INTO personnel VALUES('PER0025', 'Entretien', 'Lopez', 'Carlos', 'l1o2p3e4', 'PER0060', NULL, 'ZON0006');
INSERT INTO personnel VALUES('PER0026', 'Entretien', 'Muller', 'Klaus', 'm5u6l7l8', 'PER0060', NULL, 'ZON0007');
INSERT INTO personnel VALUES('PER0027', 'Entretien', 'Ivanova', 'Olga', 'i1v2a3n4', 'PER0060', NULL, 'ZON0008');
INSERT INTO personnel VALUES('PER0072', 'Entretien', 'Diarra', 'Souleymane', 'd1i2a3r4', 'PER0060', NULL, 'ZON0009');
INSERT INTO personnel VALUES('PER0073', 'Entretien', 'Novak', 'Jana', 'n1o2v3a4', 'PER0060', NULL, 'ZON0010');
INSERT INTO personnel VALUES('PER0028', 'Technique', 'Osei', 'Kofi', 'o1s2e3i4', 'PER0060', NULL, NULL);
INSERT INTO personnel VALUES('PER0029', 'Technique', 'Wagner', 'Kurt', 'w9a8g7n6', 'PER0060', NULL, NULL);
INSERT INTO personnel VALUES('PER0030', 'Technique', 'Pinto', 'Rui', 'p1p2p3p4', 'PER0060', NULL, NULL);
INSERT INTO personnel VALUES('PER0031', 'Technique', 'Dumont', 'Basile', 'd4u5m6o7', 'PER0060', NULL, NULL);
INSERT INTO personnel VALUES('PER0032', 'Technique', 'Thompson', 'Chloe', 't1h2o3m4', 'PER0060', NULL, NULL);
INSERT INTO personnel VALUES('PER0033', 'Technique', 'Haddad', 'Said', 'h1a2d3d4', 'PER0060', NULL, NULL);
INSERT INTO personnel VALUES('PER0034', 'Boutique', 'Chen', 'Mei', 'c1h2e3n4', 'PER0060', NULL, 'ZON0001');
INSERT INTO personnel VALUES('PER0035', 'Boutique', 'Moreau', 'Chloe', 'm9o8r7e6', 'PER0060', NULL, 'ZON0002');
INSERT INTO personnel VALUES('PER0036', 'Boutique', 'Taylor', 'Emma', 't1a2y3l4', 'PER0060', NULL, 'ZON0003');
INSERT INTO personnel VALUES('PER0037', 'Boutique', 'Hassan', 'Zain', 'h9a8s7s6', 'PER0060', NULL, 'ZON0004');
INSERT INTO personnel VALUES('PER0038', 'Boutique', 'Johansson', 'Erik', 'j1o2h3a4', 'PER0060', NULL, 'ZON0005');
INSERT INTO personnel VALUES('PER0039', 'Boutique', 'Martins', 'Ines', 'm1a2r3t4', 'PER0060', NULL, 'ZON0006');
INSERT INTO personnel VALUES('PER0040', 'Boutique', 'Khoury', 'Rami', 'k1h2o3u4', 'PER0060', NULL, 'ZON0007');
INSERT INTO personnel VALUES('PER0041', 'Comptable', 'Haddad', 'Leila', 'h1a2d3d5', 'PER0060', NULL, NULL);
INSERT INTO personnel VALUES('PER0042', 'Comptable', 'Fontaine', 'Paul', 'f9o8n7t6', 'PER0060', NULL, NULL);
INSERT INTO personnel VALUES('PER0043', 'Comptable', 'Zielinski', 'Mateusz', 'z1i2e3l4', 'PER0060', NULL, NULL);
INSERT INTO personnel VALUES('PER0044', 'Comptable', 'Suzuki', 'Hiro', 's1u2z3u4', 'PER0060', NULL, NULL);
INSERT INTO personnel VALUES('PER0045', 'Comptable', 'Dixon', 'Robert', 'd1i2x3o4', 'PER0060', NULL, NULL);
INSERT INTO personnel VALUES('PER0046', 'Gestionnaire', 'Nkosi', 'Thabo', 'n9k8o7s6', 'PER0060', NULL, NULL);
INSERT INTO personnel VALUES('PER0047', 'Gestionnaire', 'Vidal', 'Marc', 'v5i2d3a4', 'PER0060', NULL, NULL);
INSERT INTO personnel VALUES('PER0048', 'Gestionnaire', 'Brown', 'Alice', 'b1r2o3w4', 'PER0060', NULL, NULL);
INSERT INTO personnel VALUES('PER0049', 'Gestionnaire', 'Silva', 'Clara', 's1i2l3v4', 'PER0060', NULL, NULL);
INSERT INTO personnel VALUES('PER0050', 'Gestionnaire', 'Popov', 'Igor', 'p1o2p3o4', 'PER0060', NULL, NULL);

INSERT INTO espece VALUES('ESP0001', 'Panthera leo', 'Lion', 'OUI');
INSERT INTO espece VALUES('ESP0002', 'Panthera tigris', 'Tigre', 'OUI');
INSERT INTO espece VALUES('ESP0003', 'Panthera pardus', 'Leopard', 'OUI');
INSERT INTO espece VALUES('ESP0004', 'Acinonyx jubatus', 'Guepard', 'OUI');
INSERT INTO espece VALUES('ESP0005', 'Aquila chrysaetos', 'Aigle royal', 'NON');
INSERT INTO espece VALUES('ESP0006', 'Falco peregrinus', 'Faucon pelerin', 'NON');
INSERT INTO espece VALUES('ESP0007', 'Gyps fulvus', 'Vautour fauve', 'NON');
INSERT INTO espece VALUES('ESP0008', 'Bubo bubo', 'Grand duc', 'NON');
INSERT INTO espece VALUES('ESP0009', 'Pan troglodytes', 'Chimpanze', 'OUI');
INSERT INTO espece VALUES('ESP0010', 'Gorilla gorilla', 'Gorille', 'OUI');
INSERT INTO espece VALUES('ESP0011', 'Pongo pygmaeus', 'Orang outan', 'OUI');
INSERT INTO espece VALUES('ESP0012', 'Lemur catta', 'Lemur catta', 'OUI');
INSERT INTO espece VALUES('ESP0013', 'Crocodylus niloticus', 'Crocodile du Nil', 'NON');
INSERT INTO espece VALUES('ESP0014', 'Python regius', 'Python royal', 'NON');
INSERT INTO espece VALUES('ESP0015', 'Varanus komodoensis', 'Dragon Komodo', 'OUI');
INSERT INTO espece VALUES('ESP0016', 'Iguana iguana', 'Iguane vert', 'NON');
INSERT INTO espece VALUES('ESP0017', 'Spheniscus demersus', 'Manchot du Cap', 'OUI');
INSERT INTO espece VALUES('ESP0018', 'Hippopotamus amphibius', 'Hippopotame', 'OUI');
INSERT INTO espece VALUES('ESP0019', 'Lontra canadensis', 'Loutre du Canada', 'NON');
INSERT INTO espece VALUES('ESP0020', 'Phoca vitulina', 'Phoque commun', 'NON');
INSERT INTO espece VALUES('ESP0021', 'Giraffa camelopardalis', 'Girafe', 'OUI');
INSERT INTO espece VALUES('ESP0022', 'Loxodonta africana', 'Elephant africain', 'OUI');
INSERT INTO espece VALUES('ESP0023', 'Equus quagga', 'Zebre des plaines', 'NON');
INSERT INTO espece VALUES('ESP0024', 'Syncerus caffer', 'Buffle africain', 'NON');
INSERT INTO espece VALUES('ESP0025', 'Panthera onca', 'Jaguar', 'OUI');
INSERT INTO espece VALUES('ESP0026', 'Tapirus terrestris', 'Tapir terrestre', 'OUI');
INSERT INTO espece VALUES('ESP0027', 'Ara macao', 'Ara rouge', 'NON');
INSERT INTO espece VALUES('ESP0028', 'Bradypus tridactylus', 'Paresseux', 'NON');
INSERT INTO espece VALUES('ESP0029', 'Ursus maritimus', 'Ours polaire', 'OUI');
INSERT INTO espece VALUES('ESP0030', 'Aptenodytes forsteri', 'Manchot empereur', 'NON');
INSERT INTO espece VALUES('ESP0031', 'Rangifer tarandus', 'Renne', 'NON');
INSERT INTO espece VALUES('ESP0032', 'Ovibos moschatus', 'Boeuf musque', 'NON');
INSERT INTO espece VALUES('ESP0033', 'Daubentonia madagascariensis', 'Aye aye', 'OUI');
INSERT INTO espece VALUES('ESP0034', 'Nycticebus coucang', 'Loris paresseux', 'OUI');
INSERT INTO espece VALUES('ESP0035', 'Atelerix albiventris', 'Herisson africain', 'NON');
INSERT INTO espece VALUES('ESP0036', 'Cryptoprocta ferox', 'Fossa', 'OUI');
INSERT INTO espece VALUES('ESP0037', 'Dynastes hercules', 'Scarabee hercule', 'NON');
INSERT INTO espece VALUES('ESP0038', 'Phyllium giganteum', 'Insecte feuille', 'NON');
INSERT INTO espece VALUES('ESP0039', 'Blaberus giganteus', 'Cafard geant', 'NON');
INSERT INTO espece VALUES('ESP0040', 'Goliathus goliatus', 'Scarabee goliath', 'NON');

INSERT INTO prestataire VALUES('PRE0001', 'BatiZoo', 'Dupont');
INSERT INTO prestataire VALUES('PRE0002', 'ConstructPlus', 'Martin');
INSERT INTO prestataire VALUES('PRE0003', 'Travaux Express', 'Bernard');
INSERT INTO prestataire VALUES('PRE0004', 'Renov Pro', 'Leroy');
INSERT INTO prestataire VALUES('PRE0005', 'ElecServices', 'Moreau');
INSERT INTO prestataire VALUES('PRE0006', 'PlombZoo', 'Simon');
INSERT INTO prestataire VALUES('PRE0007', 'MenuiseriePlus', 'Laurent');
INSERT INTO prestataire VALUES('PRE0008', 'PeinturePro', 'Michel');
INSERT INTO prestataire VALUES('PRE0009', 'Toiture Express', 'Garcia');
INSERT INTO prestataire VALUES('PRE0010', 'Securite Plus', 'David');

INSERT INTO enclos VALUES('ENC0001', 46.1234, 2.3456, 2500.0, 'Fosse de separation', 'ZON0001');
INSERT INTO enclos VALUES('ENC0002', 46.1238, 2.3461, 2200.0, 'Grotte artificielle', 'ZON0001');
INSERT INTO enclos VALUES('ENC0003', 46.1242, 2.3466, 2800.0, 'Vegetation dense', 'ZON0001');
INSERT INTO enclos VALUES('ENC0004', 46.1250, 2.3470, 800.0, 'Voliere haute 10m', 'ZON0002');
INSERT INTO enclos VALUES('ENC0005', 46.1254, 2.3474, 600.0, 'Voliere filet acier', 'ZON0002');
INSERT INTO enclos VALUES('ENC0006', 46.1260, 2.3480, 1800.0, 'Structure escalade', 'ZON0003');
INSERT INTO enclos VALUES('ENC0007', 46.1264, 2.3484, 1500.0, 'Fosse eau et ilot', 'ZON0003');
INSERT INTO enclos VALUES('ENC0008', 46.1268, 2.3488, 1200.0, 'Filet aerien', 'ZON0003');
INSERT INTO enclos VALUES('ENC0009', 46.1274, 2.3492, 400.0, 'Terrarium chauffant', 'ZON0004');
INSERT INTO enclos VALUES('ENC0010', 46.1277, 2.3495, 350.0, 'Bassin eau douce', 'ZON0004');
INSERT INTO enclos VALUES('ENC0011', 46.1280, 2.3498, 300.0, 'Sable et rochers', 'ZON0004');
INSERT INTO enclos VALUES('ENC0012', 46.1286, 2.3504, 1200.0, 'Bassin eau froide', 'ZON0005');
INSERT INTO enclos VALUES('ENC0013', 46.1290, 2.3508, 3000.0, 'Bassin eau douce', 'ZON0005');
INSERT INTO enclos VALUES('ENC0014', 46.1294, 2.3512, 900.0, 'Plage artificielle', 'ZON0005');
INSERT INTO enclos VALUES('ENC0015', 46.1300, 2.3520, 8000.0, 'Savane herbeuse', 'ZON0006');
INSERT INTO enclos VALUES('ENC0016', 46.1310, 2.3530, 10000.0, 'Plaine ouverte', 'ZON0006');
INSERT INTO enclos VALUES('ENC0017', 46.1320, 2.3540, 6000.0, 'Point eau artificiel', 'ZON0006');
INSERT INTO enclos VALUES('ENC0018', 46.1330, 2.3550, 2000.0, 'Serre tropicale', 'ZON0007');
INSERT INTO enclos VALUES('ENC0019', 46.1334, 2.3554, 1500.0, 'Canopee artificielle', 'ZON0007');
INSERT INTO enclos VALUES('ENC0020', 46.1338, 2.3558, 1800.0, 'Foret dense humide', 'ZON0007');
INSERT INTO enclos VALUES('ENC0021', 46.1344, 2.3564, 3000.0, 'Banquise artificielle', 'ZON0008');
INSERT INTO enclos VALUES('ENC0022', 46.1348, 2.3568, 2500.0, 'Toundra refrigeree', 'ZON0008');
INSERT INTO enclos VALUES('ENC0023', 46.1354, 2.3574, 200.0, 'Eclairage inverse', 'ZON0009');
INSERT INTO enclos VALUES('ENC0024', 46.1357, 2.3577, 180.0, 'Cavite obscure', 'ZON0009');
INSERT INTO enclos VALUES('ENC0025', 46.1360, 2.3580, 150.0, 'Tunnel nocturne', 'ZON0009');
INSERT INTO enclos VALUES('ENC0026', 46.1364, 2.3584, 50.0, 'Vitrine climatisee', 'ZON0010');
INSERT INTO enclos VALUES('ENC0027', 46.1366, 2.3586, 40.0, 'Terrarium tropical', 'ZON0010');

INSERT INTO animal VALUES(982091234567801, 'Akani', TO_DATE('15/03/2018', 'DD/MM/YYYY'), 192.3, 'Carnivore', 'ESP0001', 'ENC0001', 'PER0001');
INSERT INTO animal VALUES(756034891205643, 'Zara', TO_DATE('22/07/2019', 'DD/MM/YYYY'), 128.7, 'Carnivore', 'ESP0001', 'ENC0001', 'PER0002');
INSERT INTO animal VALUES(643120987654321, 'Kibo', TO_DATE('10/01/2015', 'DD/MM/YYYY'), 205.1, 'Carnivore', 'ESP0001', 'ENC0001', 'PER0003');
INSERT INTO animal VALUES(985112345678901, 'Indra', TO_DATE('05/06/2017', 'DD/MM/YYYY'), 218.4, 'Carnivore', 'ESP0002', 'ENC0002', 'PER0001');
INSERT INTO animal VALUES(871093456712840, 'Veda', TO_DATE('18/09/2020', 'DD/MM/YYYY'), 175.2, 'Carnivore', 'ESP0002', 'ENC0002', 'PER0002');
INSERT INTO animal VALUES(534078901234567, 'Arjun', TO_DATE('30/11/2019', 'DD/MM/YYYY'), 162.8, 'Carnivore', 'ESP0002', 'ENC0002', 'PER0003');
INSERT INTO animal VALUES(912045678901234, 'Amara', TO_DATE('12/04/2018', 'DD/MM/YYYY'), 68.5, 'Carnivore', 'ESP0003', 'ENC0003', 'PER0001');
INSERT INTO animal VALUES(678901234509871, 'Kofi', TO_DATE('25/08/2021', 'DD/MM/YYYY'), 52.3, 'Carnivore', 'ESP0003', 'ENC0003', 'PER0002');
INSERT INTO animal VALUES(345678012349012, 'Duma', TO_DATE('03/02/2016', 'DD/MM/YYYY'), 77.1, 'Carnivore', 'ESP0003', 'ENC0003', 'PER0003');
INSERT INTO animal VALUES(789012345678123, 'Asali', TO_DATE('19/05/2019', 'DD/MM/YYYY'), 54.2, 'Carnivore', 'ESP0004', 'ENC0003', 'PER0001');
INSERT INTO animal VALUES(456789012345690, 'Kweli', TO_DATE('07/10/2020', 'DD/MM/YYYY'), 48.6, 'Carnivore', 'ESP0004', 'ENC0003', 'PER0002');
INSERT INTO animal VALUES(123456789012345, 'Imara', TO_DATE('14/03/2022', 'DD/MM/YYYY'), 43.9, 'Carnivore', 'ESP0004', 'ENC0003', 'PER0003');
INSERT INTO animal VALUES(901234567890124, 'Boreas', TO_DATE('08/06/2017', 'DD/MM/YYYY'), 5.2, 'Carnivore', 'ESP0005', 'ENC0004', 'PER0004');
INSERT INTO animal VALUES(234567890123456, 'Altair', TO_DATE('21/09/2019', 'DD/MM/YYYY'), 4.8, 'Carnivore', 'ESP0005', 'ENC0004', 'PER0005');
INSERT INTO animal VALUES(567890123456781, 'Vega', TO_DATE('15/01/2021', 'DD/MM/YYYY'), 5.1, 'Carnivore', 'ESP0005', 'ENC0004', 'PER0006');
INSERT INTO animal VALUES(890123456789012, 'Sirius', TO_DATE('02/05/2022', 'DD/MM/YYYY'), 4.3, 'Carnivore', 'ESP0005', 'ENC0004', 'PER0004');
INSERT INTO animal VALUES(345678901234568, 'Cirrus', TO_DATE('03/04/2020', 'DD/MM/YYYY'), 1.2, 'Carnivore', 'ESP0006', 'ENC0004', 'PER0005');
INSERT INTO animal VALUES(678901234567893, 'Nimbus', TO_DATE('17/07/2018', 'DD/MM/YYYY'), 1.4, 'Carnivore', 'ESP0006', 'ENC0004', 'PER0006');
INSERT INTO animal VALUES(912345678901234, 'Stratos', TO_DATE('29/11/2021', 'DD/MM/YYYY'), 1.1, 'Carnivore', 'ESP0006', 'ENC0004', 'PER0004');
INSERT INTO animal VALUES(456789123456780, 'Zephyr', TO_DATE('14/03/2023', 'DD/MM/YYYY'), 0.9, 'Carnivore', 'ESP0006', 'ENC0004', 'PER0005');
INSERT INTO animal VALUES(789123456789013, 'Hadur', TO_DATE('11/02/2016', 'DD/MM/YYYY'), 9.4, 'Charognard', 'ESP0007', 'ENC0005', 'PER0006');
INSERT INTO animal VALUES(123789456012345, 'Ragnar', TO_DATE('24/05/2018', 'DD/MM/YYYY'), 10.2, 'Charognard', 'ESP0007', 'ENC0005', 'PER0004');
INSERT INTO animal VALUES(567012389456781, 'Valdis', TO_DATE('06/08/2020', 'DD/MM/YYYY'), 8.7, 'Charognard', 'ESP0007', 'ENC0005', 'PER0005');
INSERT INTO animal VALUES(890456123789014, 'Grimnir', TO_DATE('19/02/2022', 'DD/MM/YYYY'), 9.1, 'Charognard', 'ESP0007', 'ENC0005', 'PER0006');
INSERT INTO animal VALUES(234890567123456, 'Noctua', TO_DATE('13/03/2019', 'DD/MM/YYYY'), 3.2, 'Carnivore', 'ESP0008', 'ENC0005', 'PER0004');
INSERT INTO animal VALUES(678234890567891, 'Umbra', TO_DATE('28/10/2020', 'DD/MM/YYYY'), 3.4, 'Carnivore', 'ESP0008', 'ENC0005', 'PER0005');
INSERT INTO animal VALUES(912678234890123, 'Vesper', TO_DATE('09/06/2022', 'DD/MM/YYYY'), 2.8, 'Carnivore', 'ESP0008', 'ENC0005', 'PER0006');
INSERT INTO animal VALUES(456912678234568, 'Jabari', TO_DATE('17/04/2015', 'DD/MM/YYYY'), 54.3, 'Omnivore', 'ESP0009', 'ENC0006', 'PER0007');
INSERT INTO animal VALUES(789456012678902, 'Amina', TO_DATE('02/09/2017', 'DD/MM/YYYY'), 48.1, 'Omnivore', 'ESP0009', 'ENC0006', 'PER0008');
INSERT INTO animal VALUES(123890345912346, 'Kwame', TO_DATE('20/12/2019', 'DD/MM/YYYY'), 43.7, 'Omnivore', 'ESP0009', 'ENC0006', 'PER0009');
INSERT INTO animal VALUES(567123789345679, 'Baraka', TO_DATE('14/06/2013', 'DD/MM/YYYY'), 182.4, 'Herbivore', 'ESP0010', 'ENC0007', 'PER0010');
INSERT INTO animal VALUES(890567234123457, 'Imani', TO_DATE('08/03/2016', 'DD/MM/YYYY'), 88.2, 'Herbivore', 'ESP0010', 'ENC0007', 'PER0007');
INSERT INTO animal VALUES(234012678567892, 'Uzuri', TO_DATE('25/10/2018', 'DD/MM/YYYY'), 168.9, 'Herbivore', 'ESP0010', 'ENC0007', 'PER0008');
INSERT INTO animal VALUES(678456012901235, 'Budi', TO_DATE('30/01/2014', 'DD/MM/YYYY'), 83.6, 'Frugivore', 'ESP0011', 'ENC0008', 'PER0009');
INSERT INTO animal VALUES(912890456234568, 'Sari', TO_DATE('16/07/2017', 'DD/MM/YYYY'), 38.4, 'Frugivore', 'ESP0011', 'ENC0008', 'PER0010');
INSERT INTO animal VALUES(456234890678902, 'Kayan', TO_DATE('04/11/2020', 'DD/MM/YYYY'), 68.2, 'Frugivore', 'ESP0011', 'ENC0008', 'PER0007');
INSERT INTO animal VALUES(789678123012346, 'Vato', TO_DATE('22/05/2019', 'DD/MM/YYYY'), 2.8, 'Omnivore', 'ESP0012', 'ENC0008', 'PER0008');
INSERT INTO animal VALUES(123012567456780, 'Ravo', TO_DATE('11/08/2020', 'DD/MM/YYYY'), 3.1, 'Omnivore', 'ESP0012', 'ENC0008', 'PER0009');
INSERT INTO animal VALUES(567456901789014, 'Tsara', TO_DATE('07/02/2022', 'DD/MM/YYYY'), 2.4, 'Omnivore', 'ESP0012', 'ENC0008', 'PER0010');
INSERT INTO animal VALUES(890890234123458, 'Sobek', TO_DATE('18/03/2010', 'DD/MM/YYYY'), 498.2, 'Carnivore', 'ESP0013', 'ENC0009', 'PER0011');
INSERT INTO animal VALUES(234234678567893, 'Apep', TO_DATE('05/07/2012', 'DD/MM/YYYY'), 445.6, 'Carnivore', 'ESP0013', 'ENC0009', 'PER0012');
INSERT INTO animal VALUES(678678012901236, 'Hapi', TO_DATE('29/11/2015', 'DD/MM/YYYY'), 476.3, 'Carnivore', 'ESP0013', 'ENC0009', 'PER0011');
INSERT INTO animal VALUES(912012456234569, 'Azibo', TO_DATE('12/04/2018', 'DD/MM/YYYY'), 3.8, 'Carnivore', 'ESP0014', 'ENC0010', 'PER0012');
INSERT INTO animal VALUES(456456890678903, 'Nuru', TO_DATE('26/09/2019', 'DD/MM/YYYY'), 2.9, 'Carnivore', 'ESP0014', 'ENC0010', 'PER0011');
INSERT INTO animal VALUES(789789123012347, 'Zola', TO_DATE('08/01/2021', 'DD/MM/YYYY'), 2.1, 'Carnivore', 'ESP0014', 'ENC0010', 'PER0012');
INSERT INTO animal VALUES(123123456789012, 'Rinjani', TO_DATE('14/05/2016', 'DD/MM/YYYY'), 68.4, 'Carnivore', 'ESP0015', 'ENC0010', 'PER0011');
INSERT INTO animal VALUES(456456789123456, 'Komba', TO_DATE('27/08/2018', 'DD/MM/YYYY'), 54.2, 'Carnivore', 'ESP0015', 'ENC0010', 'PER0012');
INSERT INTO animal VALUES(789789012456789, 'Verde', TO_DATE('03/03/2020', 'DD/MM/YYYY'), 4.1, 'Herbivore', 'ESP0016', 'ENC0011', 'PER0011');
INSERT INTO animal VALUES(123123789456123, 'Jade', TO_DATE('19/06/2021', 'DD/MM/YYYY'), 3.7, 'Herbivore', 'ESP0016', 'ENC0011', 'PER0012');
INSERT INTO animal VALUES(456456012789456, 'Iggy', TO_DATE('11/11/2022', 'DD/MM/YYYY'), 2.9, 'Herbivore', 'ESP0016', 'ENC0011', 'PER0011');
INSERT INTO animal VALUES(789789345012789, 'Pebble', TO_DATE('22/04/2019', 'DD/MM/YYYY'), 3.2, 'Piscivore', 'ESP0017', 'ENC0012', 'PER0013');
INSERT INTO animal VALUES(123123678345123, 'Skipper', TO_DATE('15/08/2020', 'DD/MM/YYYY'), 2.9, 'Piscivore', 'ESP0017', 'ENC0012', 'PER0014');
INSERT INTO animal VALUES(456456901678456, 'Waddle', TO_DATE('07/12/2021', 'DD/MM/YYYY'), 3.4, 'Piscivore', 'ESP0017', 'ENC0012', 'PER0013');
INSERT INTO animal VALUES(789789234901789, 'Flipper', TO_DATE('30/03/2022', 'DD/MM/YYYY'), 3.1, 'Piscivore', 'ESP0017', 'ENC0012', 'PER0014');
INSERT INTO animal VALUES(123123567234123, 'Mvua', TO_DATE('17/01/2012', 'DD/MM/YYYY'), 1840.5, 'Herbivore', 'ESP0018', 'ENC0013', 'PER0013');
INSERT INTO animal VALUES(456456890567456, 'Tembo', TO_DATE('04/06/2014', 'DD/MM/YYYY'), 2100.3, 'Herbivore', 'ESP0018', 'ENC0013', 'PER0014');
INSERT INTO animal VALUES(789789123890789, 'Maji', TO_DATE('28/09/2017', 'DD/MM/YYYY'), 1650.8, 'Herbivore', 'ESP0018', 'ENC0013', 'PER0013');
INSERT INTO animal VALUES(123123456567123, 'Ripple', TO_DATE('12/05/2020', 'DD/MM/YYYY'), 8.4, 'Piscivore', 'ESP0019', 'ENC0014', 'PER0014');
INSERT INTO animal VALUES(456456789890456, 'Splash', TO_DATE('25/09/2021', 'DD/MM/YYYY'), 7.9, 'Piscivore', 'ESP0019', 'ENC0014', 'PER0013');
INSERT INTO animal VALUES(789789012123789, 'Bulle', TO_DATE('08/02/2022', 'DD/MM/YYYY'), 84.2, 'Piscivore', 'ESP0020', 'ENC0014', 'PER0014');
INSERT INTO animal VALUES(123123345456123, 'Vague', TO_DATE('21/07/2020', 'DD/MM/YYYY'), 76.5, 'Piscivore', 'ESP0020', 'ENC0014', 'PER0013');
INSERT INTO animal VALUES(456456678789456, 'Twiga', TO_DATE('09/03/2016', 'DD/MM/YYYY'), 820.4, 'Herbivore', 'ESP0021', 'ENC0015', 'PER0062');
INSERT INTO animal VALUES(789789901012789, 'Jua', TO_DATE('23/07/2018', 'DD/MM/YYYY'), 750.2, 'Herbivore', 'ESP0021', 'ENC0015', 'PER0063');
INSERT INTO animal VALUES(123123234345123, 'Savana', TO_DATE('14/11/2020', 'DD/MM/YYYY'), 680.9, 'Herbivore', 'ESP0021', 'ENC0015', 'PER0062');
INSERT INTO animal VALUES(456456567678456, 'Tembo', TO_DATE('05/04/2010', 'DD/MM/YYYY'), 4200.0, 'Herbivore', 'ESP0022', 'ENC0016', 'PER0063');
INSERT INTO animal VALUES(789789890901789, 'Nzou', TO_DATE('18/08/2013', 'DD/MM/YYYY'), 3850.5, 'Herbivore', 'ESP0022', 'ENC0016', 'PER0062');
INSERT INTO animal VALUES(123123123234123, 'Ndovu', TO_DATE('29/01/2017', 'DD/MM/YYYY'), 4050.2, 'Herbivore', 'ESP0022', 'ENC0016', 'PER0063');
INSERT INTO animal VALUES(456456456567456, 'Punda', TO_DATE('11/06/2019', 'DD/MM/YYYY'), 312.4, 'Herbivore', 'ESP0023', 'ENC0017', 'PER0062');
INSERT INTO animal VALUES(789789789890789, 'Msuli', TO_DATE('24/10/2020', 'DD/MM/YYYY'), 298.7, 'Herbivore', 'ESP0023', 'ENC0017', 'PER0063');
INSERT INTO animal VALUES(123123012123123, 'Nyati', TO_DATE('16/02/2018', 'DD/MM/YYYY'), 680.3, 'Herbivore', 'ESP0024', 'ENC0017', 'PER0062');
INSERT INTO animal VALUES(456456345456456, 'Mbogo', TO_DATE('03/07/2019', 'DD/MM/YYYY'), 720.1, 'Herbivore', 'ESP0024', 'ENC0017', 'PER0063');
INSERT INTO animal VALUES(789789678789789, 'Yaguara', TO_DATE('20/05/2017', 'DD/MM/YYYY'), 88.3, 'Carnivore', 'ESP0025', 'ENC0018', 'PER0064');
INSERT INTO animal VALUES(123123901012123, 'Caimao', TO_DATE('07/09/2019', 'DD/MM/YYYY'), 72.6, 'Carnivore', 'ESP0025', 'ENC0018', 'PER0065');
INSERT INTO animal VALUES(456456234345456, 'Anta', TO_DATE('13/03/2018', 'DD/MM/YYYY'), 184.2, 'Herbivore', 'ESP0026', 'ENC0019', 'PER0064');
INSERT INTO animal VALUES(789789567678789, 'Danta', TO_DATE('26/07/2020', 'DD/MM/YYYY'), 196.8, 'Herbivore', 'ESP0026', 'ENC0019', 'PER0065');
INSERT INTO animal VALUES(123123890901123, 'Rojo', TO_DATE('09/01/2021', 'DD/MM/YYYY'), 1.1, 'Frugivore', 'ESP0027', 'ENC0019', 'PER0064');
INSERT INTO animal VALUES(456456123234456, 'Scarlet', TO_DATE('22/05/2022', 'DD/MM/YYYY'), 0.9, 'Frugivore', 'ESP0027', 'ENC0019', 'PER0065');
INSERT INTO animal VALUES(789789456789789, 'Lento', TO_DATE('15/02/2019', 'DD/MM/YYYY'), 4.2, 'Herbivore', 'ESP0028', 'ENC0020', 'PER0064');
INSERT INTO animal VALUES(123123789012123, 'Pausado', TO_DATE('28/06/2020', 'DD/MM/YYYY'), 3.8, 'Herbivore', 'ESP0028', 'ENC0020', 'PER0065');
INSERT INTO animal VALUES(456456012345456, 'Calmo', TO_DATE('10/10/2021', 'DD/MM/YYYY'), 4.5, 'Herbivore', 'ESP0028', 'ENC0020', 'PER0064');
INSERT INTO animal VALUES(789789345678789, 'Nanuq', TO_DATE('03/01/2015', 'DD/MM/YYYY'), 480.2, 'Carnivore', 'ESP0029', 'ENC0021', 'PER0066');
INSERT INTO animal VALUES(123123678901123, 'Isbjorn', TO_DATE('17/05/2017', 'DD/MM/YYYY'), 420.7, 'Carnivore', 'ESP0029', 'ENC0021', 'PER0067');
INSERT INTO animal VALUES(456456901234456, 'Pakak', TO_DATE('08/09/2019', 'DD/MM/YYYY'), 395.4, 'Carnivore', 'ESP0029', 'ENC0021', 'PER0066');
INSERT INTO animal VALUES(789789234567789, 'Kaiser', TO_DATE('25/03/2018', 'DD/MM/YYYY'), 38.4, 'Piscivore', 'ESP0030', 'ENC0022', 'PER0067');
INSERT INTO animal VALUES(123123567890123, 'Frost', TO_DATE('11/07/2020', 'DD/MM/YYYY'), 35.2, 'Piscivore', 'ESP0030', 'ENC0022', 'PER0066');
INSERT INTO animal VALUES(456456890123456, 'Blizzard', TO_DATE('04/12/2021', 'DD/MM/YYYY'), 40.1, 'Piscivore', 'ESP0030', 'ENC0022', 'PER0067');
INSERT INTO animal VALUES(789789123456789, 'Rudolph', TO_DATE('19/04/2017', 'DD/MM/YYYY'), 158.3, 'Herbivore', 'ESP0031', 'ENC0022', 'PER0066');
INSERT INTO animal VALUES(123123456789456, 'Siku', TO_DATE('02/08/2019', 'DD/MM/YYYY'), 142.6, 'Herbivore', 'ESP0031', 'ENC0022', 'PER0067');
INSERT INTO animal VALUES(456456789012789, 'Daubentoni', TO_DATE('14/02/2020', 'DD/MM/YYYY'), 2.6, 'Omnivore', 'ESP0033', 'ENC0023', 'PER0068');
INSERT INTO animal VALUES(789789012345123, 'Fantome', TO_DATE('27/06/2021', 'DD/MM/YYYY'), 2.4, 'Omnivore', 'ESP0033', 'ENC0023', 'PER0069');
INSERT INTO animal VALUES(123123345678456, 'Loris', TO_DATE('09/11/2019', 'DD/MM/YYYY'), 0.6, 'Omnivore', 'ESP0034', 'ENC0023', 'PER0068');
INSERT INTO animal VALUES(456456678901789, 'Nyctale', TO_DATE('23/04/2021', 'DD/MM/YYYY'), 0.5, 'Omnivore', 'ESP0034', 'ENC0023', 'PER0069');
INSERT INTO animal VALUES(789789901234123, 'Piquant', TO_DATE('16/08/2020', 'DD/MM/YYYY'), 0.4, 'Omnivore', 'ESP0035', 'ENC0024', 'PER0068');
INSERT INTO animal VALUES(123123234567789, 'Nocturne', TO_DATE('01/02/2022', 'DD/MM/YYYY'), 0.3, 'Omnivore', 'ESP0035', 'ENC0024', 'PER0069');
INSERT INTO animal VALUES(456456567890123, 'Crypte', TO_DATE('18/07/2019', 'DD/MM/YYYY'), 8.2, 'Carnivore', 'ESP0036', 'ENC0024', 'PER0068');
INSERT INTO animal VALUES(789789890123456, 'Fenitra', TO_DATE('05/11/2020', 'DD/MM/YYYY'), 7.6, 'Carnivore', 'ESP0036', 'ENC0024', 'PER0069');
INSERT INTO animal VALUES(123123123456789, 'Umimmak', TO_DATE('12/03/2016', 'DD/MM/YYYY'), 312.4, 'Herbivore', 'ESP0032', 'ENC0025', 'PER0068');
INSERT INTO animal VALUES(456456456789012, 'Tundra', TO_DATE('25/07/2018', 'DD/MM/YYYY'), 298.7, 'Herbivore', 'ESP0032', 'ENC0025', 'PER0069');
INSERT INTO animal VALUES(789789789012345, 'Hercule', TO_DATE('10/04/2022', 'DD/MM/YYYY'), 0.085, 'Herbivore', 'ESP0037', 'ENC0026', 'PER0070');
INSERT INTO animal VALUES(123123012345678, 'Atlas', TO_DATE('22/08/2022', 'DD/MM/YYYY'), 0.072, 'Herbivore', 'ESP0037', 'ENC0026', 'PER0071');
INSERT INTO animal VALUES(456456345678901, 'Titan', TO_DATE('05/01/2023', 'DD/MM/YYYY'), 0.091, 'Herbivore', 'ESP0037', 'ENC0026', 'PER0070');
INSERT INTO animal VALUES(789789678901234, 'Phyllo', TO_DATE('14/03/2022', 'DD/MM/YYYY'), 0.012, 'Herbivore', 'ESP0038', 'ENC0026', 'PER0071');
INSERT INTO animal VALUES(123123901234567, 'Folia', TO_DATE('28/07/2022', 'DD/MM/YYYY'), 0.009, 'Herbivore', 'ESP0038', 'ENC0026', 'PER0070');
INSERT INTO animal VALUES(456456234567890, 'Blatta', TO_DATE('11/05/2021', 'DD/MM/YYYY'), 0.035, 'Omnivore', 'ESP0039', 'ENC0027', 'PER0071');
INSERT INTO animal VALUES(789789567890123, 'Goliath', TO_DATE('24/09/2021', 'DD/MM/YYYY'), 0.110, 'Herbivore', 'ESP0040', 'ENC0027', 'PER0070');
INSERT INTO animal VALUES(123123890123456, 'Grett', TO_DATE('07/02/2022', 'DD/MM/YYYY'), 0.095, 'Herbivore', 'ESP0040', 'ENC0027', 'PER0071');

INSERT INTO parent VALUES('PRT0001', 'Simba', 'M', 'OUI');
INSERT INTO parent VALUES('PRT0002', 'Bruno', 'M', 'NON');
INSERT INTO parent VALUES('PRT0003', 'Nala', 'F', 'OUI');
INSERT INTO parent VALUES('PRT0004', 'Bella', 'F', 'NON');
INSERT INTO parent VALUES('PRT0005', 'Raja', 'M', 'OUI');
INSERT INTO parent VALUES('PRT0006', 'Max', 'M', 'NON');
INSERT INTO parent VALUES('PRT0007', 'Shiva', 'F', 'OUI');
INSERT INTO parent VALUES('PRT0008', 'Maya', 'F', 'NON');
INSERT INTO parent VALUES('PRT0009', 'Spots', 'M', 'OUI');
INSERT INTO parent VALUES('PRT0010', 'Rex', 'M', 'NON');
INSERT INTO parent VALUES('PRT0011', 'Luna', 'F', 'OUI');
INSERT INTO parent VALUES('PRT0012', 'Sasha', 'F', 'NON');
INSERT INTO parent VALUES('PRT0013', 'Dash', 'M', 'OUI');
INSERT INTO parent VALUES('PRT0014', 'Khan', 'M', 'NON');
INSERT INTO parent VALUES('PRT0015', 'Zara', 'F', 'OUI');
INSERT INTO parent VALUES('PRT0016', 'Leila', 'F', 'NON');
INSERT INTO parent VALUES('PRT0017', 'Zeus', 'M', 'OUI');
INSERT INTO parent VALUES('PRT0018', 'Titan', 'M', 'NON');
INSERT INTO parent VALUES('PRT0019', 'Hera', 'F', 'OUI');
INSERT INTO parent VALUES('PRT0020', 'Stella', 'F', 'NON');
INSERT INTO parent VALUES('PRT0021', 'Thor', 'M', 'OUI');
INSERT INTO parent VALUES('PRT0022', 'Goliath', 'M', 'NON');
INSERT INTO parent VALUES('PRT0023', 'Freya', 'F', 'OUI');
INSERT INTO parent VALUES('PRT0024', 'Horus', 'M', 'OUI');
INSERT INTO parent VALUES('PRT0025', 'Isis', 'F', 'OUI');
INSERT INTO parent VALUES('PRT0026', 'Osiris', 'M', 'OUI');
INSERT INTO parent VALUES('PRT0027', 'Kali', 'F', 'OUI');
INSERT INTO parent VALUES('PRT0028', 'Mamba', 'M', 'NON');
INSERT INTO parent VALUES('PRT0029', 'Sheba', 'F', 'NON');
INSERT INTO parent VALUES('PRT0030', 'Atlas', 'M', 'NON');

INSERT INTO possede VALUES(982091234567801, 'PRT0001');
INSERT INTO possede VALUES(982091234567801, 'PRT0002');
INSERT INTO possede VALUES(756034891205643, 'PRT0001');
INSERT INTO possede VALUES(756034891205643, 'PRT0002');
INSERT INTO possede VALUES(643120987654321, 'PRT0003');
INSERT INTO possede VALUES(643120987654321, 'PRT0002');
INSERT INTO possede VALUES(985112345678901, 'PRT0004');
INSERT INTO possede VALUES(985112345678901, 'PRT0005');
INSERT INTO possede VALUES(871093456712840, 'PRT0004');
INSERT INTO possede VALUES(871093456712840, 'PRT0005');
INSERT INTO possede VALUES(534078901234567, 'PRT0006');
INSERT INTO possede VALUES(534078901234567, 'PRT0005');
INSERT INTO possede VALUES(912045678901234, 'PRT0007');
INSERT INTO possede VALUES(912045678901234, 'PRT0008');
INSERT INTO possede VALUES(678901234509871, 'PRT0007');
INSERT INTO possede VALUES(678901234509871, 'PRT0008');
INSERT INTO possede VALUES(789012345678123, 'PRT0009');
INSERT INTO possede VALUES(789012345678123, 'PRT0010');
INSERT INTO possede VALUES(456789012345690, 'PRT0009');
INSERT INTO possede VALUES(456789012345690, 'PRT0010');
INSERT INTO possede VALUES(901234567890124, 'PRT0011');
INSERT INTO possede VALUES(901234567890124, 'PRT0012');
INSERT INTO possede VALUES(234567890123456, 'PRT0011');
INSERT INTO possede VALUES(234567890123456, 'PRT0012');
INSERT INTO possede VALUES(789123456789013, 'PRT0013');
INSERT INTO possede VALUES(789123456789013, 'PRT0014');
INSERT INTO possede VALUES(123789456012345, 'PRT0013');
INSERT INTO possede VALUES(123789456012345, 'PRT0014');
INSERT INTO possede VALUES(456912678234568, 'PRT0015');
INSERT INTO possede VALUES(456912678234568, 'PRT0016');
INSERT INTO possede VALUES(789456012678902, 'PRT0015');
INSERT INTO possede VALUES(789456012678902, 'PRT0016');
INSERT INTO possede VALUES(567123789345679, 'PRT0017');
INSERT INTO possede VALUES(567123789345679, 'PRT0018');
INSERT INTO possede VALUES(890567234123457, 'PRT0017');
INSERT INTO possede VALUES(890567234123457, 'PRT0018');
INSERT INTO possede VALUES(678456012901235, 'PRT0019');
INSERT INTO possede VALUES(678456012901235, 'PRT0020');
INSERT INTO possede VALUES(912890456234568, 'PRT0019');
INSERT INTO possede VALUES(912890456234568, 'PRT0020');
INSERT INTO possede VALUES(890890234123458, 'PRT0021');
INSERT INTO possede VALUES(890890234123458, 'PRT0022');
INSERT INTO possede VALUES(234234678567893, 'PRT0021');
INSERT INTO possede VALUES(234234678567893, 'PRT0022');
INSERT INTO possede VALUES(123123567234123, 'PRT0023');
INSERT INTO possede VALUES(123123567234123, 'PRT0024');
INSERT INTO possede VALUES(456456890567456, 'PRT0023');
INSERT INTO possede VALUES(456456890567456, 'PRT0024');
INSERT INTO possede VALUES(456456678789456, 'PRT0025');
INSERT INTO possede VALUES(456456678789456, 'PRT0026');
INSERT INTO possede VALUES(789789901012789, 'PRT0025');
INSERT INTO possede VALUES(789789901012789, 'PRT0026');
INSERT INTO possede VALUES(456456567678456, 'PRT0027');
INSERT INTO possede VALUES(456456567678456, 'PRT0028');
INSERT INTO possede VALUES(789789890901789, 'PRT0027');
INSERT INTO possede VALUES(789789890901789, 'PRT0028');
INSERT INTO possede VALUES(789789345678789, 'PRT0029');
INSERT INTO possede VALUES(789789345678789, 'PRT0030');
INSERT INTO possede VALUES(123123678901123, 'PRT0029');
INSERT INTO possede VALUES(123123678901123, 'PRT0030');

INSERT INTO travaux VALUES('TRV0001', 'Reparation cloture');
INSERT INTO travaux VALUES('TRV0002', 'Reparation toiture');
INSERT INTO travaux VALUES('TRV0003', 'Installation electrique');
INSERT INTO travaux VALUES('TRV0004', 'Plomberie urgence');
INSERT INTO travaux VALUES('TRV0005', 'Renforcement grilles');
INSERT INTO travaux VALUES('TRV0006', 'Peinture enclos');
INSERT INTO travaux VALUES('TRV0007', 'Reparation bassin');
INSERT INTO travaux VALUES('TRV0008', 'Menuiserie abri animaux');
INSERT INTO travaux VALUES('TRV0009', 'Renovation sol enclos');
INSERT INTO travaux VALUES('TRV0010', 'Installation camera surveillance');
INSERT INTO travaux VALUES('TRV0011', 'Reparation portail entree');
INSERT INTO travaux VALUES('TRV0012', 'Etancheite bassin aquatique');
INSERT INTO travaux VALUES('TRV0013', 'Renovation facade batiment');
INSERT INTO travaux VALUES('TRV0014', 'Remplacement vitres terrarium');
INSERT INTO travaux VALUES('TRV0015', 'Mise aux normes electriques');


INSERT INTO boutique VALUES('La Boutique du Zoo', 'Souvenirs', 'PER0037', 'ZON0002');
INSERT INTO boutique VALUES('Le Terrier', 'Snack', 'PER0034', 'ZON0009');
INSERT INTO boutique VALUES('La Savane', 'Snack', 'PER0035', 'ZON0006');
INSERT INTO boutique VALUES('L''Oasis', 'Snack', 'PER0036', 'ZON0005');

INSERT INTO ca VALUES('BDZ_01012026', TO_DATE('01/01/2026', 'DD/MM/YYYY'), 1422.31, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_01012026', TO_DATE('01/01/2026', 'DD/MM/YYYY'), 1974.00, 'Le Terrier');
INSERT INTO ca VALUES('SAV_01012026', TO_DATE('01/01/2026', 'DD/MM/YYYY'), 2464.00, 'La Savane');
INSERT INTO ca VALUES('OAS_01012026', TO_DATE('01/01/2026', 'DD/MM/YYYY'), 2855.71, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_02012026', TO_DATE('02/01/2026', 'DD/MM/YYYY'), 947.29, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_02012026', TO_DATE('02/01/2026', 'DD/MM/YYYY'), 1335.34, 'Le Terrier');
INSERT INTO ca VALUES('SAV_02012026', TO_DATE('02/01/2026', 'DD/MM/YYYY'), 1678.44, 'La Savane');
INSERT INTO ca VALUES('OAS_02012026', TO_DATE('02/01/2026', 'DD/MM/YYYY'), 1717.39, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_03012026', TO_DATE('03/01/2026', 'DD/MM/YYYY'), 1387.51, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_03012026', TO_DATE('03/01/2026', 'DD/MM/YYYY'), 1974.77, 'Le Terrier');
INSERT INTO ca VALUES('SAV_03012026', TO_DATE('03/01/2026', 'DD/MM/YYYY'), 2454.98, 'La Savane');
INSERT INTO ca VALUES('OAS_03012026', TO_DATE('03/01/2026', 'DD/MM/YYYY'), 2900.86, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_04012026', TO_DATE('04/01/2026', 'DD/MM/YYYY'), 1324.25, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_04012026', TO_DATE('04/01/2026', 'DD/MM/YYYY'), 2001.81, 'Le Terrier');
INSERT INTO ca VALUES('SAV_04012026', TO_DATE('04/01/2026', 'DD/MM/YYYY'), 2523.98, 'La Savane');
INSERT INTO ca VALUES('OAS_04012026', TO_DATE('04/01/2026', 'DD/MM/YYYY'), 2907.19, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_05012026', TO_DATE('05/01/2026', 'DD/MM/YYYY'), 844.09, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_05012026', TO_DATE('05/01/2026', 'DD/MM/YYYY'), 1317.85, 'Le Terrier');
INSERT INTO ca VALUES('SAV_05012026', TO_DATE('05/01/2026', 'DD/MM/YYYY'), 1661.89, 'La Savane');
INSERT INTO ca VALUES('OAS_05012026', TO_DATE('05/01/2026', 'DD/MM/YYYY'), 1701.30, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_06012026', TO_DATE('06/01/2026', 'DD/MM/YYYY'), 961.16, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_06012026', TO_DATE('06/01/2026', 'DD/MM/YYYY'), 1339.63, 'Le Terrier');
INSERT INTO ca VALUES('SAV_06012026', TO_DATE('06/01/2026', 'DD/MM/YYYY'), 1568.05, 'La Savane');
INSERT INTO ca VALUES('OAS_06012026', TO_DATE('06/01/2026', 'DD/MM/YYYY'), 1731.10, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_07012026', TO_DATE('07/01/2026', 'DD/MM/YYYY'), 991.44, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_07012026', TO_DATE('07/01/2026', 'DD/MM/YYYY'), 1267.32, 'Le Terrier');
INSERT INTO ca VALUES('SAV_07012026', TO_DATE('07/01/2026', 'DD/MM/YYYY'), 1518.55, 'La Savane');
INSERT INTO ca VALUES('OAS_07012026', TO_DATE('07/01/2026', 'DD/MM/YYYY'), 1719.34, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_08012026', TO_DATE('08/01/2026', 'DD/MM/YYYY'), 969.50, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_08012026', TO_DATE('08/01/2026', 'DD/MM/YYYY'), 1320.75, 'Le Terrier');
INSERT INTO ca VALUES('SAV_08012026', TO_DATE('08/01/2026', 'DD/MM/YYYY'), 1661.43, 'La Savane');
INSERT INTO ca VALUES('OAS_08012026', TO_DATE('08/01/2026', 'DD/MM/YYYY'), 1845.95, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_09012026', TO_DATE('09/01/2026', 'DD/MM/YYYY'), 907.25, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_09012026', TO_DATE('09/01/2026', 'DD/MM/YYYY'), 1394.62, 'Le Terrier');
INSERT INTO ca VALUES('SAV_09012026', TO_DATE('09/01/2026', 'DD/MM/YYYY'), 1575.71, 'La Savane');
INSERT INTO ca VALUES('OAS_09012026', TO_DATE('09/01/2026', 'DD/MM/YYYY'), 1810.41, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_10012026', TO_DATE('10/01/2026', 'DD/MM/YYYY'), 1452.70, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_10012026', TO_DATE('10/01/2026', 'DD/MM/YYYY'), 2068.96, 'Le Terrier');
INSERT INTO ca VALUES('SAV_10012026', TO_DATE('10/01/2026', 'DD/MM/YYYY'), 2557.87, 'La Savane');
INSERT INTO ca VALUES('OAS_10012026', TO_DATE('10/01/2026', 'DD/MM/YYYY'), 2912.38, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_11012026', TO_DATE('11/01/2026', 'DD/MM/YYYY'), 1432.73, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_11012026', TO_DATE('11/01/2026', 'DD/MM/YYYY'), 1977.33, 'Le Terrier');
INSERT INTO ca VALUES('SAV_11012026', TO_DATE('11/01/2026', 'DD/MM/YYYY'), 2456.46, 'La Savane');
INSERT INTO ca VALUES('OAS_11012026', TO_DATE('11/01/2026', 'DD/MM/YYYY'), 2866.30, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_12012026', TO_DATE('12/01/2026', 'DD/MM/YYYY'), 815.96, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_12012026', TO_DATE('12/01/2026', 'DD/MM/YYYY'), 1246.56, 'Le Terrier');
INSERT INTO ca VALUES('SAV_12012026', TO_DATE('12/01/2026', 'DD/MM/YYYY'), 1520.20, 'La Savane');
INSERT INTO ca VALUES('OAS_12012026', TO_DATE('12/01/2026', 'DD/MM/YYYY'), 1755.59, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_13012026', TO_DATE('13/01/2026', 'DD/MM/YYYY'), 927.14, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_13012026', TO_DATE('13/01/2026', 'DD/MM/YYYY'), 1272.97, 'Le Terrier');
INSERT INTO ca VALUES('SAV_13012026', TO_DATE('13/01/2026', 'DD/MM/YYYY'), 1574.04, 'La Savane');
INSERT INTO ca VALUES('OAS_13012026', TO_DATE('13/01/2026', 'DD/MM/YYYY'), 1741.90, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_14012026', TO_DATE('14/01/2026', 'DD/MM/YYYY'), 853.40, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_14012026', TO_DATE('14/01/2026', 'DD/MM/YYYY'), 1387.33, 'Le Terrier');
INSERT INTO ca VALUES('SAV_14012026', TO_DATE('14/01/2026', 'DD/MM/YYYY'), 1629.61, 'La Savane');
INSERT INTO ca VALUES('OAS_14012026', TO_DATE('14/01/2026', 'DD/MM/YYYY'), 1821.83, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_15012026', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 834.23, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_15012026', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 1345.83, 'Le Terrier');
INSERT INTO ca VALUES('SAV_15012026', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 1532.68, 'La Savane');
INSERT INTO ca VALUES('OAS_15012026', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 1775.89, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_16012026', TO_DATE('16/01/2026', 'DD/MM/YYYY'), 997.90, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_16012026', TO_DATE('16/01/2026', 'DD/MM/YYYY'), 1328.00, 'Le Terrier');
INSERT INTO ca VALUES('SAV_16012026', TO_DATE('16/01/2026', 'DD/MM/YYYY'), 1611.39, 'La Savane');
INSERT INTO ca VALUES('OAS_16012026', TO_DATE('16/01/2026', 'DD/MM/YYYY'), 1836.92, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_17012026', TO_DATE('17/01/2026', 'DD/MM/YYYY'), 1454.86, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_17012026', TO_DATE('17/01/2026', 'DD/MM/YYYY'), 2094.16, 'Le Terrier');
INSERT INTO ca VALUES('SAV_17012026', TO_DATE('17/01/2026', 'DD/MM/YYYY'), 2456.65, 'La Savane');
INSERT INTO ca VALUES('OAS_17012026', TO_DATE('17/01/2026', 'DD/MM/YYYY'), 2825.14, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_18012026', TO_DATE('18/01/2026', 'DD/MM/YYYY'), 1370.47, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_18012026', TO_DATE('18/01/2026', 'DD/MM/YYYY'), 2012.84, 'Le Terrier');
INSERT INTO ca VALUES('SAV_18012026', TO_DATE('18/01/2026', 'DD/MM/YYYY'), 2453.76, 'La Savane');
INSERT INTO ca VALUES('OAS_18012026', TO_DATE('18/01/2026', 'DD/MM/YYYY'), 2970.87, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_19012026', TO_DATE('19/01/2026', 'DD/MM/YYYY'), 975.27, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_19012026', TO_DATE('19/01/2026', 'DD/MM/YYYY'), 1262.94, 'Le Terrier');
INSERT INTO ca VALUES('SAV_19012026', TO_DATE('19/01/2026', 'DD/MM/YYYY'), 1631.09, 'La Savane');
INSERT INTO ca VALUES('OAS_19012026', TO_DATE('19/01/2026', 'DD/MM/YYYY'), 1779.13, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_20012026', TO_DATE('20/01/2026', 'DD/MM/YYYY'), 982.91, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_20012026', TO_DATE('20/01/2026', 'DD/MM/YYYY'), 1291.77, 'Le Terrier');
INSERT INTO ca VALUES('SAV_20012026', TO_DATE('20/01/2026', 'DD/MM/YYYY'), 1552.98, 'La Savane');
INSERT INTO ca VALUES('OAS_20012026', TO_DATE('20/01/2026', 'DD/MM/YYYY'), 1749.33, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_21012026', TO_DATE('21/01/2026', 'DD/MM/YYYY'), 912.27, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_21012026', TO_DATE('21/01/2026', 'DD/MM/YYYY'), 1252.55, 'Le Terrier');
INSERT INTO ca VALUES('SAV_21012026', TO_DATE('21/01/2026', 'DD/MM/YYYY'), 1616.92, 'La Savane');
INSERT INTO ca VALUES('OAS_21012026', TO_DATE('21/01/2026', 'DD/MM/YYYY'), 1879.56, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_22012026', TO_DATE('22/01/2026', 'DD/MM/YYYY'), 879.88, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_22012026', TO_DATE('22/01/2026', 'DD/MM/YYYY'), 1243.86, 'Le Terrier');
INSERT INTO ca VALUES('SAV_22012026', TO_DATE('22/01/2026', 'DD/MM/YYYY'), 1699.51, 'La Savane');
INSERT INTO ca VALUES('OAS_22012026', TO_DATE('22/01/2026', 'DD/MM/YYYY'), 1801.91, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_23012026', TO_DATE('23/01/2026', 'DD/MM/YYYY'), 818.18, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_23012026', TO_DATE('23/01/2026', 'DD/MM/YYYY'), 1209.42, 'Le Terrier');
INSERT INTO ca VALUES('SAV_23012026', TO_DATE('23/01/2026', 'DD/MM/YYYY'), 1521.93, 'La Savane');
INSERT INTO ca VALUES('OAS_23012026', TO_DATE('23/01/2026', 'DD/MM/YYYY'), 1825.49, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_24012026', TO_DATE('24/01/2026', 'DD/MM/YYYY'), 1446.73, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_24012026', TO_DATE('24/01/2026', 'DD/MM/YYYY'), 2037.55, 'Le Terrier');
INSERT INTO ca VALUES('SAV_24012026', TO_DATE('24/01/2026', 'DD/MM/YYYY'), 2430.16, 'La Savane');
INSERT INTO ca VALUES('OAS_24012026', TO_DATE('24/01/2026', 'DD/MM/YYYY'), 2881.06, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_25012026', TO_DATE('25/01/2026', 'DD/MM/YYYY'), 1479.38, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_25012026', TO_DATE('25/01/2026', 'DD/MM/YYYY'), 2054.66, 'Le Terrier');
INSERT INTO ca VALUES('SAV_25012026', TO_DATE('25/01/2026', 'DD/MM/YYYY'), 2575.37, 'La Savane');
INSERT INTO ca VALUES('OAS_25012026', TO_DATE('25/01/2026', 'DD/MM/YYYY'), 2957.72, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_26012026', TO_DATE('26/01/2026', 'DD/MM/YYYY'), 802.30, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_26012026', TO_DATE('26/01/2026', 'DD/MM/YYYY'), 1344.14, 'Le Terrier');
INSERT INTO ca VALUES('SAV_26012026', TO_DATE('26/01/2026', 'DD/MM/YYYY'), 1636.34, 'La Savane');
INSERT INTO ca VALUES('OAS_26012026', TO_DATE('26/01/2026', 'DD/MM/YYYY'), 1807.39, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_27012026', TO_DATE('27/01/2026', 'DD/MM/YYYY'), 853.37, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_27012026', TO_DATE('27/01/2026', 'DD/MM/YYYY'), 1328.19, 'Le Terrier');
INSERT INTO ca VALUES('SAV_27012026', TO_DATE('27/01/2026', 'DD/MM/YYYY'), 1522.31, 'La Savane');
INSERT INTO ca VALUES('OAS_27012026', TO_DATE('27/01/2026', 'DD/MM/YYYY'), 1786.95, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_28012026', TO_DATE('28/01/2026', 'DD/MM/YYYY'), 890.74, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_28012026', TO_DATE('28/01/2026', 'DD/MM/YYYY'), 1390.76, 'Le Terrier');
INSERT INTO ca VALUES('SAV_28012026', TO_DATE('28/01/2026', 'DD/MM/YYYY'), 1675.17, 'La Savane');
INSERT INTO ca VALUES('OAS_28012026', TO_DATE('28/01/2026', 'DD/MM/YYYY'), 1752.68, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_29012026', TO_DATE('29/01/2026', 'DD/MM/YYYY'), 900.12, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_29012026', TO_DATE('29/01/2026', 'DD/MM/YYYY'), 1235.73, 'Le Terrier');
INSERT INTO ca VALUES('SAV_29012026', TO_DATE('29/01/2026', 'DD/MM/YYYY'), 1682.53, 'La Savane');
INSERT INTO ca VALUES('OAS_29012026', TO_DATE('29/01/2026', 'DD/MM/YYYY'), 1874.10, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_30012026', TO_DATE('30/01/2026', 'DD/MM/YYYY'), 859.69, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_30012026', TO_DATE('30/01/2026', 'DD/MM/YYYY'), 1327.79, 'Le Terrier');
INSERT INTO ca VALUES('SAV_30012026', TO_DATE('30/01/2026', 'DD/MM/YYYY'), 1621.79, 'La Savane');
INSERT INTO ca VALUES('OAS_30012026', TO_DATE('30/01/2026', 'DD/MM/YYYY'), 1730.57, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_31012026', TO_DATE('31/01/2026', 'DD/MM/YYYY'), 1442.00, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_31012026', TO_DATE('31/01/2026', 'DD/MM/YYYY'), 2056.30, 'Le Terrier');
INSERT INTO ca VALUES('SAV_31012026', TO_DATE('31/01/2026', 'DD/MM/YYYY'), 2544.58, 'La Savane');
INSERT INTO ca VALUES('OAS_31012026', TO_DATE('31/01/2026', 'DD/MM/YYYY'), 2904.86, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_01022026', TO_DATE('01/02/2026', 'DD/MM/YYYY'), 1320.09, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_01022026', TO_DATE('01/02/2026', 'DD/MM/YYYY'), 2021.86, 'Le Terrier');
INSERT INTO ca VALUES('SAV_01022026', TO_DATE('01/02/2026', 'DD/MM/YYYY'), 2423.12, 'La Savane');
INSERT INTO ca VALUES('OAS_01022026', TO_DATE('01/02/2026', 'DD/MM/YYYY'), 2968.66, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_02022026', TO_DATE('02/02/2026', 'DD/MM/YYYY'), 975.74, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_02022026', TO_DATE('02/02/2026', 'DD/MM/YYYY'), 1366.33, 'Le Terrier');
INSERT INTO ca VALUES('SAV_02022026', TO_DATE('02/02/2026', 'DD/MM/YYYY'), 1561.50, 'La Savane');
INSERT INTO ca VALUES('OAS_02022026', TO_DATE('02/02/2026', 'DD/MM/YYYY'), 1711.59, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_03022026', TO_DATE('03/02/2026', 'DD/MM/YYYY'), 975.60, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_03022026', TO_DATE('03/02/2026', 'DD/MM/YYYY'), 1389.39, 'Le Terrier');
INSERT INTO ca VALUES('SAV_03022026', TO_DATE('03/02/2026', 'DD/MM/YYYY'), 1517.13, 'La Savane');
INSERT INTO ca VALUES('OAS_03022026', TO_DATE('03/02/2026', 'DD/MM/YYYY'), 1797.20, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_04022026', TO_DATE('04/02/2026', 'DD/MM/YYYY'), 813.84, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_04022026', TO_DATE('04/02/2026', 'DD/MM/YYYY'), 1352.12, 'Le Terrier');
INSERT INTO ca VALUES('SAV_04022026', TO_DATE('04/02/2026', 'DD/MM/YYYY'), 1653.17, 'La Savane');
INSERT INTO ca VALUES('OAS_04022026', TO_DATE('04/02/2026', 'DD/MM/YYYY'), 1725.68, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_05022026', TO_DATE('05/02/2026', 'DD/MM/YYYY'), 895.06, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_05022026', TO_DATE('05/02/2026', 'DD/MM/YYYY'), 1309.96, 'Le Terrier');
INSERT INTO ca VALUES('SAV_05022026', TO_DATE('05/02/2026', 'DD/MM/YYYY'), 1553.01, 'La Savane');
INSERT INTO ca VALUES('OAS_05022026', TO_DATE('05/02/2026', 'DD/MM/YYYY'), 1874.49, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_06022026', TO_DATE('06/02/2026', 'DD/MM/YYYY'), 884.63, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_06022026', TO_DATE('06/02/2026', 'DD/MM/YYYY'), 1242.36, 'Le Terrier');
INSERT INTO ca VALUES('SAV_06022026', TO_DATE('06/02/2026', 'DD/MM/YYYY'), 1607.86, 'La Savane');
INSERT INTO ca VALUES('OAS_06022026', TO_DATE('06/02/2026', 'DD/MM/YYYY'), 1845.99, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_07022026', TO_DATE('07/02/2026', 'DD/MM/YYYY'), 1352.18, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_07022026', TO_DATE('07/02/2026', 'DD/MM/YYYY'), 2019.87, 'Le Terrier');
INSERT INTO ca VALUES('SAV_07022026', TO_DATE('07/02/2026', 'DD/MM/YYYY'), 2579.22, 'La Savane');
INSERT INTO ca VALUES('OAS_07022026', TO_DATE('07/02/2026', 'DD/MM/YYYY'), 2923.98, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_08022026', TO_DATE('08/02/2026', 'DD/MM/YYYY'), 1390.10, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_08022026', TO_DATE('08/02/2026', 'DD/MM/YYYY'), 2052.81, 'Le Terrier');
INSERT INTO ca VALUES('SAV_08022026', TO_DATE('08/02/2026', 'DD/MM/YYYY'), 2439.36, 'La Savane');
INSERT INTO ca VALUES('OAS_08022026', TO_DATE('08/02/2026', 'DD/MM/YYYY'), 2855.95, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_09022026', TO_DATE('09/02/2026', 'DD/MM/YYYY'), 867.62, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_09022026', TO_DATE('09/02/2026', 'DD/MM/YYYY'), 1317.66, 'Le Terrier');
INSERT INTO ca VALUES('SAV_09022026', TO_DATE('09/02/2026', 'DD/MM/YYYY'), 1546.02, 'La Savane');
INSERT INTO ca VALUES('OAS_09022026', TO_DATE('09/02/2026', 'DD/MM/YYYY'), 1744.04, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_10022026', TO_DATE('10/02/2026', 'DD/MM/YYYY'), 814.20, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_10022026', TO_DATE('10/02/2026', 'DD/MM/YYYY'), 1326.22, 'Le Terrier');
INSERT INTO ca VALUES('SAV_10022026', TO_DATE('10/02/2026', 'DD/MM/YYYY'), 1545.79, 'La Savane');
INSERT INTO ca VALUES('OAS_10022026', TO_DATE('10/02/2026', 'DD/MM/YYYY'), 1881.08, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_11022026', TO_DATE('11/02/2026', 'DD/MM/YYYY'), 971.93, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_11022026', TO_DATE('11/02/2026', 'DD/MM/YYYY'), 1214.17, 'Le Terrier');
INSERT INTO ca VALUES('SAV_11022026', TO_DATE('11/02/2026', 'DD/MM/YYYY'), 1547.60, 'La Savane');
INSERT INTO ca VALUES('OAS_11022026', TO_DATE('11/02/2026', 'DD/MM/YYYY'), 1833.80, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_12022026', TO_DATE('12/02/2026', 'DD/MM/YYYY'), 842.85, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_12022026', TO_DATE('12/02/2026', 'DD/MM/YYYY'), 1226.46, 'Le Terrier');
INSERT INTO ca VALUES('SAV_12022026', TO_DATE('12/02/2026', 'DD/MM/YYYY'), 1687.10, 'La Savane');
INSERT INTO ca VALUES('OAS_12022026', TO_DATE('12/02/2026', 'DD/MM/YYYY'), 1814.21, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_13022026', TO_DATE('13/02/2026', 'DD/MM/YYYY'), 894.53, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_13022026', TO_DATE('13/02/2026', 'DD/MM/YYYY'), 1356.92, 'Le Terrier');
INSERT INTO ca VALUES('SAV_13022026', TO_DATE('13/02/2026', 'DD/MM/YYYY'), 1661.50, 'La Savane');
INSERT INTO ca VALUES('OAS_13022026', TO_DATE('13/02/2026', 'DD/MM/YYYY'), 1738.08, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_14022026', TO_DATE('14/02/2026', 'DD/MM/YYYY'), 1335.51, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_14022026', TO_DATE('14/02/2026', 'DD/MM/YYYY'), 2038.97, 'Le Terrier');
INSERT INTO ca VALUES('SAV_14022026', TO_DATE('14/02/2026', 'DD/MM/YYYY'), 2487.77, 'La Savane');
INSERT INTO ca VALUES('OAS_14022026', TO_DATE('14/02/2026', 'DD/MM/YYYY'), 2894.72, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_15022026', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 1436.65, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_15022026', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 2077.74, 'Le Terrier');
INSERT INTO ca VALUES('SAV_15022026', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 2577.47, 'La Savane');
INSERT INTO ca VALUES('OAS_15022026', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 2835.75, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_16022026', TO_DATE('16/02/2026', 'DD/MM/YYYY'), 880.52, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_16022026', TO_DATE('16/02/2026', 'DD/MM/YYYY'), 1267.86, 'Le Terrier');
INSERT INTO ca VALUES('SAV_16022026', TO_DATE('16/02/2026', 'DD/MM/YYYY'), 1672.33, 'La Savane');
INSERT INTO ca VALUES('OAS_16022026', TO_DATE('16/02/2026', 'DD/MM/YYYY'), 1749.73, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_17022026', TO_DATE('17/02/2026', 'DD/MM/YYYY'), 838.04, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_17022026', TO_DATE('17/02/2026', 'DD/MM/YYYY'), 1289.72, 'Le Terrier');
INSERT INTO ca VALUES('SAV_17022026', TO_DATE('17/02/2026', 'DD/MM/YYYY'), 1584.38, 'La Savane');
INSERT INTO ca VALUES('OAS_17022026', TO_DATE('17/02/2026', 'DD/MM/YYYY'), 1755.71, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_18022026', TO_DATE('18/02/2026', 'DD/MM/YYYY'), 849.96, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_18022026', TO_DATE('18/02/2026', 'DD/MM/YYYY'), 1384.65, 'Le Terrier');
INSERT INTO ca VALUES('SAV_18022026', TO_DATE('18/02/2026', 'DD/MM/YYYY'), 1588.63, 'La Savane');
INSERT INTO ca VALUES('OAS_18022026', TO_DATE('18/02/2026', 'DD/MM/YYYY'), 1872.27, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_19022026', TO_DATE('19/02/2026', 'DD/MM/YYYY'), 910.07, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_19022026', TO_DATE('19/02/2026', 'DD/MM/YYYY'), 1210.12, 'Le Terrier');
INSERT INTO ca VALUES('SAV_19022026', TO_DATE('19/02/2026', 'DD/MM/YYYY'), 1699.86, 'La Savane');
INSERT INTO ca VALUES('OAS_19022026', TO_DATE('19/02/2026', 'DD/MM/YYYY'), 1867.21, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_20022026', TO_DATE('20/02/2026', 'DD/MM/YYYY'), 993.80, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_20022026', TO_DATE('20/02/2026', 'DD/MM/YYYY'), 1385.27, 'Le Terrier');
INSERT INTO ca VALUES('SAV_20022026', TO_DATE('20/02/2026', 'DD/MM/YYYY'), 1669.74, 'La Savane');
INSERT INTO ca VALUES('OAS_20022026', TO_DATE('20/02/2026', 'DD/MM/YYYY'), 1733.26, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_21022026', TO_DATE('21/02/2026', 'DD/MM/YYYY'), 1397.70, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_21022026', TO_DATE('21/02/2026', 'DD/MM/YYYY'), 2004.20, 'Le Terrier');
INSERT INTO ca VALUES('SAV_21022026', TO_DATE('21/02/2026', 'DD/MM/YYYY'), 2484.17, 'La Savane');
INSERT INTO ca VALUES('OAS_21022026', TO_DATE('21/02/2026', 'DD/MM/YYYY'), 2829.38, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_22022026', TO_DATE('22/02/2026', 'DD/MM/YYYY'), 1380.64, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_22022026', TO_DATE('22/02/2026', 'DD/MM/YYYY'), 2127.65, 'Le Terrier');
INSERT INTO ca VALUES('SAV_22022026', TO_DATE('22/02/2026', 'DD/MM/YYYY'), 2462.43, 'La Savane');
INSERT INTO ca VALUES('OAS_22022026', TO_DATE('22/02/2026', 'DD/MM/YYYY'), 2945.45, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_23022026', TO_DATE('23/02/2026', 'DD/MM/YYYY'), 891.00, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_23022026', TO_DATE('23/02/2026', 'DD/MM/YYYY'), 1284.60, 'Le Terrier');
INSERT INTO ca VALUES('SAV_23022026', TO_DATE('23/02/2026', 'DD/MM/YYYY'), 1691.46, 'La Savane');
INSERT INTO ca VALUES('OAS_23022026', TO_DATE('23/02/2026', 'DD/MM/YYYY'), 1899.08, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_24022026', TO_DATE('24/02/2026', 'DD/MM/YYYY'), 911.15, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_24022026', TO_DATE('24/02/2026', 'DD/MM/YYYY'), 1343.68, 'Le Terrier');
INSERT INTO ca VALUES('SAV_24022026', TO_DATE('24/02/2026', 'DD/MM/YYYY'), 1530.96, 'La Savane');
INSERT INTO ca VALUES('OAS_24022026', TO_DATE('24/02/2026', 'DD/MM/YYYY'), 1759.34, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_25022026', TO_DATE('25/02/2026', 'DD/MM/YYYY'), 993.74, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_25022026', TO_DATE('25/02/2026', 'DD/MM/YYYY'), 1315.84, 'Le Terrier');
INSERT INTO ca VALUES('SAV_25022026', TO_DATE('25/02/2026', 'DD/MM/YYYY'), 1608.44, 'La Savane');
INSERT INTO ca VALUES('OAS_25022026', TO_DATE('25/02/2026', 'DD/MM/YYYY'), 1849.60, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_26022026', TO_DATE('26/02/2026', 'DD/MM/YYYY'), 811.43, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_26022026', TO_DATE('26/02/2026', 'DD/MM/YYYY'), 1316.84, 'Le Terrier');
INSERT INTO ca VALUES('SAV_26022026', TO_DATE('26/02/2026', 'DD/MM/YYYY'), 1600.57, 'La Savane');
INSERT INTO ca VALUES('OAS_26022026', TO_DATE('26/02/2026', 'DD/MM/YYYY'), 1870.54, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_27022026', TO_DATE('27/02/2026', 'DD/MM/YYYY'), 831.49, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_27022026', TO_DATE('27/02/2026', 'DD/MM/YYYY'), 1392.16, 'Le Terrier');
INSERT INTO ca VALUES('SAV_27022026', TO_DATE('27/02/2026', 'DD/MM/YYYY'), 1516.02, 'La Savane');
INSERT INTO ca VALUES('OAS_27022026', TO_DATE('27/02/2026', 'DD/MM/YYYY'), 1737.16, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_28022026', TO_DATE('28/02/2026', 'DD/MM/YYYY'), 1415.21, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_28022026', TO_DATE('28/02/2026', 'DD/MM/YYYY'), 2078.03, 'Le Terrier');
INSERT INTO ca VALUES('SAV_28022026', TO_DATE('28/02/2026', 'DD/MM/YYYY'), 2457.63, 'La Savane');
INSERT INTO ca VALUES('OAS_28022026', TO_DATE('28/02/2026', 'DD/MM/YYYY'), 2839.18, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_01032026', TO_DATE('01/03/2026', 'DD/MM/YYYY'), 1462.45, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_01032026', TO_DATE('01/03/2026', 'DD/MM/YYYY'), 2009.39, 'Le Terrier');
INSERT INTO ca VALUES('SAV_01032026', TO_DATE('01/03/2026', 'DD/MM/YYYY'), 2515.12, 'La Savane');
INSERT INTO ca VALUES('OAS_01032026', TO_DATE('01/03/2026', 'DD/MM/YYYY'), 2919.10, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_02032026', TO_DATE('02/03/2026', 'DD/MM/YYYY'), 883.84, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_02032026', TO_DATE('02/03/2026', 'DD/MM/YYYY'), 1316.73, 'Le Terrier');
INSERT INTO ca VALUES('SAV_02032026', TO_DATE('02/03/2026', 'DD/MM/YYYY'), 1604.56, 'La Savane');
INSERT INTO ca VALUES('OAS_02032026', TO_DATE('02/03/2026', 'DD/MM/YYYY'), 1886.94, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_03032026', TO_DATE('03/03/2026', 'DD/MM/YYYY'), 840.85, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_03032026', TO_DATE('03/03/2026', 'DD/MM/YYYY'), 1343.24, 'Le Terrier');
INSERT INTO ca VALUES('SAV_03032026', TO_DATE('03/03/2026', 'DD/MM/YYYY'), 1547.74, 'La Savane');
INSERT INTO ca VALUES('OAS_03032026', TO_DATE('03/03/2026', 'DD/MM/YYYY'), 1779.16, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_04032026', TO_DATE('04/03/2026', 'DD/MM/YYYY'), 934.34, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_04032026', TO_DATE('04/03/2026', 'DD/MM/YYYY'), 1260.00, 'Le Terrier');
INSERT INTO ca VALUES('SAV_04032026', TO_DATE('04/03/2026', 'DD/MM/YYYY'), 1563.24, 'La Savane');
INSERT INTO ca VALUES('OAS_04032026', TO_DATE('04/03/2026', 'DD/MM/YYYY'), 1850.37, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_05032026', TO_DATE('05/03/2026', 'DD/MM/YYYY'), 814.51, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_05032026', TO_DATE('05/03/2026', 'DD/MM/YYYY'), 1291.66, 'Le Terrier');
INSERT INTO ca VALUES('SAV_05032026', TO_DATE('05/03/2026', 'DD/MM/YYYY'), 1699.69, 'La Savane');
INSERT INTO ca VALUES('OAS_05032026', TO_DATE('05/03/2026', 'DD/MM/YYYY'), 1899.22, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_06032026', TO_DATE('06/03/2026', 'DD/MM/YYYY'), 814.65, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_06032026', TO_DATE('06/03/2026', 'DD/MM/YYYY'), 1242.63, 'Le Terrier');
INSERT INTO ca VALUES('SAV_06032026', TO_DATE('06/03/2026', 'DD/MM/YYYY'), 1553.04, 'La Savane');
INSERT INTO ca VALUES('OAS_06032026', TO_DATE('06/03/2026', 'DD/MM/YYYY'), 1886.65, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_07032026', TO_DATE('07/03/2026', 'DD/MM/YYYY'), 1460.94, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_07032026', TO_DATE('07/03/2026', 'DD/MM/YYYY'), 2110.68, 'Le Terrier');
INSERT INTO ca VALUES('SAV_07032026', TO_DATE('07/03/2026', 'DD/MM/YYYY'), 2479.12, 'La Savane');
INSERT INTO ca VALUES('OAS_07032026', TO_DATE('07/03/2026', 'DD/MM/YYYY'), 2845.24, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_08032026', TO_DATE('08/03/2026', 'DD/MM/YYYY'), 1453.40, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_08032026', TO_DATE('08/03/2026', 'DD/MM/YYYY'), 2082.57, 'Le Terrier');
INSERT INTO ca VALUES('SAV_08032026', TO_DATE('08/03/2026', 'DD/MM/YYYY'), 2517.87, 'La Savane');
INSERT INTO ca VALUES('OAS_08032026', TO_DATE('08/03/2026', 'DD/MM/YYYY'), 2977.96, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_09032026', TO_DATE('09/03/2026', 'DD/MM/YYYY'), 930.80, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_09032026', TO_DATE('09/03/2026', 'DD/MM/YYYY'), 1201.56, 'Le Terrier');
INSERT INTO ca VALUES('SAV_09032026', TO_DATE('09/03/2026', 'DD/MM/YYYY'), 1663.42, 'La Savane');
INSERT INTO ca VALUES('OAS_09032026', TO_DATE('09/03/2026', 'DD/MM/YYYY'), 1759.88, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_10032026', TO_DATE('10/03/2026', 'DD/MM/YYYY'), 932.68, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_10032026', TO_DATE('10/03/2026', 'DD/MM/YYYY'), 1387.79, 'Le Terrier');
INSERT INTO ca VALUES('SAV_10032026', TO_DATE('10/03/2026', 'DD/MM/YYYY'), 1526.86, 'La Savane');
INSERT INTO ca VALUES('OAS_10032026', TO_DATE('10/03/2026', 'DD/MM/YYYY'), 1723.09, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_11032026', TO_DATE('11/03/2026', 'DD/MM/YYYY'), 821.41, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_11032026', TO_DATE('11/03/2026', 'DD/MM/YYYY'), 1310.64, 'Le Terrier');
INSERT INTO ca VALUES('SAV_11032026', TO_DATE('11/03/2026', 'DD/MM/YYYY'), 1554.47, 'La Savane');
INSERT INTO ca VALUES('OAS_11032026', TO_DATE('11/03/2026', 'DD/MM/YYYY'), 1820.97, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_12032026', TO_DATE('12/03/2026', 'DD/MM/YYYY'), 943.52, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_12032026', TO_DATE('12/03/2026', 'DD/MM/YYYY'), 1240.72, 'Le Terrier');
INSERT INTO ca VALUES('SAV_12032026', TO_DATE('12/03/2026', 'DD/MM/YYYY'), 1626.85, 'La Savane');
INSERT INTO ca VALUES('OAS_12032026', TO_DATE('12/03/2026', 'DD/MM/YYYY'), 1752.80, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_13032026', TO_DATE('13/03/2026', 'DD/MM/YYYY'), 897.71, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_13032026', TO_DATE('13/03/2026', 'DD/MM/YYYY'), 1381.07, 'Le Terrier');
INSERT INTO ca VALUES('SAV_13032026', TO_DATE('13/03/2026', 'DD/MM/YYYY'), 1669.22, 'La Savane');
INSERT INTO ca VALUES('OAS_13032026', TO_DATE('13/03/2026', 'DD/MM/YYYY'), 1718.46, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_14032026', TO_DATE('14/03/2026', 'DD/MM/YYYY'), 1387.77, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_14032026', TO_DATE('14/03/2026', 'DD/MM/YYYY'), 2014.27, 'Le Terrier');
INSERT INTO ca VALUES('SAV_14032026', TO_DATE('14/03/2026', 'DD/MM/YYYY'), 2420.57, 'La Savane');
INSERT INTO ca VALUES('OAS_14032026', TO_DATE('14/03/2026', 'DD/MM/YYYY'), 2943.38, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_15032026', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 1421.94, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_15032026', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 2011.91, 'Le Terrier');
INSERT INTO ca VALUES('SAV_15032026', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 2538.60, 'La Savane');
INSERT INTO ca VALUES('OAS_15032026', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 2908.27, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_16032026', TO_DATE('16/03/2026', 'DD/MM/YYYY'), 885.54, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_16032026', TO_DATE('16/03/2026', 'DD/MM/YYYY'), 1201.93, 'Le Terrier');
INSERT INTO ca VALUES('SAV_16032026', TO_DATE('16/03/2026', 'DD/MM/YYYY'), 1515.05, 'La Savane');
INSERT INTO ca VALUES('OAS_16032026', TO_DATE('16/03/2026', 'DD/MM/YYYY'), 1876.62, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_17032026', TO_DATE('17/03/2026', 'DD/MM/YYYY'), 980.79, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_17032026', TO_DATE('17/03/2026', 'DD/MM/YYYY'), 1309.12, 'Le Terrier');
INSERT INTO ca VALUES('SAV_17032026', TO_DATE('17/03/2026', 'DD/MM/YYYY'), 1666.92, 'La Savane');
INSERT INTO ca VALUES('OAS_17032026', TO_DATE('17/03/2026', 'DD/MM/YYYY'), 1816.50, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_18032026', TO_DATE('18/03/2026', 'DD/MM/YYYY'), 829.62, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_18032026', TO_DATE('18/03/2026', 'DD/MM/YYYY'), 1225.49, 'Le Terrier');
INSERT INTO ca VALUES('SAV_18032026', TO_DATE('18/03/2026', 'DD/MM/YYYY'), 1561.65, 'La Savane');
INSERT INTO ca VALUES('OAS_18032026', TO_DATE('18/03/2026', 'DD/MM/YYYY'), 1879.80, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_19032026', TO_DATE('19/03/2026', 'DD/MM/YYYY'), 959.22, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_19032026', TO_DATE('19/03/2026', 'DD/MM/YYYY'), 1372.14, 'Le Terrier');
INSERT INTO ca VALUES('SAV_19032026', TO_DATE('19/03/2026', 'DD/MM/YYYY'), 1679.78, 'La Savane');
INSERT INTO ca VALUES('OAS_19032026', TO_DATE('19/03/2026', 'DD/MM/YYYY'), 1742.02, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_20032026', TO_DATE('20/03/2026', 'DD/MM/YYYY'), 849.91, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_20032026', TO_DATE('20/03/2026', 'DD/MM/YYYY'), 1220.56, 'Le Terrier');
INSERT INTO ca VALUES('SAV_20032026', TO_DATE('20/03/2026', 'DD/MM/YYYY'), 1656.02, 'La Savane');
INSERT INTO ca VALUES('OAS_20032026', TO_DATE('20/03/2026', 'DD/MM/YYYY'), 1876.83, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_21032026', TO_DATE('21/03/2026', 'DD/MM/YYYY'), 1385.02, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_21032026', TO_DATE('21/03/2026', 'DD/MM/YYYY'), 2069.31, 'Le Terrier');
INSERT INTO ca VALUES('SAV_21032026', TO_DATE('21/03/2026', 'DD/MM/YYYY'), 2444.73, 'La Savane');
INSERT INTO ca VALUES('OAS_21032026', TO_DATE('21/03/2026', 'DD/MM/YYYY'), 2968.78, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_22032026', TO_DATE('22/03/2026', 'DD/MM/YYYY'), 1458.34, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_22032026', TO_DATE('22/03/2026', 'DD/MM/YYYY'), 2126.19, 'Le Terrier');
INSERT INTO ca VALUES('SAV_22032026', TO_DATE('22/03/2026', 'DD/MM/YYYY'), 2549.72, 'La Savane');
INSERT INTO ca VALUES('OAS_22032026', TO_DATE('22/03/2026', 'DD/MM/YYYY'), 2961.03, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_23032026', TO_DATE('23/03/2026', 'DD/MM/YYYY'), 804.96, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_23032026', TO_DATE('23/03/2026', 'DD/MM/YYYY'), 1347.31, 'Le Terrier');
INSERT INTO ca VALUES('SAV_23032026', TO_DATE('23/03/2026', 'DD/MM/YYYY'), 1566.44, 'La Savane');
INSERT INTO ca VALUES('OAS_23032026', TO_DATE('23/03/2026', 'DD/MM/YYYY'), 1886.16, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_24032026', TO_DATE('24/03/2026', 'DD/MM/YYYY'), 960.45, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_24032026', TO_DATE('24/03/2026', 'DD/MM/YYYY'), 1372.81, 'Le Terrier');
INSERT INTO ca VALUES('SAV_24032026', TO_DATE('24/03/2026', 'DD/MM/YYYY'), 1662.15, 'La Savane');
INSERT INTO ca VALUES('OAS_24032026', TO_DATE('24/03/2026', 'DD/MM/YYYY'), 1753.36, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_25032026', TO_DATE('25/03/2026', 'DD/MM/YYYY'), 957.47, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_25032026', TO_DATE('25/03/2026', 'DD/MM/YYYY'), 1221.62, 'Le Terrier');
INSERT INTO ca VALUES('SAV_25032026', TO_DATE('25/03/2026', 'DD/MM/YYYY'), 1674.43, 'La Savane');
INSERT INTO ca VALUES('OAS_25032026', TO_DATE('25/03/2026', 'DD/MM/YYYY'), 1871.72, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_26032026', TO_DATE('26/03/2026', 'DD/MM/YYYY'), 844.49, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_26032026', TO_DATE('26/03/2026', 'DD/MM/YYYY'), 1363.32, 'Le Terrier');
INSERT INTO ca VALUES('SAV_26032026', TO_DATE('26/03/2026', 'DD/MM/YYYY'), 1592.06, 'La Savane');
INSERT INTO ca VALUES('OAS_26032026', TO_DATE('26/03/2026', 'DD/MM/YYYY'), 1761.04, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_27032026', TO_DATE('27/03/2026', 'DD/MM/YYYY'), 959.07, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_27032026', TO_DATE('27/03/2026', 'DD/MM/YYYY'), 1245.52, 'Le Terrier');
INSERT INTO ca VALUES('SAV_27032026', TO_DATE('27/03/2026', 'DD/MM/YYYY'), 1504.73, 'La Savane');
INSERT INTO ca VALUES('OAS_27032026', TO_DATE('27/03/2026', 'DD/MM/YYYY'), 1738.63, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_28032026', TO_DATE('28/03/2026', 'DD/MM/YYYY'), 1372.52, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_28032026', TO_DATE('28/03/2026', 'DD/MM/YYYY'), 2108.30, 'Le Terrier');
INSERT INTO ca VALUES('SAV_28032026', TO_DATE('28/03/2026', 'DD/MM/YYYY'), 2574.70, 'La Savane');
INSERT INTO ca VALUES('OAS_28032026', TO_DATE('28/03/2026', 'DD/MM/YYYY'), 2864.66, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_29032026', TO_DATE('29/03/2026', 'DD/MM/YYYY'), 1422.64, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_29032026', TO_DATE('29/03/2026', 'DD/MM/YYYY'), 2033.95, 'Le Terrier');
INSERT INTO ca VALUES('SAV_29032026', TO_DATE('29/03/2026', 'DD/MM/YYYY'), 2576.98, 'La Savane');
INSERT INTO ca VALUES('OAS_29032026', TO_DATE('29/03/2026', 'DD/MM/YYYY'), 2905.79, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_30032026', TO_DATE('30/03/2026', 'DD/MM/YYYY'), 987.85, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_30032026', TO_DATE('30/03/2026', 'DD/MM/YYYY'), 1223.07, 'Le Terrier');
INSERT INTO ca VALUES('SAV_30032026', TO_DATE('30/03/2026', 'DD/MM/YYYY'), 1694.08, 'La Savane');
INSERT INTO ca VALUES('OAS_30032026', TO_DATE('30/03/2026', 'DD/MM/YYYY'), 1735.71, 'L''Oasis');
INSERT INTO ca VALUES('BDZ_31032026', TO_DATE('31/03/2026', 'DD/MM/YYYY'), 992.51, 'La Boutique du Zoo');
INSERT INTO ca VALUES('TER_31032026', TO_DATE('31/03/2026', 'DD/MM/YYYY'), 1253.09, 'Le Terrier');
INSERT INTO ca VALUES('SAV_31032026', TO_DATE('31/03/2026', 'DD/MM/YYYY'), 1521.68, 'La Savane');
INSERT INTO ca VALUES('OAS_31032026', TO_DATE('31/03/2026', 'DD/MM/YYYY'), 1786.91, 'L''Oasis');

INSERT INTO contrat VALUES('CON0001', 'Soigneur Chef', TO_DATE('15/06/2012', 'DD/MM/YYYY'), 2200.00, 'PER0051');
INSERT INTO contrat VALUES('CON0002', 'Soigneur Chef', TO_DATE('05/09/2013', 'DD/MM/YYYY'), 2200.00, 'PER0053');
INSERT INTO contrat VALUES('CON0003', 'Soigneur Chef', TO_DATE('10/03/2014', 'DD/MM/YYYY'), 2200.00, 'PER0052');
INSERT INTO contrat VALUES('CON0004', 'Soigneur Chef', TO_DATE('20/01/2015', 'DD/MM/YYYY'), 2200.00, 'PER0054');
INSERT INTO contrat VALUES('CON0005', 'Dirigeant', TO_DATE('01/03/2015', 'DD/MM/YYYY'), 4500.00, 'PER0060');
INSERT INTO contrat VALUES('CON0006', 'Comptable', TO_DATE('01/06/2015', 'DD/MM/YYYY'), 2400.00, 'PER0041');
INSERT INTO contrat VALUES('CON0007', 'Gestionnaire', TO_DATE('01/03/2016', 'DD/MM/YYYY'), 2800.00, 'PER0046');
INSERT INTO contrat VALUES('CON0008', 'Veterinaire', TO_DATE('01/06/2016', 'DD/MM/YYYY'), 3500.00, 'PER0015');
INSERT INTO contrat VALUES('CON0009', 'Soigneur', TO_DATE('15/09/2016', 'DD/MM/YYYY'), 1950.00, 'PER0006');
INSERT INTO contrat VALUES('CON0010', 'Comptable', TO_DATE('15/04/2017', 'DD/MM/YYYY'), 2400.00, 'PER0044');
INSERT INTO contrat VALUES('CON0011', 'Technique', TO_DATE('01/05/2017', 'DD/MM/YYYY'), 1850.00, 'PER0028');
INSERT INTO contrat VALUES('CON0012', 'Soigneur', TO_DATE('10/10/2017', 'DD/MM/YYYY'), 1950.00, 'PER0004');
INSERT INTO contrat VALUES('CON0013', 'Gestionnaire', TO_DATE('10/11/2017', 'DD/MM/YYYY'), 2800.00, 'PER0049');
INSERT INTO contrat VALUES('CON0014', 'Veterinaire', TO_DATE('10/11/2017', 'DD/MM/YYYY'), 3500.00, 'PER0018');
INSERT INTO contrat VALUES('CON0015', 'Entretien', TO_DATE('15/02/2018', 'DD/MM/YYYY'), 1700.00, 'PER0027');
INSERT INTO contrat VALUES('CON0016', 'Soigneur', TO_DATE('15/03/2018', 'DD/MM/YYYY'), 1950.00, 'PER0002');
INSERT INTO contrat VALUES('CON0017', 'Entretien', TO_DATE('01/04/2018', 'DD/MM/YYYY'), 1700.00, 'PER0020');
INSERT INTO contrat VALUES('CON0018', 'Comptable', TO_DATE('01/06/2018', 'DD/MM/YYYY'), 2600.00, 'PER0041');
INSERT INTO contrat VALUES('CON0019', 'Technique', TO_DATE('15/06/2018', 'DD/MM/YYYY'), 1850.00, 'PER0031');
INSERT INTO contrat VALUES('CON0020', 'Soigneur', TO_DATE('01/07/2018', 'DD/MM/YYYY'), 1950.00, 'PER0009');
INSERT INTO contrat VALUES('CON0021', 'Soigneur Chef', TO_DATE('01/09/2018', 'DD/MM/YYYY'), 3100.00, 'PER0051');
INSERT INTO contrat VALUES('CON0022', 'Boutique', TO_DATE('01/09/2018', 'DD/MM/YYYY'), 1650.00, 'PER0036');
INSERT INTO contrat VALUES('CON0023', 'Veterinaire', TO_DATE('15/09/2018', 'DD/MM/YYYY'), 3500.00, 'PER0016');
INSERT INTO contrat VALUES('CON0024', 'Gestionnaire', TO_DATE('20/09/2018', 'DD/MM/YYYY'), 2800.00, 'PER0047');
INSERT INTO contrat VALUES('CON0025', 'Soigneur', TO_DATE('01/01/2019', 'DD/MM/YYYY'), 1950.00, 'PER0012');
INSERT INTO contrat VALUES('CON0026', 'Entretien', TO_DATE('01/03/2019', 'DD/MM/YYYY'), 1700.00, 'PER0024');
INSERT INTO contrat VALUES('CON0027', 'Soigneur', TO_DATE('15/03/2019', 'DD/MM/YYYY'), 2000.00, 'PER0002');
INSERT INTO contrat VALUES('CON0028', 'Boutique', TO_DATE('15/03/2019', 'DD/MM/YYYY'), 1650.00, 'PER0039');
INSERT INTO contrat VALUES('CON0029', 'Soigneur', TO_DATE('01/04/2019', 'DD/MM/YYYY'), 1950.00, 'PER0007');
INSERT INTO contrat VALUES('CON0030', 'Boutique', TO_DATE('01/04/2019', 'DD/MM/YYYY'), 1650.00, 'PER0034');
INSERT INTO contrat VALUES('CON0031', 'Technique', TO_DATE('10/04/2019', 'DD/MM/YYYY'), 1850.00, 'PER0033');
INSERT INTO contrat VALUES('CON0032', 'Veterinaire', TO_DATE('01/06/2019', 'DD/MM/YYYY'), 3800.00, 'PER0015');
INSERT INTO contrat VALUES('CON0033', 'Soigneur Chef', TO_DATE('01/06/2019', 'DD/MM/YYYY'), 3100.00, 'PER0053');
INSERT INTO contrat VALUES('CON0034', 'Entretien', TO_DATE('15/06/2019', 'DD/MM/YYYY'), 1700.00, 'PER0021');
INSERT INTO contrat VALUES('CON0035', 'Soigneur', TO_DATE('01/09/2019', 'DD/MM/YYYY'), 1950.00, 'PER0001');
INSERT INTO contrat VALUES('CON0036', 'Technique', TO_DATE('10/09/2019', 'DD/MM/YYYY'), 1850.00, 'PER0029');
INSERT INTO contrat VALUES('CON0037', 'Comptable', TO_DATE('10/09/2019', 'DD/MM/YYYY'), 2400.00, 'PER0042');
INSERT INTO contrat VALUES('CON0038', 'Soigneur', TO_DATE('10/10/2019', 'DD/MM/YYYY'), 2050.00, 'PER0004');
INSERT INTO contrat VALUES('CON0039', 'Comptable', TO_DATE('01/01/2020', 'DD/MM/YYYY'), 2400.00, 'PER0043');
INSERT INTO contrat VALUES('CON0040', 'Soigneur Chef', TO_DATE('01/02/2020', 'DD/MM/YYYY'), 3100.00, 'PER0052');
INSERT INTO contrat VALUES('CON0041', 'Veterinaire', TO_DATE('01/03/2020', 'DD/MM/YYYY'), 3500.00, 'PER0017');
INSERT INTO contrat VALUES('CON0042', 'Comptable', TO_DATE('15/04/2020', 'DD/MM/YYYY'), 2700.00, 'PER0044');
INSERT INTO contrat VALUES('CON0043', 'Gestionnaire', TO_DATE('01/05/2020', 'DD/MM/YYYY'), 2800.00, 'PER0048');
INSERT INTO contrat VALUES('CON0044', 'Technique', TO_DATE('01/05/2020', 'DD/MM/YYYY'), 2000.00, 'PER0028');
INSERT INTO contrat VALUES('CON0045', 'Soigneur', TO_DATE('01/06/2020', 'DD/MM/YYYY'), 1950.00, 'PER0003');
INSERT INTO contrat VALUES('CON0046', 'Soigneur', TO_DATE('01/07/2020', 'DD/MM/YYYY'), 2100.00, 'PER0009');
INSERT INTO contrat VALUES('CON0047', 'Soigneur Chef', TO_DATE('01/07/2020', 'DD/MM/YYYY'), 3100.00, 'PER0055');
INSERT INTO contrat VALUES('CON0048', 'Boutique', TO_DATE('15/07/2020', 'DD/MM/YYYY'), 1650.00, 'PER0035');
INSERT INTO contrat VALUES('CON0049', 'Soigneur', TO_DATE('01/09/2020', 'DD/MM/YYYY'), 2050.00, 'PER0001');
INSERT INTO contrat VALUES('CON0050', 'Soigneur', TO_DATE('01/09/2020', 'DD/MM/YYYY'), 1950.00, 'PER0013');
INSERT INTO contrat VALUES('CON0051', 'Entretien', TO_DATE('01/09/2020', 'DD/MM/YYYY'), 1700.00, 'PER0022');
INSERT INTO contrat VALUES('CON0052', 'Boutique', TO_DATE('01/09/2020', 'DD/MM/YYYY'), 1700.00, 'PER0036');
INSERT INTO contrat VALUES('CON0053', 'Soigneur', TO_DATE('15/09/2020', 'DD/MM/YYYY'), 2150.00, 'PER0006');
INSERT INTO contrat VALUES('CON0054', 'Entretien', TO_DATE('01/10/2020', 'DD/MM/YYYY'), 1700.00, 'PER0026');
INSERT INTO contrat VALUES('CON0055', 'Boutique', TO_DATE('01/10/2020', 'DD/MM/YYYY'), 1650.00, 'PER0040');
INSERT INTO contrat VALUES('CON0056', 'Technique', TO_DATE('01/11/2020', 'DD/MM/YYYY'), 1850.00, 'PER0032');
INSERT INTO contrat VALUES('CON0057', 'Veterinaire', TO_DATE('10/11/2020', 'DD/MM/YYYY'), 3900.00, 'PER0018');
INSERT INTO contrat VALUES('CON0058', 'Gestionnaire', TO_DATE('10/11/2020', 'DD/MM/YYYY'), 3100.00, 'PER0049');
INSERT INTO contrat VALUES('CON0059', 'Soigneur', TO_DATE('20/11/2020', 'DD/MM/YYYY'), 1950.00, 'PER0008');
INSERT INTO contrat VALUES('CON0060', 'Entretien', TO_DATE('10/01/2021', 'DD/MM/YYYY'), 1700.00, 'PER0023');
INSERT INTO contrat VALUES('CON0061', 'Boutique', TO_DATE('10/01/2021', 'DD/MM/YYYY'), 1650.00, 'PER0037');
INSERT INTO contrat VALUES('CON0062', 'Soigneur', TO_DATE('01/02/2021', 'DD/MM/YYYY'), 1950.00, 'PER0005');
INSERT INTO contrat VALUES('CON0063', 'Technique', TO_DATE('01/02/2021', 'DD/MM/YYYY'), 1850.00, 'PER0030');
INSERT INTO contrat VALUES('CON0064', 'Entretien', TO_DATE('15/02/2021', 'DD/MM/YYYY'), 1820.00, 'PER0027');
INSERT INTO contrat VALUES('CON0065', 'Soigneur', TO_DATE('01/03/2021', 'DD/MM/YYYY'), 1950.00, 'PER0011');
INSERT INTO contrat VALUES('CON0066', 'Soigneur', TO_DATE('15/03/2021', 'DD/MM/YYYY'), 2100.00, 'PER0002');
INSERT INTO contrat VALUES('CON0067', 'Entretien', TO_DATE('01/04/2021', 'DD/MM/YYYY'), 1800.00, 'PER0020');
INSERT INTO contrat VALUES('CON0068', 'Soigneur Chef', TO_DATE('01/04/2021', 'DD/MM/YYYY'), 3100.00, 'PER0054');
INSERT INTO contrat VALUES('CON0069', 'Soigneur', TO_DATE('01/04/2021', 'DD/MM/YYYY'), 2050.00, 'PER0007');
INSERT INTO contrat VALUES('CON0070', 'Boutique', TO_DATE('01/04/2021', 'DD/MM/YYYY'), 1750.00, 'PER0034');
INSERT INTO contrat VALUES('CON0071', 'Comptable', TO_DATE('01/08/2021', 'DD/MM/YYYY'), 2400.00, 'PER0045');
INSERT INTO contrat VALUES('CON0072', 'Veterinaire', TO_DATE('15/09/2021', 'DD/MM/YYYY'), 3700.00, 'PER0016');
INSERT INTO contrat VALUES('CON0073', 'Gestionnaire', TO_DATE('20/09/2021', 'DD/MM/YYYY'), 3000.00, 'PER0047');
INSERT INTO contrat VALUES('CON0074', 'Soigneur', TO_DATE('15/01/2022', 'DD/MM/YYYY'), 1950.00, 'PER0010');
INSERT INTO contrat VALUES('CON0075', 'Entretien', TO_DATE('01/03/2022', 'DD/MM/YYYY'), 1850.00, 'PER0024');
INSERT INTO contrat VALUES('CON0076', 'Boutique', TO_DATE('15/03/2022', 'DD/MM/YYYY'), 1780.00, 'PER0039');
INSERT INTO contrat VALUES('CON0077', 'Technique', TO_DATE('10/04/2022', 'DD/MM/YYYY'), 2000.00, 'PER0033');
INSERT INTO contrat VALUES('CON0078', 'Soigneur', TO_DATE('15/04/2022', 'DD/MM/YYYY'), 1950.00, 'PER0014');
INSERT INTO contrat VALUES('CON0079', 'Comptable', TO_DATE('01/06/2022', 'DD/MM/YYYY'), 2800.00, 'PER0041');
INSERT INTO contrat VALUES('CON0080', 'Boutique', TO_DATE('01/06/2022', 'DD/MM/YYYY'), 1650.00, 'PER0038');
INSERT INTO contrat VALUES('CON0081', 'Veterinaire', TO_DATE('01/07/2022', 'DD/MM/YYYY'), 3500.00, 'PER0019');
INSERT INTO contrat VALUES('CON0082', 'Entretien', TO_DATE('20/07/2022', 'DD/MM/YYYY'), 1700.00, 'PER0025');
INSERT INTO contrat VALUES('CON0083', 'Entretien', TO_DATE('01/09/2022', 'DD/MM/YYYY'), 1780.00, 'PER0022');
INSERT INTO contrat VALUES('CON0084', 'Boutique', TO_DATE('01/09/2022', 'DD/MM/YYYY'), 1800.00, 'PER0036');
INSERT INTO contrat VALUES('CON0085', 'Comptable', TO_DATE('01/01/2023', 'DD/MM/YYYY'), 2550.00, 'PER0043');
INSERT INTO contrat VALUES('CON0086', 'Technique', TO_DATE('01/02/2023', 'DD/MM/YYYY'), 1950.00, 'PER0030');
INSERT INTO contrat VALUES('CON0087', 'Gestionnaire', TO_DATE('01/03/2023', 'DD/MM/YYYY'), 3200.00, 'PER0046');
INSERT INTO contrat VALUES('CON0088', 'Soigneur', TO_DATE('01/03/2023', 'DD/MM/YYYY'), 2050.00, 'PER0011');
INSERT INTO contrat VALUES('CON0089', 'Soigneur Chef', TO_DATE('01/04/2023', 'DD/MM/YYYY'), 3100.00, 'PER0056');
INSERT INTO contrat VALUES('CON0090', 'Soigneur Chef', TO_DATE('01/04/2023', 'DD/MM/YYYY'), 3100.00, 'PER0057');
INSERT INTO contrat VALUES('CON0091', 'Soigneur Chef', TO_DATE('01/04/2023', 'DD/MM/YYYY'), 3100.00, 'PER0058');
INSERT INTO contrat VALUES('CON0092', 'Soigneur Chef', TO_DATE('01/04/2023', 'DD/MM/YYYY'), 3100.00, 'PER0059');
INSERT INTO contrat VALUES('CON0093', 'Soigneur Chef', TO_DATE('01/04/2023', 'DD/MM/YYYY'), 3100.00, 'PER0061');
INSERT INTO contrat VALUES('CON0094', 'Soigneur', TO_DATE('01/05/2023', 'DD/MM/YYYY'), 1950.00, 'PER0062');
INSERT INTO contrat VALUES('CON0095', 'Soigneur', TO_DATE('01/05/2023', 'DD/MM/YYYY'), 1950.00, 'PER0063');
INSERT INTO contrat VALUES('CON0096', 'Soigneur', TO_DATE('01/05/2023', 'DD/MM/YYYY'), 1950.00, 'PER0064');
INSERT INTO contrat VALUES('CON0097', 'Soigneur', TO_DATE('01/05/2023', 'DD/MM/YYYY'), 1950.00, 'PER0065');
INSERT INTO contrat VALUES('CON0098', 'Soigneur', TO_DATE('01/05/2023', 'DD/MM/YYYY'), 1950.00, 'PER0066');
INSERT INTO contrat VALUES('CON0099', 'Soigneur', TO_DATE('01/05/2023', 'DD/MM/YYYY'), 1950.00, 'PER0067');
INSERT INTO contrat VALUES('CON0100', 'Soigneur', TO_DATE('01/05/2023', 'DD/MM/YYYY'), 1950.00, 'PER0068');
INSERT INTO contrat VALUES('CON0101', 'Soigneur', TO_DATE('01/05/2023', 'DD/MM/YYYY'), 1950.00, 'PER0069');
INSERT INTO contrat VALUES('CON0102', 'Soigneur', TO_DATE('01/05/2023', 'DD/MM/YYYY'), 1950.00, 'PER0070');
INSERT INTO contrat VALUES('CON0103', 'Soigneur', TO_DATE('01/05/2023', 'DD/MM/YYYY'), 1950.00, 'PER0071');
INSERT INTO contrat VALUES('CON0104', 'Entretien', TO_DATE('01/06/2023', 'DD/MM/YYYY'), 1700.00, 'PER0072');
INSERT INTO contrat VALUES('CON0105', 'Entretien', TO_DATE('01/06/2023', 'DD/MM/YYYY'), 1700.00, 'PER0073');
INSERT INTO contrat VALUES('CON0106', 'Gestionnaire', TO_DATE('01/06/2023', 'DD/MM/YYYY'), 2800.00, 'PER0050');
INSERT INTO contrat VALUES('CON0107', 'Comptable', TO_DATE('01/07/2023', 'DD/MM/YYYY'), 2400.00, 'PER0042');
INSERT INTO contrat VALUES('CON0108', 'Technique', TO_DATE('01/07/2023', 'DD/MM/YYYY'), 1850.00, 'PER0029');
INSERT INTO contrat VALUES('CON0109', 'Technique', TO_DATE('01/07/2023', 'DD/MM/YYYY'), 1850.00, 'PER0031');
INSERT INTO contrat VALUES('CON0110', 'Boutique', TO_DATE('01/08/2023', 'DD/MM/YYYY'), 1650.00, 'PER0040');

INSERT INTO contribue VALUES(982091234567801, 'PAR0001', 'PHOTO', 'bronze', TO_DATE('12/03/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(982091234567801, 'PAR0015', 'VISITE', 'or', TO_DATE('05/06/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(756034891205643, 'PAR0001', 'FOND_ECRAN', 'argent', TO_DATE('18/04/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(756034891205643, 'PAR0002', 'ADOPTION', 'or', TO_DATE('30/09/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(643120987654321, 'PAR0022', 'PHOTO', 'bronze', TO_DATE('01/07/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(985112345678901, 'PAR0003', 'VISITE_VIP', 'or', TO_DATE('14/02/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(985112345678901, 'PAR0030', 'RENCONTRE', 'or', TO_DATE('20/05/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(871093456712840, 'PAR0012', 'PHOTO', 'bronze', TO_DATE('09/08/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(871093456712840, 'PAR0003', 'WEBCAM', 'argent', TO_DATE('15/10/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(534078901234567, 'PAR0004', 'PHOTO', 'bronze', TO_DATE('23/03/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(912045678901234, 'PAR0019', 'FOND_ECRAN', 'argent', TO_DATE('25/03/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(912045678901234, 'PAR0044', 'WEBCAM', 'argent', TO_DATE('11/09/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(678901234509871, 'PAR0005', 'PHOTO', 'bronze', TO_DATE('07/05/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(789012345678123, 'PAR0007', 'PHOTO', 'bronze', TO_DATE('03/01/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(456789012345690, 'PAR0025', 'VISITE', 'or', TO_DATE('17/06/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(456789012345690, 'PAR0038', 'RAPPORT', 'or', TO_DATE('28/10/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(123456789012345, 'PAR0007', 'FOND_ECRAN', 'argent', TO_DATE('14/04/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(123456789012345, 'PAR0006', 'WEBCAM', 'argent', TO_DATE('19/11/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(901234567890124, 'PAR0016', 'PHOTO', 'bronze', TO_DATE('07/02/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(234567890123456, 'PAR0031', 'FOND_ECRAN', 'argent', TO_DATE('22/07/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(234567890123456, 'PAR0016', 'WEBCAM', 'argent', TO_DATE('03/11/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(567890123456781, 'PAR0008', 'PHOTO', 'bronze', TO_DATE('14/04/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(345678901234568, 'PAR0033', 'PHOTO', 'bronze', TO_DATE('02/03/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(678901234567893, 'PAR0033', 'FOND_ECRAN', 'argent', TO_DATE('18/07/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(912345678901234, 'PAR0034', 'PHOTO', 'bronze', TO_DATE('25/05/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(789123456789013, 'PAR0042', 'PHOTO', 'bronze', TO_DATE('14/04/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(123789456012345, 'PAR0042', 'FOND_ECRAN', 'argent', TO_DATE('19/09/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(567012389456781, 'PAR0009', 'PHOTO', 'bronze', TO_DATE('02/06/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(234890567123456, 'PAR0005', 'WEBCAM', 'argent', TO_DATE('30/08/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(234890567123456, 'PAR0020', 'RENCONTRE', 'or', TO_DATE('15/11/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(678234890567891, 'PAR0010', 'PHOTO', 'bronze', TO_DATE('27/03/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(456912678234568, 'PAR0009', 'VISITE_VIP', 'or', TO_DATE('02/03/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(456912678234568, 'PAR0033', 'RAPPORT', 'or', TO_DATE('14/08/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(789456012678902, 'PAR0033', 'PHOTO', 'bronze', TO_DATE('19/05/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(789456012678902, 'PAR0047', 'FOND_ECRAN', 'argent', TO_DATE('06/09/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(123890345912346, 'PAR0009', 'PHOTO', 'bronze', TO_DATE('27/04/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(123890345912346, 'PAR0011', 'VISITE', 'or', TO_DATE('13/10/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(567123789345679, 'PAR0011', 'RAPPORT', 'or', TO_DATE('24/01/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(567123789345679, 'PAR0026', 'VISITE', 'or', TO_DATE('08/07/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(890567234123457, 'PAR0037', 'PHOTO', 'bronze', TO_DATE('13/04/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(890567234123457, 'PAR0011', 'WEBCAM', 'argent', TO_DATE('22/10/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(234012678567892, 'PAR0013', 'PHOTO', 'bronze', TO_DATE('09/06/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(678456012901235, 'PAR0004', 'WEBCAM', 'argent', TO_DATE('27/02/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(678456012901235, 'PAR0049', 'ADOPTION', 'or', TO_DATE('10/10/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(912890456234568, 'PAR0004', 'PHOTO', 'bronze', TO_DATE('05/06/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(456234890678902, 'PAR0014', 'FOND_ECRAN', 'argent', TO_DATE('18/08/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(789678123012346, 'PAR0032', 'PHOTO', 'bronze', TO_DATE('11/02/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(123012567456780, 'PAR0032', 'FOND_ECRAN', 'argent', TO_DATE('24/07/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(567456901789014, 'PAR0035', 'PHOTO', 'bronze', TO_DATE('15/09/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(890890234123458, 'PAR0014', 'PHOTO', 'bronze', TO_DATE('05/05/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(234234678567893, 'PAR0028', 'FOND_ECRAN', 'argent', TO_DATE('21/08/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(234234678567893, 'PAR0014', 'WEBCAM', 'argent', TO_DATE('09/11/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(678678012901236, 'PAR0015', 'PHOTO', 'bronze', TO_DATE('03/04/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(912012456234569, 'PAR0006', 'VISITE_VIP', 'or', TO_DATE('16/03/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(912012456234569, 'PAR0040', 'RAPPORT', 'or', TO_DATE('29/09/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(456456890678903, 'PAR0006', 'FOND_ECRAN', 'argent', TO_DATE('18/06/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(789789123012347, 'PAR0017', 'PHOTO', 'bronze', TO_DATE('01/10/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(123123456789012, 'PAR0040', 'PHOTO', 'bronze', TO_DATE('22/04/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(456456789123456, 'PAR0040', 'WEBCAM', 'argent', TO_DATE('07/10/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(789789012456789, 'PAR0017', 'FOND_ECRAN', 'argent', TO_DATE('11/03/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(123123789456123, 'PAR0049', 'PHOTO', 'bronze', TO_DATE('28/07/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(456456012789456, 'PAR0049', 'WEBCAM', 'argent', TO_DATE('14/11/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(789789345012789, 'PAR0017', 'PHOTO', 'bronze', TO_DATE('11/01/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(789789345012789, 'PAR0032', 'WEBCAM', 'argent', TO_DATE('23/06/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(123123567234123, 'PAR0045', 'FOND_ECRAN', 'argent', TO_DATE('04/10/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(456456901678456, 'PAR0018', 'PHOTO', 'bronze', TO_DATE('16/03/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(123123567234123, 'PAR0002', 'ADOPTION', 'or', TO_DATE('18/02/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(456456890567456, 'PAR0013', 'PHOTO', 'bronze', TO_DATE('30/04/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(456456890567456, 'PAR0002', 'RAPPORT', 'or', TO_DATE('16/09/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(789789123890789, 'PAR0050', 'VISITE', 'or', TO_DATE('07/07/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(123123456567123, 'PAR0035', 'PHOTO', 'bronze', TO_DATE('08/03/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(456456789890456, 'PAR0035', 'FOND_ECRAN', 'argent', TO_DATE('25/07/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(789789012123789, 'PAR0021', 'FOND_ECRAN', 'argent', TO_DATE('15/03/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(123123345456123, 'PAR0036', 'PHOTO', 'bronze', TO_DATE('26/08/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(123123345456123, 'PAR0021', 'WEBCAM', 'argent', TO_DATE('05/12/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(456456678789456, 'PAR0010', 'VISITE_VIP', 'or', TO_DATE('09/02/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(456456678789456, 'PAR0043', 'RAPPORT', 'or', TO_DATE('14/08/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(789789901012789, 'PAR0027', 'PHOTO', 'bronze', TO_DATE('01/06/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(789789901012789, 'PAR0010', 'ADOPTION', 'or', TO_DATE('20/10/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(123123234345123, 'PAR0024', 'PHOTO', 'bronze', TO_DATE('08/04/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(456456567678456, 'PAR0018', 'ADOPTION', 'or', TO_DATE('22/03/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(456456567678456, 'PAR0034', 'VISITE', 'or', TO_DATE('17/09/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(789789890901789, 'PAR0023', 'WEBCAM', 'argent', TO_DATE('08/05/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(789789890901789, 'PAR0018', 'RAPPORT', 'or', TO_DATE('14/11/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(456456456567456, 'PAR0039', 'PHOTO', 'bronze', TO_DATE('13/01/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(789789789890789, 'PAR0046', 'FOND_ECRAN', 'argent', TO_DATE('25/07/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(456456456567456, 'PAR0039', 'WEBCAM', 'argent', TO_DATE('02/10/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(123123012123123, 'PAR0029', 'PHOTO', 'bronze', TO_DATE('07/04/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(456456345456456, 'PAR0029', 'FOND_ECRAN', 'argent', TO_DATE('21/09/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(789789678789789, 'PAR0024', 'VISITE_VIP', 'or', TO_DATE('06/04/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(789789678789789, 'PAR0048', 'RAPPORT', 'or', TO_DATE('19/10/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(123123901012123, 'PAR0024', 'PHOTO', 'bronze', TO_DATE('31/05/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(123123901012123, 'PAR0041', 'FOND_ECRAN', 'argent', TO_DATE('22/08/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(456456234345456, 'PAR0041', 'PHOTO', 'bronze', TO_DATE('17/02/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(789789567678789, 'PAR0041', 'FOND_ECRAN', 'argent', TO_DATE('08/08/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(123123890901123, 'PAR0043', 'PHOTO', 'bronze', TO_DATE('25/01/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(456456123234456, 'PAR0043', 'FOND_ECRAN', 'argent', TO_DATE('10/07/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(789789456789789, 'PAR0027', 'PHOTO', 'bronze', TO_DATE('13/06/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(123123789012123, 'PAR0027', 'FOND_ECRAN', 'argent', TO_DATE('20/09/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(789789345678789, 'PAR0008', 'ADOPTION', 'or', TO_DATE('28/01/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(789789345678789, 'PAR0050', 'VISITE', 'or', TO_DATE('12/06/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(123123678901123, 'PAR0008', 'WEBCAM', 'argent', TO_DATE('03/09/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(456456901234456, 'PAR0034', 'PHOTO', 'bronze', TO_DATE('21/11/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(789789234567789, 'PAR0016', 'FOND_ECRAN', 'argent', TO_DATE('20/02/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(123123567890123, 'PAR0044', 'PHOTO', 'bronze', TO_DATE('09/07/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(123123567890123, 'PAR0016', 'RENCONTRE', 'or', TO_DATE('18/11/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(456456890123456, 'PAR0045', 'PHOTO', 'bronze', TO_DATE('14/03/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(789789123456789, 'PAR0028', 'PHOTO', 'bronze', TO_DATE('04/03/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(123123456789456, 'PAR0028', 'FOND_ECRAN', 'argent', TO_DATE('16/07/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(456456789012789, 'PAR0020', 'VISITE_VIP', 'or', TO_DATE('17/03/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(456456789012789, 'PAR0048', 'RAPPORT', 'or', TO_DATE('04/11/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(789789012345123, 'PAR0020', 'PHOTO', 'bronze', TO_DATE('29/06/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(123123345678456, 'PAR0046', 'PHOTO', 'bronze', TO_DATE('10/04/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(456456678901789, 'PAR0046', 'WEBCAM', 'argent', TO_DATE('27/08/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(789789901234123, 'PAR0049', 'PHOTO', 'bronze', TO_DATE('21/02/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(123123234567789, 'PAR0049', 'FOND_ECRAN', 'argent', TO_DATE('07/08/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(456456567890123, 'PAR0023', 'PHOTO', 'bronze', TO_DATE('11/05/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(456456567890123, 'PAR0048', 'ADOPTION', 'or', TO_DATE('24/09/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(789789890123456, 'PAR0023', 'FOND_ECRAN', 'argent', TO_DATE('07/12/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(123123123456789, 'PAR0037', 'PHOTO', 'bronze', TO_DATE('18/04/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(456456456789012, 'PAR0037', 'FOND_ECRAN', 'argent', TO_DATE('02/09/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(789789789012345, 'PAR0046', 'PHOTO', 'bronze', TO_DATE('11/08/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(123123012345678, 'PAR0047', 'PHOTO', 'bronze', TO_DATE('05/06/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(789789678901234, 'PAR0047', 'FOND_ECRAN', 'argent', TO_DATE('19/09/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(123123901234567, 'PAR0036', 'PHOTO', 'bronze', TO_DATE('29/05/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(456456234567890, 'PAR0050', 'PHOTO', 'bronze', TO_DATE('16/10/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(789789567890123, 'PAR0046', 'WEBCAM', 'argent', TO_DATE('12/11/2023', 'DD/MM/YYYY'));
INSERT INTO contribue VALUES(123123890123456, 'PAR0050', 'FOND_ECRAN', 'argent', TO_DATE('03/12/2023', 'DD/MM/YYYY'));

INSERT INTO prodigue VALUES('SOI0001', 982091234567801, 'PER0001', TO_DATE('10/01/2024', 'DD/MM/YYYY'), 2.5);
INSERT INTO prodigue VALUES('SOI0003', 982091234567801, 'PER0001', TO_DATE('15/03/2024', 'DD/MM/YYYY'), 1.0);
INSERT INTO prodigue VALUES('SOI0010', 982091234567801, 'PER0015', TO_DATE('20/06/2024', 'DD/MM/YYYY'), 5.0);
INSERT INTO prodigue VALUES('SOI0002', 756034891205643, 'PER0002', TO_DATE('08/02/2024', 'DD/MM/YYYY'), 1.5);
INSERT INTO prodigue VALUES('SOI0015', 756034891205643, 'PER0002', TO_DATE('12/05/2024', 'DD/MM/YYYY'), NULL);
INSERT INTO prodigue VALUES('SOI0001', 643120987654321, 'PER0003', TO_DATE('05/01/2024', 'DD/MM/YYYY'), 3.0);
INSERT INTO prodigue VALUES('SOI0008', 643120987654321, 'PER0018', TO_DATE('18/02/2024', 'DD/MM/YYYY'), NULL);
INSERT INTO prodigue VALUES('SOI0012', 643120987654321, 'PER0018', TO_DATE('30/04/2024', 'DD/MM/YYYY'), NULL);
INSERT INTO prodigue VALUES('SOI0011', 643120987654321, 'PER0017', TO_DATE('14/07/2024', 'DD/MM/YYYY'), NULL);
INSERT INTO prodigue VALUES('SOI0001', 985112345678901, 'PER0001', TO_DATE('22/01/2024', 'DD/MM/YYYY'), 3.5);
INSERT INTO prodigue VALUES('SOI0007', 985112345678901, 'PER0015', TO_DATE('10/04/2024', 'DD/MM/YYYY'), NULL);
INSERT INTO prodigue VALUES('SOI0003', 912045678901234, 'PER0001', TO_DATE('14/02/2024', 'DD/MM/YYYY'), 0.5);
INSERT INTO prodigue VALUES('SOI0009', 912045678901234, 'PER0019', TO_DATE('25/05/2024', 'DD/MM/YYYY'), NULL);
INSERT INTO prodigue VALUES('SOI0013', 789012345678123, 'PER0002', TO_DATE('03/03/2024', 'DD/MM/YYYY'), 1.0);
INSERT INTO prodigue VALUES('SOI0001', 901234567890124, 'PER0004', TO_DATE('20/01/2024', 'DD/MM/YYYY'), 0.1);
INSERT INTO prodigue VALUES('SOI0015', 901234567890124, 'PER0004', TO_DATE('15/06/2024', 'DD/MM/YYYY'), NULL);
INSERT INTO prodigue VALUES('SOI0001', 789123456789013, 'PER0005', TO_DATE('06/01/2024', 'DD/MM/YYYY'), 0.2);
INSERT INTO prodigue VALUES('SOI0002', 789123456789013, 'PER0005', TO_DATE('28/03/2024', 'DD/MM/YYYY'), 0.1);
INSERT INTO prodigue VALUES('SOI0011', 789123456789013, 'PER0017', TO_DATE('17/06/2024', 'DD/MM/YYYY'), NULL);
INSERT INTO prodigue VALUES('SOI0003', 234890567123456, 'PER0006', TO_DATE('11/02/2024', 'DD/MM/YYYY'), 0.3);
INSERT INTO prodigue VALUES('SOI0001', 456912678234568, 'PER0007', TO_DATE('09/01/2024', 'DD/MM/YYYY'), 1.5);
INSERT INTO prodigue VALUES('SOI0002', 456912678234568, 'PER0007', TO_DATE('20/02/2024', 'DD/MM/YYYY'), 1.0);
INSERT INTO prodigue VALUES('SOI0005', 456912678234568, 'PER0016', TO_DATE('08/04/2024', 'DD/MM/YYYY'), NULL);
INSERT INTO prodigue VALUES('SOI0014', 456912678234568, 'PER0007', TO_DATE('30/06/2024', 'DD/MM/YYYY'), NULL);
INSERT INTO prodigue VALUES('SOI0013', 789456012678902, 'PER0008', TO_DATE('17/03/2024', 'DD/MM/YYYY'), 0.8);
INSERT INTO prodigue VALUES('SOI0001', 567123789345679, 'PER0009', TO_DATE('04/01/2024', 'DD/MM/YYYY'), 4.0);
INSERT INTO prodigue VALUES('SOI0007', 567123789345679, 'PER0015', TO_DATE('22/02/2024', 'DD/MM/YYYY'), NULL);
INSERT INTO prodigue VALUES('SOI0008', 567123789345679, 'PER0018', TO_DATE('15/04/2024', 'DD/MM/YYYY'), NULL);
INSERT INTO prodigue VALUES('SOI0012', 567123789345679, 'PER0018', TO_DATE('10/07/2024', 'DD/MM/YYYY'), NULL);
INSERT INTO prodigue VALUES('SOI0001', 678456012901235, 'PER0010', TO_DATE('16/01/2024', 'DD/MM/YYYY'), 2.0);
INSERT INTO prodigue VALUES('SOI0006', 678456012901235, 'PER0017', TO_DATE('05/04/2024', 'DD/MM/YYYY'), NULL);
INSERT INTO prodigue VALUES('SOI0015', 789678123012346, 'PER0007', TO_DATE('28/02/2024', 'DD/MM/YYYY'), NULL);
INSERT INTO prodigue VALUES('SOI0001', 890890234123458, 'PER0011', TO_DATE('07/01/2024', 'DD/MM/YYYY'), 5.0);
INSERT INTO prodigue VALUES('SOI0002', 890890234123458, 'PER0011', TO_DATE('14/03/2024', 'DD/MM/YYYY'), 3.0);
INSERT INTO prodigue VALUES('SOI0009', 890890234123458, 'PER0019', TO_DATE('22/05/2024', 'DD/MM/YYYY'), NULL);
INSERT INTO prodigue VALUES('SOI0001', 234234678567893, 'PER0012', TO_DATE('19/01/2024', 'DD/MM/YYYY'), 4.0);
INSERT INTO prodigue VALUES('SOI0011', 234234678567893, 'PER0017', TO_DATE('06/06/2024', 'DD/MM/YYYY'), NULL);
INSERT INTO prodigue VALUES('SOI0003', 123123456789012, 'PER0011', TO_DATE('25/02/2024', 'DD/MM/YYYY'), 2.0);
INSERT INTO prodigue VALUES('SOI0013', 123123456789012, 'PER0012', TO_DATE('18/05/2024', 'DD/MM/YYYY'), 1.5);
INSERT INTO prodigue VALUES('SOI0001', 123123567234123, 'PER0013', TO_DATE('03/01/2024', 'DD/MM/YYYY'), 10.0);
INSERT INTO prodigue VALUES('SOI0002', 123123567234123, 'PER0013', TO_DATE('28/02/2024', 'DD/MM/YYYY'), 8.0);
INSERT INTO prodigue VALUES('SOI0006', 123123567234123, 'PER0017', TO_DATE('15/04/2024', 'DD/MM/YYYY'), NULL);
INSERT INTO prodigue VALUES('SOI0008', 123123567234123, 'PER0018', TO_DATE('20/06/2024', 'DD/MM/YYYY'), NULL);
INSERT INTO prodigue VALUES('SOI0001', 456456890567456, 'PER0014', TO_DATE('21/01/2024', 'DD/MM/YYYY'), 9.0);
INSERT INTO prodigue VALUES('SOI0010', 456456890567456, 'PER0016', TO_DATE('12/04/2024', 'DD/MM/YYYY'), 6.0);
INSERT INTO prodigue VALUES('SOI0013', 789789012123789, 'PER0013', TO_DATE('09/02/2024', 'DD/MM/YYYY'), 0.5);
INSERT INTO prodigue VALUES('SOI0015', 789789012123789, 'PER0014', TO_DATE('30/05/2024', 'DD/MM/YYYY'), NULL);
INSERT INTO prodigue VALUES('SOI0003', 789789345012789, 'PER0013', TO_DATE('14/03/2024', 'DD/MM/YYYY'), 0.2);
INSERT INTO prodigue VALUES('SOI0001', 456456567678456, 'PER0062', TO_DATE('02/01/2024', 'DD/MM/YYYY'), 15.0);
INSERT INTO prodigue VALUES('SOI0002', 456456567678456, 'PER0062', TO_DATE('20/02/2024', 'DD/MM/YYYY'), 10.0);
INSERT INTO prodigue VALUES('SOI0007', 456456567678456, 'PER0015', TO_DATE('10/04/2024', 'DD/MM/YYYY'), NULL);
INSERT INTO prodigue VALUES('SOI0012', 456456567678456, 'PER0018', TO_DATE('25/06/2024', 'DD/MM/YYYY'), NULL);
INSERT INTO prodigue VALUES('SOI0001', 789789890901789, 'PER0063', TO_DATE('18/01/2024', 'DD/MM/YYYY'), 12.0);
INSERT INTO prodigue VALUES('SOI0009', 789789890901789, 'PER0019', TO_DATE('08/05/2024', 'DD/MM/YYYY'), NULL);
INSERT INTO prodigue VALUES('SOI0001', 456456678789456, 'PER0062', TO_DATE('11/01/2024', 'DD/MM/YYYY'), 5.0);
INSERT INTO prodigue VALUES('SOI0015', 456456678789456, 'PER0062', TO_DATE('19/04/2024', 'DD/MM/YYYY'), NULL);
INSERT INTO prodigue VALUES('SOI0013', 456456456567456, 'PER0063', TO_DATE('26/02/2024', 'DD/MM/YYYY'), 1.0);
INSERT INTO prodigue VALUES('SOI0003', 123123012123123, 'PER0063', TO_DATE('07/03/2024', 'DD/MM/YYYY'), 2.0);
INSERT INTO prodigue VALUES('SOI0010', 123123012123123, 'PER0016', TO_DATE('14/06/2024', 'DD/MM/YYYY'), 3.0);
INSERT INTO prodigue VALUES('SOI0001', 789789678789789, 'PER0064', TO_DATE('23/01/2024', 'DD/MM/YYYY'), 2.5);
INSERT INTO prodigue VALUES('SOI0003', 789789678789789, 'PER0064', TO_DATE('11/04/2024', 'DD/MM/YYYY'), 0.5);
INSERT INTO prodigue VALUES('SOI0013', 456456234345456, 'PER0065', TO_DATE('04/02/2024', 'DD/MM/YYYY'), 1.5);
INSERT INTO prodigue VALUES('SOI0002', 456456234345456, 'PER0065', TO_DATE('23/05/2024', 'DD/MM/YYYY'), 2.0);
INSERT INTO prodigue VALUES('SOI0015', 789789456789789, 'PER0064', TO_DATE('16/03/2024', 'DD/MM/YYYY'), NULL);
INSERT INTO prodigue VALUES('SOI0001', 789789345678789, 'PER0066', TO_DATE('13/01/2024', 'DD/MM/YYYY'), 8.0);
INSERT INTO prodigue VALUES('SOI0002', 789789345678789, 'PER0066', TO_DATE('01/03/2024', 'DD/MM/YYYY'), 5.0);
INSERT INTO prodigue VALUES('SOI0008', 789789345678789, 'PER0018', TO_DATE('24/05/2024', 'DD/MM/YYYY'), NULL);
INSERT INTO prodigue VALUES('SOI0011', 789789345678789, 'PER0017', TO_DATE('08/07/2024', 'DD/MM/YYYY'), NULL);
INSERT INTO prodigue VALUES('SOI0001', 123123678901123, 'PER0067', TO_DATE('29/01/2024', 'DD/MM/YYYY'), 6.0);
INSERT INTO prodigue VALUES('SOI0013', 123123678901123, 'PER0067', TO_DATE('17/04/2024', 'DD/MM/YYYY'), 3.0);
INSERT INTO prodigue VALUES('SOI0003', 789789234567789, 'PER0066', TO_DATE('20/02/2024', 'DD/MM/YYYY'), 0.3);
INSERT INTO prodigue VALUES('SOI0002', 789789123456789, 'PER0067', TO_DATE('05/03/2024', 'DD/MM/YYYY'), 1.5);
INSERT INTO prodigue VALUES('SOI0015', 789789123456789, 'PER0067', TO_DATE('28/06/2024', 'DD/MM/YYYY'), NULL);
INSERT INTO prodigue VALUES('SOI0013', 123123456789456, 'PER0066', TO_DATE('12/02/2024', 'DD/MM/YYYY'), 2.0);
INSERT INTO prodigue VALUES('SOI0015', 456456789012789, 'PER0068', TO_DATE('17/01/2024', 'DD/MM/YYYY'), NULL);
INSERT INTO prodigue VALUES('SOI0004', 456456789012789, 'PER0015', TO_DATE('09/04/2024', 'DD/MM/YYYY'), 0.1);
INSERT INTO prodigue VALUES('SOI0001', 456456567890123, 'PER0069', TO_DATE('25/01/2024', 'DD/MM/YYYY'), 1.0);
INSERT INTO prodigue VALUES('SOI0003', 456456567890123, 'PER0069', TO_DATE('13/03/2024', 'DD/MM/YYYY'), 0.5);
INSERT INTO prodigue VALUES('SOI0007', 456456567890123, 'PER0015', TO_DATE('22/05/2024', 'DD/MM/YYYY'), NULL);
INSERT INTO prodigue VALUES('SOI0013', 123123345678456, 'PER0068', TO_DATE('06/02/2024', 'DD/MM/YYYY'), 0.1);

INSERT INTO nourrit VALUES(982091234567801, 'PER0001', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 6.332, 'Viande bovine et equine');
INSERT INTO nourrit VALUES(982091234567801, 'PER0001', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 6.335, 'Viande bovine et equine');
INSERT INTO nourrit VALUES(982091234567801, 'PER0001', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 6.148, 'Viande bovine et equine');
INSERT INTO nourrit VALUES(756034891205643, 'PER0002', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 4.732, 'Viande bovine et equine');
INSERT INTO nourrit VALUES(756034891205643, 'PER0002', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 5.345, 'Viande bovine et equine');
INSERT INTO nourrit VALUES(756034891205643, 'PER0002', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 4.515, 'Viande bovine et equine');
INSERT INTO nourrit VALUES(643120987654321, 'PER0003', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 7.27, 'Viande bovine et equine');
INSERT INTO nourrit VALUES(643120987654321, 'PER0003', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 6.302, 'Viande bovine et equine');
INSERT INTO nourrit VALUES(643120987654321, 'PER0003', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 7.26, 'Viande bovine et equine');
INSERT INTO nourrit VALUES(985112345678901, 'PER0001', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 6.818, 'Viande bovine et porcine');
INSERT INTO nourrit VALUES(985112345678901, 'PER0001', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 8.138, 'Viande bovine et porcine');
INSERT INTO nourrit VALUES(985112345678901, 'PER0001', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 6.982, 'Viande bovine et porcine');
INSERT INTO nourrit VALUES(871093456712840, 'PER0002', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 5.971, 'Viande bovine et porcine');
INSERT INTO nourrit VALUES(871093456712840, 'PER0002', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 5.72, 'Viande bovine et porcine');
INSERT INTO nourrit VALUES(871093456712840, 'PER0002', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 6.092, 'Viande bovine et porcine');
INSERT INTO nourrit VALUES(534078901234567, 'PER0003', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 5.943, 'Viande bovine et porcine');
INSERT INTO nourrit VALUES(534078901234567, 'PER0003', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 5.887, 'Viande bovine et porcine');
INSERT INTO nourrit VALUES(534078901234567, 'PER0003', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 5.967, 'Viande bovine et porcine');
INSERT INTO nourrit VALUES(912045678901234, 'PER0001', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 3.609, 'Viande et gibier');
INSERT INTO nourrit VALUES(912045678901234, 'PER0001', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 3.674, 'Viande et gibier');
INSERT INTO nourrit VALUES(912045678901234, 'PER0001', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 3.519, 'Viande et gibier');
INSERT INTO nourrit VALUES(678901234509871, 'PER0002', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 2.362, 'Viande et gibier');
INSERT INTO nourrit VALUES(678901234509871, 'PER0002', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 2.412, 'Viande et gibier');
INSERT INTO nourrit VALUES(678901234509871, 'PER0002', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 2.584, 'Viande et gibier');
INSERT INTO nourrit VALUES(345678012349012, 'PER0003', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 3.197, 'Viande et gibier');
INSERT INTO nourrit VALUES(345678012349012, 'PER0003', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 3.113, 'Viande et gibier');
INSERT INTO nourrit VALUES(345678012349012, 'PER0003', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 3.293, 'Viande et gibier');
INSERT INTO nourrit VALUES(789012345678123, 'PER0001', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 2.502, 'Viande maigre et volaille');
INSERT INTO nourrit VALUES(789012345678123, 'PER0001', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 2.647, 'Viande maigre et volaille');
INSERT INTO nourrit VALUES(789012345678123, 'PER0001', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 2.387, 'Viande maigre et volaille');
INSERT INTO nourrit VALUES(456789012345690, 'PER0002', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 2.147, 'Viande maigre et volaille');
INSERT INTO nourrit VALUES(456789012345690, 'PER0002', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 1.924, 'Viande maigre et volaille');
INSERT INTO nourrit VALUES(456789012345690, 'PER0002', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 2.131, 'Viande maigre et volaille');
INSERT INTO nourrit VALUES(123456789012345, 'PER0003', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 1.863, 'Viande maigre et volaille');
INSERT INTO nourrit VALUES(123456789012345, 'PER0003', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 1.725, 'Viande maigre et volaille');
INSERT INTO nourrit VALUES(123456789012345, 'PER0003', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 1.701, 'Viande maigre et volaille');
INSERT INTO nourrit VALUES(901234567890124, 'PER0004', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.475, 'Rongeurs et lapins');
INSERT INTO nourrit VALUES(901234567890124, 'PER0004', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.536, 'Rongeurs et lapins');
INSERT INTO nourrit VALUES(901234567890124, 'PER0004', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.502, 'Rongeurs et lapins');
INSERT INTO nourrit VALUES(234567890123456, 'PER0005', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.421, 'Rongeurs et lapins');
INSERT INTO nourrit VALUES(234567890123456, 'PER0005', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.406, 'Rongeurs et lapins');
INSERT INTO nourrit VALUES(234567890123456, 'PER0005', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.397, 'Rongeurs et lapins');
INSERT INTO nourrit VALUES(567890123456781, 'PER0006', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.481, 'Rongeurs et lapins');
INSERT INTO nourrit VALUES(567890123456781, 'PER0006', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.536, 'Rongeurs et lapins');
INSERT INTO nourrit VALUES(567890123456781, 'PER0006', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.53, 'Rongeurs et lapins');
INSERT INTO nourrit VALUES(890123456789012, 'PER0004', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.373, 'Rongeurs et lapins');
INSERT INTO nourrit VALUES(890123456789012, 'PER0004', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.412, 'Rongeurs et lapins');
INSERT INTO nourrit VALUES(890123456789012, 'PER0004', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.372, 'Rongeurs et lapins');
INSERT INTO nourrit VALUES(345678901234568, 'PER0005', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.097, 'Petits oiseaux et rongeurs');
INSERT INTO nourrit VALUES(345678901234568, 'PER0005', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.096, 'Petits oiseaux et rongeurs');
INSERT INTO nourrit VALUES(345678901234568, 'PER0005', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.09, 'Petits oiseaux et rongeurs');
INSERT INTO nourrit VALUES(678901234567893, 'PER0006', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.098, 'Petits oiseaux et rongeurs');
INSERT INTO nourrit VALUES(678901234567893, 'PER0006', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.091, 'Petits oiseaux et rongeurs');
INSERT INTO nourrit VALUES(678901234567893, 'PER0006', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.097, 'Petits oiseaux et rongeurs');
INSERT INTO nourrit VALUES(912345678901234, 'PER0004', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.1, 'Petits oiseaux et rongeurs');
INSERT INTO nourrit VALUES(912345678901234, 'PER0004', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.103, 'Petits oiseaux et rongeurs');
INSERT INTO nourrit VALUES(912345678901234, 'PER0004', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.091, 'Petits oiseaux et rongeurs');
INSERT INTO nourrit VALUES(456789123456780, 'PER0005', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.102, 'Petits oiseaux et rongeurs');
INSERT INTO nourrit VALUES(456789123456780, 'PER0005', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.105, 'Petits oiseaux et rongeurs');
INSERT INTO nourrit VALUES(456789123456780, 'PER0005', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.11, 'Petits oiseaux et rongeurs');
INSERT INTO nourrit VALUES(789123456789013, 'PER0006', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 1.077, 'Charogne et abats');
INSERT INTO nourrit VALUES(789123456789013, 'PER0006', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.981, 'Charogne et abats');
INSERT INTO nourrit VALUES(789123456789013, 'PER0006', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.987, 'Charogne et abats');
INSERT INTO nourrit VALUES(123789456012345, 'PER0004', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 1.194, 'Charogne et abats');
INSERT INTO nourrit VALUES(123789456012345, 'PER0004', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 1.295, 'Charogne et abats');
INSERT INTO nourrit VALUES(123789456012345, 'PER0004', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 1.163, 'Charogne et abats');
INSERT INTO nourrit VALUES(567012389456781, 'PER0005', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.943, 'Charogne et abats');
INSERT INTO nourrit VALUES(567012389456781, 'PER0005', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.956, 'Charogne et abats');
INSERT INTO nourrit VALUES(567012389456781, 'PER0005', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.956, 'Charogne et abats');
INSERT INTO nourrit VALUES(890456123789014, 'PER0006', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.984, 'Charogne et abats');
INSERT INTO nourrit VALUES(890456123789014, 'PER0006', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.937, 'Charogne et abats');
INSERT INTO nourrit VALUES(890456123789014, 'PER0006', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 1.0, 'Charogne et abats');
INSERT INTO nourrit VALUES(234890567123456, 'PER0004', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.309, 'Rongeurs et reptiles');
INSERT INTO nourrit VALUES(234890567123456, 'PER0004', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.284, 'Rongeurs et reptiles');
INSERT INTO nourrit VALUES(234890567123456, 'PER0004', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.309, 'Rongeurs et reptiles');
INSERT INTO nourrit VALUES(678234890567891, 'PER0005', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.299, 'Rongeurs et reptiles');
INSERT INTO nourrit VALUES(678234890567891, 'PER0005', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.281, 'Rongeurs et reptiles');
INSERT INTO nourrit VALUES(678234890567891, 'PER0005', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.302, 'Rongeurs et reptiles');
INSERT INTO nourrit VALUES(912678234890123, 'PER0006', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.196, 'Rongeurs et reptiles');
INSERT INTO nourrit VALUES(912678234890123, 'PER0006', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.184, 'Rongeurs et reptiles');
INSERT INTO nourrit VALUES(912678234890123, 'PER0006', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.192, 'Rongeurs et reptiles');
INSERT INTO nourrit VALUES(456912678234568, 'PER0007', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 2.467, 'Fruits legumes et insectes');
INSERT INTO nourrit VALUES(456912678234568, 'PER0007', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 2.638, 'Fruits legumes et insectes');
INSERT INTO nourrit VALUES(456912678234568, 'PER0007', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 2.442, 'Fruits legumes et insectes');
INSERT INTO nourrit VALUES(789456012678902, 'PER0008', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 2.127, 'Fruits legumes et insectes');
INSERT INTO nourrit VALUES(789456012678902, 'PER0008', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 1.881, 'Fruits legumes et insectes');
INSERT INTO nourrit VALUES(789456012678902, 'PER0008', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 1.98, 'Fruits legumes et insectes');
INSERT INTO nourrit VALUES(123890345912346, 'PER0009', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 1.951, 'Fruits legumes et insectes');
INSERT INTO nourrit VALUES(123890345912346, 'PER0009', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 1.721, 'Fruits legumes et insectes');
INSERT INTO nourrit VALUES(123890345912346, 'PER0009', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 1.868, 'Fruits legumes et insectes');
INSERT INTO nourrit VALUES(567123789345679, 'PER0010', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 7.29, 'Feuilles fruits et tiges');
INSERT INTO nourrit VALUES(567123789345679, 'PER0010', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 8.069, 'Feuilles fruits et tiges');
INSERT INTO nourrit VALUES(567123789345679, 'PER0010', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 8.204, 'Feuilles fruits et tiges');
INSERT INTO nourrit VALUES(890567234123457, 'PER0007', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 3.992, 'Feuilles fruits et tiges');
INSERT INTO nourrit VALUES(890567234123457, 'PER0007', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 4.05, 'Feuilles fruits et tiges');
INSERT INTO nourrit VALUES(890567234123457, 'PER0007', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 3.71, 'Feuilles fruits et tiges');
INSERT INTO nourrit VALUES(234012678567892, 'PER0008', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 6.931, 'Feuilles fruits et tiges');
INSERT INTO nourrit VALUES(234012678567892, 'PER0008', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 7.851, 'Feuilles fruits et tiges');
INSERT INTO nourrit VALUES(234012678567892, 'PER0008', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 8.016, 'Feuilles fruits et tiges');
INSERT INTO nourrit VALUES(678456012901235, 'PER0009', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 3.621, 'Fruits et feuilles');
INSERT INTO nourrit VALUES(678456012901235, 'PER0009', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 4.01, 'Fruits et feuilles');
INSERT INTO nourrit VALUES(678456012901235, 'PER0009', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 4.146, 'Fruits et feuilles');
INSERT INTO nourrit VALUES(912890456234568, 'PER0010', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 1.997, 'Fruits et feuilles');
INSERT INTO nourrit VALUES(912890456234568, 'PER0010', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 2.109, 'Fruits et feuilles');
INSERT INTO nourrit VALUES(912890456234568, 'PER0010', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 1.948, 'Fruits et feuilles');
INSERT INTO nourrit VALUES(456234890678902, 'PER0007', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 3.376, 'Fruits et feuilles');
INSERT INTO nourrit VALUES(456234890678902, 'PER0007', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 3.571, 'Fruits et feuilles');
INSERT INTO nourrit VALUES(456234890678902, 'PER0007', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 3.166, 'Fruits et feuilles');
INSERT INTO nourrit VALUES(789678123012346, 'PER0008', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.296, 'Fruits insectes et nectar');
INSERT INTO nourrit VALUES(789678123012346, 'PER0008', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.291, 'Fruits insectes et nectar');
INSERT INTO nourrit VALUES(789678123012346, 'PER0008', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.312, 'Fruits insectes et nectar');
INSERT INTO nourrit VALUES(123012567456780, 'PER0009', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.283, 'Fruits insectes et nectar');
INSERT INTO nourrit VALUES(123012567456780, 'PER0009', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.292, 'Fruits insectes et nectar');
INSERT INTO nourrit VALUES(123012567456780, 'PER0009', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.322, 'Fruits insectes et nectar');
INSERT INTO nourrit VALUES(567456901789014, 'PER0010', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.218, 'Fruits insectes et nectar');
INSERT INTO nourrit VALUES(567456901789014, 'PER0010', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.184, 'Fruits insectes et nectar');
INSERT INTO nourrit VALUES(567456901789014, 'PER0010', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.186, 'Fruits insectes et nectar');
INSERT INTO nourrit VALUES(890890234123458, 'PER0011', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 14.829, 'Poissons et viande');
INSERT INTO nourrit VALUES(890890234123458, 'PER0011', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 14.017, 'Poissons et viande');
INSERT INTO nourrit VALUES(890890234123458, 'PER0011', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 15.704, 'Poissons et viande');
INSERT INTO nourrit VALUES(234234678567893, 'PER0012', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 12.149, 'Poissons et viande');
INSERT INTO nourrit VALUES(234234678567893, 'PER0012', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 14.097, 'Poissons et viande');
INSERT INTO nourrit VALUES(234234678567893, 'PER0012', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 14.097, 'Poissons et viande');
INSERT INTO nourrit VALUES(678678012901236, 'PER0011', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 12.717, 'Poissons et viande');
INSERT INTO nourrit VALUES(678678012901236, 'PER0011', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 14.539, 'Poissons et viande');
INSERT INTO nourrit VALUES(678678012901236, 'PER0011', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 13.544, 'Poissons et viande');
INSERT INTO nourrit VALUES(912012456234569, 'PER0012', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.38, 'Rongeurs et lapins');
INSERT INTO nourrit VALUES(912012456234569, 'PER0012', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.369, 'Rongeurs et lapins');
INSERT INTO nourrit VALUES(912012456234569, 'PER0012', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.392, 'Rongeurs et lapins');
INSERT INTO nourrit VALUES(456456890678903, 'PER0011', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.305, 'Rongeurs et lapins');
INSERT INTO nourrit VALUES(456456890678903, 'PER0011', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.293, 'Rongeurs et lapins');
INSERT INTO nourrit VALUES(456456890678903, 'PER0011', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.299, 'Rongeurs et lapins');
INSERT INTO nourrit VALUES(789789123012347, 'PER0012', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.532, 'Rongeurs et lapins');
INSERT INTO nourrit VALUES(789789123012347, 'PER0012', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.467, 'Rongeurs et lapins');
INSERT INTO nourrit VALUES(789789123012347, 'PER0012', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.462, 'Rongeurs et lapins');
INSERT INTO nourrit VALUES(123123456789012, 'PER0011', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 2.746, 'Viande et charognes');
INSERT INTO nourrit VALUES(123123456789012, 'PER0011', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 2.819, 'Viande et charognes');
INSERT INTO nourrit VALUES(123123456789012, 'PER0011', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 2.801, 'Viande et charognes');
INSERT INTO nourrit VALUES(456456789123456, 'PER0012', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 2.698, 'Viande et charognes');
INSERT INTO nourrit VALUES(456456789123456, 'PER0012', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 2.651, 'Viande et charognes');
INSERT INTO nourrit VALUES(456456789123456, 'PER0012', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 2.844, 'Viande et charognes');
INSERT INTO nourrit VALUES(789789012456789, 'PER0011', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.368, 'Feuilles et legumes verts');
INSERT INTO nourrit VALUES(789789012456789, 'PER0011', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.416, 'Feuilles et legumes verts');
INSERT INTO nourrit VALUES(789789012456789, 'PER0011', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.381, 'Feuilles et legumes verts');
INSERT INTO nourrit VALUES(123123789456123, 'PER0012', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.28, 'Feuilles et legumes verts');
INSERT INTO nourrit VALUES(123123789456123, 'PER0012', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.309, 'Feuilles et legumes verts');
INSERT INTO nourrit VALUES(123123789456123, 'PER0012', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.296, 'Feuilles et legumes verts');
INSERT INTO nourrit VALUES(456456012789456, 'PER0011', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.314, 'Feuilles et legumes verts');
INSERT INTO nourrit VALUES(456456012789456, 'PER0011', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.281, 'Feuilles et legumes verts');
INSERT INTO nourrit VALUES(456456012789456, 'PER0011', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.278, 'Feuilles et legumes verts');
INSERT INTO nourrit VALUES(789789345012789, 'PER0013', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.367, 'Poissons et crustaces');
INSERT INTO nourrit VALUES(789789345012789, 'PER0013', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.397, 'Poissons et crustaces');
INSERT INTO nourrit VALUES(789789345012789, 'PER0013', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.399, 'Poissons et crustaces');
INSERT INTO nourrit VALUES(123123678345123, 'PER0014', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.326, 'Poissons et crustaces');
INSERT INTO nourrit VALUES(123123678345123, 'PER0014', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.306, 'Poissons et crustaces');
INSERT INTO nourrit VALUES(123123678345123, 'PER0014', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.277, 'Poissons et crustaces');
INSERT INTO nourrit VALUES(456456901678456, 'PER0013', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.384, 'Poissons et crustaces');
INSERT INTO nourrit VALUES(456456901678456, 'PER0013', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.439, 'Poissons et crustaces');
INSERT INTO nourrit VALUES(456456901678456, 'PER0013', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.421, 'Poissons et crustaces');
INSERT INTO nourrit VALUES(123123567234123, 'PER0014', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 43.749, 'Herbes et vegetaux');
INSERT INTO nourrit VALUES(123123567234123, 'PER0014', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 37.693, 'Herbes et vegetaux');
INSERT INTO nourrit VALUES(123123567234123, 'PER0014', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 39.466, 'Herbes et vegetaux');
INSERT INTO nourrit VALUES(456456890567456, 'PER0013', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 31.5, 'Herbes et vegetaux');
INSERT INTO nourrit VALUES(456456890567456, 'PER0013', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 31.6, 'Herbes et vegetaux');
INSERT INTO nourrit VALUES(456456890567456, 'PER0013', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 34.112, 'Herbes et vegetaux');
INSERT INTO nourrit VALUES(789789123890789, 'PER0014', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 35.2, 'Herbes et vegetaux');
INSERT INTO nourrit VALUES(789789123890789, 'PER0014', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 33.8, 'Herbes et vegetaux');
INSERT INTO nourrit VALUES(789789123890789, 'PER0014', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 36.4, 'Herbes et vegetaux');
INSERT INTO nourrit VALUES(123123456567123, 'PER0013', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.918, 'Poissons et mollusques');
INSERT INTO nourrit VALUES(123123456567123, 'PER0013', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 1.014, 'Poissons et mollusques');
INSERT INTO nourrit VALUES(123123456567123, 'PER0013', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 1.088, 'Poissons et mollusques');
INSERT INTO nourrit VALUES(456456789890456, 'PER0014', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.981, 'Poissons et mollusques');
INSERT INTO nourrit VALUES(456456789890456, 'PER0014', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.967, 'Poissons et mollusques');
INSERT INTO nourrit VALUES(456456789890456, 'PER0014', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.851, 'Poissons et mollusques');
INSERT INTO nourrit VALUES(789789012123789, 'PER0013', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 3.85, 'Poissons et calmars');
INSERT INTO nourrit VALUES(789789012123789, 'PER0013', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 3.983, 'Poissons et calmars');
INSERT INTO nourrit VALUES(789789012123789, 'PER0013', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 3.939, 'Poissons et calmars');
INSERT INTO nourrit VALUES(123123345456123, 'PER0014', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 3.692, 'Poissons et calmars');
INSERT INTO nourrit VALUES(123123345456123, 'PER0014', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 3.482, 'Poissons et calmars');
INSERT INTO nourrit VALUES(123123345456123, 'PER0014', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 3.176, 'Poissons et calmars');
INSERT INTO nourrit VALUES(789789234901789, 'PER0013', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.305, 'Poissons et crustaces');
INSERT INTO nourrit VALUES(789789234901789, 'PER0013', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.293, 'Poissons et crustaces');
INSERT INTO nourrit VALUES(789789234901789, 'PER0013', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.314, 'Poissons et crustaces');
INSERT INTO nourrit VALUES(456456678789456, 'PER0062', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 27.38, 'Feuilles et branches');
INSERT INTO nourrit VALUES(456456678789456, 'PER0062', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 28.326, 'Feuilles et branches');
INSERT INTO nourrit VALUES(456456678789456, 'PER0062', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 29.637, 'Feuilles et branches');
INSERT INTO nourrit VALUES(789789901012789, 'PER0063', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 27.886, 'Feuilles et branches');
INSERT INTO nourrit VALUES(789789901012789, 'PER0063', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 28.955, 'Feuilles et branches');
INSERT INTO nourrit VALUES(789789901012789, 'PER0063', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 29.5, 'Feuilles et branches');
INSERT INTO nourrit VALUES(123123234345123, 'PER0062', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 21.357, 'Feuilles et branches');
INSERT INTO nourrit VALUES(123123234345123, 'PER0062', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 22.298, 'Feuilles et branches');
INSERT INTO nourrit VALUES(123123234345123, 'PER0062', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 23.012, 'Feuilles et branches');
INSERT INTO nourrit VALUES(456456567678456, 'PER0063', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 114.72, 'Herbes fruits et ecorces');
INSERT INTO nourrit VALUES(456456567678456, 'PER0063', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 108.729, 'Herbes fruits et ecorces');
INSERT INTO nourrit VALUES(456456567678456, 'PER0063', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 111.078, 'Herbes fruits et ecorces');
INSERT INTO nourrit VALUES(789789890901789, 'PER0062', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 100.406, 'Herbes fruits et ecorces');
INSERT INTO nourrit VALUES(789789890901789, 'PER0062', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 96.385, 'Herbes fruits et ecorces');
INSERT INTO nourrit VALUES(789789890901789, 'PER0062', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 95.394, 'Herbes fruits et ecorces');
INSERT INTO nourrit VALUES(123123123234123, 'PER0063', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 98.5, 'Herbes fruits et ecorces');
INSERT INTO nourrit VALUES(123123123234123, 'PER0063', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 94.2, 'Herbes fruits et ecorces');
INSERT INTO nourrit VALUES(123123123234123, 'PER0063', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 102.3, 'Herbes fruits et ecorces');
INSERT INTO nourrit VALUES(456456456567456, 'PER0062', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 8.609, 'Herbes et graines');
INSERT INTO nourrit VALUES(456456456567456, 'PER0062', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 7.243, 'Herbes et graines');
INSERT INTO nourrit VALUES(456456456567456, 'PER0062', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 8.646, 'Herbes et graines');
INSERT INTO nourrit VALUES(789789789890789, 'PER0063', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 7.596, 'Herbes et graines');
INSERT INTO nourrit VALUES(789789789890789, 'PER0063', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 7.086, 'Herbes et graines');
INSERT INTO nourrit VALUES(789789789890789, 'PER0063', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 7.411, 'Herbes et graines');
INSERT INTO nourrit VALUES(123123012123123, 'PER0062', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 19.321, 'Herbes et graines');
INSERT INTO nourrit VALUES(123123012123123, 'PER0062', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 20.204, 'Herbes et graines');
INSERT INTO nourrit VALUES(123123012123123, 'PER0062', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 19.882, 'Herbes et graines');
INSERT INTO nourrit VALUES(456456345456456, 'PER0063', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 16.654, 'Herbes et graines');
INSERT INTO nourrit VALUES(456456345456456, 'PER0063', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 18.484, 'Herbes et graines');
INSERT INTO nourrit VALUES(456456345456456, 'PER0063', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 16.364, 'Herbes et graines');
INSERT INTO nourrit VALUES(789789678789789, 'PER0064', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 3.423, 'Viande et poissons');
INSERT INTO nourrit VALUES(789789678789789, 'PER0064', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 3.235, 'Viande et poissons');
INSERT INTO nourrit VALUES(789789678789789, 'PER0064', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 3.277, 'Viande et poissons');
INSERT INTO nourrit VALUES(123123901012123, 'PER0065', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 3.108, 'Viande et poissons');
INSERT INTO nourrit VALUES(123123901012123, 'PER0065', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 3.156, 'Viande et poissons');
INSERT INTO nourrit VALUES(123123901012123, 'PER0065', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 2.738, 'Viande et poissons');
INSERT INTO nourrit VALUES(456456234345456, 'PER0064', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 6.241, 'Fruits feuilles et herbes');
INSERT INTO nourrit VALUES(456456234345456, 'PER0064', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 5.687, 'Fruits feuilles et herbes');
INSERT INTO nourrit VALUES(456456234345456, 'PER0064', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 6.537, 'Fruits feuilles et herbes');
INSERT INTO nourrit VALUES(789789567678789, 'PER0065', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 5.043, 'Fruits feuilles et herbes');
INSERT INTO nourrit VALUES(789789567678789, 'PER0065', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 5.776, 'Fruits feuilles et herbes');
INSERT INTO nourrit VALUES(789789567678789, 'PER0065', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 5.369, 'Fruits feuilles et herbes');
INSERT INTO nourrit VALUES(123123890901123, 'PER0064', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.109, 'Graines fruits et noix');
INSERT INTO nourrit VALUES(123123890901123, 'PER0064', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.099, 'Graines fruits et noix');
INSERT INTO nourrit VALUES(123123890901123, 'PER0064', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.094, 'Graines fruits et noix');
INSERT INTO nourrit VALUES(456456123234456, 'PER0065', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.096, 'Graines fruits et noix');
INSERT INTO nourrit VALUES(456456123234456, 'PER0065', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.09, 'Graines fruits et noix');
INSERT INTO nourrit VALUES(456456123234456, 'PER0065', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.1, 'Graines fruits et noix');
INSERT INTO nourrit VALUES(789789456789789, 'PER0064', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.206, 'Feuilles et bourgeons');
INSERT INTO nourrit VALUES(789789456789789, 'PER0064', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.199, 'Feuilles et bourgeons');
INSERT INTO nourrit VALUES(789789456789789, 'PER0064', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.19, 'Feuilles et bourgeons');
INSERT INTO nourrit VALUES(123123789012123, 'PER0065', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.182, 'Feuilles et bourgeons');
INSERT INTO nourrit VALUES(123123789012123, 'PER0065', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.201, 'Feuilles et bourgeons');
INSERT INTO nourrit VALUES(123123789012123, 'PER0065', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.187, 'Feuilles et bourgeons');
INSERT INTO nourrit VALUES(456456012345456, 'PER0064', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.189, 'Feuilles et bourgeons');
INSERT INTO nourrit VALUES(456456012345456, 'PER0064', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.2, 'Feuilles et bourgeons');
INSERT INTO nourrit VALUES(456456012345456, 'PER0064', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.211, 'Feuilles et bourgeons');
INSERT INTO nourrit VALUES(789789345678789, 'PER0066', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 10.972, 'Poissons et viande');
INSERT INTO nourrit VALUES(789789345678789, 'PER0066', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 11.972, 'Poissons et viande');
INSERT INTO nourrit VALUES(789789345678789, 'PER0066', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 11.226, 'Poissons et viande');
INSERT INTO nourrit VALUES(123123678901123, 'PER0067', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 10.579, 'Poissons et viande');
INSERT INTO nourrit VALUES(123123678901123, 'PER0067', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 9.426, 'Poissons et viande');
INSERT INTO nourrit VALUES(123123678901123, 'PER0067', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 10.392, 'Poissons et viande');
INSERT INTO nourrit VALUES(456456901234456, 'PER0066', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 9.814, 'Poissons et viande');
INSERT INTO nourrit VALUES(456456901234456, 'PER0066', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 10.253, 'Poissons et viande');
INSERT INTO nourrit VALUES(456456901234456, 'PER0066', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 9.987, 'Poissons et viande');
INSERT INTO nourrit VALUES(789789234567789, 'PER0067', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 2.651, 'Poissons et calmars');
INSERT INTO nourrit VALUES(789789234567789, 'PER0067', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 2.301, 'Poissons et calmars');
INSERT INTO nourrit VALUES(789789234567789, 'PER0067', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 2.645, 'Poissons et calmars');
INSERT INTO nourrit VALUES(123123567890123, 'PER0066', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 2.804, 'Poissons et calmars');
INSERT INTO nourrit VALUES(123123567890123, 'PER0066', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 2.586, 'Poissons et calmars');
INSERT INTO nourrit VALUES(123123567890123, 'PER0066', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 2.591, 'Poissons et calmars');
INSERT INTO nourrit VALUES(456456890123456, 'PER0067', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 2.38, 'Poissons et calmars');
INSERT INTO nourrit VALUES(456456890123456, 'PER0067', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 2.304, 'Poissons et calmars');
INSERT INTO nourrit VALUES(456456890123456, 'PER0067', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 2.348, 'Poissons et calmars');
INSERT INTO nourrit VALUES(789789123456789, 'PER0066', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 4.534, 'Lichens et herbes');
INSERT INTO nourrit VALUES(789789123456789, 'PER0066', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 5.45, 'Lichens et herbes');
INSERT INTO nourrit VALUES(789789123456789, 'PER0066', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 5.22, 'Lichens et herbes');
INSERT INTO nourrit VALUES(123123456789456, 'PER0067', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 4.387, 'Lichens et herbes');
INSERT INTO nourrit VALUES(123123456789456, 'PER0067', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 4.375, 'Lichens et herbes');
INSERT INTO nourrit VALUES(123123456789456, 'PER0067', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 4.672, 'Lichens et herbes');
INSERT INTO nourrit VALUES(456456789012789, 'PER0068', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.107, 'Insectes et larves');
INSERT INTO nourrit VALUES(456456789012789, 'PER0068', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.106, 'Insectes et larves');
INSERT INTO nourrit VALUES(456456789012789, 'PER0068', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.091, 'Insectes et larves');
INSERT INTO nourrit VALUES(789789012345123, 'PER0069', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.093, 'Insectes et larves');
INSERT INTO nourrit VALUES(789789012345123, 'PER0069', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.108, 'Insectes et larves');
INSERT INTO nourrit VALUES(789789012345123, 'PER0069', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.092, 'Insectes et larves');
INSERT INTO nourrit VALUES(123123345678456, 'PER0068', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.049, 'Nectar insectes et fruits');
INSERT INTO nourrit VALUES(123123345678456, 'PER0068', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.049, 'Nectar insectes et fruits');
INSERT INTO nourrit VALUES(123123345678456, 'PER0068', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.049, 'Nectar insectes et fruits');
INSERT INTO nourrit VALUES(456456678901789, 'PER0069', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.053, 'Nectar insectes et fruits');
INSERT INTO nourrit VALUES(456456678901789, 'PER0069', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.046, 'Nectar insectes et fruits');
INSERT INTO nourrit VALUES(456456678901789, 'PER0069', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.052, 'Nectar insectes et fruits');
INSERT INTO nourrit VALUES(789789901234123, 'PER0068', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.031, 'Insectes et vers');
INSERT INTO nourrit VALUES(789789901234123, 'PER0068', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.028, 'Insectes et vers');
INSERT INTO nourrit VALUES(789789901234123, 'PER0068', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.028, 'Insectes et vers');
INSERT INTO nourrit VALUES(123123234567789, 'PER0069', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.032, 'Insectes et vers');
INSERT INTO nourrit VALUES(123123234567789, 'PER0069', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.027, 'Insectes et vers');
INSERT INTO nourrit VALUES(123123234567789, 'PER0069', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.032, 'Insectes et vers');
INSERT INTO nourrit VALUES(456456567890123, 'PER0068', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.521, 'Lemuriens et petits animaux');
INSERT INTO nourrit VALUES(456456567890123, 'PER0068', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.468, 'Lemuriens et petits animaux');
INSERT INTO nourrit VALUES(456456567890123, 'PER0068', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.458, 'Lemuriens et petits animaux');
INSERT INTO nourrit VALUES(789789890123456, 'PER0069', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.429, 'Lemuriens et petits animaux');
INSERT INTO nourrit VALUES(789789890123456, 'PER0069', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.363, 'Lemuriens et petits animaux');
INSERT INTO nourrit VALUES(789789890123456, 'PER0069', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.383, 'Lemuriens et petits animaux');
INSERT INTO nourrit VALUES(123123123456789, 'PER0068', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 10.482, 'Herbes et mousses');
INSERT INTO nourrit VALUES(123123123456789, 'PER0068', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 10.78, 'Herbes et mousses');
INSERT INTO nourrit VALUES(123123123456789, 'PER0068', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 10.791, 'Herbes et mousses');
INSERT INTO nourrit VALUES(456456456789012, 'PER0069', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 10.432, 'Herbes et mousses');
INSERT INTO nourrit VALUES(456456456789012, 'PER0069', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 8.774, 'Herbes et mousses');
INSERT INTO nourrit VALUES(456456456789012, 'PER0069', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 8.887, 'Herbes et mousses');
INSERT INTO nourrit VALUES(789789789012345, 'PER0070', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.009, 'Bois en decomposition');
INSERT INTO nourrit VALUES(789789789012345, 'PER0070', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.01, 'Bois en decomposition');
INSERT INTO nourrit VALUES(789789789012345, 'PER0070', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.009, 'Bois en decomposition');
INSERT INTO nourrit VALUES(123123012345678, 'PER0071', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.01, 'Bois en decomposition');
INSERT INTO nourrit VALUES(123123012345678, 'PER0071', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.01, 'Bois en decomposition');
INSERT INTO nourrit VALUES(123123012345678, 'PER0071', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.01, 'Bois en decomposition');
INSERT INTO nourrit VALUES(456456345678901, 'PER0070', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.011, 'Bois en decomposition');
INSERT INTO nourrit VALUES(456456345678901, 'PER0070', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.009, 'Bois en decomposition');
INSERT INTO nourrit VALUES(456456345678901, 'PER0070', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.011, 'Bois en decomposition');
INSERT INTO nourrit VALUES(789789678901234, 'PER0071', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.005, 'Feuilles fraiches');
INSERT INTO nourrit VALUES(789789678901234, 'PER0071', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.005, 'Feuilles fraiches');
INSERT INTO nourrit VALUES(789789678901234, 'PER0071', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.005, 'Feuilles fraiches');
INSERT INTO nourrit VALUES(123123901234567, 'PER0070', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.005, 'Feuilles fraiches');
INSERT INTO nourrit VALUES(123123901234567, 'PER0070', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.005, 'Feuilles fraiches');
INSERT INTO nourrit VALUES(123123901234567, 'PER0070', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.005, 'Feuilles fraiches');
INSERT INTO nourrit VALUES(456456234567890, 'PER0071', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.009, 'Matieres organiques');
INSERT INTO nourrit VALUES(456456234567890, 'PER0071', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.009, 'Matieres organiques');
INSERT INTO nourrit VALUES(456456234567890, 'PER0071', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.007, 'Matieres organiques');
INSERT INTO nourrit VALUES(789789567890123, 'PER0070', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.009, 'Fruits et seve');
INSERT INTO nourrit VALUES(789789567890123, 'PER0070', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.007, 'Fruits et seve');
INSERT INTO nourrit VALUES(789789567890123, 'PER0070', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.007, 'Fruits et seve');
INSERT INTO nourrit VALUES(123123890123456, 'PER0071', TO_DATE('15/01/2026', 'DD/MM/YYYY'), 0.01, 'Fruits et seve');
INSERT INTO nourrit VALUES(123123890123456, 'PER0071', TO_DATE('15/02/2026', 'DD/MM/YYYY'), 0.01, 'Fruits et seve');
INSERT INTO nourrit VALUES(123123890123456, 'PER0071', TO_DATE('15/03/2026', 'DD/MM/YYYY'), 0.009, 'Fruits et seve');

INSERT INTO specialise VALUES('PER0001', 'ESP0001');
INSERT INTO specialise VALUES('PER0001', 'ESP0004');
INSERT INTO specialise VALUES('PER0002', 'ESP0002');
INSERT INTO specialise VALUES('PER0002', 'ESP0003');
INSERT INTO specialise VALUES('PER0003', 'ESP0001');
INSERT INTO specialise VALUES('PER0003', 'ESP0003');
INSERT INTO specialise VALUES('PER0004', 'ESP0005');
INSERT INTO specialise VALUES('PER0004', 'ESP0007');
INSERT INTO specialise VALUES('PER0005', 'ESP0006');
INSERT INTO specialise VALUES('PER0005', 'ESP0008');
INSERT INTO specialise VALUES('PER0006', 'ESP0005');
INSERT INTO specialise VALUES('PER0006', 'ESP0007');
INSERT INTO specialise VALUES('PER0007', 'ESP0009');
INSERT INTO specialise VALUES('PER0007', 'ESP0010');
INSERT INTO specialise VALUES('PER0008', 'ESP0010');
INSERT INTO specialise VALUES('PER0008', 'ESP0011');
INSERT INTO specialise VALUES('PER0009', 'ESP0009');
INSERT INTO specialise VALUES('PER0009', 'ESP0012');
INSERT INTO specialise VALUES('PER0010', 'ESP0011');
INSERT INTO specialise VALUES('PER0010', 'ESP0012');
INSERT INTO specialise VALUES('PER0011', 'ESP0013');
INSERT INTO specialise VALUES('PER0011', 'ESP0015');
INSERT INTO specialise VALUES('PER0012', 'ESP0014');
INSERT INTO specialise VALUES('PER0012', 'ESP0016');
INSERT INTO specialise VALUES('PER0013', 'ESP0017');
INSERT INTO specialise VALUES('PER0013', 'ESP0018');
INSERT INTO specialise VALUES('PER0014', 'ESP0019');
INSERT INTO specialise VALUES('PER0014', 'ESP0020');
INSERT INTO specialise VALUES('PER0062', 'ESP0021');
INSERT INTO specialise VALUES('PER0062', 'ESP0023');
INSERT INTO specialise VALUES('PER0063', 'ESP0022');
INSERT INTO specialise VALUES('PER0063', 'ESP0024');
INSERT INTO specialise VALUES('PER0064', 'ESP0025');
INSERT INTO specialise VALUES('PER0064', 'ESP0027');
INSERT INTO specialise VALUES('PER0065', 'ESP0026');
INSERT INTO specialise VALUES('PER0065', 'ESP0028');
INSERT INTO specialise VALUES('PER0066', 'ESP0029');
INSERT INTO specialise VALUES('PER0066', 'ESP0031');
INSERT INTO specialise VALUES('PER0067', 'ESP0030');
INSERT INTO specialise VALUES('PER0067', 'ESP0032');
INSERT INTO specialise VALUES('PER0068', 'ESP0033');
INSERT INTO specialise VALUES('PER0068', 'ESP0036');
INSERT INTO specialise VALUES('PER0069', 'ESP0034');
INSERT INTO specialise VALUES('PER0069', 'ESP0035');
INSERT INTO specialise VALUES('PER0070', 'ESP0037');
INSERT INTO specialise VALUES('PER0070', 'ESP0039');
INSERT INTO specialise VALUES('PER0071', 'ESP0038');
INSERT INTO specialise VALUES('PER0071', 'ESP0040');

INSERT INTO travail VALUES('La Boutique du Zoo', 'PER0034');
INSERT INTO travail VALUES('La Boutique du Zoo', 'PER0037');
INSERT INTO travail VALUES('La Boutique du Zoo', 'PER0040');
INSERT INTO travail VALUES('Le Terrier', 'PER0035');
INSERT INTO travail VALUES('Le Terrier', 'PER0038');
INSERT INTO travail VALUES('La Savane', 'PER0036');
INSERT INTO travail VALUES('La Savane', 'PER0039');
INSERT INTO travail VALUES('La Savane', 'PER0040');
INSERT INTO travail VALUES('L''Oasis', 'PER0034');
INSERT INTO travail VALUES('L''Oasis', 'PER0037');

INSERT INTO accomplit VALUES('TRV0001', 'PER0028');
INSERT INTO accomplit VALUES('TRV0001', 'PER0029');
INSERT INTO accomplit VALUES('TRV0002', 'PER0030');
INSERT INTO accomplit VALUES('TRV0003', 'PER0031');
INSERT INTO accomplit VALUES('TRV0003', 'PER0032');
INSERT INTO accomplit VALUES('TRV0004', 'PER0028');
INSERT INTO accomplit VALUES('TRV0004', 'PER0033');
INSERT INTO accomplit VALUES('TRV0005', 'PER0029');
INSERT INTO accomplit VALUES('TRV0005', 'PER0030');
INSERT INTO accomplit VALUES('TRV0006', 'PER0031');
INSERT INTO accomplit VALUES('TRV0007', 'PER0032');
INSERT INTO accomplit VALUES('TRV0007', 'PER0033');
INSERT INTO accomplit VALUES('TRV0008', 'PER0028');
INSERT INTO accomplit VALUES('TRV0008', 'PER0029');
INSERT INTO accomplit VALUES('TRV0009', 'PER0030');
INSERT INTO accomplit VALUES('TRV0009', 'PER0031');
INSERT INTO accomplit VALUES('TRV0010', 'PER0032');
INSERT INTO accomplit VALUES('TRV0011', 'PER0033');
INSERT INTO accomplit VALUES('TRV0011', 'PER0028');
INSERT INTO accomplit VALUES('TRV0012', 'PER0029');
INSERT INTO accomplit VALUES('TRV0012', 'PER0030');
INSERT INTO accomplit VALUES('TRV0013', 'PER0031');
INSERT INTO accomplit VALUES('TRV0013', 'PER0032');
INSERT INTO accomplit VALUES('TRV0014', 'PER0033');
INSERT INTO accomplit VALUES('TRV0015', 'PER0028');
INSERT INTO accomplit VALUES('TRV0015', 'PER0029');

INSERT INTO effectue VALUES('TRV0001', 'ENC0001', TO_DATE('05/01/2024', ‘DD/MM/YYYY'));
INSERT INTO effectue VALUES('TRV0002', 'ENC0003', TO_DATE('12/01/2024', 'DD/MM/YYYY'));
INSERT INTO effectue VALUES('TRV0003', 'ENC0005', TO_DATE('20/01/2024', 'DD/MM/YYYY'));
INSERT INTO effectue VALUES('TRV0004', 'ENC0008', TO_DATE('03/02/2024', 'DD/MM/YYYY'));
INSERT INTO effectue VALUES('TRV0005', 'ENC0010', TO_DATE('14/02/2024', 'DD/MM/YYYY'));
INSERT INTO effectue VALUES('TRV0006', 'ENC0012', TO_DATE('22/02/2024', 'DD/MM/YYYY'));
INSERT INTO effectue VALUES('TRV0007', 'ENC0015', TO_DATE('01/03/2024', 'DD/MM/YYYY'));
INSERT INTO effectue VALUES('TRV0008', 'ENC0017', TO_DATE('08/03/2024', 'DD/MM/YYYY'));
INSERT INTO effectue VALUES('TRV0009', 'ENC0019', TO_DATE('15/03/2024', 'DD/MM/YYYY'));
INSERT INTO effectue VALUES('TRV0010', 'ENC0021', TO_DATE('22/03/2024', 'DD/MM/YYYY'));
INSERT INTO effectue VALUES('TRV0011', 'ENC0023', TO_DATE('02/04/2024', 'DD/MM/YYYY'));
INSERT INTO effectue VALUES('TRV0012', 'ENC0024', TO_DATE('10/04/2024', 'DD/MM/YYYY'));
INSERT INTO effectue VALUES('TRV0013', 'ENC0025', TO_DATE('18/04/2024', 'DD/MM/YYYY'));
INSERT INTO effectue VALUES('TRV0014', 'ENC0026', TO_DATE('25/04/2024', 'DD/MM/YYYY'));
INSERT INTO effectue VALUES('TRV0015', 'ENC0027', TO_DATE('05/05/2024', 'DD/MM/YYYY'));

INSERT INTO supporte VALUES('ESP0001', 'ESP0004');
INSERT INTO supporte VALUES('ESP0003', 'ESP0004');
INSERT INTO supporte VALUES('ESP0005', 'ESP0007');
INSERT INTO supporte VALUES('ESP0006', 'ESP0008');
INSERT INTO supporte VALUES('ESP0005', 'ESP0006');
INSERT INTO supporte VALUES('ESP0009', 'ESP0012');
INSERT INTO supporte VALUES('ESP0010', 'ESP0012');
INSERT INTO supporte VALUES('ESP0011', 'ESP0012');
INSERT INTO supporte VALUES('ESP0014', 'ESP0016');
INSERT INTO supporte VALUES('ESP0013', 'ESP0016');
INSERT INTO supporte VALUES('ESP0017', 'ESP0020');
INSERT INTO supporte VALUES('ESP0019', 'ESP0020');
INSERT INTO supporte VALUES('ESP0017', 'ESP0019');
INSERT INTO supporte VALUES('ESP0021', 'ESP0023');
INSERT INTO supporte VALUES('ESP0021', 'ESP0024');
INSERT INTO supporte VALUES('ESP0022', 'ESP0023');
INSERT INTO supporte VALUES('ESP0023', 'ESP0024');
INSERT INTO supporte VALUES('ESP0026', 'ESP0028');
INSERT INTO supporte VALUES('ESP0027', 'ESP0028');
INSERT INTO supporte VALUES('ESP0026', 'ESP0027');
INSERT INTO supporte VALUES('ESP0029', 'ESP0032');
INSERT INTO supporte VALUES('ESP0030', 'ESP0031');
INSERT INTO supporte VALUES('ESP0031', 'ESP0032');
INSERT INTO supporte VALUES('ESP0033', 'ESP0036');
INSERT INTO supporte VALUES('ESP0034', 'ESP0035');
INSERT INTO supporte VALUES('ESP0037', 'ESP0039');
INSERT INTO supporte VALUES('ESP0038', 'ESP0040');
INSERT INTO supporte VALUES('ESP0037', 'ESP0040');

INSERT INTO realise VALUES('TRV0001', 'PRE0001');
INSERT INTO realise VALUES('TRV0002', 'PRE0002');
INSERT INTO realise VALUES('TRV0003', 'PRE0003');
INSERT INTO realise VALUES('TRV0004', 'PRE0001');
INSERT INTO realise VALUES('TRV0005', 'PRE0004');
INSERT INTO realise VALUES('TRV0006', 'PRE0005');
INSERT INTO realise VALUES('TRV0007', 'PRE0006');
INSERT INTO realise VALUES('TRV0008', 'PRE0002');
INSERT INTO realise VALUES('TRV0009', 'PRE0007');
INSERT INTO realise VALUES('TRV0010', 'PRE0003');
INSERT INTO realise VALUES('TRV0011', 'PRE0008');
INSERT INTO realise VALUES('TRV0012', 'PRE0009');
INSERT INTO realise VALUES('TRV0013', 'PRE0004');
INSERT INTO realise VALUES('TRV0014', 'PRE0010');
INSERT INTO realise VALUES('TRV0015', 'PRE0005');       