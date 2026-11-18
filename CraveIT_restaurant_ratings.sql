-- CraveIT: snittbetyg för restauranger i Stockholm och Uppsala
-- Fiktiva testbetyg (1.0–5.0). Uppdaterar endast befintliga restauranger.
-- Samma UPDATE-format för samtliga restauranger. Matchning på namn + stad.
-- Förutsätter att kolumnen rating finns i tabellen restaurants.
SET NAMES utf8mb4;
START TRANSACTION;

-- Stockholm
UPDATE restaurants SET rating = 3.9 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Aqui Tapas')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 4.2 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Asian Post Office')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 4.2 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Babette')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 4.2 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Bastard Burgers Medborgarplatsen')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 3.8 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Chelas')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 4.2 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Eatnam Södermalm')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 3.7 WHERE LOWER(TRIM(name)) = LOWER(TRIM('EthioStar')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 4.3 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Farang')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 4.8 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Florentine')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 3.8 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Gojo Hornstull')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 4.2 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Greken på hörnet')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 4.1 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Hermans')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 4.9 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Indio Kitchen')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 4.7 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Kebab Kitchen')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 4.7 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Koh Phangan Östermalm')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 3.7 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Kvarnen')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 4.9 WHERE LOWER(TRIM(name)) = LOWER(TRIM('La Neta City')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 4.5 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Lebanon Meza Lounge')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 4.9 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Lilla Ego')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 4.4 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Maestro')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 3.9 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Mahalo Södermalm')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 3.8 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Minh Mat')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 4.2 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Operakällaren')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 3.8 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Paganini')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 4.4 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Pelikan')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 4.7 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Pizza 08')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 4.2 WHERE LOWER(TRIM(name)) = LOWER(TRIM('PONG Nybrogatan')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 4.3 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Raamen')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 4.6 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Reload Superfood Bar')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 4.7 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Restaurang Esperia')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 4.6 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Restaurang Formosa')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 3.9 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Restaurang Kouzina')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 3.9 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Restaurang Oummi')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 4.1 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Restaurang Underbar')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 4.6 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Riche')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 4.2 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Ristorante Portofino')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 4.7 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Shanti Classic')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 4.7 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Shanti Touch of Bengal')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 4.2 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Slingerbulten')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 4.9 WHERE LOWER(TRIM(name)) = LOWER(TRIM('STHLM Brunch Club')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 4.0 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Stockholms Fisk')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 4.0 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Sturehof')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 4.0 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Tabbouli City')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 4.7 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Tennstopet')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 4.9 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Tjabba Thai')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 4.8 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Xulo')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));
UPDATE restaurants SET rating = 3.9 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Zócalo City Food Hall')) AND LOWER(TRIM(city)) = LOWER(TRIM('Stockholm'));

-- Uppsala
UPDATE restaurants SET rating = 4.8 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Ai Japansk Restaurang')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 4.6 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Amazing Thai')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 4.3 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Aspa Sushi')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 4.8 WHERE LOWER(TRIM(name)) = LOWER(TRIM('BASTA Uppsala')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 4.3 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Bastard Burgers Uppsala C')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 4.2 WHERE LOWER(TRIM(name)) = LOWER(TRIM('DIN-DIN CLUB Uppsala')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 3.8 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Domtrappkällaren')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 3.8 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Dryck & Mat')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 4.4 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Fröjas Sal')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 3.7 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Grillhouse Uppsala')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 4.6 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Güntherska Hovkonditori')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 4.5 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Hambergs Fisk')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 4.3 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Hawaii Poké Uppsala')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 4.4 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Holy Greens Uppsala')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 3.7 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Iberico Tapas & Bar')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 4.2 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Indian Mahal')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 4.4 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Jay Fu''s')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 4.2 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Jorden är blå som en apelsin')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 4.0 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Kebab House Uppsala')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 4.2 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Klostergatan 5')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 4.8 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Koh Phangan Uppsala')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 4.6 WHERE LOWER(TRIM(name)) = LOWER(TRIM('MAX Uppsala Gnista')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 4.9 WHERE LOWER(TRIM(name)) = LOWER(TRIM('MAX Uppsala Stora Torget')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 3.8 WHERE LOWER(TRIM(name)) = LOWER(TRIM('McDonald''s Uppsala Gränby Nord')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 4.6 WHERE LOWER(TRIM(name)) = LOWER(TRIM('McDonald''s Uppsala Vaksalagatan')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 4.3 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Messob')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 4.3 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Meza Uppsala')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 3.9 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Mirai Sushi & Ramen')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 4.6 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Miss Voon Uppsala')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 4.8 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Natsu Sushi City')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 4.3 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Negai Restaurang')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 4.3 WHERE LOWER(TRIM(name)) = LOWER(TRIM('O''Learys Uppsala')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 4.6 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Peppar Peppar')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 3.9 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Pinchos Uppsala City')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 4.2 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Restaurang China Uppsala')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 4.2 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Restaurang DUO')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 4.8 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Restaurang Sverre')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 4.5 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Restaurang Tzatziki')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 4.3 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Ristorante Villa Romana')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 4.6 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Taquesitoz')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 4.3 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Texas Longhorn Uppsala')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));
UPDATE restaurants SET rating = 4.5 WHERE LOWER(TRIM(name)) = LOWER(TRIM('Uppsala Banh Mi')) AND LOWER(TRIM(city)) = LOWER(TRIM('Uppsala'));

COMMIT;

-- Kontroll: betyg högst först, sedan alfabetiskt vid samma betyg
SELECT name, city, rating FROM restaurants WHERE city IN ('Stockholm', 'Uppsala') ORDER BY rating DESC, name ASC;
