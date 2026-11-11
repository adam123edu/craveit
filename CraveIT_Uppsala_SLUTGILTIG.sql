-- CraveIT Uppsala SLUTGILTIG (importunderlag) | 2026-11-09
-- Källa: CraveIT_Uppsala_utan_Tjuren.xlsx
-- Importerar endast maträtter med numeriskt pris (dishes.price NOT NULL).
-- Saknade beskrivningar lagras som NULL. Befintliga poster tas inte bort.
-- Kontrollera menyernas aktualitet: många källposter är markerade ej verifierade.
SET NAMES utf8mb4;
START TRANSACTION;

-- U001: Domtrappkällaren
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Domtrappkällaren', 'Uppsala', 'S:t Eriks gränd 15, 753 10 Uppsala', 'Svensk husmanskost, fisk, kött', 'https://domtrappkallaren.se/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Domtrappkällaren' AND city = 'Uppsala');

-- U002: BASTA Uppsala
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'BASTA Uppsala', 'Uppsala', 'Gamla torget 5, 753 20 Uppsala', 'Pizza, pasta, italienskt', 'https://www.restaurangbasta.se/restauranger/uppsala'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'BASTA Uppsala' AND city = 'Uppsala');

-- U003: Bastard Burgers Uppsala C
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Bastard Burgers Uppsala C', 'Uppsala', 'Dragarbrunnsgatan 43A, 753 20 Uppsala', 'Hamburgare, vegetariskt', 'https://bastardburgers.com/se/dagens-lunch/uppsala/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Bastard Burgers Uppsala C' AND city = 'Uppsala');

-- U004: Indian Mahal
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Indian Mahal', 'Uppsala', 'Svartbäcksgatan 73, 753 33 Uppsala', 'Indiskt, vegetariskt', 'https://indianmahal.se/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Indian Mahal' AND city = 'Uppsala');

-- U005: Restaurang Tzatziki
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Restaurang Tzatziki', 'Uppsala', 'Fyristorg 4, 753 10 Uppsala', 'Grekiskt, grillat', 'https://tzatziki.se/meny/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Restaurang Tzatziki' AND city = 'Uppsala');

-- U006: Iberico Tapas & Bar
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Iberico Tapas & Bar', 'Uppsala', 'Fyristorg 8, 753 10 Uppsala', 'Spanska tapas', 'https://iberico.nu/meny/tapas/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Iberico Tapas & Bar' AND city = 'Uppsala');

-- U007: Amazing Thai
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Amazing Thai', 'Uppsala', 'Dragarbrunnsgatan 46, 753 20 Uppsala', 'Thailändskt, soppor', 'https://www.amazingthai.se/sv'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Amazing Thai' AND city = 'Uppsala');

-- U008: Mirai Sushi & Ramen
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Mirai Sushi & Ramen', 'Uppsala', 'Råbyvägen 61A, 754 29 Uppsala', 'Sushi, ramen, japanskt', 'https://www.miraisushi.se/mirai-sushi-ramen-rabyvagen-61a/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Mirai Sushi & Ramen' AND city = 'Uppsala');

-- U009: Messob
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Messob', 'Uppsala', 'Sturegatan 4A, 753 14 Uppsala', 'Etiopiskt, eritreanskt, veganskt', 'https://restaurangmessob.se/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Messob' AND city = 'Uppsala');

-- U010: Fröjas Sal
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Fröjas Sal', 'Uppsala', 'Bäverns gränd 24, 753 19 Uppsala', 'Veganskt, etiopiskt, soppor', 'https://frojas-sal.se/sv/meny'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Fröjas Sal' AND city = 'Uppsala');

-- U011: Holy Greens Uppsala
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Holy Greens Uppsala', 'Uppsala', 'Smedsgränd 5, 753 20 Uppsala', 'Sallader, hälsomat, bowls', 'https://holygreens.se/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Holy Greens Uppsala' AND city = 'Uppsala');

-- U012: Hawaii Poké Uppsala
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Hawaii Poké Uppsala', 'Uppsala', 'Dragarbrunnsgatan 44, 753 20 Uppsala', 'Poké bowls, asiatiskt, veganskt', 'https://hawaiipoke.se/var-finns-hawaii-poke/uppsala/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Hawaii Poké Uppsala' AND city = 'Uppsala');

-- U013: Uppsala Banh Mi
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Uppsala Banh Mi', 'Uppsala', 'Vaksalagatan 30, 753 31 Uppsala', 'Vietnamesiskt, bánh mì, smörgåsar', NULL
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Uppsala Banh Mi' AND city = 'Uppsala');

-- U014: Restaurang China Uppsala
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Restaurang China Uppsala', 'Uppsala', 'Kungsängsgatan 20, 753 22 Uppsala', 'Kinesiskt, wok, dumplings', 'https://www.china3.se/start/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Restaurang China Uppsala' AND city = 'Uppsala');

-- U015: Taquesitoz
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Taquesitoz', 'Uppsala', 'Dragarbrunnsgatan 17, 753 20 Uppsala', 'Mexikanskt, tacos, burritos', 'https://www.taquesitoz.com/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Taquesitoz' AND city = 'Uppsala');

-- U016: Hambergs Fisk
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Hambergs Fisk', 'Uppsala', 'Fyristorg 8, 753 10 Uppsala', 'Fisk, skaldjur, soppor', 'https://hambergs.se/restaurang/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Hambergs Fisk' AND city = 'Uppsala');

-- U017: Kebab House Uppsala
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Kebab House Uppsala', 'Uppsala', 'Uppsala (gatuadress ej verifierad)', 'Kebab, pizza, falafel', 'https://kebabhouseuppsala.se/meny/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Kebab House Uppsala' AND city = 'Uppsala');

-- U018: Grillhouse Uppsala
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Grillhouse Uppsala', 'Uppsala', 'Rapsgatan 1G, 753 23 Uppsala', 'Grillat, mellanöstern, kebab', 'https://www.grillhouseuppsala.se/index.php/meny'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Grillhouse Uppsala' AND city = 'Uppsala');

-- U019: Jorden är blå som en apelsin
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Jorden är blå som en apelsin', 'Uppsala', 'Kungsängsesplanaden 2A, 753 42 Uppsala', 'Brunch, frukost, vegetariskt', 'https://jordenarblasomenapelsin.wordpress.com/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Jorden är blå som en apelsin' AND city = 'Uppsala');

-- U020: Güntherska Hovkonditori
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Güntherska Hovkonditori', 'Uppsala', 'Östra Ågatan 31, 753 22 Uppsala', 'Smörgåsar, bakverk, sallader', 'https://guntherska.se/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Güntherska Hovkonditori' AND city = 'Uppsala');

-- U021: DIN-DIN CLUB Uppsala
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'DIN-DIN CLUB Uppsala', 'Uppsala', 'Smedsgränd 9, 753 20 Uppsala', 'Ramen, bowls, sushirolls', 'https://dindinclub.se/meny/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'DIN-DIN CLUB Uppsala' AND city = 'Uppsala');

-- U022: Aspa Sushi
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Aspa Sushi', 'Uppsala', 'Sysslomansgatan 13, 753 11 Uppsala', 'Sushi, japanskt', 'https://www.aspasushi.se/menu?menu=meny-1'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Aspa Sushi' AND city = 'Uppsala');

-- U023: Natsu Sushi City
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Natsu Sushi City', 'Uppsala', 'Kungsgatan 34, 753 20 Uppsala', 'Sushi, poké bowls, japanskt', 'https://www.natsusushi.se/city-lunch/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Natsu Sushi City' AND city = 'Uppsala');

-- U024: Ai Japansk Restaurang
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Ai Japansk Restaurang', 'Uppsala', 'Bredgränd 14, 753 20 Uppsala', 'Ramen, sushi, japanskt', 'https://www.airestaurang.se/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Ai Japansk Restaurang' AND city = 'Uppsala');

-- U025: Pinchos Uppsala City
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Pinchos Uppsala City', 'Uppsala', 'Klostergatan 6–8, 753 20 Uppsala', 'Tapas, smårätter, internationellt', 'https://www.pinchos.se/restaurant/se-uppsala-kloster'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Pinchos Uppsala City' AND city = 'Uppsala');

-- U026: O'Learys Uppsala
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'O''Learys Uppsala', 'Uppsala', 'Dragarbrunnsgatan 36, 753 20 Uppsala', 'Amerikanskt, hamburgare, grill', 'https://olearys.com/sv-se/uppsala/food/food-menu/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'O''Learys Uppsala' AND city = 'Uppsala');

-- U027: McDonald's Uppsala Gränby Nord
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'McDonald''s Uppsala Gränby Nord', 'Uppsala', 'Takpannegatan 33, 754 60 Uppsala', 'Hamburgare, snabbmat, kyckling', 'https://www.mcdonalds.com/se/sv-se/restaurant-locator.html'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'McDonald''s Uppsala Gränby Nord' AND city = 'Uppsala');

-- U028: MAX Uppsala Stora Torget
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'MAX Uppsala Stora Torget', 'Uppsala', 'Stora Torget 6–8, 753 20 Uppsala', 'Hamburgare, snabbmat, vegetariskt', 'https://www.max.se/hitta-max/restauranger/uppsala-stora-torget/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'MAX Uppsala Stora Torget' AND city = 'Uppsala');

-- U029: Koh Phangan Uppsala
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Koh Phangan Uppsala', 'Uppsala', 'Fyristorg 2, 753 10 Uppsala', 'Thailändskt, curry, wok', 'https://kohphangan.se/uppsala/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Koh Phangan Uppsala' AND city = 'Uppsala');

-- U030: Texas Longhorn Uppsala
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Texas Longhorn Uppsala', 'Uppsala', 'Dragarbrunnsgatan 19, 753 20 Uppsala', 'Steakhouse, BBQ, grill', 'https://www.texaslonghorn.se/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Texas Longhorn Uppsala' AND city = 'Uppsala');

-- U031: Meza Uppsala
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Meza Uppsala', 'Uppsala', 'Östra Ågatan 11, 753 22 Uppsala', 'Libanesiskt, meze, grill', 'https://meza.nu/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Meza Uppsala' AND city = 'Uppsala');

-- U032: Restaurang Sverre
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Restaurang Sverre', 'Uppsala', 'Väderkvarnsgatan 24 C, Uppsala', 'Modernt skandinaviskt', 'https://www.restaurangsverre.com/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Restaurang Sverre' AND city = 'Uppsala');

-- U033: Peppar Peppar
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Peppar Peppar', 'Uppsala', 'Suttungs gränd 3, Uppsala', 'Svenskt, europeiskt', 'https://www.pepparpeppar.se/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Peppar Peppar' AND city = 'Uppsala');

-- U034: Negai Restaurang
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Negai Restaurang', 'Uppsala', 'Vaksalagatan 10, Uppsala', 'Japanskt, sushi', 'https://negai.se/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Negai Restaurang' AND city = 'Uppsala');

-- U035: Ristorante Villa Romana
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Ristorante Villa Romana', 'Uppsala', 'Gamla torget 4, Uppsala', 'Italienskt, pizza, pasta', 'https://villaromana.se/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Ristorante Villa Romana' AND city = 'Uppsala');

-- U037: Restaurang DUO
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Restaurang DUO', 'Uppsala', 'Väderkvarnsgatan 26, Uppsala', 'Modernt europeiskt', 'https://www.restaurangduo.se/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Restaurang DUO' AND city = 'Uppsala');

-- U038: Dryck & Mat
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Dryck & Mat', 'Uppsala', 'Olof Palmes plats 2, Uppsala', 'Fine dining, europeiskt', 'https://dryckochmat.se/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Dryck & Mat' AND city = 'Uppsala');

-- U039: Jay Fu's
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Jay Fu''s', 'Uppsala', 'S:t Eriks torg 8, Uppsala', 'Asiatisk fusion, steakhouse', 'https://www.jayfu.se/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Jay Fu''s' AND city = 'Uppsala');

-- U040: Miss Voon Uppsala
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Miss Voon Uppsala', 'Uppsala', 'Suttungs gränd 6, Uppsala', 'Asiatisk fusion', 'https://uppsala.missvoon.se/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Miss Voon Uppsala' AND city = 'Uppsala');

-- U041: Klostergatan 5
INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Klostergatan 5', 'Uppsala', 'Klostergatan 5, Uppsala', 'Bistro, modernt europeiskt', 'https://klostergatanfem.se/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Klostergatan 5' AND city = 'Uppsala');

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Löjrom 30 g', 'Smörstekt brioche, vispad smetana, picklad rödlök, dill och citron', 215.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Löjrom 30 g' AND d.price = 215.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kantarell', 'Lättstuvade och gratinerade kantareller på ljust bröd med västerbottensflarn, balsamico, syrad silverlök och sallad', 160.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kantarell' AND d.price = 160.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Carpaccio', 'Tunnskivad svensk ryggbiff, tryffelkräm, picklad svamp, kastanj och rönnbär', 170.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Carpaccio' AND d.price = 170.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Pilgrimsmussla', 'Halstrade pilgrimsmusslor, pumpapuré, picklad morot, rättika och musselsås', 175.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Pilgrimsmussla' AND d.price = 175.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Hjort', 'Potatiskaka, smörstekta kantareller, rotselleri och svartvinbärssås', 375.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Hjort' AND d.price = 375.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Oxfilé tournedos', 'Friterad krosspotatis med parmesan och persilja, bearnaisesås, haricots verts och körsbärstomater', 395.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Oxfilé tournedos' AND d.price = 395.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Bakad pumpa', 'Butternutpumpa med sojafärs och surkål, potatis- och pumpapuré, pumpafrön, lingon och sirapsgräddsås', 275.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Bakad pumpa' AND d.price = 275.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Hälleflundra', 'Blomkåls- och potatispuré, brynt smörsås, picklad kålrabbi och trattkantareller', 385.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Hälleflundra' AND d.price = 385.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Lamm', 'Långlagat lammlägg, potatispuré med Västerbottensost, morot, prosciutto, rödvinssås och brysselkål', 325.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Lamm' AND d.price = 325.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Köttbullar', 'Potatispuré, pressgurka, rårörda lingon och gräddsås', 285.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Köttbullar' AND d.price = 285.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Wallenbergare', NULL, 179.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Wallenbergare' AND d.price = 179.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Köttbullar (lunch)', NULL, 185.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Köttbullar (lunch)' AND d.price = 185.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Domtrappans räksmörgås', NULL, 219.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Domtrappans räksmörgås' AND d.price = 219.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Västerbotten Cheese', 'Briochebröd, svenskt nötkött, cheddar, emmentaler, gul lök och dressing med Västerbottensost', 155.00, r.id
FROM restaurants r
WHERE r.name = 'Bastard Burgers Uppsala C' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Västerbotten Cheese' AND d.price = 155.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Texas Bacon & BBQ', 'Svenskt nötkött, bacon, rödlök, sallad, dubbel ost, BBQ-sås och chipotledressing', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Bastard Burgers Uppsala C' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Texas Bacon & BBQ' AND d.price = 179.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Notorious Chili Cheese', 'Svenskt nötkött, jalapeñodressing, rödlök, dubbel ost, chili cheese och jalapeño', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Bastard Burgers Uppsala C' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Notorious Chili Cheese' AND d.price = 179.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'London Truffle', 'Tryffelmajonnäs, dubbel ost, picklad rödlök och sallad', 165.00, r.id
FROM restaurants r
WHERE r.name = 'Bastard Burgers Uppsala C' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'London Truffle' AND d.price = 165.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'New York Original', 'Svenskt nötkött, tomat, sallad, dubbel ost, originaldressing och rödlök', 165.00, r.id
FROM restaurants r
WHERE r.name = 'Bastard Burgers Uppsala C' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'New York Original' AND d.price = 165.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'The Bastard Classic Cheese', 'Svenskt nötkött, pickles, dubbel ost, majonnäs, senap, ketchup och gul lök', 165.00, r.id
FROM restaurants r
WHERE r.name = 'Bastard Burgers Uppsala C' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'The Bastard Classic Cheese' AND d.price = 165.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Luleå Cheese', 'Svenskt nötkött, dubbel ost, rödlök och gurk- och jalapeñodressing', 165.00, r.id
FROM restaurants r
WHERE r.name = 'Bastard Burgers Uppsala C' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Luleå Cheese' AND d.price = 165.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Double Cheese', 'Två köttpuckar på 55 gram, gul lök och dubbel ost', 165.00, r.id
FROM restaurants r
WHERE r.name = 'Bastard Burgers Uppsala C' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Double Cheese' AND d.price = 165.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Double New York Original', 'Dubbelburgare med nötkött, tomat, sallad, ost, originaldressing och rödlök', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Bastard Burgers Uppsala C' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Double New York Original' AND d.price = 199.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Double London Truffle', 'Dubbelburgare med nötkött, tryffelmajonnäs, ost, picklad rödlök och sallad', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Bastard Burgers Uppsala C' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Double London Truffle' AND d.price = 199.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Crispy Chicken Parmesan', 'Friterad kyckling, parmesandressing, sallad, tomat, picklad rödlök och ost', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Bastard Burgers Uppsala C' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Crispy Chicken Parmesan' AND d.price = 179.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Crispy Chicken New York Original', 'Friterad kyckling, tomat, sallad, ost, originaldressing och rödlök', 165.00, r.id
FROM restaurants r
WHERE r.name = 'Bastard Burgers Uppsala C' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Crispy Chicken New York Original' AND d.price = 165.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Grillost Ayia Napa Sweet N'' Hot', 'Svensk grillost, picklad rödlök, tomat, sallad och jalapeñodressing', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Bastard Burgers Uppsala C' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Grillost Ayia Napa Sweet N'' Hot' AND d.price = 129.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Grillost New York Original', 'Svensk grillost, tomat, sallad, originaldressing och rödlök', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Bastard Burgers Uppsala C' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Grillost New York Original' AND d.price = 129.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Grillost London Truffle', 'Svensk grillost, tryffelmajonnäs, picklad rödlök och sallad', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Bastard Burgers Uppsala C' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Grillost London Truffle' AND d.price = 129.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'No Chicken New York Original', 'Växtbaserad No Chicken-burgare, tomat, sallad, originaldressing och rödlök', 135.00, r.id
FROM restaurants r
WHERE r.name = 'Bastard Burgers Uppsala C' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'No Chicken New York Original' AND d.price = 135.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Papadam', 'Krispigt kryddat bröd med mango chutney', 40.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Papadam' AND d.price = 40.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Vegetarisk samosa', 'Två vegetariska piroger med sweet chilisås', 45.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Vegetarisk samosa' AND d.price = 45.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kyckling samosa', 'Två piroger med kycklingfärs och sweet chilisås', 60.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kyckling samosa' AND d.price = 60.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Friterad kyckling', 'Kycklingfilé med sweet chilisås', 60.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Friterad kyckling' AND d.price = 60.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Crispy scampi', 'Friterade räkor med sweet chilisås', 69.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Crispy scampi' AND d.price = 69.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Chilli Paneer', 'Hemgjord ost med paprika, lök, chili och krämig sås', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Chilli Paneer' AND d.price = 179.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Pachrangi', 'Blandade grönsaker i indisk vegetarisk sås', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Pachrangi' AND d.price = 179.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Dal Makhani', 'Gula linser med tomat, lök, koriander och krämig sås', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Dal Makhani' AND d.price = 179.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Navratna Korma', 'Blandade grönsaker och paneer med yoghurt, cashewnötter, smör och gräddsås', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Navratna Korma' AND d.price = 159.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Malai Mumbai', 'Blandade grönsaker, hemgjord ost, cashewnötter och yoghurtkrämsås', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Malai Mumbai' AND d.price = 189.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Aloo Gobi', 'Blomkål och potatis med spiskummin och koriander i indisk sås', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Aloo Gobi' AND d.price = 179.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kyckling tikka masala', 'Grillad kycklingfilé med tomatsås och grädde', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kyckling tikka masala' AND d.price = 199.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Lamm tikka masala', 'Grillad lammfilé med tomatsås och grädde', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Lamm tikka masala' AND d.price = 209.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Scampi tikka masala', 'Grillade tigerräkor med tomatsås och grädde', 229.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Scampi tikka masala' AND d.price = 229.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Mix tikka masala', 'Kyckling, lamm, scampi och hemgjord ost med tomatsås och grädde', 245.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Mix tikka masala' AND d.price = 245.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kyckling korma', 'Kormasås med cashewnötter och russin; serveras med ris', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kyckling korma' AND d.price = 189.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Lamm korma', 'Kormasås med cashewnötter och russin; serveras med ris', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Lamm korma' AND d.price = 209.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kyckling madras', 'Stark sydindisk curry med kokoskrämsås; serveras med ris', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kyckling madras' AND d.price = 189.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Lamm madras', 'Stark curry med kokoskrämsås; serveras med ris', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Lamm madras' AND d.price = 209.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kyckling vindaloo', 'Stark sydindisk sås med vitlök och yoghurt; serveras med ris', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kyckling vindaloo' AND d.price = 189.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Lamm vindaloo', 'Stark sydindisk sås med vitlök och yoghurt; serveras med ris', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Lamm vindaloo' AND d.price = 209.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Paneer palak', 'Hemgjord ost med spenat och vitlök i currysås; serveras med ris', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Paneer palak' AND d.price = 189.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kyckling palak', 'Kyckling med spenat och vitlök i currysås; serveras med ris', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kyckling palak' AND d.price = 189.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Garides Sfoliata', 'Smördegsinbakade vitlöksmarinerade räkor med pilaffris och tzatziki; pinjenötter', 325.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Tzatziki' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Garides Sfoliata' AND d.price = 325.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Paidakia', 'Grillade lammracks med tzatziki och friterad potatis', 385.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Tzatziki' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Paidakia' AND d.price = 385.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Gemista', 'Risfylld paprika och tomat med grönsaker och mynta, tzatziki och friterad potatis', 245.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Tzatziki' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Gemista' AND d.price = 245.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Burger Ipografi', 'Nötfärsburgare med fetaost, tzatziki och bifftomat, friterad potatis', 225.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Tzatziki' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Burger Ipografi' AND d.price = 225.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Pikilia', 'Grekisk grilltallrik med lammracks, nötfärsbiff, fläskspett, tzatziki och friterad potatis', 325.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Tzatziki' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Pikilia' AND d.price = 325.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Fileto Rollo Gemisto', 'Fläskfilérullader med fetaoströra, rödvinssås, tzatziki och friterad potatis', 285.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Tzatziki' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Fileto Rollo Gemisto' AND d.price = 285.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Baklava', 'Grekisk bakelse med lättvispad grädde och färska bär', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Tzatziki' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Baklava' AND d.price = 125.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Crème Caramelle', 'Grekisk brylépudding med lättvispad grädde och färska bär', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Tzatziki' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Crème Caramelle' AND d.price = 125.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Giaourti me Meli', 'Grekisk yoghurt med valnötter, honung och färska bär', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Tzatziki' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Giaourti me Meli' AND d.price = 125.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Chokladtårta', 'Hembakad chokladtårta med hallonsås, grädde och bär', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Tzatziki' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Chokladtårta' AND d.price = 125.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Vaniljglass', 'Vaniljglass med hallonsås, grädde och färska bär', 110.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Tzatziki' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Vaniljglass' AND d.price = 110.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Husets sorbet', 'Två kulor sorbet; dagens smak', 95.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Tzatziki' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Husets sorbet' AND d.price = 95.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Steak Tartare', 'Råbiff med tryffelmajonnäs, rostad lök, brödkross och vaktelägg', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Steak Tartare' AND d.price = 129.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Tartar de Salmón', 'Het laxtartar med avokado, stenbitsrom, citruspärlor och krispigt tacoskal', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Tartar de Salmón' AND d.price = 129.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Aceitunas Marinadas', 'Spanska oliver marinerade i färska örter', 65.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Aceitunas Marinadas' AND d.price = 65.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Pan con Tomate', 'Rostat bröd med färskriven tomat, olivolja och manchego', 65.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Pan con Tomate' AND d.price = 65.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Ensalada de Jamón Serrano', 'Ruccola med manchego, krutonger, melon och serranoskinka', 109.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Ensalada de Jamón Serrano' AND d.price = 109.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Tabla de Quesos', 'Manchego, azul och cabra med marconamandlar och fröknäcke', 239.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Tabla de Quesos' AND d.price = 239.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Tabla de Ibéricos', 'Serranoskinka, cecina och ibericoskinka med konfiterad vitlök och rostat bröd', 239.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Tabla de Ibéricos' AND d.price = 239.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Secreto Ibérico', 'Grillad ibericogris med pimentonrostad majskräm och Pedro Ximénez-glaze', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Secreto Ibérico' AND d.price = 189.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Pulpo a la Parrilla', 'Grillad bläckfiskarm med pimentonmajonnäs och potatiskrisp', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Pulpo a la Parrilla' AND d.price = 159.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Taco de Carne', 'Smashad högrevstaco med coleslaw och tomatsalsa', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Taco de Carne' AND d.price = 129.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Tortilla de Patata', 'Spansk potatis- och lökomelett med karamelliserad lök', 85.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Tortilla de Patata' AND d.price = 85.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Verduras a la Plancha', 'Sauterade grönsaker med gräslöks- och basilikapesto, manchego och mandlar', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Verduras a la Plancha' AND d.price = 129.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Solomillo de Ternera', 'Grillad svensk oxfilé med chimichurri och lufttorkad skinka', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Solomillo de Ternera' AND d.price = 199.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Croqueta de Pollo', 'Kycklingkrokett med vitlöksaioli, chiliglaze och picklade padrónpaprikor', 99.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Croqueta de Pollo' AND d.price = 99.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Atún con Pico de Gallo', 'Halstrad tonfisk med tomatsalsa, mandelvinägrett och ingefära', 175.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Atún con Pico de Gallo' AND d.price = 175.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Queso Frito', 'Friterad ost från Menorca med körsbär och citruskompott', 105.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Queso Frito' AND d.price = 105.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'La Bomba', 'Potatis- och tryffelkrokett med kryddig lammfärs', 95.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'La Bomba' AND d.price = 95.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Gambas al Ajillo', 'Scampi med vitlök och chili', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Gambas al Ajillo' AND d.price = 129.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Gambas al Jengibre', 'Scampi med ingefära och chili', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Gambas al Jengibre' AND d.price = 129.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Patatas Bravas', 'Friterad potatis med tomatsås och aioli', 75.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Patatas Bravas' AND d.price = 75.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Pimientos de Padrón', 'Padrónpaprikor med vitlök och citrus', 79.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Pimientos de Padrón' AND d.price = 79.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Chistorras', 'Spansk korv med sötpotatispuré', 95.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Chistorras' AND d.price = 95.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Saquitos Fritos', 'Svampknyten med tryffel i svampbuljong', 109.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Saquitos Fritos' AND d.price = 109.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kanom Pang Na Moo', 'Friterat thailändskt bröd med fläskfärs och kryddor', 98.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kanom Pang Na Moo' AND d.price = 98.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Pha Pié', 'Handgjorda vegetariska vårrullar med krispigt skal', 98.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Pha Pié' AND d.price = 98.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Satay kyckling', 'Två grillade kycklingspett med jordnötssås', 98.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Satay kyckling' AND d.price = 98.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Satay räkor', 'Två grillade räkspett med jordnötssås', 119.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Satay räkor' AND d.price = 119.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Tom Ka Gai', 'Kokosmjölkssoppa med kyckling, citrongräs, galanga, svamp och koriander', 119.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Tom Ka Gai' AND d.price = 119.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Tom Yam Gai', 'Klar kryddig kycklingsoppa med citrongräs, galanga, svamp och limeblad', 119.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Tom Yam Gai' AND d.price = 119.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Tom Yam Gong', 'Kryddig räksoppa med kokosmjölk, citrongräs, galanga och limeblad', 139.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Tom Yam Gong' AND d.price = 139.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Bed Pad Cha', 'Wokad anka med aubergine, thailändska örter, ostronsås och soja', 229.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Bed Pad Cha' AND d.price = 229.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Chu Chi Gong', 'Räkor i röd curry med basilika, limeblad och kokosmjölk', 219.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Chu Chi Gong' AND d.price = 219.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Chu Chi Phla', 'Lax i röd curry med limeblad, basilika, paprika och kokosmjölk', 219.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Chu Chi Phla' AND d.price = 219.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Gai Nam Daeng', 'Friterad kyckling i söt röd sås med tomatpuré, babymajs och sesam', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Gai Nam Daeng' AND d.price = 189.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Geng Ped Bed Yang', 'Anka i röd curry med aubergine, rambutan, vindruvor, ananas och kokosmjölk', 229.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Geng Ped Bed Yang' AND d.price = 229.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Grön Curry', 'Grön curry med kokosmjölk, grönsaker och örter; val av kyckling, nöt, fläsk eller tofu', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Grön Curry' AND d.price = 199.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Gul Curry', 'Gul curry med kokosmjölk, potatis och grönsaker; val av protein', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Gul Curry' AND d.price = 199.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Khao Pad kyckling', 'Stekt ris med ägg, lök, tomat, ostronsås och soja', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Khao Pad kyckling' AND d.price = 189.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Khao Pad räkor', 'Stekt ris med räkor, ägg, lök, tomat, ostronsås och soja', 219.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Khao Pad räkor' AND d.price = 219.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kyckling med Cashewnötter', 'Friterad kyckling wokad med cashewnötter, grönsaker och ostronsås', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kyckling med Cashewnötter' AND d.price = 189.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Massaman Curry', 'Massamancurry med kokosmjölk, potatis, lök och jordnötston; val av protein', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Massaman Curry' AND d.price = 199.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Pad Kra Pao kyckling', 'Wok med kyckling, basilika, chili och vitlök', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Pad Kra Pao kyckling' AND d.price = 189.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Pad Thai kyckling', 'Risnudlar med kyckling, ägg, grönsaker, tamarindsås och jordnötter', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Pad Thai kyckling' AND d.price = 189.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Pad Thai räkor', 'Risnudlar med räkor, ägg, grönsaker, tamarindsås och jordnötter', 229.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Pad Thai räkor' AND d.price = 229.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Panaeng Curry', 'Mild curry med kokosmjölk, röd currypasta och jordnötston; protein varierar', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Panaeng Curry' AND d.price = 199.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Röd Curry', 'Röd curry med kokosmjölk, grönsaker och örter; val av protein', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Röd Curry' AND d.price = 199.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Sushi 9 bitar', '4 maki och 5 nigiri', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Sushi 9 bitar' AND d.price = 129.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Sushi 11 bitar', '4 maki och 7 nigiri', 149.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Sushi 11 bitar' AND d.price = 149.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Sushi 13 bitar', '5 maki och 8 nigiri', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Sushi 13 bitar' AND d.price = 169.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Sushi 16 bitar', '6 maki och 10 nigiri', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Sushi 16 bitar' AND d.price = 189.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Sushi 20 bitar', '8 maki och 12 nigiri', 269.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Sushi 20 bitar' AND d.price = 269.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Sushi 30 bitar', '10 maki och 20 nigiri', 399.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Sushi 30 bitar' AND d.price = 399.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Sushi 50 bitar', '20 maki och 30 nigiri', 649.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Sushi 50 bitar' AND d.price = 649.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Sushi 70 bitar', '30 maki och 40 nigiri', 929.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Sushi 70 bitar' AND d.price = 929.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kappa maki', 'Friterade grönsaker, avokado och gurka, toppad med avokado', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kappa maki' AND d.price = 159.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Vegetarisk deluxe rulle', 'Avokado, gurka, sallad, marinerad rödlök och färskostkräm', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Vegetarisk deluxe rulle' AND d.price = 159.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Vegetarisk sushi 10 bitar', '6 nigiri och 4 vegetariska rullar', 139.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Vegetarisk sushi 10 bitar' AND d.price = 139.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Vegetarisk sushi 12 bitar', '8 nigiri och 4 vegetariska rullar', 149.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Vegetarisk sushi 12 bitar' AND d.price = 149.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Lax sushi 10 bitar', NULL, 169.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Lax sushi 10 bitar' AND d.price = 169.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Lax sushi 12 bitar', NULL, 189.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Lax sushi 12 bitar' AND d.price = 189.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Avokado nigiri 10 bitar', NULL, 149.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Avokado nigiri 10 bitar' AND d.price = 149.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Lax och avokado 10 bitar', '5 lax och 5 avokado', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Lax och avokado 10 bitar' AND d.price = 169.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Lax och räkor 10 bitar', '5 lax och 5 räkor', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Lax och räkor 10 bitar' AND d.price = 169.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Nigiri mix 10 bitar', NULL, 179.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Nigiri mix 10 bitar' AND d.price = 179.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Nigiri combo 15 bitar', NULL, 239.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Nigiri combo 15 bitar' AND d.price = 239.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Temaki', 'Sjögrässtrut med lax, tonfisk, avokado, gräslök och masagorom', 79.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Temaki' AND d.price = 79.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Vegetarisk temaki', 'Sjögrässtrut med friterade grönsaker, avokado, gräslök och sallad', 79.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Vegetarisk temaki' AND d.price = 79.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Gyoza', '4 stekta dumplings med ris, sallad och dumplingsås; kyckling eller vegetarisk', 89.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Gyoza' AND d.price = 89.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Ceviche', 'Sotad lax med avokado, gurka, majonnäs, stark sås och nachochips', 89.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Ceviche' AND d.price = 89.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Yakitori', '3 kycklingspett med ris och sallad', 89.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Yakitori' AND d.price = 89.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Liten sashimi', '5 bitar rå fiskfilé', 79.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Liten sashimi' AND d.price = 79.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Gomawakame', 'Sjögrässallad med sesamfrön', 59.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Gomawakame' AND d.price = 59.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Edamame', 'Kokta sojabönor med flingsalt', 59.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Edamame' AND d.price = 59.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kimchi', NULL, 69.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kimchi' AND d.price = 69.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Chuka ika', 'Bläckfisksallad', 69.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Chuka ika' AND d.price = 69.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Miso Ramen', 'Nudlar i misobaserad fläskbuljong med bräserat fläsk, ägg, salladslök och grönsaker', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Miso Ramen' AND d.price = 159.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Tonkotsu Ramen', 'Nudlar i rik fläskbuljong med bräserat fläsk, ägg, salladslök och böngroddar', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Tonkotsu Ramen' AND d.price = 159.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Shoyu Ramen', 'Nudlar i sojabaserad kycklingbuljong med bräserat fläsk, ägg, salladslök, böngroddar och bambuskott', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Shoyu Ramen' AND d.price = 159.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Vegetarisk Ramen', 'Nudlar i vegetarisk misobuljong med grönsaker', 149.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Vegetarisk Ramen' AND d.price = 149.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Spicy Miso Ramen', 'Nudlar i kryddig misobaserad fläskbuljong med bräserat fläsk, ägg, salladslök och grönsaker', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Spicy Miso Ramen' AND d.price = 159.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Taiwan Ramen', 'Nudlar i kycklingbuljong med kryddigt nötkött, vitlök, ägg, salladslök, böngroddar och gräslök', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Taiwan Ramen' AND d.price = 159.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Zigni/Key Wot', 'Nötgryta med berberesås och kryddsmör, medelstark', 147.00, r.id
FROM restaurants r
WHERE r.name = 'Messob' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Zigni/Key Wot' AND d.price = 147.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Tibs/Kulwa', 'Grytbitar med lök, tomat, grön chili, vitlök och kryddsmör', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Messob' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Tibs/Kulwa' AND d.price = 159.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Minshetabish', 'Köttfärsgryta med östafrikanska kryddor och kryddsmör', 147.00, r.id
FROM restaurants r
WHERE r.name = 'Messob' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Minshetabish' AND d.price = 147.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Dorho Tsebhi/Doro Wot', 'Kyckling i berberesås och kryddsmör, med hårdkokt ägg', 147.00, r.id
FROM restaurants r
WHERE r.name = 'Messob' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Dorho Tsebhi/Doro Wot' AND d.price = 147.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Shiro', 'Kikärtsgryta i mild berberesås', 137.00, r.id
FROM restaurants r
WHERE r.name = 'Messob' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Shiro' AND d.price = 137.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Timtimo/Misr', 'Gula linser med lök, vitlök och örter', 137.00, r.id
FROM restaurants r
WHERE r.name = 'Messob' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Timtimo/Misr' AND d.price = 137.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Sojagryta', 'Sojabitar i berberesås', 137.00, r.id
FROM restaurants r
WHERE r.name = 'Messob' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Sojagryta' AND d.price = 137.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Blandad Allitcha', 'Potatis, morötter, paprika och haricots verts i örtsås', 137.00, r.id
FROM restaurants r
WHERE r.name = 'Messob' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Blandad Allitcha' AND d.price = 137.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Hamli/Gomen', 'Spenat stekt i vitlöksolja och milda örter', 137.00, r.id
FROM restaurants r
WHERE r.name = 'Messob' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Hamli/Gomen' AND d.price = 137.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Sojafärsgryta', 'Sojafärs med lök, vitlök och örter', 137.00, r.id
FROM restaurants r
WHERE r.name = 'Messob' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Sojafärsgryta' AND d.price = 137.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Silsi/Tsom Wot', 'Berberesås med lök och husets kryddor', 137.00, r.id
FROM restaurants r
WHERE r.name = 'Messob' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Silsi/Tsom Wot' AND d.price = 137.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Vitkålsallitcha', 'Vitkål, morötter och paprika med örter och vitlök', 137.00, r.id
FROM restaurants r
WHERE r.name = 'Messob' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Vitkålsallitcha' AND d.price = 137.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Extra injerabröd', 'Traditionellt surdegsbröd med bland annat teff', 15.00, r.id
FROM restaurants r
WHERE r.name = 'Messob' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Extra injerabröd' AND d.price = 15.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Ayib', 'Traditionell smulost', 30.00, r.id
FROM restaurants r
WHERE r.name = 'Messob' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Ayib' AND d.price = 30.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Husets yoghurt', 'Yoghurt med vitlök och persilja', 15.00, r.id
FROM restaurants r
WHERE r.name = 'Messob' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Husets yoghurt' AND d.price = 15.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Komidere/Timatim selata', 'Tomatsallad med lök, chili, citron, olja och örter', 75.00, r.id
FROM restaurants r
WHERE r.name = 'Messob' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Komidere/Timatim selata' AND d.price = 75.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Tofutallrik', 'Grillad tofu med sallad, tomat, lök, gurka, oliver, potatis, avokado och vitlökssås', 155.00, r.id
FROM restaurants r
WHERE r.name = 'Fröjas Sal' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Tofutallrik' AND d.price = 155.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Etiopisk vegansk blandad tallrik', 'Injera med fem olika grytor, bland annat spenat, linser, alicha och sojabaserad zigni', 175.00, r.id
FROM restaurants r
WHERE r.name = 'Fröjas Sal' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Etiopisk vegansk blandad tallrik' AND d.price = 175.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Tomatgryta med ris', 'Vegansk tomatgryta med grönsaker, serverad med ris', 140.00, r.id
FROM restaurants r
WHERE r.name = 'Fröjas Sal' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Tomatgryta med ris' AND d.price = 140.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Pasta Tortelloni', 'Vegansk tortellonipasta', 135.00, r.id
FROM restaurants r
WHERE r.name = 'Fröjas Sal' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Pasta Tortelloni' AND d.price = 135.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kokos-currygryta med ris', 'Kokosgryta med grönsaker, ingefära, curry, gurkmeja och bönor, serveras med ris', 140.00, r.id
FROM restaurants r
WHERE r.name = 'Fröjas Sal' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kokos-currygryta med ris' AND d.price = 140.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Vegansk soppa', 'Röda linser, morot, ingefära, curry och spiskummin', 55.00, r.id
FROM restaurants r
WHERE r.name = 'Fröjas Sal' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Vegansk soppa' AND d.price = 55.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Thai-ish', 'Val av kyckling eller vegobites; svart råris, asiatisk coleslaw, broccoli, spenat, böngroddar, koriander, cashew, chili och mango-limedressing', 157.00, r.id
FROM restaurants r
WHERE r.name = 'Holy Greens Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Thai-ish' AND d.price = 157.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Beef Vietnam', 'Val av nötkött eller vegobites; glasnudlar, gurka, picklad morot, rödkål, chili, salladslök, böngroddar, koriander, jordnötter och jordnöt-limedressing', 156.00, r.id
FROM restaurants r
WHERE r.name = 'Holy Greens Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Beef Vietnam' AND d.price = 156.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Holy Guacamole', 'Val av kyckling eller vegobites; svart råris, guacamole, majs, paprika, picklad rödlök, majschips och paprika-chilidressing', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Holy Greens Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Holy Guacamole' AND d.price = 159.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Avogoodness', 'Val av kyckling eller vegobites; svart råris, avokado, broccoli, rödkål, citroncrème, rostad schalottenlök och green-goddessdressing', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Holy Greens Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Avogoodness' AND d.price = 159.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Holy Caesar', NULL, 151.00, r.id
FROM restaurants r
WHERE r.name = 'Holy Greens Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Holy Caesar' AND d.price = 151.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Holylulu', NULL, 149.00, r.id
FROM restaurants r
WHERE r.name = 'Holy Greens Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Holylulu' AND d.price = 149.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Harvest Bowl', NULL, 156.00, r.id
FROM restaurants r
WHERE r.name = 'Holy Greens Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Harvest Bowl' AND d.price = 156.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Asiatisk Räka', NULL, 157.00, r.id
FROM restaurants r
WHERE r.name = 'Holy Greens Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Asiatisk Räka' AND d.price = 157.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Laxokado', NULL, 157.00, r.id
FROM restaurants r
WHERE r.name = 'Holy Greens Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Laxokado' AND d.price = 157.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Mexicali', NULL, 156.00, r.id
FROM restaurants r
WHERE r.name = 'Holy Greens Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Mexicali' AND d.price = 156.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Grönsakslandet vegansk', NULL, 134.00, r.id
FROM restaurants r
WHERE r.name = 'Holy Greens Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Grönsakslandet vegansk' AND d.price = 134.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Seoul Bowl', NULL, 159.00, r.id
FROM restaurants r
WHERE r.name = 'Holy Greens Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Seoul Bowl' AND d.price = 159.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Avoloha', 'Val av protein, ris, sallad, avokado, mango, edamame, picklad rödkål, chilimajo, ingefära och sesam', 175.00, r.id
FROM restaurants r
WHERE r.name = 'Hawaii Poké Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Avoloha' AND d.price = 175.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Original', 'Val av protein, ris, sallad, avokado, sjögräs, gurka, kålsallad, picklad rödlök, sojamajo, ingefära och furikake', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Hawaii Poké Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Original' AND d.price = 169.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Honululu', 'Val av protein, svart ris, sallad, mango, broccoli, sojamarinerad gurka, morot, picklad rödkål, ingefära, kokos och gomasås', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Hawaii Poké Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Honululu' AND d.price = 169.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Umami Dreams', 'Lax och tonfisk, svart ris, ägg, kimchi, gurka, kålsallad, salladslök, sojamajo, sriracha, ingefära och furikake', 198.00, r.id
FROM restaurants r
WHERE r.name = 'Hawaii Poké Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Umami Dreams' AND d.price = 198.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Avocado Bowl', 'Avokado, ris, mango, morot, edamame, picklad rödkål, chilimajo, ingefära och chilifurikake', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Hawaii Poké Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Avocado Bowl' AND d.price = 159.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Teriyaki', 'Val av protein, ris, edamame, morot, gurka, picklad rödkål, chilimajo och krispig lök', 175.00, r.id
FROM restaurants r
WHERE r.name = 'Hawaii Poké Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Teriyaki' AND d.price = 175.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Yakiniku', 'Val av protein, ris, broccoli, kimchi, gurka, kålsallad, picklad rödlök, salladslök, sojamajo, sriracha och furikake', 175.00, r.id
FROM restaurants r
WHERE r.name = 'Hawaii Poké Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Yakiniku' AND d.price = 175.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Chicken Katsu', 'Katsukyckling, ris, kålsallad, edamame, picklad rödkål, salladslök, ingefära, katsusås, sojamajo och sesam', 175.00, r.id
FROM restaurants r
WHERE r.name = 'Hawaii Poké Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Chicken Katsu' AND d.price = 175.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Tempura Shrimps', 'Tre eller fem tempuraräkor med chilimajo och kålsallad', 55.00, r.id
FROM restaurants r
WHERE r.name = 'Hawaii Poké Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Tempura Shrimps' AND d.price = 55.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Nachos Side', 'Liten portion nachos', 39.00, r.id
FROM restaurants r
WHERE r.name = 'Hawaii Poké Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Nachos Side' AND d.price = 39.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kimchi Side', 'Fermenterad vegansk kimchi', 49.00, r.id
FROM restaurants r
WHERE r.name = 'Hawaii Poké Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kimchi Side' AND d.price = 49.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Mango Side', 'Liten portion mango', 39.00, r.id
FROM restaurants r
WHERE r.name = 'Hawaii Poké Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Mango Side' AND d.price = 39.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Spicy Carrots Side', 'Liten portion kryddiga morötter', 45.00, r.id
FROM restaurants r
WHERE r.name = 'Hawaii Poké Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Spicy Carrots Side' AND d.price = 45.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Broccoli Side', 'Liten portion broccoli', 49.00, r.id
FROM restaurants r
WHERE r.name = 'Hawaii Poké Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Broccoli Side' AND d.price = 49.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Luau Bowl', 'Smoothiebowl med mango, passionsfrukt och ananas, toppad med banan, granola och kokos-hallonströssel', 85.00, r.id
FROM restaurants r
WHERE r.name = 'Hawaii Poké Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Luau Bowl' AND d.price = 85.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Hula Bowl', 'Smoothiebowl med grönkål, avokado, banan, citron och äpple, toppad med banan, granola och kokos-hallonströssel', 85.00, r.id
FROM restaurants r
WHERE r.name = 'Hawaii Poké Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Hula Bowl' AND d.price = 85.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Brownie', 'Brownie med chokladbitar', 39.00, r.id
FROM restaurants r
WHERE r.name = 'Hawaii Poké Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Brownie' AND d.price = 39.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Mini Raspberry Chocolate Ball', 'Havre- och chokladboll med mockasmak, vegansk choklad och hallon', 15.00, r.id
FROM restaurants r
WHERE r.name = 'Hawaii Poké Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Mini Raspberry Chocolate Ball' AND d.price = 15.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Chocolate Coconut Ball', 'Havre- och chokladboll med mockasmak och kokos', 25.00, r.id
FROM restaurants r
WHERE r.name = 'Hawaii Poké Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Chocolate Coconut Ball' AND d.price = 25.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Stekt ris', 'Stekt ris med kyckling', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Stekt ris' AND d.price = 159.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kycklinggryta', 'Röd curry och kokosmjölk', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kycklinggryta' AND d.price = 179.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Friterade tempuraräkor med ris (10 st)', 'Tempuraräkor', 177.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Friterade tempuraräkor med ris (10 st)' AND d.price = 177.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Friterade vårrullar (6 st)', NULL, 65.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Friterade vårrullar (6 st)' AND d.price = 65.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Friterad kyckling med ris', NULL, 159.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Friterad kyckling med ris' AND d.price = 159.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kyckling med cashewnötter', NULL, 179.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kyckling med cashewnötter' AND d.price = 179.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Krapao biff', NULL, 189.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Krapao biff' AND d.price = 189.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Friterade kycklingdumplings', NULL, 75.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Friterade kycklingdumplings' AND d.price = 75.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Bondens bönost', NULL, 79.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Bondens bönost' AND d.price = 79.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Tusenårsägg', NULL, 105.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Tusenårsägg' AND d.price = 105.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'General biff', 'Stark', 109.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'General biff' AND d.price = 109.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Gurka med vitlöksmousse', 'Gurka med krämig vitlöksmousse', 89.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Gurka med vitlöksmousse' AND d.price = 89.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Taquesitoz', 'Två majstortillas med färskost, halloumi och kalkon', 79.00, r.id
FROM restaurants r
WHERE r.name = 'Taquesitoz' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Taquesitoz' AND d.price = 79.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Alitas', 'Sex friterade kycklingvingar med chipotlemajonnäs och persilja', 89.00, r.id
FROM restaurants r
WHERE r.name = 'Taquesitoz' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Alitas' AND d.price = 89.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Pico de gallo', 'Tomat, gul lök, koriander och jalapeño med nachos', 59.00, r.id
FROM restaurants r
WHERE r.name = 'Taquesitoz' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Pico de gallo' AND d.price = 59.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Nachitos', 'Nachos med guacamole och salsa', 89.00, r.id
FROM restaurants r
WHERE r.name = 'Taquesitoz' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Nachitos' AND d.price = 89.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Loaded fries/nachos', 'Pommes eller nachos med val av birria, krispig kyckling eller halloumi', 139.00, r.id
FROM restaurants r
WHERE r.name = 'Taquesitoz' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Loaded fries/nachos' AND d.price = 139.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Tonfisktataki', 'Asiatisk gurksallad, korianderfrömajonnäs, hasselnöt och forellrom', 149.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Tonfisktataki' AND d.price = 149.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Skaldjurssoppa', 'Svampravioli och picklad kantarell', 155.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Skaldjurssoppa' AND d.price = 155.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Carpaccio på lax', 'Pommes pinnes, friterad kapris, äggkräm, olivolja och inkokt rödlök', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Carpaccio på lax' AND d.price = 159.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Pilgrimsmussla', 'Lättrökt pumpapuré, avokado, jalapeñomajonnäs och brynt smör', 165.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Pilgrimsmussla' AND d.price = 165.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Ljummen skaldjurssallad (liten)', 'Kammusslor, hummer och sherryvinägrett', 225.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Ljummen skaldjurssallad (liten)' AND d.price = 225.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Störkaviar 10 g', 'Med tillbehör', 295.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Störkaviar 10 g' AND d.price = 295.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Räkor och aioli', 'Med grillat bröd', 215.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Räkor och aioli' AND d.price = 215.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Halv hummer', 'Med tillbehör', 285.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Halv hummer' AND d.price = 285.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Royal skaldjursfat', 'Halv hummer, räkor, havskräftor, blåmusslor och såser; per person', 585.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Royal skaldjursfat' AND d.price = 585.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Extravagant skaldjursfat', 'Halv hummer, räkor, havskräftor, blåmusslor, kammussla, kungskrabba, skagenröra och såser; per person', 815.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Extravagant skaldjursfat' AND d.price = 815.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Dagens fisk', 'Dagens fångst, varierar; serveras ej helger', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Dagens fisk' AND d.price = 169.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Fisksoppa', 'Saffran, tomat, fänkål, räkor och blåmusslor', 219.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Fisksoppa' AND d.price = 219.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Räksallad', 'Äpple och pepparrot', 245.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Räksallad' AND d.price = 245.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Lenrimmad lax', 'Dillstuvad potatis', 279.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Lenrimmad lax' AND d.price = 279.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Helstekt dourade', 'Gremolata, sotad citron och grönsallad', 315.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Helstekt dourade' AND d.price = 315.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Rödtunga', 'Brynt smör, rödbetor och kapris', 359.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Rödtunga' AND d.price = 359.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Röding', 'Sotad purjolök, rotselleri, citrongravad gurka, rökt grädde, dillolja, löjrom och pepparrot', 389.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Röding' AND d.price = 389.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Torskrygg', 'Ostronskivling, kantareller, enoki, svampbuljong, potatiskräm, citron- och norismör', 405.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Torskrygg' AND d.price = 405.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Helgeflundra', 'Skirat smör, räkor, bakad äggula och pepparrot', 425.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Helgeflundra' AND d.price = 425.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Chokladtryffel', NULL, 39.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Chokladtryffel' AND d.price = 39.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Äppelsorbet', NULL, 49.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Äppelsorbet' AND d.price = 49.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Ost med confiture', NULL, 79.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Ost med confiture' AND d.price = 79.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Husets glass', 'Två smaker med havreflarn', 99.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Husets glass' AND d.price = 99.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Crème brûlée', NULL, 105.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Crème brûlée' AND d.price = 105.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Toscakaka', 'Äppelkompott, kardemummaglass och vaniljkräm', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Toscakaka' AND d.price = 125.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kebabtallrik', 'Välj pommes frites, ris eller sallad', 130.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kebabtallrik' AND d.price = 130.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kebabtallrik Special', 'Extra stor kebabtallrik; välj pommes frites, ris eller sallad', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kebabtallrik Special' AND d.price = 189.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kycklingtallrik', 'Välj pommes frites, ris eller sallad', 130.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kycklingtallrik' AND d.price = 130.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kycklingtallrik Special', 'Extra stor kycklingtallrik; välj pommes frites, ris eller sallad', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kycklingtallrik Special' AND d.price = 189.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Mixtallrik', 'Kyckling och kebab; välj pommes frites, ris eller sallad', 135.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Mixtallrik' AND d.price = 135.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Extra stor mixtallrik', 'Extra stor portion kyckling och kebab', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Extra stor mixtallrik' AND d.price = 189.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kebabrulle', 'Val av mild, stark eller blandad sås', 130.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kebabrulle' AND d.price = 130.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kebab med bröd', 'Val av mild, stark eller blandad sås', 109.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kebab med bröd' AND d.price = 109.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kycklingrulle', 'Val av mild, stark eller blandad sås', 130.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kycklingrulle' AND d.price = 130.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kyckling med bröd', 'Val av mild, stark eller blandad sås', 109.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kyckling med bröd' AND d.price = 109.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Falafelrulle', 'Val av mild, stark eller blandad sås', 130.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Falafelrulle' AND d.price = 130.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Falafel med bröd', 'Val av mild, stark eller blandad sås', 109.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Falafel med bröd' AND d.price = 109.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Margherita', 'Tomatsås och ost', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Margherita' AND d.price = 125.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Vesuvio', 'Tomatsås, ost och skinka', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Vesuvio' AND d.price = 125.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Opera', 'Tomatsås, ost, skinka och tonfisk', 135.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Opera' AND d.price = 135.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Bussola', 'Tomatsås, ost, skinka och räkor', 130.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Bussola' AND d.price = 130.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Al Fungi', 'Tomatsås, ost och champinjoner', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Al Fungi' AND d.price = 125.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Capricciosa', 'Tomatsås, ost, skinka och champinjoner', 130.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Capricciosa' AND d.price = 130.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kebabpizza', 'Tomatsås, ost, lök, peperoni, tomat, kebabkött och kebabsås', 140.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kebabpizza' AND d.price = 140.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kebabpizza Special', 'Tomatsås, ost, lök, peperoni, tomat, kebabkött och kebabsås', 170.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kebabpizza Special' AND d.price = 170.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Venezia', 'Tomatsås, ost, skinka, köttfärs, räkor och bearnaisesås', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Venezia' AND d.price = 125.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kycklingpizza', 'Tomatsås, ost, paprika, champinjoner, oliver och kycklingkebab', 140.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kycklingpizza' AND d.price = 140.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Al tono', 'Tomatsås, ost, lök och tonfisk', 130.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Al tono' AND d.price = 130.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Vegetarisk pizza', 'Tomatsås, ost, lök, tomat, paprika, peperoni, champinjoner, kronärtskocka och oliver', 135.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Vegetarisk pizza' AND d.price = 135.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Santorini', 'Tomatsås, ost, salami, lök, fetaost, oliver, tomat, peperoni och tabasco', 140.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Santorini' AND d.price = 140.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Rhodos', 'Tomatsås, ost, fläskfilé, fetaost, lök, tomat och peperoni', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Rhodos' AND d.price = 145.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Ciao ciao', 'Halvinbakad; tomatsås, ost, oxfilé, champinjoner och bearnaisesås', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Ciao ciao' AND d.price = 145.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Shish Kebab', 'Halvinbakad; tomatsås, ost, oxfilé, paprika, lök och bearnaisesås', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Shish Kebab' AND d.price = 145.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Grekisk special', 'Tomatsås, ost, oxfilé, fetaost, oliver, lök och feferoni', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Grekisk special' AND d.price = 145.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Mexicana special', 'Tomatsås, ost, köttfärs, lök, tomat, purjolök och tabasco', 140.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Mexicana special' AND d.price = 140.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Azteka', 'Tomatsås, ost, skinka, jalapeño, tacosås, tacokrydda och tzatziki', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Azteka' AND d.price = 145.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Gorgonzola Special', 'Tomatsås, ost, gorgonzola, fläskfilé, lök, champinjoner och bearnaisesås', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Gorgonzola Special' AND d.price = 145.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Quattro stagioni', 'Tomatsås, ost, skinka, kronärtskocka, champinjoner, räkor och oliver', 135.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Quattro stagioni' AND d.price = 135.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Hawaii', 'Skinka och ananas', 130.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Hawaii' AND d.price = 130.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Oxfilépizza', 'Oxfilé, lök, champinjoner, paprika och bearnaisesås', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Oxfilépizza' AND d.price = 145.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kycklingspett', 'Tzatziki; välj pommes frites, ris eller sallad', 155.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kycklingspett' AND d.price = 155.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kycklingfilé', 'Välj mild, stark eller blandad sås', 155.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kycklingfilé' AND d.price = 155.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Grillbiff', 'Bearnaisesås; välj pommes frites, ris eller sallad', 130.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Grillbiff' AND d.price = 130.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Lövbiff', 'Bearnaisesås; välj pommes frites, ris eller sallad', 130.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Lövbiff' AND d.price = 130.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Rödspätta', 'Remouladsås; välj pommes frites, ris eller sallad', 130.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Rödspätta' AND d.price = 130.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Fish and Chips', 'Remouladsås; välj pommes frites, ris eller sallad', 130.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Fish and Chips' AND d.price = 130.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Husets Special', 'Kaftaspett, kycklingspett och lammspett med hummus, baba ghanoush, vitlökscrème, muhammara och grillade grönsaker', 245.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Husets Special' AND d.price = 245.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Mix Tallrik 1', 'Kaftaspett och kycklingspett med hummus, vitlökscrème, muhammara och grillade grönsaker', 195.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Mix Tallrik 1' AND d.price = 195.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Mix Tallrik 2', 'Kycklingspett och lammspett med hummus, vitlökscrème, muhammara och grillade grönsaker', 210.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Mix Tallrik 2' AND d.price = 210.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Mix Tallrik 3', 'Kaftaspett och lammspett med hummus, vitlökscrème, muhammara och grillade grönsaker', 210.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Mix Tallrik 3' AND d.price = 210.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Shishkebab', 'Två kaftaspett med hummus, vitlökscrème, muhammara och grillade grönsaker', 200.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Shishkebab' AND d.price = 200.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kyckling Tallrik', 'Två kycklingspett med hummus, vitlökscrème, muhammara och grillade grönsaker', 195.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kyckling Tallrik' AND d.price = 195.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Lamm Tallrik', 'Två lammspett med hummus, vitlökscrème, muhammara och grillade grönsaker', 230.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Lamm Tallrik' AND d.price = 230.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Grillad halv kyckling', 'Hummus, muhammara och vitlökscrème', 180.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Grillad halv kyckling' AND d.price = 180.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Grillad laxfilé', 'Hummus, vitlökscrème och muhammara', 220.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Grillad laxfilé' AND d.price = 220.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Mega Tallrik för 4', 'Kaftaspett, kycklingspett, lammspett, falafel, ostrullar, meze, nybakat bröd och val av ris, bulgur eller pommes', 1050.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Mega Tallrik för 4' AND d.price = 1050.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kebab Tallrik', 'Kebabkött, isbergssallad, tomat, lök och kebabsås', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kebab Tallrik' AND d.price = 145.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Falafel Tallrik', 'Sex falafel, isbergssallad, tomat, lök och kebabsås eller tahinisås', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Falafel Tallrik' AND d.price = 145.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Shawarma Tallrik', 'Strimlad kyckling, isbergssallad, tomat, lök, saltgurka och vitlökscrème', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Shawarma Tallrik' AND d.price = 145.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Shawarma Arabic', 'Strimlad kyckling, saltgurka, vitlökscrème och pommes', 170.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Shawarma Arabic' AND d.price = 170.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kafta Rulle', 'Köttfärsspett, persilja, tomat, lök och hummus', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kafta Rulle' AND d.price = 145.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Tawouk Rulle', 'Kycklingfilé, isbergssallad, tomat, saltgurka och vitlökscrème', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Tawouk Rulle' AND d.price = 145.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Shawarma Rulle', 'Strimlad kyckling, isbergssallad, tomat, lök, saltgurka och vitlökscrème', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Shawarma Rulle' AND d.price = 145.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Falafel Rulle', 'Falafel, hummus, isbergssallad, saltgurka, tomat och kebabsås', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Falafel Rulle' AND d.price = 145.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kebab Rulle', 'Kebabkött, isbergssallad, tomat, lök och kebabsås', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kebab Rulle' AND d.price = 145.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Tabbouleh', 'Persilja, citron, tomat, lök, bulgur och olivolja', 100.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Tabbouleh' AND d.price = 100.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Fatouch', 'Grönsakssallad med rostat pitabröd', 100.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Fatouch' AND d.price = 100.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Hummus', 'Kikärter, citron, olivolja och tahini', 80.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Hummus' AND d.price = 80.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Baba Ghanouj', 'Grillad aubergine, citron, vitlök, olivolja och tahini', 80.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Baba Ghanouj' AND d.price = 80.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Muhammara', 'Valnötter, ajvar och paprikapuré', 80.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Muhammara' AND d.price = 80.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Labneh', 'Yoghurt, mynta och olivolja', 80.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Labneh' AND d.price = 80.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Falafel 5 st', 'Friterade kikärtsbollar', 80.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Falafel 5 st' AND d.price = 80.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Ostrullar 5 st', 'Friterade knyten med fetaost', 80.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Ostrullar 5 st' AND d.price = 80.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Dolma 5 st', 'Vegetariska vinbladsdolmar', 80.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Dolma 5 st' AND d.price = 80.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Lahamebajin', 'Köttfärs, lök och tomat på pizzaliknande deg', 120.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Lahamebajin' AND d.price = 120.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Vegetarisk Meza Tallrik', 'Hummus, baba ghanoush, muhammara, labneh, vitlökscrème, falafel, dolma, grillade grönsaker, ostrulle och bulgur', 190.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Vegetarisk Meza Tallrik' AND d.price = 190.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Ost & skink-bräck', NULL, 52.00, r.id
FROM restaurants r
WHERE r.name = 'Güntherska Hovkonditori' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Ost & skink-bräck' AND d.price = 52.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Ostbräck', NULL, 52.00, r.id
FROM restaurants r
WHERE r.name = 'Güntherska Hovkonditori' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Ostbräck' AND d.price = 52.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Chokladboll med pärlsocker', NULL, 37.00, r.id
FROM restaurants r
WHERE r.name = 'Güntherska Hovkonditori' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Chokladboll med pärlsocker' AND d.price = 37.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Citrustarte', NULL, 70.00, r.id
FROM restaurants r
WHERE r.name = 'Güntherska Hovkonditori' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Citrustarte' AND d.price = 70.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Pekanpinne', NULL, 44.00, r.id
FROM restaurants r
WHERE r.name = 'Güntherska Hovkonditori' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Pekanpinne' AND d.price = 44.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Prinsessbakelse', NULL, 59.00, r.id
FROM restaurants r
WHERE r.name = 'Güntherska Hovkonditori' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Prinsessbakelse' AND d.price = 59.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Asiatisk räksallad', NULL, 191.00, r.id
FROM restaurants r
WHERE r.name = 'Güntherska Hovkonditori' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Asiatisk räksallad' AND d.price = 191.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Lax & chèvresallad', NULL, 191.00, r.id
FROM restaurants r
WHERE r.name = 'Güntherska Hovkonditori' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Lax & chèvresallad' AND d.price = 191.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Spicy Miso Kakuni', 'Bakad fläsksida, fläskbuljong, spicy miso, vetenudlar, salladslök, portabello, ägg och chiliolja', 199.00, r.id
FROM restaurants r
WHERE r.name = 'DIN-DIN CLUB Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Spicy Miso Kakuni' AND d.price = 199.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Sticky Shoyu Udon', 'Bakad fläsksida, fläskbuljong, shoyu, udonnudlar, pak choi, portabello, ägg och vitlöksolja', 199.00, r.id
FROM restaurants r
WHERE r.name = 'DIN-DIN CLUB Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Sticky Shoyu Udon' AND d.price = 199.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Tofu Sensei', 'Friterad tofu, misobuljong, vetenudlar, pak choi, böngroddar, portabello, ägg och chiliolja', 169.00, r.id
FROM restaurants r
WHERE r.name = 'DIN-DIN CLUB Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Tofu Sensei' AND d.price = 169.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Thai-ger Punch', 'Kycklinglårfilé, misobuljong, kokos, vetenudlar, koriander, jordnötter, salladslök, ägg och chiliolja', 189.00, r.id
FROM restaurants r
WHERE r.name = 'DIN-DIN CLUB Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Thai-ger Punch' AND d.price = 189.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Dojo Bowl', 'Sticky pork, ris, jordnötter, chili, koriander, smoky-majo, avokado, kimchi och sojabönor', 189.00, r.id
FROM restaurants r
WHERE r.name = 'DIN-DIN CLUB Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Dojo Bowl' AND d.price = 189.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Spicy Karaage Bowl', 'Gochujangmarinerad karaagekyckling, ris, rödkål, avokado, sojabönor, kimchi och sesam', 189.00, r.id
FROM restaurants r
WHERE r.name = 'DIN-DIN CLUB Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Spicy Karaage Bowl' AND d.price = 189.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kahuna Matata', 'Friterad tofu, ris, mango, lime, portabello, nori, avokado, sojabönor och kimchi', 158.00, r.id
FROM restaurants r
WHERE r.name = 'DIN-DIN CLUB Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kahuna Matata' AND d.price = 158.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Super Bowl', 'Tempuraräka, ris, avokado, tobikorom, gräslök, chilimajo, sojabönor och kimchi', 178.00, r.id
FROM restaurants r
WHERE r.name = 'DIN-DIN CLUB Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Super Bowl' AND d.price = 178.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Din-Din Bap', 'Bulgogimarinerat högrev, ägg, kimchi, morötter, spenat, böngroddar och gochujang', 188.00, r.id
FROM restaurants r
WHERE r.name = 'DIN-DIN CLUB Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Din-Din Bap' AND d.price = 188.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Sneaky Samurai', 'Kycklinglårfilé, ris, mango, teriyaki, sojamajo, avokado, sojabönor och kimchi', 168.00, r.id
FROM restaurants r
WHERE r.name = 'DIN-DIN CLUB Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Sneaky Samurai' AND d.price = 168.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Liten sushi 8 bitar', '3 maki och 5 nigiri', 99.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Liten sushi 8 bitar' AND d.price = 99.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Mellan sushi 11 bitar', '4 maki och 7 nigiri', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Mellan sushi 11 bitar' AND d.price = 129.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Stor sushi 13 bitar', '5 maki och 8 nigiri', 149.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Stor sushi 13 bitar' AND d.price = 149.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Extra stor sushi 15 bitar', '6 maki och 9 nigiri', 175.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Extra stor sushi 15 bitar' AND d.price = 175.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Familj sushi 30 bitar', '10 maki och 20 nigiri', 335.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Familj sushi 30 bitar' AND d.price = 335.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Fest sushi 50 bitar', '20 maki och 30 nigiri', 545.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Fest sushi 50 bitar' AND d.price = 545.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Lax 10 bitar', '10 bitar lax', 139.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Lax 10 bitar' AND d.price = 139.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Lax, räkor, avokado', NULL, 145.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Lax, räkor, avokado' AND d.price = 145.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Vegetarisk sushi', NULL, 130.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Vegetarisk sushi' AND d.price = 130.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Gyoza', 'Kycklingdumplings med ponzusås', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Gyoza' AND d.price = 125.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Yakiniku', 'Tunt skivat nötkött med yakinikusås', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Yakiniku' AND d.price = 125.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Yakitori', 'Kycklingspett med teriyakisås', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Yakitori' AND d.price = 125.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kyckling Teriyaki', 'Kyckling med teriyakisås', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kyckling Teriyaki' AND d.price = 125.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Shake mushi', 'Ångkokt lax med ponzusås', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Shake mushi' AND d.price = 125.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Bibimbap', 'Val av kyckling, nötkött, lax eller vegetariskt; stekt ägg och chilisås', 140.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Bibimbap' AND d.price = 140.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Sushi + varmrätt', '4 bitar sushi med val av varmrätt', 150.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Sushi + varmrätt' AND d.price = 150.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Edamamebönor', NULL, 45.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Edamamebönor' AND d.price = 45.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kimchi', NULL, 45.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kimchi' AND d.price = 45.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Goma wakame', 'Sjögrässallad', 45.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Goma wakame' AND d.price = 45.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Chuka ika', 'Bläckfisksallad', 69.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Chuka ika' AND d.price = 69.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Moriawase 10 bitar', '4 rullar, 3 lax, 1 räka, 1 tonfisk, 1 avokado', 122.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Moriawase 10 bitar' AND d.price = 122.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Moriawase 12 bitar', '5 rullar, 3 lax, 1 räka, 1 tonfisk, 1 avokado, 1 yellowtail', 136.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Moriawase 12 bitar' AND d.price = 136.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Lax och avokado 10 bitar', '5 lax och 5 avokado', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Lax och avokado 10 bitar' AND d.price = 125.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Vegetarisk sushi 12 bitar', '5 rullar, 3 avokado, 1 pumpa, 2 inari och 1 friterad tofu', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Vegetarisk sushi 12 bitar' AND d.price = 125.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Crunchy rulle 10 bitar', 'Lax, avokado, gurka, surimi, rostad lök, chilimajonnäs, teriyaki och sesam', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Crunchy rulle 10 bitar' AND d.price = 125.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Tempura rulle 10 bitar', 'Friterad räka, avokado, gurka, gräslök, chilimajonnäs, rostad lök och teriyaki', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Tempura rulle 10 bitar' AND d.price = 129.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Poké bowl valfritt protein', 'Val av lax, tonfisk, tempura, kyckling eller vegetariskt; ris, sallad, gurka, morot, mango, edamame, sjögräs, avokado, ingefära, kimchi och rostad lök', 139.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Poké bowl valfritt protein' AND d.price = 139.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Yakiniku', 'Marinerad skivad entrecôte, ris, sallad och kimchi', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Yakiniku' AND d.price = 125.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Yakitori', 'Fem kycklingspett, ris, sallad och kimchi', 119.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Yakitori' AND d.price = 119.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Shoyu Ramen Kött', 'Nudelsoppa med nötkött', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Ai Japansk Restaurang' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Shoyu Ramen Kött' AND d.price = 129.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Yakiniku Don', 'Ris med strimlat nötkött och yakinikusås; misosoppa och kimchisallad', 149.00, r.id
FROM restaurants r
WHERE r.name = 'Ai Japansk Restaurang' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Yakiniku Don' AND d.price = 149.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kushi Katsu', 'Friterade spett med nötkött, fläskkött, räkor, kyckling och grönsaker; tonkatsusås och senap', 149.00, r.id
FROM restaurants r
WHERE r.name = 'Ai Japansk Restaurang' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kushi Katsu' AND d.price = 149.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Fläskkött Teriyaki Set', 'Fläskkött med teriyakisås och inlagd ingefära; ris, misosoppa och kimchisallad', 149.00, r.id
FROM restaurants r
WHERE r.name = 'Ai Japansk Restaurang' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Fläskkött Teriyaki Set' AND d.price = 149.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Bentolåda', 'Yakiniku, laxteriyaki, fläskköttrullar, friterad kyckling, räka och sashimi; ris, misosoppa och kimchi', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Ai Japansk Restaurang' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Bentolåda' AND d.price = 189.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Lax Teriyaki', 'Lax med teriyakisojasås; ris, misosoppa och kimchisallad', 149.00, r.id
FROM restaurants r
WHERE r.name = 'Ai Japansk Restaurang' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Lax Teriyaki' AND d.price = 149.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kimchisallad', 'Salladskål, morötter och salladslök', 49.00, r.id
FROM restaurants r
WHERE r.name = 'Ai Japansk Restaurang' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kimchisallad' AND d.price = 49.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Sushi 30 bitar', '15 nigiri och 15 maki', 289.00, r.id
FROM restaurants r
WHERE r.name = 'Ai Japansk Restaurang' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Sushi 30 bitar' AND d.price = 289.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Crispy torpedo shrimps', NULL, 45.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Crispy torpedo shrimps' AND d.price = 45.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Fish & chips', NULL, 59.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Fish & chips' AND d.price = 59.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Mediterranean fried scampi', NULL, 65.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Mediterranean fried scampi' AND d.price = 65.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Sushi-style salmon', NULL, 59.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Sushi-style salmon' AND d.price = 59.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Bacon & cheese burger', NULL, 59.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Bacon & cheese burger' AND d.price = 59.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Cantonese style ribs', NULL, 65.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Cantonese style ribs' AND d.price = 65.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Chicken & waffle', NULL, 49.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Chicken & waffle' AND d.price = 49.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Crispy chicken', NULL, 59.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Crispy chicken' AND d.price = 59.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Grilled chicken skewers', NULL, 49.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Grilled chicken skewers' AND d.price = 49.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Mexican taco', NULL, 55.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Mexican taco' AND d.price = 55.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Pinchos plank steak', NULL, 75.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Pinchos plank steak' AND d.price = 75.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Steamed pork bao', NULL, 59.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Steamed pork bao' AND d.price = 59.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Tenderloin truffle pasta', NULL, 69.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Tenderloin truffle pasta' AND d.price = 69.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'The kebab pizza', NULL, 49.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'The kebab pizza' AND d.price = 49.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'The NYC Reuben', NULL, 59.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'The NYC Reuben' AND d.price = 59.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Tokyo fried chicken', NULL, 49.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Tokyo fried chicken' AND d.price = 49.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Baked feta cheese', NULL, 49.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Baked feta cheese' AND d.price = 49.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Cheezy garlic bread', NULL, 29.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Cheezy garlic bread' AND d.price = 29.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Chili ch**se burger', NULL, 59.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Chili ch**se burger' AND d.price = 59.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Creamy gnocchi lasagna', NULL, 49.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Creamy gnocchi lasagna' AND d.price = 49.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Crunchy ravioli', NULL, 49.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Crunchy ravioli' AND d.price = 49.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Deep fried dumpling', NULL, 49.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Deep fried dumpling' AND d.price = 49.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Greek salad', NULL, 45.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Greek salad' AND d.price = 45.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Loaded fries', NULL, 55.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Loaded fries' AND d.price = 55.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Nocellara olives', NULL, 39.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Nocellara olives' AND d.price = 39.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Oriental edamame', NULL, 45.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Oriental edamame' AND d.price = 45.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Potato fries', NULL, 39.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Potato fries' AND d.price = 39.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Risotto italiano', NULL, 45.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Risotto italiano' AND d.price = 45.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Smashed falafel taco', NULL, 45.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Smashed falafel taco' AND d.price = 45.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Smokey cauliflower', NULL, 45.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Smokey cauliflower' AND d.price = 45.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Sunny corn ribs', NULL, 45.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Sunny corn ribs' AND d.price = 45.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Tzatziki', NULL, 25.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Tzatziki' AND d.price = 25.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kids burger', NULL, 45.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kids burger' AND d.price = 45.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Pizza margherita', NULL, 39.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Pizza margherita' AND d.price = 39.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Small pancakes', NULL, 39.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Small pancakes' AND d.price = 39.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Swedish meatballs', NULL, 45.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Swedish meatballs' AND d.price = 45.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Crème brûlée', NULL, 59.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Crème brûlée' AND d.price = 59.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Passion pavlova', NULL, 55.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Passion pavlova' AND d.price = 55.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Raspberry sorbet', NULL, 45.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Raspberry sorbet' AND d.price = 45.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Spanish churros', NULL, 45.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Spanish churros' AND d.price = 45.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Garlic & Cheese Bread', 'Surdegsbaguette med ost- och vitlökssmör, aioli', 69.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Garlic & Cheese Bread' AND d.price = 69.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Nachos', 'Nachos med gräddfil, salsa och guacamole', 99.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Nachos' AND d.price = 99.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Quesadillas', 'Tortilla med pulled chicken, pico de gallo, mozzarella och cheddar, guacamole och gräddfil', 159.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Quesadillas' AND d.price = 159.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Classic Buffalo Wing', 'Friterade kycklingvingar med buffalosås, selleri och blue cheese-dipp', 119.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Classic Buffalo Wing' AND d.price = 119.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Parmesan & Garlic Wings', 'Friterade kycklingvingar med parmesan- och vitlöksdressing', 119.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Parmesan & Garlic Wings' AND d.price = 119.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Red Hot Wings', 'Kycklingvingar med kryddig dressing', 119.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Red Hot Wings' AND d.price = 119.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Big Mac', 'Nötkött, sesambröd, sallad, lök, cheddar, inlagd gurka och Big Mac-sås', 92.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Gränby Nord' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Big Mac' AND d.price = 92.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Big Mac & Co', 'Big Mac med valfri dryck och tillbehör', 111.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Gränby Nord' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Big Mac & Co' AND d.price = 111.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Cheeseburgare', 'Nötkött, lök, inlagd gurka, senap, ketchup och ost', 29.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Gränby Nord' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Cheeseburgare' AND d.price = 29.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Hamburgare', 'Nötkött, lök, inlagd gurka, senap och ketchup', 28.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Gränby Nord' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Hamburgare' AND d.price = 28.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Dubbel Cheeseburgare', 'Två nötköttsburgare, lök, inlagd gurka, senap, ketchup och två skivor ost', 59.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Gränby Nord' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Dubbel Cheeseburgare' AND d.price = 59.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Trippel Cheeseburgare', 'Tre köttpuckar och ost', 72.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Gränby Nord' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Trippel Cheeseburgare' AND d.price = 72.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'QP Cheese & Co', 'Nötkött, cheddar, färsk lök, inlagd gurka, senap och ketchup, med dryck och tillbehör', 129.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Gränby Nord' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'QP Cheese & Co' AND d.price = 129.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Creamy Chili Burger', 'Nötkött, vit cheddar, sallad och mild chilisås', 32.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Gränby Nord' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Creamy Chili Burger' AND d.price = 32.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Crispy Supreme Buffalo', NULL, 83.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Crispy Supreme Buffalo' AND d.price = 83.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Crispy Supreme Parmesan', NULL, 87.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Crispy Supreme Parmesan' AND d.price = 87.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Crispy Supreme Sandwich', NULL, 83.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Crispy Supreme Sandwich' AND d.price = 83.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Double Maxoumi-burgare', NULL, 89.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Double Maxoumi-burgare' AND d.price = 89.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Impossible Burger', NULL, 72.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Impossible Burger' AND d.price = 72.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Maxoumi-burgare', NULL, 72.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Maxoumi-burgare' AND d.price = 72.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Mung Bean Burger', NULL, 59.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Mung Bean Burger' AND d.price = 59.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Plant Beef-burgare', NULL, 70.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Plant Beef-burgare' AND d.price = 70.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Unicorn Burger', NULL, 72.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Unicorn Burger' AND d.price = 72.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Crispy Chicken ''n'' Cheese', NULL, 70.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Crispy Chicken ''n'' Cheese' AND d.price = 70.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Grilled Chicken Buffalo', NULL, 74.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Grilled Chicken Buffalo' AND d.price = 74.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Grilled Chicken Parmesan', NULL, 79.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Grilled Chicken Parmesan' AND d.price = 79.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Grilled Chicken Sandwich', NULL, 74.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Grilled Chicken Sandwich' AND d.price = 74.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Cheeseburgare', NULL, 45.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Cheeseburgare' AND d.price = 45.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Chicken Jr', NULL, 49.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Chicken Jr' AND d.price = 49.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Hamburgare', NULL, 45.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Hamburgare' AND d.price = 45.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Veggieburgare', NULL, 45.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Veggieburgare' AND d.price = 45.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Green Kale Caesar Bowl', NULL, 97.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Green Kale Caesar Bowl' AND d.price = 97.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Sesame & Ginger Bowl', NULL, 97.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Sesame & Ginger Bowl' AND d.price = 97.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Chocolate Lava Cake', NULL, 27.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Chocolate Lava Cake' AND d.price = 27.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Hallonpaj', NULL, 27.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Hallonpaj' AND d.price = 27.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Sundae', NULL, 20.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Sundae' AND d.price = 20.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Pla Yang', 'Grillad lax med lime, koriander och stark syrlig sås', 245.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Pla Yang' AND d.price = 245.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Sii Krong Moo', 'Vitlöksmarinerade baby back ribs med dipsåser', 210.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Sii Krong Moo' AND d.price = 210.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Geng Ped Goong', 'Scampi i röd curry med kokosmjölk, grönsaker och thaibasilika', 210.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Geng Ped Goong' AND d.price = 210.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Pat Ki Mao Taley', 'Whiskymarinerade skaldjur i wok med chili och vitlök', 230.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Pat Ki Mao Taley' AND d.price = 230.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Koong Nam Prik Pow', 'Scampi wokad i röd chilipasta', 210.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Koong Nam Prik Pow' AND d.price = 210.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Yam Wunsen', 'Glasnudlar med kyckling, scampi, jordnötter, musslor, selleri och chili', 210.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Yam Wunsen' AND d.price = 210.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Pad Thai Koong', 'Nudelwok med scampi, ägg, grönsaker, jordnötter och böngroddar', 210.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Pad Thai Koong' AND d.price = 210.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Yam Taley', 'Ljummen skaldjursmix med bläckfisk, koriander, lime, citrongräs, vitlök och chili', 210.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Yam Taley' AND d.price = 210.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kao Pat Gai barn', 'Stekt ris med kyckling, ägg och grönsaker', 100.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kao Pat Gai barn' AND d.price = 100.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Pat Thai Gai barn', 'Nudlar med kyckling, grönsaker, böngroddar och jordnötter', 100.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Pat Thai Gai barn' AND d.price = 100.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Gai Tot barn', 'Tempurafriterad kyckling med sweet chilisås', 100.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Gai Tot barn' AND d.price = 100.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Gai Satay barn', 'Currymarinerade kycklingspett med jordnötssås', 115.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Gai Satay barn' AND d.price = 115.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Homemade Nachos 2 såser', 'Nachos med val mellan salsa, guacamole, ostsås och chili', 116.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Homemade Nachos 2 såser' AND d.price = 116.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Smoked Chicken Wings halv', 'Rökta kycklingvingar med blekselleri och ranchdipp', 99.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Smoked Chicken Wings halv' AND d.price = 99.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Smoked Chicken Wings hel', 'Rökta kycklingvingar med blekselleri och ranchdipp', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Smoked Chicken Wings hel' AND d.price = 169.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Cocktail Ribs', 'Revbensspjäll med coleslaw', 139.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Cocktail Ribs' AND d.price = 139.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT '3 Cheese Jalapeño Spread', 'Färskost, vitlök, jalapeño, mozzarella, cheddar och parmesan med toast', 99.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = '3 Cheese Jalapeño Spread' AND d.price = 99.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Ladies entrecôte 220 g', 'Entrecôte med crispy onion, majskolv och valfritt tillbehör', 349.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Ladies entrecôte 220 g' AND d.price = 349.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Beltbuster entrecôte 320 g', 'Entrecôte med crispy onion, majskolv och valfritt tillbehör', 489.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Beltbuster entrecôte 320 g' AND d.price = 489.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Big Ass entrecôte 420 g', 'Entrecôte med crispy onion, majskolv och valfritt tillbehör', 599.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Big Ass entrecôte 420 g' AND d.price = 599.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Sizzling Steak Fajitas', 'Grillad biff med stekt lök och paprika, salsa, guacamole, gräddfil, svarta bönor och tortillas', 349.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Sizzling Steak Fajitas' AND d.price = 349.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Sizzling Chicken Fajitas', 'Kyckling med stekt lök och paprika, salsa, guacamole, gräddfil, svarta bönor och tortillas', 309.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Sizzling Chicken Fajitas' AND d.price = 309.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Sizzling Vegetarian Fajitas', 'Vegetariskt alternativ med stekt lök, paprika, salsa, guacamole, gräddfil, svarta bönor och tortillas', 309.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Sizzling Vegetarian Fajitas' AND d.price = 309.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Hommous', NULL, 59.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Hommous' AND d.price = 59.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Baba Ganoush', NULL, 69.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Baba Ganoush' AND d.price = 69.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Labne', NULL, 69.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Labne' AND d.price = 69.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Zeiton', NULL, 59.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Zeiton' AND d.price = 59.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Dolma', NULL, 69.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Dolma' AND d.price = 69.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Ardishoki', NULL, 69.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Ardishoki' AND d.price = 69.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Sawar', NULL, 64.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Sawar' AND d.price = 64.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Batata Harra', NULL, 74.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Batata Harra' AND d.price = 74.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Sudjok', NULL, 74.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Sudjok' AND d.price = 74.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Shish Kefta', NULL, 249.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Shish Kefta' AND d.price = 249.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Shish Tawouk', NULL, 249.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Shish Tawouk' AND d.price = 249.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Shish Salmon', NULL, 269.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Shish Salmon' AND d.price = 269.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Grillad Gambassallad', NULL, 204.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Grillad Gambassallad' AND d.price = 204.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Grillad Kycklingsallad', NULL, 199.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Grillad Kycklingsallad' AND d.price = 199.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Falafelsallad', NULL, 189.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Falafelsallad' AND d.price = 189.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Libanesiska köttbullar', NULL, 99.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Libanesiska köttbullar' AND d.price = 99.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kycklingspett', NULL, 99.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kycklingspett' AND d.price = 99.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Pannkakor', NULL, 79.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Pannkakor' AND d.price = 79.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Baklawa', NULL, 74.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Baklawa' AND d.price = 74.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Cheesecake', NULL, 74.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Cheesecake' AND d.price = 74.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Bruschetta alla Romana', 'Grillat levainbröd, tomater, basilika, prosciutto och balsamico', 160.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Bruschetta alla Romana' AND d.price = 160.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Formaggio Caprino', 'Chèvrecrème, salviasmör, honung, hasselnötter och levainbröd', 160.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Formaggio Caprino' AND d.price = 160.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Burrata Pugliese', 'Burrata, semitorkade tomater, basilika och pinjenötter', 160.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Burrata Pugliese' AND d.price = 160.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Carpaccio della Casa', 'Rökt och cognacsgravad oxfilé, parmesan och lök', 185.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Carpaccio della Casa' AND d.price = 185.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Mafaldine della Casa', 'Oxfilé, cognac, dijon, grädde, skogssvamp och parmesan', 260.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Mafaldine della Casa' AND d.price = 260.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Carbonara alla Svedese', 'Mafaldine, bacon, grädde, parmesan och äggula', 190.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Carbonara alla Svedese' AND d.price = 190.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Bucatini Villa Romana', 'Scampi, chili, vitvinssås och pancetta', 250.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Bucatini Villa Romana' AND d.price = 250.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT '100 Lagers Lasagne', 'Kalvragu, mozzarella, béchamel och parmesan', 235.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = '100 Lagers Lasagne' AND d.price = 235.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Salsiccia', 'Rigatoni, salsiccia, tomatsås, nduja och burrata', 240.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Salsiccia' AND d.price = 240.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Frutti ai Mare', 'Bucatini med skaldjur, vitt vin och hummerbuljong', 260.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Frutti ai Mare' AND d.price = 260.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Pasta Pomodoro', 'Tomatsås, vitlök, basilika och burrata', 220.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Pasta Pomodoro' AND d.price = 220.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Ravioli della Nonna', 'Ricotta, getost, mascarpone och brynt salviasmör', 260.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Ravioli della Nonna' AND d.price = 260.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Lunette all’Astice', 'Ravioli med hummer och kräftstjärtar, champagnesmörsås och löjrom', 299.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Lunette all’Astice' AND d.price = 299.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Mezzaluna in Brodo con Tartufo', 'Ravioli med ricotta, Karljohansvamp och tryffel', 299.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Mezzaluna in Brodo con Tartufo' AND d.price = 299.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Margherita', 'San Marzano-tomater, fior di latte och basilika', 160.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Margherita' AND d.price = 160.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Löjrom', 'Smetana, Västerbottenost, löjrom och rödlök', 299.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Löjrom' AND d.price = 299.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Diavola', 'Tomat, mozzarella, salami, chili och parmesan', 185.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Diavola' AND d.price = 185.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Burrata e Mortadella', 'Mortadella, burrata, pistage och basilika', 210.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Burrata e Mortadella' AND d.price = 210.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Caprino Bianco', 'Getost, rödlök, fikon och hasselnötter', 210.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Caprino Bianco' AND d.price = 210.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'San Daniele', 'Parmaskinka, burrata och tomater', 245.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'San Daniele' AND d.price = 245.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Halibut Alpino', 'Hälleflundra, brynt smörhollandaise och färskpotatis', 350.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Halibut Alpino' AND d.price = 350.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Filetto al Pepe', 'Oxfilé, fyrpepparsås och friterad potatis', 399.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Filetto al Pepe' AND d.price = 399.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Risotto Piemontese', 'Risotto med tryffel och svamp', 245.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Risotto Piemontese' AND d.price = 245.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Caesarsallad', 'Kyckling, bacon, parmesan och caesardressing', 235.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Caesarsallad' AND d.price = 235.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Cotoletta alla Moda Nostra', 'Kalvschnitzel med marsalavinsås och pommes', 299.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Cotoletta alla Moda Nostra' AND d.price = 299.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Tiramisu', 'Espresso, mascarpone och kakao', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Tiramisu' AND d.price = 125.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Cioccolato e Nocciola', 'Chokladmousse och hasselnötter', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Cioccolato e Nocciola' AND d.price = 125.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Panna Cotta', 'Vaniljpannacotta och jordgubbar', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Panna Cotta' AND d.price = 125.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Marängswiss', 'Vaniljglass, maränger, grädde och kolasås', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Marängswiss' AND d.price = 125.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Sorbetto', 'Sorbet med prosecco', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Sorbetto' AND d.price = 125.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Tartufo', 'Chokladpralin', 49.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Tartufo' AND d.price = 49.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Älgtartar', 'Dijonmajonnäs, äpple, grönkål och svart trumpetsvamp', 215.00, r.id
FROM restaurants r
WHERE r.name = 'Dryck & Mat' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Älgtartar' AND d.price = 215.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Havskräftor', 'Roscofflök, gurka, panko och gräslöksmajonnäs', 218.00, r.id
FROM restaurants r
WHERE r.name = 'Dryck & Mat' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Havskräftor' AND d.price = 218.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Potatisdumpling', 'Valnötter, tomat, oliver och pistou', 205.00, r.id
FROM restaurants r
WHERE r.name = 'Dryck & Mat' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Potatisdumpling' AND d.price = 205.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Pluma', 'Äpple, Roscofflök, svart vitlök och senapssky', 412.00, r.id
FROM restaurants r
WHERE r.name = 'Dryck & Mat' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Pluma' AND d.price = 412.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Lamm', 'Jordärtskocka, ostronskivling, aubergine och lammbuljong', 398.00, r.id
FROM restaurants r
WHERE r.name = 'Dryck & Mat' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Lamm' AND d.price = 398.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Röding', 'Sockerärtor, picklad gurka och sandefjordsås', 416.00, r.id
FROM restaurants r
WHERE r.name = 'Dryck & Mat' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Röding' AND d.price = 416.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kungmussling', 'Bönragu, dragonmajonnäs och svartkål', 378.00, r.id
FROM restaurants r
WHERE r.name = 'Dryck & Mat' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kungmussling' AND d.price = 378.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Zabuton', 'Rotselleri, rödbeta, pepparsky och tryffel', 428.00, r.id
FROM restaurants r
WHERE r.name = 'Dryck & Mat' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Zabuton' AND d.price = 428.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Dubbelstekta pannkakor', 'Hjortron, karamellglass och kaksmulor', 155.00, r.id
FROM restaurants r
WHERE r.name = 'Dryck & Mat' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Dubbelstekta pannkakor' AND d.price = 155.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Äppelpaket', 'Äpplegelé, mandlar och mandelsorbet', 155.00, r.id
FROM restaurants r
WHERE r.name = 'Dryck & Mat' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Äppelpaket' AND d.price = 155.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Chocolate Nemesis', 'Rooibos, krusbär och crème fraiche-glass', 155.00, r.id
FROM restaurants r
WHERE r.name = 'Dryck & Mat' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Chocolate Nemesis' AND d.price = 155.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Vaniljglass med salt karamell', 'Vaniljglass, salt kolasås och rån', 115.00, r.id
FROM restaurants r
WHERE r.name = 'Dryck & Mat' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Vaniljglass med salt karamell' AND d.price = 115.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Vaniljglass med kaviar och anklever', 'Vaniljglass, störkaviar och anklever', 495.00, r.id
FROM restaurants r
WHERE r.name = 'Dryck & Mat' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Vaniljglass med kaviar och anklever' AND d.price = 495.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Rådjurstartar', 'Höstkantareller, lingon, majrova och enbärsmajonnäs', 165.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Rådjurstartar' AND d.price = 165.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Stracciatella', 'Mortadella, pistage, tomat och thaibasilika', 155.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Stracciatella' AND d.price = 155.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Lax', 'Gingravad lax, smetana, fläderblomma och pepparrot', 160.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Lax' AND d.price = 160.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Råraka', 'Friterad råraka, kryddostskum, hasselnötter och selleri', 155.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Råraka' AND d.price = 155.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Torsk', 'Lökkräm, rödbetor, gurka och vasslesås', 345.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Torsk' AND d.price = 345.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Palt', 'Rökt champinjon, Karljohanskum, lök och kål', 295.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Palt' AND d.price = 295.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Älg', 'Älgentrecôte, smörbakad potatis, rödvinssås och tranbär', 360.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Älg' AND d.price = 360.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Anka', 'Ankbröst, palsternacka, endive och dragonsmörsås', 330.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Anka' AND d.price = 330.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Lakrits', 'Lakrits, vit choklad, vaniljglass och karamell', 115.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Lakrits' AND d.price = 115.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Druvor & Brioche', 'Druvglass, brioche, brynt smör och krusbär', 110.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Druvor & Brioche' AND d.price = 110.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Päron & Choklad', 'Päronglass, chokladmousse och citronkaka', 115.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Päron & Choklad' AND d.price = 115.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Vaniljglass', 'Vaniljglass, hasselnötsganache och olivolja', 60.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Vaniljglass' AND d.price = 60.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Gravad oxfilé', 'Pecorino, svampcrème och kryddade brödsmulor', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Peppar Peppar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Gravad oxfilé' AND d.price = 189.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Pankofriterad kammussla', 'Sandefjordsås, regnbågsforellrom, syrad gurka och dillolja', 219.00, r.id
FROM restaurants r
WHERE r.name = 'Peppar Peppar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Pankofriterad kammussla' AND d.price = 219.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Jordärtskockssoppa', 'Kantareller och parmesankrisp', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Peppar Peppar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Jordärtskockssoppa' AND d.price = 189.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Smörrebröd', 'Skagenröra på danskt rågbröd med ägg, sallad, dillolja, citron och pepparrot', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Peppar Peppar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Smörrebröd' AND d.price = 199.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Fjällröding', 'Potatispuré, beurre blanc, broccolini, forellrom och dillolja', 349.00, r.id
FROM restaurants r
WHERE r.name = 'Peppar Peppar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Fjällröding' AND d.price = 349.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Oxfilé à la Peppar Peppar', 'Potatisgratäng, pepparsås och tomatsallad med sockerärtor', 469.00, r.id
FROM restaurants r
WHERE r.name = 'Peppar Peppar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Oxfilé à la Peppar Peppar' AND d.price = 469.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kronhjort', 'Potatis- och Västerbottenterrin, skysås, spetskål och kantareller', 369.00, r.id
FROM restaurants r
WHERE r.name = 'Peppar Peppar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kronhjort' AND d.price = 369.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Nattbakad högrev', 'Boeuf bourguignon med potatispuré, rödvinssås, champinjoner, steklök och sidfläsk', 349.00, r.id
FROM restaurants r
WHERE r.name = 'Peppar Peppar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Nattbakad högrev' AND d.price = 349.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Blodpudding på ren', 'Rökt sidfläsk, stekt äpple och lingon', 239.00, r.id
FROM restaurants r
WHERE r.name = 'Peppar Peppar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Blodpudding på ren' AND d.price = 239.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Peppars köttbullar', 'Potatispuré, gräddsås, pressgurka och lingon', 249.00, r.id
FROM restaurants r
WHERE r.name = 'Peppar Peppar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Peppars köttbullar' AND d.price = 249.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Gnudi (veg)', 'Kantareller, salviasmör, gröna ärtor och parmesan', 279.00, r.id
FROM restaurants r
WHERE r.name = 'Peppar Peppar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Gnudi (veg)' AND d.price = 279.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Morotskaka', 'Färskostcrème och blodapelsincrème', 115.00, r.id
FROM restaurants r
WHERE r.name = 'Peppar Peppar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Morotskaka' AND d.price = 115.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Blåbärsglass', 'Mandelmassa, rostade mandlar och kardemummablåbär', 119.00, r.id
FROM restaurants r
WHERE r.name = 'Peppar Peppar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Blåbärsglass' AND d.price = 119.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kaffe & avec', 'Två tryfflar, kaffe och 4 cl avec', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Peppar Peppar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kaffe & avec' AND d.price = 189.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Crème brûlée', NULL, 109.00, r.id
FROM restaurants r
WHERE r.name = 'Peppar Peppar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Crème brûlée' AND d.price = 109.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Två hemgjorda chokladtryfflar', NULL, 55.00, r.id
FROM restaurants r
WHERE r.name = 'Peppar Peppar' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Två hemgjorda chokladtryfflar' AND d.price = 55.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Lax', 'Tartar, jalapeño, forellrom, rättika', 205.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Lax' AND d.price = 205.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Hummer', 'Taco, ananas, shiso, shichimi', 255.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Hummer' AND d.price = 255.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Tonfisk', 'Crispy rice, avruga, wasabi, yuzusoja', 190.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Tonfisk' AND d.price = 190.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Oxrygg', 'Råbiff, ingefära, rosélök, furikake', 195.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Oxrygg' AND d.price = 195.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Löjrom', 'Nudlar, sudachi, smetana, dill', 235.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Löjrom' AND d.price = 235.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'ASC räka', 'Tempura, chili-vitlök, ohitashi, lime', 185.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'ASC räka' AND d.price = 185.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Skogssvamp', 'Dumpling, tryffel, nashipäron', 195.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Skogssvamp' AND d.price = 195.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Black cod', 'Gratinée, den-miso, ingefära', 215.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Black cod' AND d.price = 215.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kalventrecôte', 'Yakiniku, wakame, béarnaise, sesam', 205.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kalventrecôte' AND d.price = 205.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Anka', 'Rillette, plommon, ingefära, cosmopolitan', 195.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Anka' AND d.price = 195.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Fläsksida', 'Bao, kimchi, hoisin, koriander', 180.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Fläsksida' AND d.price = 180.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Nishiki ris', 'Med Miss Voon furikake', 45.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Nishiki ris' AND d.price = 45.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Mango', 'Tearamisu, matcha, passionsfrukt', 130.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Mango' AND d.price = 130.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Choklad', 'Fondant, körsbär, thaibasilikaglass', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Choklad' AND d.price = 145.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Ananas', 'Flambé, rom, kokos, rooibos', 160.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Ananas' AND d.price = 160.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Grand dessert', 'Rekommenderad för 4 personer', 495.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Grand dessert' AND d.price = 495.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Glass / sorbet / mochi ice', NULL, 50.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Glass / sorbet / mochi ice' AND d.price = 50.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Omakase', 'Köksmästarens val, pris per person', 895.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Omakase' AND d.price = 895.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Avokado', 'Taco, ananas, shiso, shichimi', 185.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Avokado' AND d.price = 185.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Tomat', 'Tartar, jalapeño, ponzu, rättika', 180.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Tomat' AND d.price = 180.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Tångkaviar', 'Nudlar, sudachi, smetana, dill', 175.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Tångkaviar' AND d.price = 175.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Skogssvamp (vegetarisk meny)', 'Dumpling, tryffel, nashipäron', 185.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Skogssvamp (vegetarisk meny)' AND d.price = 185.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Blomkål', 'Tempura, chili-vitlök, ohitashi, lime', 185.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Blomkål' AND d.price = 185.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Eko tofu', 'Kushiyaki, gochujang, gomadare, gurka', 175.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Eko tofu' AND d.price = 175.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Tempeh', 'Bao, kimchi, hoisin, koriander', 180.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Tempeh' AND d.price = 180.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Vegetarisk omakase', 'Avsmakningsmeny; innehållet kan ändras veckovis', 850.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Vegetarisk omakase' AND d.price = 850.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Gröna oliver', NULL, 45.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Gröna oliver' AND d.price = 45.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Sverres potatischips', NULL, 45.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Sverres potatischips' AND d.price = 45.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Marconamandlar', 'Saltade', 55.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Marconamandlar' AND d.price = 55.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Bakade gulbetor', 'Tryffelemulsion, hasselnötter, granskott och ost', 165.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Bakade gulbetor' AND d.price = 165.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Handvevad tartar', 'Ryggbiff, timjanmajonnäs, potatischips och rödbetor', 165.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Handvevad tartar' AND d.price = 165.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Löjrom från Bottenviken', 'Potatis, rödlök, gräddfil och äggskum', 205.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Löjrom från Bottenviken' AND d.price = 205.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Persiljerötter med ostronskivling', 'Blomkål, mandlar, ost och smörsås', 265.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Persiljerötter med ostronskivling' AND d.price = 265.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Handvevad tartar med potatis', 'Ryggbiff, rödbetor och hårdost', 265.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Handvevad tartar med potatis' AND d.price = 265.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Fläskschnitzel', 'Potatis, smörsås och senapslök', 275.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Fläskschnitzel' AND d.price = 275.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Ankbröst', 'Morötter, rotselleri och enbärssky', 295.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Ankbröst' AND d.price = 295.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Bakad röding', 'Rotselleri, broccoli, laxrom och brynt smör', 325.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Bakad röding' AND d.price = 325.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Ryggbiff SRB', 'Timjanmajonnäs, potatis och endivsallad', 345.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Ryggbiff SRB' AND d.price = 345.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Ostar', 'Kompott och knäckebröd', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Ostar' AND d.price = 145.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Saffransglass', 'Havresmulor och salmbär', 115.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Saffransglass' AND d.price = 115.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Mörk chokladkräm', 'Havtornssorbet och honungskrisp', 115.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Mörk chokladkräm' AND d.price = 115.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'En kula glass eller sorbet', NULL, 45.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'En kula glass eller sorbet' AND d.price = 45.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Sverres trerättersmeny', 'Gulbetor, ankbröst och saffransglass', 525.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Sverres trerättersmeny' AND d.price = 525.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kyckling Sichuan', 'Wokad kyckling med sichuanpeppar, soja och bambuskott', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kyckling Sichuan' AND d.price = 129.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Biff bambuskott', 'Biff, grönsaker, soja och ostronsås', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Biff bambuskott' AND d.price = 129.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Malay nudlar', 'Äggnudlar, kyckling, grönsaker och vitlök', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Malay nudlar' AND d.price = 129.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Wokade grönsaker', 'Tofu, soja, vitlök och ris eller nudlar', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Wokade grönsaker' AND d.price = 129.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Scampi basilika', 'Grönsaker, basilika, vitlök och scampi', 149.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Scampi basilika' AND d.price = 149.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT '11 bitar sushi', '5 maki och 6 nigiri', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = '11 bitar sushi' AND d.price = 129.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'California rolls', 'Krabbröra, avokado, gurka och sesam', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'California rolls' AND d.price = 129.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Tempura bowl', 'Tempuraräkor, edamame, sallad och ris', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Tempura bowl' AND d.price = 129.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kyckling Satay', 'Kycklingspett med jordnötssås', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kyckling Satay' AND d.price = 129.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Biff ingefära', 'Biff, ingefära, grönsaker och bambuskott', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Biff ingefära' AND d.price = 129.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Biff nudlar', 'Äggnudlar, biff och grönsaker', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Biff nudlar' AND d.price = 129.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Scampi paneng curry', 'Scampi, grönsaker och kokosmjölk', 149.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Scampi paneng curry' AND d.price = 149.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Sushi tempura rolls 10 bitar', 'Avokado, friterad räka och grönsaker', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Sushi tempura rolls 10 bitar' AND d.price = 129.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Halstrad bowl med lax', 'Lax, edamame, ris och chilimajonnäs', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Halstrad bowl med lax' AND d.price = 129.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kyckling Vindaloo', 'Stark currysås, kokosmjölk och ris', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kyckling Vindaloo' AND d.price = 129.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Biff basilika', 'Biff, basilika, chili och lime', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Biff basilika' AND d.price = 129.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Phad thai kyckling', 'Risnudlar, kyckling, tofu och jordnötter', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Phad thai kyckling' AND d.price = 129.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Scampi chopsoy', 'Scampi, grönsaker och ostronsås', 149.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Scampi chopsoy' AND d.price = 149.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Ost rolls 10 bitar', 'Lax, avokado, gurka och färskost', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Ost rolls 10 bitar' AND d.price = 129.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Tofu bowl', 'Tofu, grönsaker, ris och vegansk chilimajonnäs', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Tofu bowl' AND d.price = 129.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Valenciamandlar', NULL, 60.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Valenciamandlar' AND d.price = 60.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Gordaloliver', NULL, 70.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Gordaloliver' AND d.price = 70.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kalix löjrom', 'Friterad potatis, syrad grädde och gräslök', 155.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kalix löjrom' AND d.price = 155.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Tartlette chili cheese', 'Cheddar, jalapeños och silverlök', 90.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Tartlette chili cheese' AND d.price = 90.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Fattiga riddare', 'Ostkräm, tryffel och balsamico', 90.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Fattiga riddare' AND d.price = 90.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Ostron', 'Med citron, pris per styck', 55.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Ostron' AND d.price = 55.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Baerii caviar 10 g', 'Smetana, rödlök och chips', 400.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Baerii caviar 10 g' AND d.price = 400.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Osetra caviar 50 g', 'Smetana, rödlök och chips', 1750.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Osetra caviar 50 g' AND d.price = 1750.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Crudo på havsabborre', 'Äpple, grön tomat och jalapeño', 220.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Crudo på havsabborre' AND d.price = 220.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Fårost från Strömmens mejeri', 'Nektarin, pistage och granskott', 210.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Fårost från Strömmens mejeri' AND d.price = 210.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Råbiff', 'Oxfilé och gravad äggula', 205.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Råbiff' AND d.price = 205.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Confiterad kanin', 'Kantareller, pasta och hjortron', 235.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Confiterad kanin' AND d.price = 235.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Sotad fjällröding', 'Krabba, gulbeta och krondill', 230.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Sotad fjällröding' AND d.price = 230.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Marulk', 'Jordärtskocka, svamp och blåmusselbuljong', 245.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Marulk' AND d.price = 245.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Potatis, potatis, potatis', 'Tryffel och vaktelägg', 200.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Potatis, potatis, potatis' AND d.price = 200.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Rullad lammentrecôte', 'Linser, ärtor och lammsky', 245.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Rullad lammentrecôte' AND d.price = 245.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Kryddglaserat ankbröst', 'Rödbeta, getost och körsbär', 245.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Kryddglaserat ankbröst' AND d.price = 245.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Jordgubbssorbet', 'Glass, jordgubbar och champagnegranité', 140.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Jordgubbssorbet' AND d.price = 140.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Svartvinbärsbladglass', 'Karamell, kaksmulor och vinbär', 140.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Svartvinbärsbladglass' AND d.price = 140.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Do-Nut Duck This', 'Ankdonut, anklever, svart tryffel, rödlök- och chipotlerelish, tryffelhoisin', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Do-Nut Duck This' AND d.price = 189.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Tempura Fu', 'Tempurafriterade räkor och grönsaker, chiligarlicmajonnäs, mandudip', 155.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Tempura Fu' AND d.price = 155.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Tempura Fu – Veggie Style', 'Vegetarisk variant av Tempura Fu', 139.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Tempura Fu – Veggie Style' AND d.price = 139.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Chantarella', 'Wonton med kantareller och tryffel, tryffelponzu, jordärtskocka och picklade kantareller', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Chantarella' AND d.price = 179.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'GI Jane', 'Oxfilé, äggulecrème, sojamarinerad löjrom, lök, tändstickspommes och wasabi', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'GI Jane' AND d.price = 189.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Tiger Tacos', 'Grillade räkor, majonnäs, yuzu, jalapeño, koriander och gurksalsa', 165.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Tiger Tacos' AND d.price = 165.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Bloody Green Mary', 'Rå tonfisktartar, grön chili, avokado och kyld grön tomatsoppa med vodka', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Bloody Green Mary' AND d.price = 169.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Cheesus Jesus', 'Grillad halv hummerstjärt, cola-glaze, mac and cheese, hummerbechamel och cheddar', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Cheesus Jesus' AND d.price = 199.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Starter Combo Platter', 'Urval av förrätter; pris per person, minst två personer', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Starter Combo Platter' AND d.price = 199.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Tuna Loves Goose', 'Caliroll, tonfisktataki, ankleveremulsion, milkbread, ginger-shoyu och nashipäron', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Tuna Loves Goose' AND d.price = 189.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Firework', 'Eldad laxnigiri, wasabiemulsion, koriander och gurka', 165.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Firework' AND d.price = 165.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Passion for Fashion', 'Gössashimi, gurka, gari, sojamarinerad forellrom och passionsfruktsponzu', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Passion for Fashion' AND d.price = 179.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Lush Life', 'Norigrillad tonfisk, ingefärshollandaise, grillade räkor, avokado och vårrullar', 329.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Lush Life' AND d.price = 329.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Golden', 'Grillad oxfilétournedos, halv hummerstjärt, rödvinssky, béarnaisdressade grönsaker och potatis', 499.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Golden' AND d.price = 499.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Fishermans Friend', 'Lax, hummerklo, pilgrimsmussla, champagnesås, morot och potatispuré', 399.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Fishermans Friend' AND d.price = 399.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Smokey Bandit', 'Kryddgrillad hjort, tryffelsky, majs, friterad lök, broccoli och potatispuré', 329.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Smokey Bandit' AND d.price = 329.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Here We-Go', 'Grillad morot på spett, kejsarhatt, morot- och ingefärssås och arancini', 265.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Here We-Go' AND d.price = 265.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'No Shadow Burger', 'Oxburgare, brioche, lagrad ost, jalapeñomajo, BBQ, grönsaker och pommes', 249.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'No Shadow Burger' AND d.price = 249.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Pigstep', 'Grillad fläsksida, baconemulsion, papayaslaw, macadamianötter, thaibasilika och potatischurros', 299.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Pigstep' AND d.price = 299.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Jay Fu’s Mixed Grill Standard', 'Entrecôte, hjort, fläsksida och tonfisk; pris per person, minst två', 399.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Jay Fu’s Mixed Grill Standard' AND d.price = 399.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Jay Fu’s Mixed Grill Deluxe', 'Oxfilé, biff, hummer och entrecôte; pris per person, minst två', 799.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Jay Fu’s Mixed Grill Deluxe' AND d.price = 799.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'The Ribeye', 'Välhängd entrecôte 250 g', 399.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'The Ribeye' AND d.price = 399.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Beefoncé', 'Amerikansk Creekstone Black Angus-biff 200 g', 499.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Beefoncé' AND d.price = 499.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Wagyu', 'Serveras med soja, wasabi och gari', 699.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Wagyu' AND d.price = 699.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Mmm Papi', 'Chimichanga, nötella, cream cheese, mango och mango colada-glass', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Mmm Papi' AND d.price = 125.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Chocolate Meltdown', 'Choklad, snickers, jordnötter, popcornglass och salt kolasås', 139.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Chocolate Meltdown' AND d.price = 139.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'I Scream', 'Glass eller sorbet; pris per kula', 49.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'I Scream' AND d.price = 49.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'Apple Jack', 'Mandelpaj med grillade äpplen, Jack Daniels-glass, brynt smör och sojamaräng', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'Apple Jack' AND d.price = 125.00);

INSERT INTO dishes (name, description, price, restaurant_id)
SELECT 'One Bite', 'En liten dessertbit', 35.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s' AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d WHERE d.restaurant_id = r.id AND d.name = 'One Bite' AND d.price = 35.00);

COMMIT;

-- 40 restauranger, 668 prissatta maträtter. 24 maträtter utan giltigt pris har utelämnats.
