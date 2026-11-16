-- CraveIT Uppsala: sammanslagen från samtliga tillgängliga Uppsala SQL-versioner.
-- Unika rätter per restaurang + rättnamn; tidigare prisvariationer kan behöva kontrolleras.
SET NAMES utf8mb4;
START TRANSACTION;
UPDATE restaurants SET website = 'https://www.kvarnengallerian.se/foretag/uppsala-banh-mi/' WHERE name = 'Uppsala Banh Mi' AND city = 'Uppsala';
INSERT INTO restaurants (name, city, address, category, website) SELECT 'Uppsala Banh Mi', 'Uppsala', 'Vaksalagatan 30, 753 31 Uppsala', 'Vietnamesiskt, bánh mì, smörgåsar', 'https://www.kvarnengallerian.se/foretag/uppsala-banh-mi/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Uppsala Banh Mi' AND city = 'Uppsala');


INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Ai Japansk Restaurang', 'Uppsala', 'Bredgränd 14, 753 20 Uppsala', 'Ramen, sushi, japanskt', 'https://www.airestaurang.se/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Ai Japansk Restaurang' AND city = 'Uppsala');

INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Amazing Thai', 'Uppsala', 'Dragarbrunnsgatan 46, 753 20 Uppsala', 'Thailändskt, soppor', 'https://www.amazingthai.se/sv'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Amazing Thai' AND city = 'Uppsala');

INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Aspa Sushi', 'Uppsala', 'Sysslomansgatan 13, 753 11 Uppsala', 'Sushi, japanskt', 'https://www.aspasushi.se/menu?menu=meny-1'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Aspa Sushi' AND city = 'Uppsala');

INSERT INTO restaurants (name, city, address, category, website)
SELECT 'BASTA Uppsala', 'Uppsala', 'Gamla torget 5, 753 20 Uppsala', 'Pizza, pasta, italienskt', 'https://www.restaurangbasta.se/restauranger/uppsala'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'BASTA Uppsala' AND city = 'Uppsala');

INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Bastard Burgers Uppsala C', 'Uppsala', 'Dragarbrunnsgatan 43A, 753 20 Uppsala', 'Hamburgare, vegetariskt', 'https://bastardburgers.com/se/dagens-lunch/uppsala/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Bastard Burgers Uppsala C' AND city = 'Uppsala');

INSERT INTO restaurants (name, city, address, category, website)
SELECT 'DIN-DIN CLUB Uppsala', 'Uppsala', 'Smedsgränd 9, 753 20 Uppsala', 'Ramen, bowls, sushirolls', 'https://dindinclub.se/meny/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'DIN-DIN CLUB Uppsala' AND city = 'Uppsala');

INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Domtrappkällaren', 'Uppsala', 'S:t Eriks gränd 15, 753 10 Uppsala', 'Svensk husmanskost, fisk, kött', 'https://domtrappkallaren.se/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Domtrappkällaren' AND city = 'Uppsala');

INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Dryck & Mat', 'Uppsala', 'Olof Palmes plats 2, Uppsala', 'Fine dining, europeiskt', 'https://dryckochmat.se/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Dryck & Mat' AND city = 'Uppsala');

INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Fröjas Sal', 'Uppsala', 'Bäverns gränd 24, 753 19 Uppsala', 'Veganskt, etiopiskt, soppor', 'https://frojas-sal.se/sv/meny'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Fröjas Sal' AND city = 'Uppsala');

INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Grillhouse Uppsala', 'Uppsala', 'Rapsgatan 1G, 753 23 Uppsala', 'Grillat, mellanöstern, kebab', 'https://www.grillhouseuppsala.se/index.php/meny'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Grillhouse Uppsala' AND city = 'Uppsala');

INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Güntherska Hovkonditori', 'Uppsala', 'Östra Ågatan 31, 753 22 Uppsala', 'Smörgåsar, bakverk, sallader', 'https://guntherska.se/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Güntherska Hovkonditori' AND city = 'Uppsala');

INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Hambergs Fisk', 'Uppsala', 'Fyristorg 8, 753 10 Uppsala', 'Fisk, skaldjur, soppor', 'https://hambergs.se/restaurang/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Hambergs Fisk' AND city = 'Uppsala');

INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Hawaii Poké Uppsala', 'Uppsala', 'Dragarbrunnsgatan 44, 753 20 Uppsala', 'Poké bowls, asiatiskt, veganskt', 'https://hawaiipoke.se/var-finns-hawaii-poke/uppsala/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Hawaii Poké Uppsala' AND city = 'Uppsala');

INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Holy Greens Uppsala', 'Uppsala', 'Smedsgränd 5, 753 20 Uppsala', 'Sallader, hälsomat, bowls', 'https://holygreens.se/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Holy Greens Uppsala' AND city = 'Uppsala');

INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Iberico Tapas & Bar', 'Uppsala', 'Fyristorg 8, 753 10 Uppsala', 'Spanska tapas', 'https://iberico.nu/meny/tapas/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Iberico Tapas & Bar' AND city = 'Uppsala');

INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Indian Mahal', 'Uppsala', 'Svartbäcksgatan 73, 753 33 Uppsala', 'Indiskt, vegetariskt', 'https://indianmahal.se/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Indian Mahal' AND city = 'Uppsala');

INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Jay Fu''s', 'Uppsala', 'S:t Eriks torg 8, Uppsala', 'Asiatisk fusion, steakhouse', 'https://www.jayfu.se/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Jay Fu''s' AND city = 'Uppsala');

INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Jorden är blå som en apelsin', 'Uppsala', 'Kungsängsesplanaden 2A, 753 42 Uppsala', 'Brunch, frukost, vegetariskt', 'https://jordenarblasomenapelsin.wordpress.com/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Jorden är blå som en apelsin' AND city = 'Uppsala');

INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Kebab House Uppsala', 'Uppsala', 'Kungsängsgatan 1, 753 22 Uppsala', 'Kebab, pizza, falafel', 'https://kebabhouseuppsala.se/meny/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Kebab House Uppsala' AND city = 'Uppsala');

INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Klostergatan 5', 'Uppsala', 'Klostergatan 5, Uppsala', 'Bistro, modernt europeiskt', 'https://klostergatanfem.se/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Klostergatan 5' AND city = 'Uppsala');

INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Koh Phangan Uppsala', 'Uppsala', 'Fyristorg 2, 753 10 Uppsala', 'Thailändskt, curry, wok', 'https://kohphangan.se/uppsala/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Koh Phangan Uppsala' AND city = 'Uppsala');

INSERT INTO restaurants (name, city, address, category, website) SELECT 'MAX Uppsala Gnista', 'Uppsala', 'Almungevägen 17, 754 54 Uppsala', 'Hamburgare, snabbmat', 'https://www.max.se/hitta-max/restauranger/uppsala-5---gnista-/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name='MAX Uppsala Gnista' AND city='Uppsala');

INSERT INTO restaurants (name, city, address, category, website)
SELECT 'MAX Uppsala Stora Torget', 'Uppsala', 'Stora Torget 6–8, 753 20 Uppsala', 'Hamburgare, snabbmat, vegetariskt', 'https://www.max.se/hitta-max/restauranger/uppsala-stora-torget/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'MAX Uppsala Stora Torget' AND city = 'Uppsala');

INSERT INTO restaurants (name, city, address, category, website)
SELECT 'McDonald''s Uppsala Gränby Nord', 'Uppsala', 'Takpannegatan 33, 754 60 Uppsala', 'Hamburgare, snabbmat, kyckling', 'https://www.mcdonalds.com/se/sv-se/restaurants-locator.html'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'McDonald''s Uppsala Gränby Nord' AND city = 'Uppsala');

INSERT INTO restaurants (name, city, address, category, website) SELECT 'McDonald''s Uppsala Vaksalagatan', 'Uppsala', 'Årstagatan 1-3, 754 34 Uppsala', 'Hamburgare, snabbmat', 'https://www.mcdonalds.com/se/sv-se/location/uppsala/vaksalagatan/rstagatan-1-3-fyra-mackarnas-korsning/247.html'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name='McDonald''s Uppsala Vaksalagatan' AND city='Uppsala');

INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Messob', 'Uppsala', 'Sturegatan 4A, 753 14 Uppsala', 'Etiopiskt, eritreanskt, veganskt', 'https://restaurangmessob.se/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Messob' AND city = 'Uppsala');

INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Meza Uppsala', 'Uppsala', 'Östra Ågatan 11, 753 22 Uppsala', 'Libanesiskt, meze, grill', 'https://meza.nu/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Meza Uppsala' AND city = 'Uppsala');

INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Mirai Sushi & Ramen', 'Uppsala', 'Råbyvägen 61A, 754 29 Uppsala', 'Sushi, ramen, japanskt', 'https://www.miraisushi.se/mirai-sushi-ramen-rabyvagen-61a/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Mirai Sushi & Ramen' AND city = 'Uppsala');

INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Miss Voon Uppsala', 'Uppsala', 'Suttungs gränd 6, Uppsala', 'Asiatisk fusion', 'https://uppsala.missvoon.se/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Miss Voon Uppsala' AND city = 'Uppsala');

INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Natsu Sushi City', 'Uppsala', 'Kungsgatan 34, 753 20 Uppsala', 'Sushi, poké bowls, japanskt', 'https://www.natsusushi.se/city-lunch/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Natsu Sushi City' AND city = 'Uppsala');

INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Negai Restaurang', 'Uppsala', 'Vaksalagatan 10, Uppsala', 'Japanskt, sushi', 'https://negai.se/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Negai Restaurang' AND city = 'Uppsala');

INSERT INTO restaurants (name, city, address, category, website)
SELECT 'O''Learys Uppsala', 'Uppsala', 'Dragarbrunnsgatan 36, 753 20 Uppsala', 'Amerikanskt, hamburgare, grill', 'https://olearys.com/sv-se/uppsala/food/food-menu/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'O''Learys Uppsala' AND city = 'Uppsala');

INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Peppar Peppar', 'Uppsala', 'Suttungs gränd 3, Uppsala', 'Svenskt, europeiskt', 'https://www.pepparpeppar.se/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Peppar Peppar' AND city = 'Uppsala');

INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Pinchos Uppsala City', 'Uppsala', 'Klostergatan 6–8, 753 20 Uppsala', 'Tapas, smårätter, internationellt', 'https://www.pinchos.se/restaurants/se-uppsala-kloster'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Pinchos Uppsala City' AND city = 'Uppsala');

INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Restaurang China Uppsala', 'Uppsala', 'Kungsängsgatan 20, 753 22 Uppsala', 'Kinesiskt, wok, dumplings', 'https://www.china3.se/start/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Restaurang China Uppsala' AND city = 'Uppsala');

INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Restaurang DUO', 'Uppsala', 'Väderkvarnsgatan 26, Uppsala', 'Modernt europeiskt', 'https://www.restaurangduo.se/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Restaurang DUO' AND city = 'Uppsala');

INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Restaurang Sverre', 'Uppsala', 'Väderkvarnsgatan 24 C, Uppsala', 'Modernt skandinaviskt', 'https://www.restaurangsverre.com/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Restaurang Sverre' AND city = 'Uppsala');

INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Restaurang Tzatziki', 'Uppsala', 'Fyristorg 4, 753 10 Uppsala', 'Grekiskt, grillat', 'https://tzatziki.se/meny/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Restaurang Tzatziki' AND city = 'Uppsala');

INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Ristorante Villa Romana', 'Uppsala', 'Gamla torget 4, Uppsala', 'Italienskt, pizza, pasta', 'https://villaromana.se/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Ristorante Villa Romana' AND city = 'Uppsala');

INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Taquesitoz', 'Uppsala', 'Dragarbrunnsgatan 17, 753 20 Uppsala', 'Mexikanskt, tacos, burritos', 'https://www.taquesitoz.com/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Taquesitoz' AND city = 'Uppsala');

INSERT INTO restaurants (name, city, address, category, website)
SELECT 'Texas Longhorn Uppsala', 'Uppsala', 'Dragarbrunnsgatan 19, 753 20 Uppsala', 'Steakhouse, BBQ, grill', 'https://www.texaslonghorn.se/'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Texas Longhorn Uppsala' AND city = 'Uppsala');

INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Bentolåda', 'Yakiniku, laxteriyaki, fläskköttrullar, friterad kyckling, räka och sashimi; ris, misosoppa och kimchi', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Ai Japansk Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Bentolåda')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Fläskkött Teriyaki Set', 'Fläskkött med teriyakisås och inlagd ingefära; ris, misosoppa och kimchisallad', 149.00, r.id
FROM restaurants r
WHERE r.name = 'Ai Japansk Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Fläskkött Teriyaki Set')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kimchisallad', 'Salladskål, morötter och salladslök', 49.00, r.id
FROM restaurants r
WHERE r.name = 'Ai Japansk Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kimchisallad')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kushi Katsu', 'Friterade spett med nötkött, fläskkött, räkor, kyckling och grönsaker; tonkatsusås och senap', 149.00, r.id
FROM restaurants r
WHERE r.name = 'Ai Japansk Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kushi Katsu')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lax Teriyaki', 'Lax med teriyakisojasås; ris, misosoppa och kimchisallad', 149.00, r.id
FROM restaurants r
WHERE r.name = 'Ai Japansk Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lax Teriyaki')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Shoyu Ramen Kött', 'Nudelsoppa med nötkött', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Ai Japansk Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Shoyu Ramen Kött')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sushi 30 bitar', '15 nigiri och 15 maki', 289.00, r.id
FROM restaurants r
WHERE r.name = 'Ai Japansk Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sushi 30 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Yakiniku Don', 'Ris med strimlat nötkött och yakinikusås; misosoppa och kimchisallad', 149.00, r.id
FROM restaurants r
WHERE r.name = 'Ai Japansk Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Yakiniku Don')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Bed Pad Cha', 'Wokad anka med aubergine, thailändska örter, ostronsås och soja', 229.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Bed Pad Cha')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chu Chi Gong', 'Räkor i röd curry med basilika, limeblad och kokosmjölk', 219.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chu Chi Gong')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chu Chi Phla', 'Lax i röd curry med limeblad, basilika, paprika och kokosmjölk', 219.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chu Chi Phla')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Gai Nam Daeng', 'Friterad kyckling i söt röd sås med tomatpuré, babymajs och sesam', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Gai Nam Daeng')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Geng Ped Bed Yang', 'Anka i röd curry med aubergine, rambutan, vindruvor, ananas och kokosmjölk', 229.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Geng Ped Bed Yang')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grön Curry', 'Grön curry med kokosmjölk, grönsaker och örter; val av kyckling, nöt, fläsk eller tofu', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grön Curry')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Gul Curry', 'Gul curry med kokosmjölk, potatis och grönsaker; val av protein', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Gul Curry')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kanom Pang Na Moo', 'Friterat thailändskt bröd med fläskfärs och kryddor', 98.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kanom Pang Na Moo')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Khao Pad kyckling', 'Stekt ris med ägg, lök, tomat, ostronsås och soja', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Khao Pad kyckling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Khao Pad räkor', 'Stekt ris med räkor, ägg, lök, tomat, ostronsås och soja', 219.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Khao Pad räkor')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kyckling med Cashewnötter', 'Friterad kyckling wokad med cashewnötter, grönsaker och ostronsås', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kyckling med Cashewnötter')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Massaman Curry', 'Massamancurry med kokosmjölk, potatis, lök och jordnötston; val av protein', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Massaman Curry')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pad Kra Pao kyckling', 'Wok med kyckling, basilika, chili och vitlök', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pad Kra Pao kyckling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pad Thai kyckling', 'Risnudlar med kyckling, ägg, grönsaker, tamarindsås och jordnötter', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pad Thai kyckling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pad Thai räkor', 'Risnudlar med räkor, ägg, grönsaker, tamarindsås och jordnötter', 229.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pad Thai räkor')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Panaeng Curry', 'Mild curry med kokosmjölk, röd currypasta och jordnötston; protein varierar', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Panaeng Curry')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pha Pié', 'Handgjorda vegetariska vårrullar med krispigt skal', 98.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pha Pié')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Röd Curry', 'Röd curry med kokosmjölk, grönsaker och örter; val av protein', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Röd Curry')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Satay kyckling', 'Två grillade kycklingspett med jordnötssås', 98.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Satay kyckling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Satay räkor', 'Två grillade räkspett med jordnötssås', 119.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Satay räkor')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tom Ka Gai', 'Kokosmjölkssoppa med kyckling, citrongräs, galanga, svamp och koriander', 119.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tom Ka Gai')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tom Yam Gai', 'Klar kryddig kycklingsoppa med citrongräs, galanga, svamp och limeblad', 119.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tom Yam Gai')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tom Yam Gong', 'Kryddig räksoppa med kokosmjölk, citrongräs, galanga och limeblad', 139.00, r.id
FROM restaurants r
WHERE r.name = 'Amazing Thai'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tom Yam Gong')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Aspa Special Roll', 'Grön sparris, lax, avokado, gurka, krispig sallad, philadelphiaost, teriyakisås och masago', 135.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Aspa Special Roll')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Avokado Roll', 'Avokado, grön sparris, rödlök, krispig sallad, gurka, philadelphiaost och teriyakisås', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Avokado Roll')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Bibimbap', 'Välj kyckling, nötkött, lax eller vegetariskt. Serveras med stekt ägg och chilisås', 140.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Bibimbap')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'California Roll', 'Krabba, krispig sallad, avokado, gurka, svartkålsmajo och masago', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('California Roll')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chuka ika', 'Bläckfisksallad', 69.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chuka ika')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Combo nigiri 10', '10 bitar, kockens val eller eget val', 149.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Combo nigiri 10')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Combo nigiri 15', '15 bitar, kockens val eller eget val', 185.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Combo nigiri 15')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dragon Roll', 'Krispig sallad, avokado, gräslök, friterad räka, halstrad lax, chilimajo, teriyakisås och rostad lök', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dragon Roll')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Edamamebönor', 'Edamame, unga sojabönor.', 45.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Edamamebönor')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Extra stor sushi 15 bitar', '15 bitar: 6 maki och 9 nigiri', 175.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Extra stor sushi 15 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Familj sushi 30 bitar', '30 bitar: 10 maki och 20 nigiri', 335.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Familj sushi 30 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Fest sushi 50 bitar', '50 bitar: 20 maki och 30 nigiri', 545.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Fest sushi 50 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Friterad California Roll', 'Surimi (krabbstick), krispig sallad, avokado, gurka, svartkålsmajo och masago', 135.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Friterad California Roll')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Friterad Philadelphia Roll', 'Krispig sallad, philadelphiaost, lax, avokado, teriyakisås och masago', 139.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Friterad Philadelphia Roll')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Friterad Spicy Salmon Roll', 'Spenat, avokado, gurka, lax, chilimajo, chilisås och rotfruktschips', 149.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Friterad Spicy Salmon Roll')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Friterad Spicy Tuna Roll', 'Spenat, avokado, gurka, tonfisk, chilimajo, chilisås och rotfruktschips', 149.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Friterad Spicy Tuna Roll')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Friterad Vege Roll', 'Avokado, gurka, krispig sallad, rödlök, rättika, sparris, svartkålsmajo och rostad lök', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Friterad Vege Roll')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Goma wakame', 'Sjögrässallad', 45.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Goma wakame')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Gyoza', 'Pastaknyten med kyckling och ponzusås', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Gyoza')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Halstrad lax 10 bitar', '10 bitar halstrad lax', 149.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Halstrad lax 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kimchi', 'Koreanska fermenterade, kryddade grönsaker.', 45.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kimchi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kyckling Teriyaki', 'Kyckling med teriyakisås', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kyckling Teriyaki')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lax 10 bitar', '10 bitar lax', 139.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lax 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lax avokado 10 bitar', '5 lax och 5 avokado', 139.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lax avokado 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lax räkor 10 bitar', '5 lax och 5 räkor', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lax räkor 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lax tonfisk 10 bitar', '5 lax och 5 tonfisk', 149.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lax tonfisk 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lax, räkor, avokado', 'Sushi med lax, räkor och avokado.', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lax, räkor, avokado')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Liten sushi 8 bitar', '8 bitar: 3 maki och 5 nigiri', 99.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Liten sushi 8 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Mellan sushi 11 bitar', '11 bitar: 4 maki och 7 nigiri', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Mellan sushi 11 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Philadelphia Roll', 'Lax, krispig sallad, philadelphiaost, avokado, gurka, teriyakisås och masago', 139.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Philadelphia Roll')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Poké bowl lax', 'Ris, gurka, rödlök, salladslök, mango, avokado, edamamebönor, sjögrässallad, salladsmix, specialdressing och chilimajo; med lax', 139.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Poké bowl lax')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Poké bowl tonfisk', 'Ris, gurka, rödlök, salladslök, mango, avokado, edamamebönor, sjögrässallad, salladsmix, specialdressing och chilimajo; med tonfisk', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Poké bowl tonfisk')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Poké bowl vegetarisk', 'Ris, gurka, rödlök, salladslök, mango, avokado, edamamebönor, sjögrässallad, salladsmix, specialdressing och chilimajo; vegetarisk', 130.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Poké bowl vegetarisk')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Salmon Roll', 'Avokado, gurka, grön sparris, picklad rödlök, krispig sallad, lax, svartkålsmajo och rostad lök', 139.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Salmon Roll')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sashimi 13', '13 bitar, kockens val', 149.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sashimi 13')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sashimi 18', '18 bitar, kockens val', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sashimi 18')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Shake mushi', 'Ångkokt lax med ponzusås', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Shake mushi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Spicy Salmon Roll', 'Avokado, gurka, koriander, sparris, lax, chilimajo och chilisås', 139.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Spicy Salmon Roll')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Spicy Tuna Roll', 'Avokado, gurka, koriander, sparris, tonfisk, chilimajo och chilisås', 139.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Spicy Tuna Roll')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Stor sushi 13 bitar', '13 bitar: 5 maki och 8 nigiri', 149.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Stor sushi 13 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sushi + varmrätt', '4 bitar sushi och en varmrätt: Yakiniku, Yakitori, Gyoza eller Shake mushi', 150.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sushi + varmrätt')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tempura Ebi Roll', 'Krispig sallad, avokado, friterad räka, grönlök, chilimajo, masago och gräslök', 139.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tempura Ebi Roll')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tempura Vege Roll', 'Krispig sallad, avokado, friterad röd paprika, salladslök, sparris, chilimajo, rostad lök och teriyakisås', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tempura Vege Roll')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vegetarisk Roll', 'Avokado, grön sparris, picklad rödlök, inlagd rättika, krispig sallad, svartkålsmajo och rostad lök', 119.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vegetarisk Roll')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vegetarisk sushi', 'Sushi utan kött eller fisk.', 130.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vegetarisk sushi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Yakiniku', 'Tunt skivat nötkött med yakiniku-sås', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Yakiniku')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Yakitori', 'Kycklingspett med teriyakisås', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Aspa Sushi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Yakitori')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Antipasti all’Italiana', 'Delningsbricka för två med prosciutto, tre sorters salami, Parmigiano Reggiano, Ubriaco di Prosecco och Gorgonzola Piccante', 279.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Antipasti all’Italiana')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Big Boy Manzo', 'Krämig oxfilépasta med svamp, örter, spenat, parmesan och chili', 249.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Big Boy Manzo')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Black Mamba', 'Luftigt bakverk fyllt med vaniljglass och varm chokladsås', 129.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Black Mamba')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Bloody Nduja', 'Pasta med nduja i citronspetsad tomatsås och burrata', 219.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Bloody Nduja')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Bosco Sundae', 'Bärkompott med kanel, digestive, citronsorbet, italiensk maräng och färska bär', 119.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Bosco Sundae')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Burrata Caponata', 'Burrata med siciliansk caponata av aubergine, tomat, selleri och kapris samt pinjenötter', 165.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Burrata Caponata')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Carbonara alla Basta', 'Pasta med krämig carbonarasås, stekt pancetta, äggula och svartpeppar', 205.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Carbonara alla Basta')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Choco Etna', 'Varm pistagetäckt chokladfondant med bärkompott och pistagegelato', 119.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Choco Etna')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chokladtryffel', 'Chokladtryffel med hasselnötter', 36.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chokladtryffel')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Crispy Artichokes', 'Krispiga kronärtskockor med mandel- och myntsås, timjanpesto, svarta oliver, mandel och citron', 159.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Crispy Artichokes')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Don Corleone', 'Pizza med pulled pork, crème fraîche, mozzarella, rökt provola, picklad rödlök, jalapeño, BBQ-majonnäs och gremolata', 219.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Don Corleone')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Focaccia', 'Italienskt focacciabröd', 30.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Focaccia')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Forest Funghi', 'Pasta med blandsvamp, vegansk karljohansvampsås, timjanpesto och hasselnötter', 215.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Forest Funghi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Hasselnötspannacotta', 'Vegansk hasselnötspannacotta med espresso-chokladganache, rostade hasselnötter och bär', 119.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Hasselnötspannacotta')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Insalata Chevre Chic', 'Friterade getostbollar på rödbetssallad med ruccola, endive, äpple, apelsin, granatäpple, valnötter och focaccia', 209.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Insalata Chevre Chic')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Insalata Flying Chicken', 'Grillad kyckling med grönkål, salladslök, radicchio, fänkål, päron, rädisa, mandlar, parmesan, honungs- och senapsdressing; focaccia', 205.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Insalata Flying Chicken')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Insalata Tonno Isola', 'Halstrad tonfisk med citrusvinägrett, kaprismajonnäs, sallad, gurka, fänkål, morot, oliver och mynta; focaccia', 219.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Insalata Tonno Isola')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Jackie Chicken', 'Pizza med tomatsås, mozzarella, kycklingfilé, rödlök, chili, ruccola och aioli', 219.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Jackie Chicken')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Macaronchini', 'Fyra friterade makaronibollar med ost och chili, serverade med spicy salsa rossa', 159.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Macaronchini')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Mama’s Garden', 'Pizza med paprika, aubergine, portabello, zucchini, rödlök, chili, ruccola och pinjenötter på tomatsås', 209.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Mama’s Garden')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Marconamandlar', 'Marconamandlar', 50.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Marconamandlar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Margherita Classica', 'Pizza med San Marzano-tomatsås, Fior di Latte, basilika och olivolja', 185.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Margherita Classica')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Monsieur Carpaccio', 'Tunt skivad oxfilé med Café de Paris-dressing, parmesan, pinjenötter, kapris och cornichons', 179.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Monsieur Carpaccio')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Napoletana', 'Pizza med San Marzano-tomatsås, mozzarella, prosciutto, ruccola, parmesan, pinjenötter och balsamico', 229.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Napoletana')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Nonna Pescatore', 'Pasta med räkor, blåmusslor, krämig skaldjurssås, tomat, cognac och citron', 229.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Nonna Pescatore')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Numero Uno', 'Pizza med marinerad oxfilé, karljohansvampsås, rökt mozzarella, portabello, rödlök, parmesan, ruccola och aioli', 235.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Numero Uno')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Nutellapizza', 'Pizza med Nutella, färska bär och maränger', 219.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Nutellapizza')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Oliver', 'Oliver', 55.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Oliver')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Paradiso Pollo', 'Pasta med kycklingfilé, spenat, pinjenötter och chili i krämig citronsås', 225.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Paradiso Pollo')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Parmigiano Reggiano', 'Italiensk hårdost', 65.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Parmigiano Reggiano')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pasta Tartufo', 'Pasta med krämig tryffelsås, tryffeltapenade och marconamandlar', 235.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pasta Tartufo')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Polpette di Vitello', 'Pasta med kalvköttbullar, långkokt San Marzano-tomatsås och burratakräm', 215.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Polpette di Vitello')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Portabello Bruschetta', 'Rostat bröd med getost- och mascarponekräm, portabello och timjanolja', 155.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Portabello Bruschetta')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Portofino Gamberi', 'Pizza med räkor, basilikapesto, mozzarella, svarta oliver och citron', 219.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Portofino Gamberi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Prosciutto', 'Lufttorkad italiensk skinka', 69.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Prosciutto')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Risotto con Funghi', 'Krämig risotto med blandsvamp, tryffelolja och parmesan', 229.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Risotto con Funghi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Salame Diavolo', 'Pizza med tomatsås, mozzarella, chilikryddad salami, färsk chili och mascarpone', 219.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Salame Diavolo')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Spicy Nduja', 'Pizza med nduja, stark salami, rökt mozzarella, rödlök, burratakräm och San Marzano-tomatsås', 229.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Spicy Nduja')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tiramisu', 'Tiramisu med kaffe, amarettolikör och kakao', 119.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tiramisu')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Truffle Jammin''', 'Vegansk pizza med ostronskivling, portabello, krämig sås, växtbaserad topping, gräslökskräm, hasselnötter och tryffelolja', 225.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Truffle Jammin''')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tuna Tartare', 'Tonfisk med gurka, salladslök, chili, citrusvinägrett, kapris, gräslök, oliver och friterad pasta', 179.00, r.id
FROM restaurants r
WHERE r.name = 'BASTA Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tuna Tartare')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Crispy Chicken New York Original', 'Friterad kyckling, tomat, sallad, ost, originaldressing och rödlök', 165.00, r.id
FROM restaurants r
WHERE r.name = 'Bastard Burgers Uppsala C'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Crispy Chicken New York Original')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Crispy Chicken Parmesan', 'Friterad kyckling, parmesandressing, sallad, tomat, picklad rödlök och ost', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Bastard Burgers Uppsala C'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Crispy Chicken Parmesan')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Double Cheese', 'Två köttpuckar på 55 gram, gul lök och dubbel ost', 165.00, r.id
FROM restaurants r
WHERE r.name = 'Bastard Burgers Uppsala C'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Double Cheese')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Double London Truffle', 'Dubbelburgare med nötkött, tryffelmajonnäs, ost, picklad rödlök och sallad', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Bastard Burgers Uppsala C'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Double London Truffle')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Double New York Original', 'Dubbelburgare med nötkött, tomat, sallad, ost, originaldressing och rödlök', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Bastard Burgers Uppsala C'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Double New York Original')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grillost Ayia Napa Sweet N'' Hot', 'Svensk grillost, picklad rödlök, tomat, sallad och jalapeñodressing', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Bastard Burgers Uppsala C'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grillost Ayia Napa Sweet N'' Hot')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grillost London Truffle', 'Svensk grillost, tryffelmajonnäs, picklad rödlök och sallad', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Bastard Burgers Uppsala C'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grillost London Truffle')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grillost New York Original', 'Svensk grillost, tomat, sallad, originaldressing och rödlök', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Bastard Burgers Uppsala C'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grillost New York Original')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'London Truffle', 'Tryffelmajonnäs, dubbel ost, picklad rödlök och sallad', 165.00, r.id
FROM restaurants r
WHERE r.name = 'Bastard Burgers Uppsala C'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('London Truffle')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Luleå Cheese', 'Svenskt nötkött, dubbel ost, rödlök och gurk- och jalapeñodressing', 165.00, r.id
FROM restaurants r
WHERE r.name = 'Bastard Burgers Uppsala C'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Luleå Cheese')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'New York Original', 'Svenskt nötkött, tomat, sallad, dubbel ost, originaldressing och rödlök', 165.00, r.id
FROM restaurants r
WHERE r.name = 'Bastard Burgers Uppsala C'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('New York Original')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'No Chicken New York Original', 'Växtbaserad No Chicken-burgare, tomat, sallad, originaldressing och rödlök', 135.00, r.id
FROM restaurants r
WHERE r.name = 'Bastard Burgers Uppsala C'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('No Chicken New York Original')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Notorious Chili Cheese', 'Svenskt nötkött, jalapeñodressing, rödlök, dubbel ost, chili cheese och jalapeño', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Bastard Burgers Uppsala C'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Notorious Chili Cheese')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Texas Bacon & BBQ', 'Svenskt nötkött, bacon, rödlök, sallad, dubbel ost, BBQ-sås och chipotledressing', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Bastard Burgers Uppsala C'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Texas Bacon & BBQ')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'The Bastard Classic Cheese', 'Svenskt nötkött, pickles, dubbel ost, majonnäs, senap, ketchup och gul lök', 165.00, r.id
FROM restaurants r
WHERE r.name = 'Bastard Burgers Uppsala C'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('The Bastard Classic Cheese')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Västerbotten Cheese', 'Briochebröd, svenskt nötkött, cheddar, emmentaler, gul lök och dressing med Västerbottensost', 155.00, r.id
FROM restaurants r
WHERE r.name = 'Bastard Burgers Uppsala C'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Västerbotten Cheese')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'BOWL OF RICE', '', 48.00, r.id
FROM restaurants r
WHERE r.name = 'DIN-DIN CLUB Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('BOWL OF RICE')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'BULGOGI MAKI BURRITO', 'Friterad. Bulgogimarinerat högrev, gurka, cheddar, jalapeño, rödkål, kimchimajo', 178.00, r.id
FROM restaurants r
WHERE r.name = 'DIN-DIN CLUB Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('BULGOGI MAKI BURRITO')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'CHICKEN KARAAGE', 'Sweet & spicy gochujang, sesamfrö, gräslök', 81.00, r.id
FROM restaurants r
WHERE r.name = 'DIN-DIN CLUB Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('CHICKEN KARAAGE')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'CHIPS', '', 34.00, r.id
FROM restaurants r
WHERE r.name = 'DIN-DIN CLUB Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('CHIPS')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Din-Din Bap', 'Bulgogimarinerat högrev, ägg, kimchi, morötter, spenat, böngroddar och gochujang', 188.00, r.id
FROM restaurants r
WHERE r.name = 'DIN-DIN CLUB Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Din-Din Bap')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'DIN-DIN EDAMAME', 'Chiliolja, togarashi', 56.00, r.id
FROM restaurants r
WHERE r.name = 'DIN-DIN CLUB Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('DIN-DIN EDAMAME')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'DIN-DIN SPICY TUNA', 'Tonfisk, avokado, koriander, tobikorom, chilimajo, chili, rostad lök, salladslök', 184.00, r.id
FROM restaurants r
WHERE r.name = 'DIN-DIN CLUB Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('DIN-DIN SPICY TUNA')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dojo Bowl', 'Sticky pork, ris, jordnötter, chili, koriander, smoky-majo, avokado, kimchi och sojabönor', 189.00, r.id
FROM restaurants r
WHERE r.name = 'DIN-DIN CLUB Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dojo Bowl')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kahuna Matata', 'Friterad tofu, ris, mango, lime, portabello, nori, avokado, sojabönor och kimchi', 158.00, r.id
FROM restaurants r
WHERE r.name = 'DIN-DIN CLUB Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kahuna Matata')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'KAMIKAZE CORN ROLL', 'Friterad. Rostad majs, portabello, cheddarost, chilimajo, sojabönor, toban djan, salladslök och koriander', 174.00, r.id
FROM restaurants r
WHERE r.name = 'DIN-DIN CLUB Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('KAMIKAZE CORN ROLL')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'KIMCHI', '', 48.00, r.id
FROM restaurants r
WHERE r.name = 'DIN-DIN CLUB Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('KIMCHI')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'PANKO SHRIMPS', 'Chilimajo, koriander', 72.00, r.id
FROM restaurants r
WHERE r.name = 'DIN-DIN CLUB Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('PANKO SHRIMPS')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'PHILADELPHIA FRYERS', 'Friterad. Lax, mango, avokado, cream cheese, sojamajo, teriyakisås, sriracha, rostad lök', 182.00, r.id
FROM restaurants r
WHERE r.name = 'DIN-DIN CLUB Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('PHILADELPHIA FRYERS')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'PINK POWER RANGER', 'Går att få friterad. Friterad tofu, avokado, chilimajo, sesamfrön, gräslök', 164.00, r.id
FROM restaurants r
WHERE r.name = 'DIN-DIN CLUB Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('PINK POWER RANGER')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'SMASHED SPICY CUCUMBER', '', 48.00, r.id
FROM restaurants r
WHERE r.name = 'DIN-DIN CLUB Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('SMASHED SPICY CUCUMBER')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sneaky Samurai', 'Kycklinglårfilé, ris, mango, teriyaki, sojamajo, avokado, sojabönor och kimchi', 168.00, r.id
FROM restaurants r
WHERE r.name = 'DIN-DIN CLUB Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sneaky Samurai')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'SPICY CHEESE ONIGIRI', 'Mozzarella, jalapeño, crispy chiliolja, soja', 84.00, r.id
FROM restaurants r
WHERE r.name = 'DIN-DIN CLUB Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('SPICY CHEESE ONIGIRI')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Spicy Karaage Bowl', 'Gochujangmarinerad karaagekyckling, ris, rödkål, avokado, sojabönor, kimchi och sesam', 189.00, r.id
FROM restaurants r
WHERE r.name = 'DIN-DIN CLUB Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Spicy Karaage Bowl')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Spicy Miso Kakuni', 'Bakad fläsksida, fläskbuljong, spicy miso, vetenudlar, salladslök, portabello, ägg och chiliolja', 199.00, r.id
FROM restaurants r
WHERE r.name = 'DIN-DIN CLUB Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Spicy Miso Kakuni')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'STICKY PORK SNACK', 'Smoky mayo, gräslök', 81.00, r.id
FROM restaurants r
WHERE r.name = 'DIN-DIN CLUB Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('STICKY PORK SNACK')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sticky Shoyu Udon', 'Bakad fläsksida, fläskbuljong, shoyu, udonnudlar, pak choi, portabello, ägg och vitlöksolja', 199.00, r.id
FROM restaurants r
WHERE r.name = 'DIN-DIN CLUB Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sticky Shoyu Udon')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Super Bowl', 'Tempuraräka, ris, avokado, tobikorom, gräslök, chilimajo, sojabönor och kimchi', 178.00, r.id
FROM restaurants r
WHERE r.name = 'DIN-DIN CLUB Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Super Bowl')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'TEMPURA SHRIMP DOUBLE TROUBLE', 'Friterad räka, avokado, chilimajo, teriyakisås; toppas med friterad räka, chiliolja, tobikorom, gräslök', 188.00, r.id
FROM restaurants r
WHERE r.name = 'DIN-DIN CLUB Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('TEMPURA SHRIMP DOUBLE TROUBLE')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Thai-ger Punch', 'Kycklinglårfilé, misobuljong, kokos, vetenudlar, koriander, jordnötter, salladslök, ägg och chiliolja', 189.00, r.id
FROM restaurants r
WHERE r.name = 'DIN-DIN CLUB Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Thai-ger Punch')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tofu Sensei', 'Friterad tofu, misobuljong, vetenudlar, pak choi, böngroddar, portabello, ägg och chiliolja', 169.00, r.id
FROM restaurants r
WHERE r.name = 'DIN-DIN CLUB Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tofu Sensei')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'TRUFFLE NINJA', 'Lax, avokado, cream cheese, tryffelmajo, rostad lök, sesamfrön, salladslök, nori', 184.00, r.id
FROM restaurants r
WHERE r.name = 'DIN-DIN CLUB Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('TRUFFLE NINJA')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'TTEOKBOKKI STYLE CHILI MAC & CHEESE', 'Crispy chiliolja, vårlök', 88.00, r.id
FROM restaurants r
WHERE r.name = 'DIN-DIN CLUB Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('TTEOKBOKKI STYLE CHILI MAC & CHEESE')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Anka', 'Pepparstekt ankbröst med körsbärssky och madeira, rödbeta, getostkräm, jordärtskocka och spenat', 345.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Anka')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Bakad pumpa', 'Butternutpumpa med sojafärs och surkål, potatis- och pumpapuré, pumpafrön, lingon och sirapsgräddsås', 275.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Bakad pumpa')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Bakad spetskål', 'Glaserad spetskål med sötpotatispuré, gulbeta, rödvinskokta belugalinser, gräslöksolja och pumpafrön', 275.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Bakad spetskål')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Carpaccio', 'Tunnskivad svensk ryggbiff, tryffelkräm, picklad svamp, kastanj och rönnbär', 170.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Carpaccio')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Choklad', 'Chokladbrownie med maräng, chokladknäck och apelsinglass', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Choklad')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Crème brûlée', 'Crème brûlée med säsongens tillbehör', 110.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Crème brûlée')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Domtrappans räksmörgås', 'Räksmörgås från Domtrappkällarens meny.', 219.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Domtrappans räksmörgås')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Havskräfta', 'Smörstekt havskräfta med blomkålspuré, hummerskum, syrad gulbeta, fänkålsdill och gräslöksolja', 175.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Havskräfta')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Hjort', 'Potatiskaka, smörstekta kantareller, rotselleri och svartvinbärssås', 375.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Hjort')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Hälleflundra', 'Blomkåls- och potatispuré, brynt smörsås, picklad kålrabbi och trattkantareller', 385.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Hälleflundra')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kantarell', 'Lättstuvade och gratinerade kantareller på ljust bröd med västerbottensflarn, balsamico, syrad silverlök och sallad', 160.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kantarell')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Köttbullar', 'Köttbullar med potatispuré, pressgurka, rårörda lingon och gräddsås', 285.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Köttbullar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Köttbullar (lunch)', 'Svensk husmanskost med köttbullar, lunchportion.', 185.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Köttbullar (lunch)')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lamm', 'Långlagat lammlägg, potatispuré med Västerbottensost, morot, prosciutto, rödvinssås och brysselkål', 325.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lamm')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lingonpäron', 'Lingon- och kanelkokt päron med mascarponekräm, vanilj, kardemumma och havregrynssmulor', 115.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lingonpäron')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Löjrom 30 g', 'Smörstekt brioche med vispad smetana, picklad rödlök, dill och citron', 215.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Löjrom 30 g')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Nestors meny', 'Trerättersmeny med löjrom, ren och crème brûlée', 695.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Nestors meny')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Oxfilé Tournedos', 'Oxfilé med potatiskaka, baconlindade haricots verts, bakad tomat, ankleverterrine och rosmarinkryddad rödvinssås', 425.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Oxfilé Tournedos')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pilgrimsmussla', 'Halstrade pilgrimsmusslor, pumpapuré, picklad morot, rättika och musselsås', 175.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pilgrimsmussla')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Ren', 'Ren med potatis- och pumpapuré, brysselkål, björnbär, jordärtskocka och portvinssås', 395.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Ren')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Råbiff halv', 'Hackat nötkött med rödbeta, saltgurka, kapris, gräslök, rödlök, äggula, dijonsenap och tunnbrödschips', 165.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Råbiff halv')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Råbiff hel', 'Råbiff med rödbeta, saltgurka, kapris, gräslök, rödlök, äggula, dijonsenap, tunnbrödschips och pommes frites', 295.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Råbiff hel')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Rödbetstartar', 'Lättrökt rödbeta med picklade senapsfrön, pepparrotsemulsion, kaprisbär, jordärtskockschips och grönkål', 160.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Rödbetstartar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Svenska ostar', 'Svenska ostar med husets marmelad och knäckebröd', 165.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Svenska ostar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Torskrygg', 'Torskrygg med rotfruktspytt, dillpicklad fänkål, handskalade räkor och hummersås', 395.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Torskrygg')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Traktörens meny', 'Trerättersmeny med råbiff, torskrygg och chokladdessert', 665.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Traktörens meny')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tångrom (vegetariskt/veganskt alternativ)', 'Tångrom som alternativ till löjrom; tillbehör enligt restaurangens meny', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tångrom (vegetariskt/veganskt alternativ)')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Wallenbergare', 'Klassisk svensk färsbiff av kalvkött.', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Domtrappkällaren'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Wallenbergare')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chocolate Nemesis', 'Rooibos, krusbär och crème fraiche-glass', 155.00, r.id
FROM restaurants r
WHERE r.name = 'Dryck & Mat'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chocolate Nemesis')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dubbelstekta pannkakor', 'Hjortron, karamellglass och kaksmulor', 155.00, r.id
FROM restaurants r
WHERE r.name = 'Dryck & Mat'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dubbelstekta pannkakor')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Havskräftor', 'Roscofflök, gurka, panko och gräslöksmajonnäs', 218.00, r.id
FROM restaurants r
WHERE r.name = 'Dryck & Mat'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Havskräftor')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kungmussling', 'Bönragu, dragonmajonnäs och svartkål', 378.00, r.id
FROM restaurants r
WHERE r.name = 'Dryck & Mat'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kungmussling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lamm', 'Jordärtskocka, ostronskivling, aubergine och lammbuljong', 398.00, r.id
FROM restaurants r
WHERE r.name = 'Dryck & Mat'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lamm')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pluma', 'Äpple, Roscofflök, svart vitlök och senapssky', 412.00, r.id
FROM restaurants r
WHERE r.name = 'Dryck & Mat'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pluma')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Potatisdumpling', 'Valnötter, tomat, oliver och pistou', 205.00, r.id
FROM restaurants r
WHERE r.name = 'Dryck & Mat'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Potatisdumpling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Röding', 'Sockerärtor, picklad gurka och sandefjordsås', 416.00, r.id
FROM restaurants r
WHERE r.name = 'Dryck & Mat'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Röding')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vaniljglass med kaviar och anklever', 'Vaniljglass, störkaviar och anklever', 495.00, r.id
FROM restaurants r
WHERE r.name = 'Dryck & Mat'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vaniljglass med kaviar och anklever')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vaniljglass med salt karamell', 'Vaniljglass, salt kolasås och rån', 115.00, r.id
FROM restaurants r
WHERE r.name = 'Dryck & Mat'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vaniljglass med salt karamell')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Zabuton', 'Rotselleri, rödbeta, pepparsky och tryffel', 428.00, r.id
FROM restaurants r
WHERE r.name = 'Dryck & Mat'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Zabuton')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Älgtartar', 'Dijonmajonnäs, äpple, grönkål och svart trumpetsvamp', 215.00, r.id
FROM restaurants r
WHERE r.name = 'Dryck & Mat'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Älgtartar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Äppelpaket', 'Äpplegelé, mandlar och mandelsorbet', 155.00, r.id
FROM restaurants r
WHERE r.name = 'Dryck & Mat'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Äppelpaket')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Etiopisk vegansk blandad tallrik', 'Injera med fem olika grytor, bland annat spenat, linser, alicha och sojabaserad zigni', 175.00, r.id
FROM restaurants r
WHERE r.name = 'Fröjas Sal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Etiopisk vegansk blandad tallrik')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kokos-currygryta med ris', 'Kokosgryta med grönsaker, ingefära, curry, gurkmeja och bönor, serveras med ris', 140.00, r.id
FROM restaurants r
WHERE r.name = 'Fröjas Sal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kokos-currygryta med ris')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pasta Tortelloni', 'Vegansk tortellonipasta', 135.00, r.id
FROM restaurants r
WHERE r.name = 'Fröjas Sal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pasta Tortelloni')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tofutallrik', 'Grillad tofu med sallad, tomat, lök, gurka, oliver, potatis, avokado och vitlökssås', 155.00, r.id
FROM restaurants r
WHERE r.name = 'Fröjas Sal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tofutallrik')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tomatgryta med ris', 'Vegansk tomatgryta med grönsaker, serverad med ris', 140.00, r.id
FROM restaurants r
WHERE r.name = 'Fröjas Sal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tomatgryta med ris')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vegansk soppa', 'Röda linser, morot, ingefära, curry och spiskummin', 55.00, r.id
FROM restaurants r
WHERE r.name = 'Fröjas Sal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vegansk soppa')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Baba Ghanouj', 'Grillad aubergine, citron, vitlök, olivolja och tahini', 80.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Baba Ghanouj')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Baba Ghanoush', 'Grillad aubergineröra, citron, vitlök, olivolja och tahine', 80.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Baba Ghanoush')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dolma (5 st)', 'Vegetariska vinbladsdolmar', 60.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dolma (5 st)')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dolma 5 st', 'Vegetariska vinbladsdolmar', 80.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dolma 5 st')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Falafel (5 st)', 'Friterade kikärter', 50.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Falafel (5 st)')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Falafel 5 st', 'Friterade kikärtsbollar', 80.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Falafel 5 st')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Falafel Rulle', 'Falafel, hummus, isbergssallad, saltgurka, tomat och kebabsås', 100.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Falafel Rulle')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Falafel Tallrik', 'Sex falafel, isbergssallad, tomater, lök och kebabsås eller tahinisås', 135.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Falafel Tallrik')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Fatouch', 'Grönsakssallad med rostat pitabröd', 80.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Fatouch')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grillad halv kyckling', 'Hummus, muhammara och vitlökscrème', 180.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grillad halv kyckling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grillad laxfilé', 'Serveras med hummus, vitlökscrème och muhammara', 220.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grillad laxfilé')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Hummus', 'Kikärter, citron, olivolja och tahine', 80.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Hummus')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Husets Special', 'Shish kebab, kycklingspett och lammspett med hummus, baba ghanoush, vitlökscrème, muhammara och grillade grönsaker', 245.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Husets Special')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Jibneh', 'Mozzarellaost och akkawiost', 80.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Jibneh')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kafta Rulle', 'Köttfärsspett, persilja, tomat, lök och hummus', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kafta Rulle')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kebab Pizza', '', 130.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kebab Pizza')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kebab Rulle', 'Kebabkött, isbergssallad, tomat, lök och kebabsås', 135.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kebab Rulle')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kebab Tallrik', 'Kebabkött, isbergssallad, tomater, lök och kebabsås', 135.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kebab Tallrik')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kyckling Pizza', '', 130.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kyckling Pizza')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kyckling Tallrik', 'Två kycklingspett med hummus, vitlökscrème, muhammara och grillade grönsaker', 195.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kyckling Tallrik')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Labneh', 'Libanesisk yoghurt, mynta och olivolja', 80.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Labneh')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lahamebajin', 'Köttfärs, lök och tomat på pizzaliknande deg', 89.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lahamebajin')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lamm Tallrik', 'Två lammspett med hummus, vitlökscrème, muhammara och grillade grönsaker', 230.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lamm Tallrik')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Margherita', '', 99.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Margherita')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Mega Tallrik (för 4 personer)', 'Fyra shish kebab, fyra kycklingspett, fyra lammspett, fyra falafel och fyra ostrullar med meze och nybakat bröd; välj ris, bulgur eller pommes', 1050.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Mega Tallrik (för 4 personer)')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Mega Tallrik för 4', 'Kaftaspett, kycklingspett, lammspett, falafel, ostrullar, meze, nybakat bröd och val av ris, bulgur eller pommes', 1050.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Mega Tallrik för 4')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Mix Tallrik 1', 'Shish kebab och kycklingspett med hummus, vitlökscrème, muhammara och grillade grönsaker', 195.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Mix Tallrik 1')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Mix Tallrik 2', 'Kycklingspett och lammspett med hummus, vitlökscrème, muhammara och grillade grönsaker', 210.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Mix Tallrik 2')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Mix Tallrik 3', 'Shish kebab och lammspett med hummus, vitlökscrème, muhammara och grillade grönsaker', 210.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Mix Tallrik 3')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Muhammara', 'Valnötter, ajvar och paprikapuré', 80.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Muhammara')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Muhammara med ost', 'Mozzarellaost, akkawiost och paprikaröra', 80.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Muhammara med ost')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Nuggets Tallrik', 'Kycklingnuggets med isbergssallad och pommes', 100.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Nuggets Tallrik')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Ostrullar 5 st', 'Friterade knyten med fetaost', 80.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Ostrullar 5 st')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Ostrulle (5 st)', 'Friterade knyten fyllda med fetaost', 80.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Ostrulle (5 st)')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Shawarma Arabic', 'Strimlad kycklingfilé, saltgurka, vitlökscrème och pommes', 170.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Shawarma Arabic')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Shawarma Rulle', 'Strimlad kycklingfilé, isbergssallad, tomat, lök, saltgurka och vitlökscrème', 135.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Shawarma Rulle')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Shawarma Tallrik', 'Strimlad kycklingfilé, isbergssallad, tomat, lök, saltgurka och vitlökscrème', 135.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Shawarma Tallrik')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Shish Kebab Rulle', 'Köttfärs på spett, persilja, tomat, lök och hummus', 135.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Shish Kebab Rulle')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Shishkebab', 'Två shish kebab med hummus, vitlökscrème, muhammara och grillade grönsaker', 200.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Shishkebab')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tabbouleh', 'Finhackad persilja, citron, tomat, lök, bulgur och olivolja', 80.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tabbouleh')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tawouk Rulle', 'Kycklingfilé, isbergssallad, tomat, saltgurka och vitlökscrème', 135.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tawouk Rulle')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tonfisk Pizza', '', 130.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tonfisk Pizza')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vegetarisk Meza Tallrik', 'Hummus, baba ghanoush, muhammara, labneh, vitlökscrème, falafel, vinbladsdolma, grillad paprika, grillad tomat och ostrulle; serveras med bulgur', 180.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vegetarisk Meza Tallrik')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vitlökscrème', '', 80.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vitlökscrème')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Zahtar', 'Timjan och olivolja', 80.00, r.id
FROM restaurants r
WHERE r.name = 'Grillhouse Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Zahtar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Asiatisk räksallad', 'Asiatiskinspirerad sallad med räkor.', 191.00, r.id
FROM restaurants r
WHERE r.name = 'Güntherska Hovkonditori'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Asiatisk räksallad')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chokladboll med pärlsocker', 'Chokladboll rullad i pärlsocker.', 37.00, r.id
FROM restaurants r
WHERE r.name = 'Güntherska Hovkonditori'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chokladboll med pärlsocker')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Citrustarte', 'Tarte med citrussmak.', 70.00, r.id
FROM restaurants r
WHERE r.name = 'Güntherska Hovkonditori'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Citrustarte')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lax & chèvresallad', 'Sallad med lax och chèvre.', 191.00, r.id
FROM restaurants r
WHERE r.name = 'Güntherska Hovkonditori'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lax & chèvresallad')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Ost & skink-bräck', 'Bräck med ost och skinka.', 52.00, r.id
FROM restaurants r
WHERE r.name = 'Güntherska Hovkonditori'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Ost & skink-bräck')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Ostbräck', 'Bräck med ost.', 52.00, r.id
FROM restaurants r
WHERE r.name = 'Güntherska Hovkonditori'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Ostbräck')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pekanpinne', 'Bakverk med pekannötter.', 44.00, r.id
FROM restaurants r
WHERE r.name = 'Güntherska Hovkonditori'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pekanpinne')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Prinsessbakelse', 'Bakelse i prinsesstårtestil.', 59.00, r.id
FROM restaurants r
WHERE r.name = 'Güntherska Hovkonditori'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Prinsessbakelse')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Carpaccio på lax', 'Pommes pinnes, friterad kapris, äggkräm, olivolja och inkokt rödlök', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Carpaccio på lax')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chokladtryffel', 'Liten chokladkonfekt med tryffelkaraktär.', 39.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chokladtryffel')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Crème brûlée', 'Klassisk dessert med vaniljkräm och karamelliserat sockertäcke.', 105.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Crème brûlée')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dagens fisk', 'Dagens fångst, varierar; serveras ej helger', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dagens fisk')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Extravagant skaldjursfat', 'Halv hummer, räkor, havskräftor, blåmusslor, kammussla, kungskrabba, skagenröra och såser; per person', 815.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Extravagant skaldjursfat')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Fisksoppa', 'Saffran, tomat, fänkål, räkor och blåmusslor', 219.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Fisksoppa')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Halv hummer', 'Med tillbehör', 285.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Halv hummer')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Helgeflundra', 'Skirat smör, räkor, bakad äggula och pepparrot', 425.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Helgeflundra')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Helstekt dourade', 'Gremolata, sotad citron och grönsallad', 315.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Helstekt dourade')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Husets glass', 'Två smaker med havreflarn', 99.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Husets glass')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lenrimmad lax', 'Dillstuvad potatis', 279.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lenrimmad lax')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Ljummen skaldjurssallad (liten)', 'Kammusslor, hummer och sherryvinägrett', 225.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Ljummen skaldjurssallad (liten)')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Ost med confiture', 'Ost serverad med frukt- eller bärkonfitur.', 79.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Ost med confiture')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pilgrimsmussla', 'Lättrökt pumpapuré, avokado, jalapeñomajonnäs och brynt smör', 165.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pilgrimsmussla')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Royal skaldjursfat', 'Halv hummer, räkor, havskräftor, blåmusslor och såser; per person', 585.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Royal skaldjursfat')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Räkor och aioli', 'Med grillat bröd', 215.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Räkor och aioli')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Räksallad', 'Äpple och pepparrot', 245.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Räksallad')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Röding', 'Sotad purjolök, rotselleri, citrongravad gurka, rökt grädde, dillolja, löjrom och pepparrot', 389.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Röding')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Rödtunga', 'Brynt smör, rödbetor och kapris', 359.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Rödtunga')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Skaldjurssoppa', 'Svampravioli och picklad kantarell', 155.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Skaldjurssoppa')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Störkaviar 10 g', 'Med tillbehör', 295.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Störkaviar 10 g')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tonfisktataki', 'Asiatisk gurksallad, korianderfrömajonnäs, hasselnöt och forellrom', 149.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tonfisktataki')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Torskrygg', 'Ostronskivling, kantareller, enoki, svampbuljong, potatiskräm, citron- och norismör', 405.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Torskrygg')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Toscakaka', 'Äppelkompott, kardemummaglass och vaniljkräm', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Toscakaka')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Äppelsorbet', 'Fryst sorbet med äppelsmak.', 49.00, r.id
FROM restaurants r
WHERE r.name = 'Hambergs Fisk'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Äppelsorbet')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Avocado Bowl', 'Avokado, ris, mango, morot, edamame, picklad rödkål, chilimajo, ingefära och chilifurikake', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Hawaii Poké Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Avocado Bowl')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Avoloha', 'Val av protein, ris, sallad, avokado, mango, edamame, picklad rödkål, chilimajo, ingefära och sesam', 175.00, r.id
FROM restaurants r
WHERE r.name = 'Hawaii Poké Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Avoloha')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Broccoli Side', 'Liten portion broccoli', 49.00, r.id
FROM restaurants r
WHERE r.name = 'Hawaii Poké Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Broccoli Side')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Brownie', 'Brownie med chokladbitar', 39.00, r.id
FROM restaurants r
WHERE r.name = 'Hawaii Poké Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Brownie')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chicken Katsu', 'Katsukyckling, ris, kålsallad, edamame, picklad rödkål, salladslök, ingefära, katsusås, sojamajo och sesam', 175.00, r.id
FROM restaurants r
WHERE r.name = 'Hawaii Poké Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chicken Katsu')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chocolate Coconut Ball', 'Havre- och chokladboll med mockasmak och kokos', 25.00, r.id
FROM restaurants r
WHERE r.name = 'Hawaii Poké Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chocolate Coconut Ball')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Honululu', 'Val av protein, svart ris, sallad, mango, broccoli, sojamarinerad gurka, morot, picklad rödkål, ingefära, kokos och gomasås', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Hawaii Poké Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Honululu')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Hula Bowl', 'Smoothiebowl med grönkål, avokado, banan, citron och äpple, toppad med banan, granola och kokos-hallonströssel', 85.00, r.id
FROM restaurants r
WHERE r.name = 'Hawaii Poké Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Hula Bowl')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kimchi Side', 'Fermenterad vegansk kimchi', 49.00, r.id
FROM restaurants r
WHERE r.name = 'Hawaii Poké Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kimchi Side')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Luau Bowl', 'Smoothiebowl med mango, passionsfrukt och ananas, toppad med banan, granola och kokos-hallonströssel', 85.00, r.id
FROM restaurants r
WHERE r.name = 'Hawaii Poké Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Luau Bowl')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Mango Side', 'Liten portion mango', 39.00, r.id
FROM restaurants r
WHERE r.name = 'Hawaii Poké Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Mango Side')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Mini Raspberry Chocolate Ball', 'Havre- och chokladboll med mockasmak, vegansk choklad och hallon', 15.00, r.id
FROM restaurants r
WHERE r.name = 'Hawaii Poké Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Mini Raspberry Chocolate Ball')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Nachos Side', 'Liten portion nachos', 39.00, r.id
FROM restaurants r
WHERE r.name = 'Hawaii Poké Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Nachos Side')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Original', 'Val av protein, ris, sallad, avokado, sjögräs, gurka, kålsallad, picklad rödlök, sojamajo, ingefära och furikake', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Hawaii Poké Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Original')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Spicy Carrots Side', 'Liten portion kryddiga morötter', 45.00, r.id
FROM restaurants r
WHERE r.name = 'Hawaii Poké Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Spicy Carrots Side')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tempura Shrimps', 'Tre eller fem tempuraräkor med chilimajo och kålsallad', 55.00, r.id
FROM restaurants r
WHERE r.name = 'Hawaii Poké Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tempura Shrimps')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Teriyaki', 'Val av protein, ris, edamame, morot, gurka, picklad rödkål, chilimajo och krispig lök', 175.00, r.id
FROM restaurants r
WHERE r.name = 'Hawaii Poké Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Teriyaki')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Umami Dreams', 'Lax och tonfisk, svart ris, ägg, kimchi, gurka, kålsallad, salladslök, sojamajo, sriracha, ingefära och furikake', 198.00, r.id
FROM restaurants r
WHERE r.name = 'Hawaii Poké Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Umami Dreams')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Yakiniku', 'Val av protein, ris, broccoli, kimchi, gurka, kålsallad, picklad rödlök, salladslök, sojamajo, sriracha och furikake', 175.00, r.id
FROM restaurants r
WHERE r.name = 'Hawaii Poké Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Yakiniku')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Asiatisk Räka', 'Handskalade räkor, glasnudlar, sallad, ingefärspicklad morot, paprika, edamame, koriander, jordnötter och habanero-limedressing.', 157.00, r.id
FROM restaurants r
WHERE r.name = 'Holy Greens Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Asiatisk Räka')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Avogoodness', 'Val av kyckling eller vegobites; svart råris, avokado, broccoli, rödkål, citroncrème, rostad schalottenlök och green-goddessdressing', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Holy Greens Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Avogoodness')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Beef Vietnam', 'Långkokt svenskt nötkött, glasnudlar, gurka, ingefärspicklad morot, rödkål, chili, salladslök, böngroddar, koriander, jordnötter och jordnöt-limedressing.', 156.00, r.id
FROM restaurants r
WHERE r.name = 'Holy Greens Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Beef Vietnam')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grönsakslandet vegansk', 'Rödbetshummus, vit quinoa, sallad, avokado, broccoli, gurka, ingefärspicklad morot, böngroddar, solroskärnor och basilika-citrondressing.', 134.00, r.id
FROM restaurants r
WHERE r.name = 'Holy Greens Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grönsakslandet vegansk')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Harvest Bowl', 'Varm Bjärekyckling, svart råris, marinerad grönkål, dillpicklad gurka, majs, rostad sötpotatis, cashewnötter och cashew-ingefärsdressing.', 156.00, r.id
FROM restaurants r
WHERE r.name = 'Holy Greens Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Harvest Bowl')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Holy Caesar', 'Bjärekyckling, svart råris, sallad, picklad rödlök, broccoli, babytomater, Grana Padano, valnötter och caesardressing.', 151.00, r.id
FROM restaurants r
WHERE r.name = 'Holy Greens Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Holy Caesar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Holy Guacamole', 'Val av kyckling eller vegobites; svart råris, guacamole, majs, paprika och picklad rödlök. (Ej fullständigt verifierad mot aktuell meny.)', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Holy Greens Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Holy Guacamole')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Holylulu', 'Råmarinerad lax, svart råris, sallad, ingefärspicklad morot, mango, rödkål, edamame, böngroddar, salladslök, koriander och kimchimajonnäs.', 149.00, r.id
FROM restaurants r
WHERE r.name = 'Holy Greens Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Holylulu')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Laxokado', 'Vedugnseldad lax, svart råris, sallad, avokado, grönkål, ingefärspicklad morot, gurka, persilja, solroskärnor och basilika-citrondressing.', 157.00, r.id
FROM restaurants r
WHERE r.name = 'Holy Greens Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Laxokado')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Mexicali', 'Långkokt nötkött eller vegofärs, svart råris, sallad, chipotlecrème, broccoli, picklad rödlök, mango, avokado, majschips och paprika-chilidressing.', 156.00, r.id
FROM restaurants r
WHERE r.name = 'Holy Greens Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Mexicali')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Seoul Bowl', 'Varm Bjärekyckling, glasnudlar, asiatisk coleslaw, edamame, avokado, böngroddar, koriander, rostad schalottenlök och kimchimajonnäs.', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Holy Greens Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Seoul Bowl')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Thai-ish', 'Varm kyckling, svart råris, asiatisk coleslaw, broccoli, spenat, böngroddar, koriander, cashewnötter, picklad chili och mango-limebladdressing.', 157.00, r.id
FROM restaurants r
WHERE r.name = 'Holy Greens Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Thai-ish')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Aceitunas Marinadas', 'Spanska oliver marinerade i färska örter', 65.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Aceitunas Marinadas')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Atún con Pico de Gallo', 'Halstrad tonfisk med tomatsalsa, mandelvinägrett och ingefära', 175.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Atún con Pico de Gallo')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chistorras', 'Spansk korv med sötpotatispuré', 95.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chistorras')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Croqueta de Pollo', 'Kycklingkrokett med vitlöksaioli, chiliglaze och picklade padrónpaprikor', 99.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Croqueta de Pollo')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Ensalada de Jamón Serrano', 'Ruccola med manchego, krutonger, melon och serranoskinka', 109.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Ensalada de Jamón Serrano')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Gambas al Ajillo', 'Scampi med vitlök och chili', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Gambas al Ajillo')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Gambas al Jengibre', 'Scampi med ingefära och chili', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Gambas al Jengibre')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'La Bomba', 'Potatis- och tryffelkrokett med kryddig lammfärs', 95.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('La Bomba')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pan con Tomate', 'Rostat bröd med färskriven tomat, olivolja och manchego', 65.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pan con Tomate')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Patatas Bravas', 'Friterad potatis med tomatsås och aioli', 75.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Patatas Bravas')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pimientos de Padrón', 'Padrónpaprikor med vitlök och citrus', 79.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pimientos de Padrón')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pulpo a la Parrilla', 'Grillad bläckfiskarm med pimentonmajonnäs och potatiskrisp', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pulpo a la Parrilla')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Queso Frito', 'Friterad ost från Menorca med körsbär och citruskompott', 105.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Queso Frito')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Saquitos Fritos', 'Svampknyten med tryffel i svampbuljong', 109.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Saquitos Fritos')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Secreto Ibérico', 'Grillad ibericogris med pimentonrostad majskräm och Pedro Ximénez-glaze', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Secreto Ibérico')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Solomillo de Ternera', 'Grillad svensk oxfilé med chimichurri och lufttorkad skinka', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Solomillo de Ternera')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Steak Tartare', 'Råbiff med tryffelmajonnäs, rostad lök, brödkross och vaktelägg', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Steak Tartare')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tabla de Ibéricos', 'Serranoskinka, cecina och ibericoskinka med konfiterad vitlök och rostat bröd', 239.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tabla de Ibéricos')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tabla de Quesos', 'Manchego, azul och cabra med marconamandlar och fröknäcke', 239.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tabla de Quesos')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Taco de Carne', 'Smashad högrevstaco med coleslaw och tomatsalsa', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Taco de Carne')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tartar de Salmón', 'Het laxtartar med avokado, stenbitsrom, citruspärlor och krispigt tacoskal', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tartar de Salmón')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tortilla de Patata', 'Spansk potatis- och lökomelett med karamelliserad lök', 85.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tortilla de Patata')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Verduras a la Plancha', 'Sauterade grönsaker med gräslöks- och basilikapesto, manchego och mandlar', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Iberico Tapas & Bar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Verduras a la Plancha')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT '10 bitar Lax', '5 laxnigiri och 5 halstrade laxnigiri med chilimajo', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('10 bitar Lax')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT '12 Bitar Sushi', '4 bitar lax, 4 bitar avokado och 4 bitar maki', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('12 Bitar Sushi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT '15 bitar Lax', '8 laxnigiri och 7 halstrade laxnigiri med chilimajo', 225.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('15 bitar Lax')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT '15 Bitar Sushi', '5 bitar lax, 5 bitar avokado och 5 bitar maki', 219.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('15 Bitar Sushi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Aloo Ghobi', 'Blomkål och potatis med spiskummin och färsk koriander i indisk vegetarisk sås', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Aloo Ghobi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Aloo Gobi', 'Blomkål och potatis med spiskummin och koriander i indisk sås', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Aloo Gobi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Avokado 10 Bitar', 'Tio bitar avokadosushi', 165.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Avokado 10 Bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Biff Bambuskott', 'Biff med wokade grönsaker, bambuskott och ostronsås', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Biff Bambuskott')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Biff biryani', 'Nötkött med saffransris, russin, cashewnötter och biryanikryddor; tikkasås', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Biff biryani')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Cheese Naan', 'Naanbröd med ost', 40.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Cheese Naan')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chilli Paneer', 'Hemgjord ost med paprika, lök, chili och krämig sås', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chilli Paneer')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chilli Panner', 'Hemgjord ost med paprika, lök, chili pickles och krämsås', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chilli Panner')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chilli pickles', 'Chilipickles', 30.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chilli pickles')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Crispy California Rolls 10 Bitar', 'Avokado, gurka, crabstick och majonnäs, toppat med sesamfrön', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Crispy California Rolls 10 Bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Crispy Hot Tuna Rolls 10 Bitar', 'Tonfisk, avokado, gurka och chilimajo, toppat med sesamfrön', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Crispy Hot Tuna Rolls 10 Bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Crispy Salmon Rolls 10 Bitar', 'Friterade rullar med lax, gurka, rostad lök och chilisås', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Crispy Salmon Rolls 10 Bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Crispy Scampi', 'Friterad scampi med sweet chilisås', 69.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Crispy Scampi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Crispy Tempura Rolls 10 Bitar', 'Friterad scampi, avokado, gurka, chilimajo och sesamfrön', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Crispy Tempura Rolls 10 Bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dal Makhani', 'Gula linser med tomat, lök, koriander och krämig sås', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dal Makhani')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dall Makhani', 'Gula linser med tomat, lök, färsk koriander och krämsås', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dall Makhani')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Familj Sushi 30 Bitar', '10 rullar och 20 nigiri', 449.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Familj Sushi 30 Bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Familj Sushi 60 Bitar', '30 rullar och 30 nigiri', 799.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Familj Sushi 60 Bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Friterad Kyckling', 'Friterad marinerad kyckling med ris och sötsur sås', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Friterad Kyckling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Friterad Scampi', 'Friterad marinerad scampi med ris och sötsur sås', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Friterad Scampi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Halloumi Bowl', 'Sushiris med friterad halloumi, avokado, gurka, mango, körsbärstomat, ägg, japansk majo och soja', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Halloumi Bowl')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kyckling Balti', 'Mellanstark rätt med lök, paprika, tomat och pikant baltisås; serveras med ris', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kyckling Balti')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kyckling biryani', 'Grillad kycklingfilé med saffransris, russin, cashewnötter och biryanikryddor; tikkasås', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kyckling biryani')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kyckling Bowl', 'Sushiris med friterad kyckling, avokado, gurka, mango, körsbärstomat, ägg, chilimajo och soja', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kyckling Bowl')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kyckling Dall', 'Gula linser, färsk koriander och currysås; serveras med ris', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kyckling Dall')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kyckling Kadahi', 'Marinerad och grillad kyckling med koriander, friterad lök, tomat, paprika och kryddor; ris', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kyckling Kadahi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kyckling Korma', 'Kormasås med cashewnötter och russin; serveras med ris', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kyckling Korma')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kyckling Madras', 'Stark rätt med hemgjord kryddblandning och kokoskrämsås; serveras med ris', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kyckling Madras')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kyckling Palak', 'Mellanstark currysås med spenat och färsk vitlök; serveras med ris', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kyckling Palak')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kyckling Samosa', 'Två piroger med kycklingfärs och sweet chilisås', 60.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kyckling Samosa')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kyckling tikka butter masala', 'Grillad kycklingfilé i cashewnötsbaserad masalasås', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kyckling tikka butter masala')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kyckling tikka masala', 'Grillad kycklingfilé med tomatsås och grädde', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kyckling tikka masala')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kyckling Tikka Sizlar', 'Grillad kycklingfilé marinerad i tikkasås med stekta grönsaker och ris', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kyckling Tikka Sizlar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kyckling Vindaloo', 'Mycket stark sydindisk sås med vitlök och yoghurt; serveras med ris', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kyckling Vindaloo')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lamm Balti', 'Mellanstark rätt med lök, paprika, tomat och pikant baltisås; serveras med ris', 219.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lamm Balti')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lamm Biryani', 'Lammkött med saffransris, russin, cashewnötter och biryanikryddor; tikkasås', 219.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lamm Biryani')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lamm Dall', 'Gula linser, färsk koriander och currysås; serveras med ris', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lamm Dall')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lamm Kadahi', 'Marinerat och grillat lamm med koriander, friterad lök, tomat, paprika och kryddor; ris', 219.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lamm Kadahi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lamm Korma', 'Kormasås med cashewnötter och russin; serveras med ris', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lamm Korma')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lamm Madras', 'Stark rätt med hemgjord kryddblandning och kokoskrämsås; serveras med ris', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lamm Madras')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lamm Palak', 'Mellanstark currysås med spenat och färsk vitlök; serveras med ris', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lamm Palak')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lamm tikka butter masala', 'Grillad lammfilé i cashewnötsbaserad masalasås', 219.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lamm tikka butter masala')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lamm tikka masala', 'Grillad lammfilé med tomatsås och grädde', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lamm tikka masala')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lamm Tikka Sizlar', 'Lammfilé marinerad med chili, koriander och sesamfrön; tandoorisås, grönsaker och ris', 229.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lamm Tikka Sizlar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lamm Vindaloo', 'Mycket stark sydindisk sås med vitlök och yoghurt; serveras med ris', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lamm Vindaloo')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lax Bowl', 'Sushiris med lax, avokado, gurka, mango, körsbärstomat, ägg, sesamfrön, chilimajo och soja', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lax Bowl')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lax och Avokado 10 Bitar', 'Tio bitar sushi med lax och avokado', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lax och Avokado 10 Bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lax och Maki 10 Bitar', 'Tio bitar sushi med lax och maki', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lax och Maki 10 Bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lax och Maki 12 Bitar', 'Tolv bitar sushi med lax och maki', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lax och Maki 12 Bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lax och Maki 15 bitar', 'Femton bitar sushi med lax och maki', 219.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lax och Maki 15 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lime lamm curry', 'Lamm med lök, paprika, koriander, grön chili och limeblad i currysås', 219.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lime lamm curry')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Malai Mumbai', 'Blandade grönsaker, hemgjord ost, cashewnötter och yoghurtkrämsås', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Malai Mumbai')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Malai Mumbai (Mild)', 'Blandade grönsaker med hemgjord ost, cashewnötter och yoghurtkrämsås', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Malai Mumbai (Mild)')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Mango Kyckling Masala', 'Grillad kycklingfilé med gräddsås och mangobitar', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Mango Kyckling Masala')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Mix butter masala', 'Grillad kycklingfilé, lammfilé, scampi och hemgjord ost i cashewnötsbaserad masalasås', 249.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Mix butter masala')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Mix Grill', 'Grillad kycklingfilé, vitlökskyckling, lammfilé och scampi med stekta grönsaker, tikkasås och ris', 249.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Mix Grill')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Mix Pickles', 'Blandade pickles', 30.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Mix Pickles')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Mix tikka masala', 'Grillad kycklingfilé, lammfilé, scampi och hemgjord ost med tomatsås och grädde', 245.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Mix tikka masala')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Navratna Korma', 'Blandade grönsaker och paneer med yoghurt, cashewnötter, smör och gräddsås', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Navratna Korma')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Navratna Korma (Mild)', 'Blandade grönsaker och paneer med yoghurt, cashewnötter, smör och gräddsås', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Navratna Korma (Mild)')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Nötkött Balti', 'Mellanstark rätt med lök, paprika, tomat och pikant baltisås; serveras med ris', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Nötkött Balti')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Nötkött Dall', 'Gula linser, färsk koriander och currysås; serveras med ris', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Nötkött Dall')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Nötkött Kadahi', 'Marinerat och grillat nötkött med koriander, friterad lök, tomat, paprika och kryddor; ris', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Nötkött Kadahi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Nötkött Madras', 'Stark rätt med hemgjord kryddblandning och kokoskrämsås; serveras med ris', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Nötkött Madras')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Nötkött Palak', 'Mellanstark currysås med spenat och färsk vitlök; serveras med ris', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Nötkött Palak')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Nötkött Vindaloo', 'Mycket stark sydindisk sås med vitlök och yoghurt; serveras med ris', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Nötkött Vindaloo')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pachrangi', 'Blandade grönsaker i mellanstark indisk vegetarisk sås', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pachrangi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pad Thai kyckling', 'Wokade grönsaker, kyckling, risnudlar, ägg och hackade jordnötter', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pad Thai kyckling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Paneer palak', 'Hemgjord ost med spenat och vitlök i currysås; serveras med ris', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Paneer palak')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Panner Biryani', 'Hemgjord ost med saffransris, cashewnötter, russin och biryanikryddor; tikkasås', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Panner Biryani')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Papadam', 'Krispigt kryddat bröd med mango chutney', 40.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Papadam')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Peanut Chicken', 'Wokade grönsaker och kyckling med kokosmjölk och jordnötssås', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Peanut Chicken')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Peswari Naan', 'Naanbröd med kokos, mandel, russin, socker och grädde', 40.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Peswari Naan')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Plain Naan', 'Traditionellt indiskt bröd', 30.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Plain Naan')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Ponir butter masala', 'Hemgjord ost i cashewnötsbaserad masalasås', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Ponir butter masala')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Ponir Kadahi', 'Marinerad och grillad ost med koriander, friterad lök, tomat, paprika och kryddor; ris', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Ponir Kadahi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Ponir Palak', 'Mellanstark currysås med spenat och färsk vitlök; serveras med ris', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Ponir Palak')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Raita', 'Raita', 30.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Raita')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Saffron Ris', 'Saffransris', 45.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Saffron Ris')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Scampi Balti', 'Mellanstark rätt med lök, paprika, tomat och pikant baltisås; serveras med ris', 229.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Scampi Balti')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Scampi Biryani', 'Grillad scampi med saffransris, russin, cashewnötter och biryanikryddor; tikkasås', 229.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Scampi Biryani')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Scampi butter masala', 'Grillad scampi i cashewnötsbaserad masalasås', 229.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Scampi butter masala')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Scampi Dall', 'Gula linser, färsk koriander och currysås; serveras med ris', 229.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Scampi Dall')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Scampi Kadahi', 'Marinerad och grillad scampi med koriander, friterad lök, tomat, paprika och kryddor; ris', 229.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Scampi Kadahi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Scampi Korma', 'Kormasås med cashewnötter och russin; serveras med ris', 219.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Scampi Korma')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Scampi Madras', 'Stark rätt med hemgjord kryddblandning och kokoskrämsås; serveras med ris', 229.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Scampi Madras')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Scampi Mango Malai', 'Scampi med smörfrästa kryddor, mandel, cashewnötter, kokoskrämsås, mangobitar och grädde', 229.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Scampi Mango Malai')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Scampi Palak', 'Mellanstark currysås med spenat och färsk vitlök; serveras med ris', 229.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Scampi Palak')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Scampi tikka masala', 'Grillade tigerräkor med tomatsås och grädde', 229.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Scampi tikka masala')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Scampi Vindaloo', 'Mycket stark sydindisk sås med vitlök och yoghurt; serveras med ris', 229.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Scampi Vindaloo')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Spicy Lime chicken', 'Wokade grönsaker och kyckling med limeblad, chiliolja, ostronsås och cashewnötter', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Spicy Lime chicken')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Super mee kyckling', 'Mellanstark rätt med kyckling, risnudlar, vitlök, sambal, citrongräs, cashewnötter och grönsaker', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Super mee kyckling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sweet Chillisås', 'Söt chilisås', 25.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sweet Chillisås')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sweet Mango chutney', 'Söt mangochutney', 30.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sweet Mango chutney')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tandoori Chicken', 'Grillad kycklingklubba med tandoorisås, tandoorivitlökssås, stekta grönsaker och ris', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tandoori Chicken')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tempura Bowl', 'Sushiris med friterad scampi, avokado, gurka, mango, körsbärstomat, ägg, specialsås, chilimajo och soja', 219.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tempura Bowl')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Trivandaram', 'Vitlöksmarinerad grillad kycklingfilé med paprika och blomkål i cashewnötssås och kokosmjölk', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Trivandaram')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vegetarisk Biryani', 'Grönsaker med stekt saffransris, russin, cashewnötter och biryanikryddor; tikkasås', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vegetarisk Biryani')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vegetarisk Samosa', 'Två vegetariska piroger med sweet chilisås', 45.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vegetarisk Samosa')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vitlök kyckling Balti', 'Mellanstark rätt med lök, paprika, tomat och pikant baltisås; serveras med ris', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vitlök kyckling Balti')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vitlök kyckling Kadahi', 'Marinerad och grillad vitlökskyckling med koriander, friterad lök, tomat, paprika och kryddor; ris', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vitlök kyckling Kadahi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vitlök kyckling Korma', 'Kormasås med cashewnötter och russin; serveras med ris', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vitlök kyckling Korma')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vitlök Naan', 'Naanbröd med vitlökssmak', 35.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vitlök Naan')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vitlök Tikka Sizler', 'Grillad vitlöksmarinerad kycklingfilé med tikkasås, stekta grönsaker och ris', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Indian Mahal'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vitlök Tikka Sizler')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Apple Jack', 'Mandelpaj med grillade äpplen, Jack Daniels-glass, brynt smör och sojamaräng', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Apple Jack')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Beefoncé', 'Amerikansk Creekstone Black Angus-biff 200 g', 499.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Beefoncé')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Bloody Green Mary', 'Rå tonfisktartar, grön chili, avokado och kyld grön tomatsoppa med vodka', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Bloody Green Mary')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chantarella', 'Wonton med kantareller och tryffel, tryffelponzu, jordärtskocka och picklade kantareller', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chantarella')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Cheesus Jesus', 'Grillad halv hummerstjärt, cola-glaze, mac and cheese, hummerbechamel och cheddar', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Cheesus Jesus')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chocolate Meltdown', 'Choklad, snickers, jordnötter, popcornglass och salt kolasås', 139.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chocolate Meltdown')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Do-Nut Duck This', 'Ankdonut, anklever, svart tryffel, rödlök- och chipotlerelish, tryffelhoisin', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Do-Nut Duck This')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Firework', 'Eldad laxnigiri, wasabiemulsion, koriander och gurka', 165.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Firework')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Fishermans Friend', 'Lax, hummerklo, pilgrimsmussla, champagnesås, morot och potatispuré', 399.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Fishermans Friend')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'GI Jane', 'Oxfilé, äggulecrème, sojamarinerad löjrom, lök, tändstickspommes och wasabi', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('GI Jane')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Golden', 'Grillad oxfilétournedos, halv hummerstjärt, rödvinssky, béarnaisdressade grönsaker och potatis', 499.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Golden')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Here We-Go', 'Grillad morot på spett, kejsarhatt, morot- och ingefärssås och arancini', 265.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Here We-Go')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'I Scream', 'Glass eller sorbet; pris per kula', 49.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('I Scream')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Jay Fu’s Mixed Grill Deluxe', 'Oxfilé, biff, hummer och entrecôte; pris per person, minst två', 799.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Jay Fu’s Mixed Grill Deluxe')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Jay Fu’s Mixed Grill Standard', 'Entrecôte, hjort, fläsksida och tonfisk; pris per person, minst två', 399.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Jay Fu’s Mixed Grill Standard')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lush Life', 'Norigrillad tonfisk, ingefärshollandaise, grillade räkor, avokado och vårrullar', 329.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lush Life')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Mmm Papi', 'Chimichanga, nötella, cream cheese, mango och mango colada-glass', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Mmm Papi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'No Shadow Burger', 'Oxburgare, brioche, lagrad ost, jalapeñomajo, BBQ, grönsaker och pommes', 249.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('No Shadow Burger')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'One Bite', 'En liten dessertbit', 35.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('One Bite')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Passion for Fashion', 'Gössashimi, gurka, gari, sojamarinerad forellrom och passionsfruktsponzu', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Passion for Fashion')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pigstep', 'Grillad fläsksida, baconemulsion, papayaslaw, macadamianötter, thaibasilika och potatischurros', 299.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pigstep')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Smokey Bandit', 'Kryddgrillad hjort, tryffelsky, majs, friterad lök, broccoli och potatispuré', 329.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Smokey Bandit')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Starter Combo Platter', 'Urval av förrätter; pris per person, minst två personer', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Starter Combo Platter')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tempura Fu', 'Tempurafriterade räkor och grönsaker, chiligarlicmajonnäs, mandudip', 155.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tempura Fu')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tempura Fu – Veggie Style', 'Vegetarisk variant av Tempura Fu', 139.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tempura Fu – Veggie Style')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'The Ribeye', 'Välhängd entrecôte 250 g', 399.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('The Ribeye')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tiger Tacos', 'Grillade räkor, majonnäs, yuzu, jalapeño, koriander och gurksalsa', 165.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tiger Tacos')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tuna Loves Goose', 'Caliroll, tonfisktataki, ankleveremulsion, milkbread, ginger-shoyu och nashipäron', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tuna Loves Goose')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Wagyu', 'Serveras med soja, wasabi och gari', 699.00, r.id
FROM restaurants r
WHERE r.name = 'Jay Fu''s'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Wagyu')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Bananbröd', 'Hembakat bananbröd med lotuskräm', 45.00, r.id
FROM restaurants r
WHERE r.name = 'Jorden är blå som en apelsin'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Bananbröd')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Fruktsallad', 'Blandade frukter med granola och tillbehör', 85.00, r.id
FROM restaurants r
WHERE r.name = 'Jorden är blå som en apelsin'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Fruktsallad')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grekisk frukost', 'Frukost med bland annat yoghurt, honung, frukt och nötter', 175.00, r.id
FROM restaurants r
WHERE r.name = 'Jorden är blå som en apelsin'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grekisk frukost')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Iransk frukost', 'Frukost med bland annat fetaost, oliver, zaatar, dadlar och hummus', 175.00, r.id
FROM restaurants r
WHERE r.name = 'Jorden är blå som en apelsin'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Iransk frukost')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Macka', 'Smörgås med valbara pålägg', 55.00, r.id
FROM restaurants r
WHERE r.name = 'Jorden är blå som en apelsin'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Macka')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Mellanösternfrukost', 'Frukosttallrik med bland annat hummus, grönsaker och bröd', 175.00, r.id
FROM restaurants r
WHERE r.name = 'Jorden är blå som en apelsin'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Mellanösternfrukost')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Nordamerikansk frukost', 'Amerikanska pannkakor, fruktsallad, choklad- och bärsås samt tillbehör', 175.00, r.id
FROM restaurants r
WHERE r.name = 'Jorden är blå som en apelsin'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Nordamerikansk frukost')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pannkakor', 'Amerikanska pannkakor med bär och lönnsirap', 95.00, r.id
FROM restaurants r
WHERE r.name = 'Jorden är blå som en apelsin'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pannkakor')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Peruansk frukost', 'Vegetarisk ceviche med avokado, mango, lime, chili och koriander', 175.00, r.id
FROM restaurants r
WHERE r.name = 'Jorden är blå som en apelsin'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Peruansk frukost')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Shakshuka', 'Ägg i kryddig tomatsås', 80.00, r.id
FROM restaurants r
WHERE r.name = 'Jorden är blå som en apelsin'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Shakshuka')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Soppa', 'Soppa serverad med bröd', 100.00, r.id
FROM restaurants r
WHERE r.name = 'Jorden är blå som en apelsin'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Soppa')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Svensk frukost', 'Frukosttallrik med bröd och svenska frukosttillbehör', 175.00, r.id
FROM restaurants r
WHERE r.name = 'Jorden är blå som en apelsin'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Svensk frukost')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Syrisk frukost', 'Frukost med bland annat oliver, hummus och syriska tillbehör', 175.00, r.id
FROM restaurants r
WHERE r.name = 'Jorden är blå som en apelsin'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Syrisk frukost')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Västerbottenpaj', 'Paj med västerbottenost och mozzarella, serveras med sallad', 110.00, r.id
FROM restaurants r
WHERE r.name = 'Jorden är blå som en apelsin'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Västerbottenpaj')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Yoghurt', 'Yoghurt med granola och frukt', 85.00, r.id
FROM restaurants r
WHERE r.name = 'Jorden är blå som en apelsin'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Yoghurt')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Al Fungi', 'Tomatsås, ost och champinjoner', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Al Fungi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Al tono', 'Tomatsås, ost, lök och tonfisk', 130.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Al tono')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Azteka', 'Tomatsås, ost, skinka, jalapeño, tacosås, tacokrydda och tzatziki', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Azteka')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Bussola', 'Tomatsås, ost, skinka och räkor', 130.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Bussola')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Capricciosa', 'Tomatsås, ost, skinka och champinjoner', 130.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Capricciosa')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Ciao ciao', 'Halvinbakad; tomatsås, ost, oxfilé, champinjoner och bearnaisesås', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Ciao ciao')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Extra stor mixtallrik', 'Extra stor portion kyckling och kebab', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Extra stor mixtallrik')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Falafel med bröd', 'Val av mild, stark eller blandad sås', 109.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Falafel med bröd')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Falafelrulle', 'Val av mild, stark eller blandad sås', 130.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Falafelrulle')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Fish and Chips', 'Remouladsås; välj pommes frites, ris eller sallad', 130.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Fish and Chips')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Gorgonzola Special', 'Tomatsås, ost, gorgonzola, fläskfilé, lök, champinjoner och bearnaisesås', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Gorgonzola Special')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grekisk special', 'Tomatsås, ost, oxfilé, fetaost, oliver, lök och feferoni', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grekisk special')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grillbiff', 'Bearnaisesås; välj pommes frites, ris eller sallad', 130.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grillbiff')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Hawaii', 'Skinka och ananas', 130.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Hawaii')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kebab med bröd', 'Val av mild, stark eller blandad sås', 109.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kebab med bröd')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kebabpizza', 'Tomatsås, ost, lök, peperoni, tomat, kebabkött och kebabsås', 140.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kebabpizza')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kebabpizza Special', 'Tomatsås, ost, lök, peperoni, tomat, kebabkött och kebabsås', 170.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kebabpizza Special')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kebabrulle', 'Val av mild, stark eller blandad sås', 130.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kebabrulle')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kebabtallrik', 'Välj pommes frites, ris eller sallad', 130.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kebabtallrik')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kebabtallrik Special', 'Extra stor kebabtallrik; välj pommes frites, ris eller sallad', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kebabtallrik Special')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kyckling med bröd', 'Val av mild, stark eller blandad sås', 109.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kyckling med bröd')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kycklingfilé', 'Välj mild, stark eller blandad sås', 155.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kycklingfilé')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kycklingpizza', 'Tomatsås, ost, paprika, champinjoner, oliver och kycklingkebab', 140.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kycklingpizza')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kycklingrulle', 'Val av mild, stark eller blandad sås', 130.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kycklingrulle')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kycklingspett', 'Tzatziki; välj pommes frites, ris eller sallad', 155.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kycklingspett')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kycklingtallrik', 'Välj pommes frites, ris eller sallad', 130.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kycklingtallrik')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kycklingtallrik Special', 'Extra stor kycklingtallrik; välj pommes frites, ris eller sallad', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kycklingtallrik Special')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lövbiff', 'Bearnaisesås; välj pommes frites, ris eller sallad', 130.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lövbiff')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Margherita', 'Tomatsås och ost', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Margherita')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Mexicana special', 'Tomatsås, ost, köttfärs, lök, tomat, purjolök och tabasco', 140.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Mexicana special')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Mixtallrik', 'Kyckling och kebab; välj pommes frites, ris eller sallad', 135.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Mixtallrik')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Opera', 'Tomatsås, ost, skinka och tonfisk', 135.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Opera')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Oxfilépizza', 'Oxfilé, lök, champinjoner, paprika och bearnaisesås', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Oxfilépizza')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Quattro stagioni', 'Tomatsås, ost, skinka, kronärtskocka, champinjoner, räkor och oliver', 135.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Quattro stagioni')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Rhodos', 'Tomatsås, ost, fläskfilé, fetaost, lök, tomat och peperoni', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Rhodos')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Rödspätta', 'Remouladsås; välj pommes frites, ris eller sallad', 130.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Rödspätta')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Santorini', 'Tomatsås, ost, salami, lök, fetaost, oliver, tomat, peperoni och tabasco', 140.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Santorini')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Shish Kebab', 'Halvinbakad; tomatsås, ost, oxfilé, paprika, lök och bearnaisesås', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Shish Kebab')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vegetarisk pizza', 'Tomatsås, ost, lök, tomat, paprika, peperoni, champinjoner, kronärtskocka och oliver', 135.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vegetarisk pizza')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Venezia', 'Tomatsås, ost, skinka, köttfärs, räkor och bearnaisesås', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Venezia')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vesuvio', 'Tomatsås, ost och skinka', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Kebab House Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vesuvio')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Baerii caviar 10 g', 'Smetana, rödlök och chips', 400.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Baerii caviar 10 g')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Blåfenad tonfisk', 'Tartelette, shiso, wasabi, picklad myoga och kaffirlime', 130.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Blåfenad tonfisk')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chark 30 gram', 'Valfri chark ur restaurangens aktuella svenska sortiment', 80.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chark 30 gram')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Confiterad kanin', 'Kantareller, pasta och hjortron', 235.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Confiterad kanin')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Crudo på havsabborre', 'Äpple, grön tomat och jalapeño', 220.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Crudo på havsabborre')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Fattiga riddare', 'Wrångebäcksostkräm, tryffel och balsamico', 90.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Fattiga riddare')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Fårost från Strömmens mejeri', 'Nektarin, pistage och granskott', 210.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Fårost från Strömmens mejeri')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Gordal oliver', 'Gordaloliver', 70.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Gordal oliver')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Gordaloliver', 'Stora spanska Gordaloliver.', 70.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Gordaloliver')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Halstrad rödräka', 'Zucchini, miyagawamandarin, räksås med dragon och saffran, pomelo, bergamott och forellrom', 230.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Halstrad rödräka')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Jordgubbssorbet', 'Glass, jordgubbar och champagnegranité', 140.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Jordgubbssorbet')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kalix löjrom', 'Friterad potatis, syrad grädde och gräslök', 155.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kalix löjrom')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kryddglaserat ankbröst', 'Rödbeta, getost och körsbär', 245.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kryddglaserat ankbröst')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kryddstekt renytterlår', 'Saltbakad rotselleri, friterad ostronskivling, lingongel, rökt oxmärgsemulsion, vispat rosmarinsmör och skysås', 245.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kryddstekt renytterlår')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Marulk', 'Jordärtskocka, svamp och blåmusselbuljong', 245.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Marulk')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Osetra caviar 50 g', 'Smetana, rödlök och chips', 1750.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Osetra caviar 50 g')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Ost 40 gram', 'Valfri ost ur restaurangens aktuella svenska ostsortiment', 80.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Ost 40 gram')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Ostkakeglass', 'Havtornscurd, eldad maräng och honungstuille', 140.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Ostkakeglass')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Ostron', 'Ostron från Andra Sidan Ån med citron, pris per styck', 55.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Ostron')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pistageglass', 'Semifreddo, chokladkräm, kristalliserad choklad, syltad apelsin och tagetesört', 140.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pistageglass')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Potatis, potatis, potatis', 'Tryffel och vaktelägg', 200.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Potatis, potatis, potatis')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Rullad lammentrecôte', 'Linser, ärtor och lammsky', 245.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Rullad lammentrecôte')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Råbiff', 'Oxfilé och gravad äggula', 205.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Råbiff')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sotad fjällröding', 'Krabba, gulbeta och krondill', 230.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sotad fjällröding')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Stracciatella på Ängsholmens mozzarella', 'Långlagrad ost från Fjällkor i Vuollerim, fikon, lingon, päron, hasselnötter och fermenterad honung', 225.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Stracciatella på Ängsholmens mozzarella')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Svartvinbärsbladglass', 'Karamell, kaksmulor och vinbär', 140.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Svartvinbärsbladglass')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tartelette Chili Cheese', 'Väddöcheddar, jalapeños och silverlök', 90.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tartelette Chili Cheese')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tartlette chili cheese', 'Cheddar, jalapeños och silverlök', 90.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tartlette chili cheese')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Valenciamandlar', 'Mandlar från Valencia.', 60.00, r.id
FROM restaurants r
WHERE r.name = 'Klostergatan 5'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Valenciamandlar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Ahan Taley Roam Mit', 'Grillfat med tigerräkor, scampi, musslor, pilgrimsmussla, bläckfisk och lax.', 425.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Ahan Taley Roam Mit')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Banana Pancake', 'Friterad bananpannkaka med kokosgrädde, palmsockerkräm och vaniljglass.', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Banana Pancake')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Banana Split', 'Banan, maräng, glass, vispgrädde och chokladsås.', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Banana Split')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chokladtårta', 'Chokladtårta med vegansk vaniljglass och jordgubbar.', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chokladtårta')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Family Style', 'Delningsmeny per person med förrätter och varmrätter enligt restaurangens Family Style-upplägg.', 595.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Family Style')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Flamberad ananas', 'Ananas med vaniljglass, kokos, nötter och cognac, för två personer.', 245.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Flamberad ananas')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Friterad banan med vaniljglass', 'Friterad banan med vaniljglass och honung.', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Friterad banan med vaniljglass')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Gai Met Mamoang', 'Kycklingwok med cashewnötter, grönsaker, chili och vitlök.', 225.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Gai Met Mamoang')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Gai Pat Sweet Basil', 'Kycklingfilé med grönsaker, grädde och sweet basil.', 225.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Gai Pat Sweet Basil')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Gai Satay barn', 'Currymarinerade kycklingspett med jordnötssås', 115.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Gai Satay barn')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Gai Satey', 'Currymarinerade kycklingspett med jordnötssås och inlagd gurka.', 255.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Gai Satey')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Gai Satey barn', 'Currymarinerade kycklingspett med jordnötssås och dip.', 150.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Gai Satey barn')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Gai Tot barn', 'Panerad friterad kyckling med sweet chilisås.', 135.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Gai Tot barn')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Gen Ped Pak', 'Grönsaker och tofu i röd curry med kokosmjölk och sweet basil.', 210.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Gen Ped Pak')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Geng Kiew Wan Gai', 'Kyckling i grön curry med kokosmjölk, bambuskott, aubergine och sweet basil.', 225.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Geng Kiew Wan Gai')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Geng Ped Goong', 'Scampi i röd curry med kokosmjölk, grönsaker och thaibasilika', 210.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Geng Ped Goong')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Geng Ped Koong', 'Scampi i röd curry med kokosmjölk, grönsaker och sweet basil.', 245.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Geng Ped Koong')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Husets sorbét', 'Tre kulor sorbet med färska bär.', 105.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Husets sorbét')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kao Pat Gai barn', 'Stekt ris med kyckling, ägg och grönsaker', 100.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kao Pat Gai barn')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kao Pat Prik Geng Gai', 'Riswok med kyckling, röd curry, grönsaker, ägg och koriander.', 225.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kao Pat Prik Geng Gai')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kao Pat Prik Geng Nua', 'Riswok med biff, röd curry, grönsaker, ägg och koriander.', 245.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kao Pat Prik Geng Nua')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kao Pat Prik Geng Pak', 'Riswok med tofu, röd curry, grönsaker och koriander.', 210.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kao Pat Prik Geng Pak')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kokosglass i skal', 'Kokosglass med chokladsås.', 110.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kokosglass i skal')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Koong Choop Beng Tot', 'Fyra friterade scampi med plommonsås.', 155.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Koong Choop Beng Tot')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Koong Nam Prik Pow', 'Wokad scampi med nam prik-sås.', 245.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Koong Nam Prik Pow')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Krapow Nua Thai Style', 'Hackad biff med vitlök, chili, ostronsås, thaibasilika och stekt ägg.', 240.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Krapow Nua Thai Style')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lab Tuna', 'Tonfisktartar med lime, chili, mynta och koriander.', 165.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lab Tuna')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Mango Sticky Rice', 'Klibbigt ris med kokosmjölk, mango och rostade sesamfrön.', 149.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Mango Sticky Rice')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Moo Pat King', 'Fläskkött med chili, vitlök, grönsaker och färsk ingefära.', 240.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Moo Pat King')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Morning Glory', 'Vattenspenat med vitlök, chili, soja, ostronsås och sojabönor.', 210.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Morning Glory')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Nua Nam Man Hoi', 'Biff wokad med ostronsås och grönsaker.', 245.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Nua Nam Man Hoi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Nua Pat Kratiam', 'Peppar- och vitlöksfräst biff med grönsaker och koriander.', 245.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Nua Pat Kratiam')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Nua Yang', 'Grillspett med biff, lök, paprika, vitlök och champinjoner.', 365.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Nua Yang')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Nua Yang barn', 'Grillspett med biff och grönsaker samt dip.', 185.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Nua Yang barn')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pad Thai Koong', 'Nudelwok med scampi, ägg, grönsaker, jordnötter och böngroddar', 210.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pad Thai Koong')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Paneng Gai', 'Kycklingfilé i röd panengcurry med kokosmjölk, limeblad och grönsaker.', 225.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Paneng Gai')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pat Ki Mao Taley', 'Whiskeymarinerade skaldjur och bläckfisk wokade med chili och vitlök.', 265.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pat Ki Mao Taley')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pat Krapow Moo', 'Fläskkött med lök, paprika, chili, vitlök och holy basil.', 240.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pat Krapow Moo')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pat Pak King', 'Tofu och grönsaker med chili, vitlök och färsk ingefära.', 210.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pat Pak King')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pat Thai Gai', 'Nudelwok med kyckling, grönsaker, ägg, böngroddar och jordnötter.', 225.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pat Thai Gai')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pat Thai Gai barn', 'Nudelwok med kyckling, ägg, grönsaker, böngroddar och jordnötter.', 135.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pat Thai Gai barn')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pat Thai Koong', 'Nudelwok med scampi, ägg, grönsaker, jordnötter och böngroddar.', 245.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pat Thai Koong')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pat Thai Pak', 'Nudelwok med grönsaker, böngroddar, ägg och jordnötter.', 210.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pat Thai Pak')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Ped Pat Krapow', 'Anka med chili, lök, vitlök, grönsaker, ostronsås och holy basil.', 265.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Ped Pat Krapow')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pia Sa Raj', 'Laxfilé med citrongräs, chili, svamp och ingefära, serverad med äggnudlar.', 265.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pia Sa Raj')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pla Tuna Yang Gab Som Tam', 'Tonfisk att grilla vid bordet med papayasallad och ris.', 345.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pla Tuna Yang Gab Som Tam')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pla Yang', 'Grillad lax med wokade grönsaker och nam dtao cheao-sås.', 285.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pla Yang')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Poh Pea Koong', 'Tre stora hemgjorda vårrullar fyllda med räkor.', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Poh Pea Koong')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Poh Pea Pak', 'Tre vegetariska vårrullar med papaya- och vitkålssallad samt sweet chilisås.', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Poh Pea Pak')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sii Krong Moo', 'Vitlöksmarinerade grillade baby back ribs med dipsåser.', 245.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sii Krong Moo')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Som Tam', 'Stark papayasallad med lime, chili, jordnötter och scampi.', 165.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Som Tam')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tom Ka Gai', 'Kokosmjölkssoppa med kycklingfilé, citrongräs, galanga, limeblad och koriander.', 135.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tom Ka Gai')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tom Yam Koong', 'Stark och syrlig scampisoppa med citrongräs, galanga, limeblad och koriander.', 155.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tom Yam Koong')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tzai Satey', 'Grillade currymarinerade tzaispett med jordnötssås och inlagd chiligurka.', 245.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tzai Satey')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vårrullar med nougat', 'Nougatvårrullar med vaniljglass, kolasås och jordgubbar.', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vårrullar med nougat')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Yam Nua', 'Ljummen biffsallad med koriander, lime, chili och vitlök.', 240.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Yam Nua')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Yam Taley', 'Syrlig skaldjurssallad med bläckfisk, koriander, lime, citrongräs, vitlök och chili.', 245.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Yam Taley')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Yam Tofu', 'Syrlig tofu med grönsaker, lime, chili, vitlök, kokos och koriander.', 210.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Yam Tofu')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Yam Wunsen', 'Ljummen glasnudelrätt med kyckling, scampi, musslor, koriander, jordnötter, selleri och chili.', 245.00, r.id
FROM restaurants r
WHERE r.name = 'Koh Phangan Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Yam Wunsen')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT '45 Chicken Nuggets', '45 chicken nuggets för delning', 490.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('45 Chicken Nuggets')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Cheese ''n'' Bacon', 'Nötköttsburgare med bacon, cheddar och originaldressing', 113.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Cheese ''n'' Bacon')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Cheese ''n'' Bacon-mål', 'Nötköttsburgare med bacon, cheddar och originaldressing, tillbehör och dryck', 139.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Cheese ''n'' Bacon-mål')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Cheeseburgare', 'Nötköttsburgare med cheddar och originaldressing', 23.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Cheeseburgare')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Cheeseburgarmål', 'Cheeseburgare med originaldressing, tillbehör och dryck', 84.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Cheeseburgarmål')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chicken Jr', 'Friterad kyckling med isbergssallad och majonnäs', 28.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chicken Jr')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chicken Tenders 3 bitar-mål', 'Chicken tenders med tillbehör och dryck', 122.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chicken Tenders 3 bitar-mål')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chicken Tenders 5 bitar-mål', 'Chicken tenders med tillbehör och dryck', 152.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chicken Tenders 5 bitar-mål')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chicken Tenders Honey Chipotle 3 bitar-mål', 'Chicken tenders med chipotlekrydda, tillbehör och dryck', 130.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chicken Tenders Honey Chipotle 3 bitar-mål')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chicken Tenders Honey Chipotle 5 bitar-mål', 'Chicken tenders med chipotlekrydda, tillbehör och dryck', 160.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chicken Tenders Honey Chipotle 5 bitar-mål')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chicken Tenders Honey Chipotle, 3 bitar', 'Chicken tenders med chipotlekrydda', 104.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chicken Tenders Honey Chipotle, 3 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chicken Tenders Honey Chipotle, 5 bitar', 'Chicken tenders med chipotlekrydda', 134.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chicken Tenders Honey Chipotle, 5 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chicken Tenders Hot Habanero 3 bitar-mål', 'Chicken tenders med habanerokrydda, tillbehör och dryck', 130.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chicken Tenders Hot Habanero 3 bitar-mål')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chicken Tenders Hot Habanero 5 bitar-mål', 'Chicken tenders med habanerokrydda, tillbehör och dryck', 160.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chicken Tenders Hot Habanero 5 bitar-mål')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chicken Tenders Hot Habanero, 3 bitar', 'Chicken tenders med habanerokrydda', 104.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chicken Tenders Hot Habanero, 3 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chicken Tenders Hot Habanero, 5 bitar', 'Chicken tenders med habanerokrydda', 134.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chicken Tenders Hot Habanero, 5 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chicken Tenders, 3 bitar', 'Chicken tenders med valbar kryddning', 96.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chicken Tenders, 3 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chicken Tenders, 5 bitar', 'Chicken tenders med valbar kryddning', 126.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chicken Tenders, 5 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Classic ''68 Cheese', 'Cheeseburgare med senap, ketchup, lök och saltgurka', 111.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Classic ''68 Cheese')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Classic ''68 Cheese Jr', 'Liten cheeseburgare med senap, ketchup och saltgurka', 28.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Classic ''68 Cheese Jr')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Classic ''68 Cheese Jr-mål', 'Liten cheeseburgare med senap, ketchup och saltgurka, tillbehör och dryck', 84.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Classic ''68 Cheese Jr-mål')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Classic ''68 Cheese-mål', 'Cheeseburgare med senap, lök, ketchup och saltgurka, tillbehör och dryck', 137.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Classic ''68 Cheese-mål')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dubai Style Chocolate', 'Mjukglass, pistagekräm, chokladtopping och vispgrädde', 85.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dubai Style Chocolate')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dubbel Cheeseburgare', 'Dubbel cheeseburgare med originaldressing', 38.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dubbel Cheeseburgare')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dubbel Cheeseburgarmål', 'Dubbel cheeseburgare med originaldressing, tillbehör och dryck', 98.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dubbel Cheeseburgarmål')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dubbel Friscoburgare', 'Dubbel nötköttsburgare med cheddar, bacon och friscobröd', 127.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dubbel Friscoburgare')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dubbel Friscomål', 'Dubbel nötköttsburgare med bacon, cheddar och originaldressing, tillbehör och dryck', 153.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dubbel Friscomål')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dubbel Maxoumi-mål', 'Dubbel Maxoumi med tillbehör och dryck', 145.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dubbel Maxoumi-mål')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dubbel Original Plant Beef-mål', 'Dubbel sojabaserad burgare med cheddar och originaldressing, tillbehör och dryck', 145.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dubbel Original Plant Beef-mål')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dubbel Originalburgare', 'Dubbel nötköttsburgare med cheddar och originaldressing', 119.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dubbel Originalburgare')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dubbel Originalmål', 'Dubbel nötköttsburgare med cheddar och originaldressing, tillbehör och dryck', 145.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dubbel Originalmål')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Filmkväll Maxoumi', 'Dubbel Maxoumi-mål, lyxshake choklad och chili cheese', 260.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Filmkväll Maxoumi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Filmkväll Original', 'Dubbel Original-mål, lyxshake choklad och chili cheese', 260.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Filmkväll Original')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Fish Deluxe Buffalo', 'Fiskburgare med buffalo hot sauce och majonnäs', 113.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Fish Deluxe Buffalo')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Fish Deluxe Buffalo-mål', 'Fiskburgare med buffalo hot sauce och majonnäs, tillbehör och dryck', 139.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Fish Deluxe Buffalo-mål')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Fish Deluxe Parmesan', 'Fiskburgare med parmesan, aioli och sallad', 119.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Fish Deluxe Parmesan')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Fish Deluxe Parmesan-mål', 'Fiskburgare med parmesan, aioli och sallad, tillbehör och dryck', 145.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Fish Deluxe Parmesan-mål')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Fish Deluxe Sandwich', 'Fiskburgare med majonnäs och saltgurka', 109.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Fish Deluxe Sandwich')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Fish Deluxe Sandwich-mål', 'Fiskburgare med majonnäs och saltgurka, tillbehör och dryck', 135.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Fish Deluxe Sandwich-mål')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Friscoburgare', 'Nötköttsburgare med bacon, cheddar och friscobröd', 102.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Friscoburgare')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Friscomål', 'Nötköttsburgare med bacon, cheddar och friscobröd, tillbehör och dryck', 128.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Friscomål')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grand Chili Cheese', 'Nötkött, chili cheese, cheddar, picklad rödlök och jalapeños', 127.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grand Chili Cheese')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grand Chili Cheese ''n'' Bacon', 'Nötkött, chili cheese, bacon, cheddar, picklad rödlök och jalapeños', 133.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grand Chili Cheese ''n'' Bacon')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grand Chili Cheese ''n'' Bacon-mål', 'Nötkött, chili cheese, bacon, cheddar, jalapeños och majonnäs, med tillbehör och dryck', 159.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grand Chili Cheese ''n'' Bacon-mål')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grand Chili Cheese Crispy Chicken', 'Friterad kyckling, chili cheese, cheddar och jalapeños', 127.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grand Chili Cheese Crispy Chicken')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grand Chili Cheese Crispy Chicken-mål', 'Friterad kyckling, chili cheese, cheddar och jalapeños, med tillbehör och dryck', 153.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grand Chili Cheese Crispy Chicken-mål')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grand Chili Cheese Crispy Supreme', 'Ärtbaserad burgare, chili cheese, cheddar och jalapeños', 127.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grand Chili Cheese Crispy Supreme')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grand Chili Cheese Crispy Supreme-mål', 'Ärtbaserad burgare med chili cheese, cheddar och jalapeños, med tillbehör och dryck', 153.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grand Chili Cheese Crispy Supreme-mål')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grand Chili Cheese Plant Beef', 'Sojabaserad burgare, chili cheese, cheddar och jalapeños', 127.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grand Chili Cheese Plant Beef')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grand Chili Cheese Plant Beef-mål', 'Sojabaserad burgare med chili cheese, cheddar och jalapeños, med tillbehör och dryck', 153.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grand Chili Cheese Plant Beef-mål')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grand Chili Cheese-mål', 'Nötkött, chili cheese, cheddar, jalapeños och majonnäs, med tillbehör och dryck', 153.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grand Chili Cheese-mål')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grand Combo för två', 'Två Grand Chicken Parmesan-mål och två cheeseburgare', 336.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grand Combo för två')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Hamburgare', 'Nötköttsburgare med isbergssallad och originaldressing', 23.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Hamburgare')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Hamburgarmål', 'Hamburgare med originaldressing, tillbehör och dryck', 84.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Hamburgarmål')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Honey Chipotle-krydda', 'Extra krydda till chicken tenders', 8.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Honey Chipotle-krydda')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Hot Habanero-krydda', 'Extra krydda till chicken tenders', 8.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Hot Habanero-krydda')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Jättemålet', 'Dubbel Frisco-mål, Dubbel Original-mål, chicken wings och chili cheese', 456.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Jättemålet')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Love Me Tender Sauce', 'Love Me Tender-dipp', 19.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Love Me Tender Sauce')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Maxburgare', 'Nötköttsburgare med cheddar, tomat och majonnäs', 96.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Maxburgare')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Maxmål', 'Nötköttsburgare med cheddar, tomat och majonnäs, tillbehör och dryck', 122.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Maxmål')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Originalburgare', 'Nötköttsburgare med cheddar, tomat och originaldressing', 94.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Originalburgare')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Originalmål', 'Nötköttsburgare med cheddar, tomat och originaldressing, tillbehör och dryck', 120.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Originalmål')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Raising MAX''s Sauce', 'Raising MAX-dipp', 19.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Raising MAX''s Sauce')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Salad Wrap Burger', 'Nötköttsburgare serverad i isbergssallad med cheddar', 111.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Salad Wrap Burger')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Salad Wrap Burger-mål', 'Nötköttsburgare i isbergssallad, cheddar och originaldressing, tillbehör och dryck', 137.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Salad Wrap Burger-mål')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sourcream & Jalapeño frieskrydda', 'Extra krydda till pommes', 8.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sourcream & Jalapeño frieskrydda')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Supreme Combo för två', 'Två Crispy Supreme Parmesan-mål och två cheeseburgare', 336.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Supreme Combo för två')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Triple Cheese', 'Nötköttsburgare med cheddar, emmentaler och creoledressing', 111.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Triple Cheese')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Triple Cheese-mål', 'Nötköttsburgare med cheddar, emmentaler och creoledressing, tillbehör och dryck', 137.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Triple Cheese-mål')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vänskapsmålet', 'Två Dubbel Frisco-mål och stor cheese fries', 373.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vänskapsmålet')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'XL Love Me Tender Sauce', 'Love Me Tender-dipp', 38.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('XL Love Me Tender Sauce')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'XL Raising MAX''s Sauce', 'Raising MAX-dipp', 38.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('XL Raising MAX''s Sauce')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'XXL Love Me Tender Sauce', 'Stor förpackning Love Me Tender-dipp', 118.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('XXL Love Me Tender Sauce')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'XXL Raising MAX''s Sauce', 'Stor förpackning Raising MAX-dipp', 118.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Gnista'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('XXL Raising MAX''s Sauce')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Cheeseburgare', 'Svenskt nötkött med cheddar, isbergssallad och originaldressing i bröd.', 45.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Cheeseburgare')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chicken Jr', 'Svensk kyckling med isbergssallad och majonnäs i sesambröd.', 49.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chicken Jr')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chocolate Lava Cake', 'Chokladkaka med mjuk chokladkärna.', 27.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chocolate Lava Cake')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Crispy Chicken ''n'' Cheese', 'Krispig kyckling med creoledressing, cheddar, tomat och isbergssallad i sesambröd.', 70.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Crispy Chicken ''n'' Cheese')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Crispy Supreme Buffalo', 'Växtbaserad burgare med buffalosås, gul lök, saltgurka, isbergssallad och växtbaserad majonnäs i sesambröd.', 83.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Crispy Supreme Buffalo')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Crispy Supreme Parmesan', 'Crispy Supreme med emmentalerost, tomat, lök, isbergssallad, parmesanflakes och aioli i sesambröd.', 87.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Crispy Supreme Parmesan')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Crispy Supreme Sandwich', 'Crispy Supreme med gul lök, saltgurka och växtbaserad majonnäs i sesambröd.', 83.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Crispy Supreme Sandwich')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Double Maxoumi', 'Dubbel burgare med Maxoumi-grillost.', 89.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Double Maxoumi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Double Maxoumi-burgare', 'Dubbel burgare med Maxoumi-grillost.', 89.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Double Maxoumi-burgare')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Green Kale Caesar Bowl', 'Grönkålsinspirerad caesarsallad i bowl-format.', 97.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Green Kale Caesar Bowl')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grilled Chicken Buffalo', 'Kycklingrätt från restaurangens meny: Grilled Chicken Buffalo.', 74.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grilled Chicken Buffalo')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grilled Chicken Parmesan', 'Kycklingrätt från restaurangens meny: Grilled Chicken Parmesan.', 79.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grilled Chicken Parmesan')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grilled Chicken Sandwich', 'Kycklingrätt från restaurangens meny: Grilled Chicken Sandwich.', 74.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grilled Chicken Sandwich')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Hallonpaj', 'Paj med hallon.', 27.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Hallonpaj')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Hamburgare', 'Svenskt nötkött, isbergssallad och originaldressing i sesambröd.', 45.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Hamburgare')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Impossible Burger', 'Växtbaserad burgare med Impossible-protein.', 72.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Impossible Burger')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Maxoumi-burgare', 'Burgare med Maxoumi-grillost.', 72.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Maxoumi-burgare')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Mung Bean Burger', 'Mungbönsburgare med emmentalerost, creoledressing, jalapeño, tomat, lök och isbergssallad i sesambröd.', 59.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Mung Bean Burger')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Plant Beef-burgare', 'Växtbaserad burgare.', 70.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Plant Beef-burgare')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sesame & Ginger Bowl', 'Bowl med smak av sesam och ingefära.', 97.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sesame & Ginger Bowl')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sundae', 'Glassdessert med topping.', 20.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sundae')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sundae Choklad', 'Mjukglass med chokladsås.', 20.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sundae Choklad')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sundae Jordgubb', 'Mjukglass med jordgubbssås.', 20.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sundae Jordgubb')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sundae Kola', 'Mjukglass med kolasås.', 20.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sundae Kola')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Unicorn Burger', 'Växtbaserad Impossible-burgare med Brooklyn Tribute-sås, cheddar, picklad rödlök, gul lök, isbergssallad och smörgåsgurka i friscobröd.', 72.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Unicorn Burger')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Veggieburgare', 'Vegetarisk burgare.', 45.00, r.id
FROM restaurants r
WHERE r.name = 'MAX Uppsala Stora Torget'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Veggieburgare')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT '4 st Chili Cheese Tops', 'Fyra friterade ostfyllda chilipoppers.', 39.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Gränby Nord'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('4 st Chili Cheese Tops')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT '7 st Chili Cheese Tops', 'Sju friterade ostfyllda chilipoppers.', 55.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Gränby Nord'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('7 st Chili Cheese Tops')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT '9 st Chicken McNuggets & Co', 'Nio kycklingnuggets med valfri dryck och tillbehör.', 134.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Gränby Nord'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('9 st Chicken McNuggets & Co')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Big Mac', 'Två nötköttsburgare i sesambröd med sallad, lök, cheddar, gurka och Big Mac-sås.', 92.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Gränby Nord'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Big Mac')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Big Mac & Co', 'Big Mac med valfri dryck och tillbehör.', 111.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Gränby Nord'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Big Mac & Co')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Cheeseburgare', 'Nötkött med ost, lök, inlagd gurka, ketchup och senap.', 29.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Gränby Nord'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Cheeseburgare')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Cheeseburger McShaker Fries', 'Pommes med cheeseburgarkryddning.', 44.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Gränby Nord'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Cheeseburger McShaker Fries')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Creamy Chili Burger', 'Burgare med nötkött, vit cheddar, sallad och mild chilisås.', 32.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Gränby Nord'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Creamy Chili Burger')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dubbel Cheeseburgare', 'Två nötköttsburgare, lök, inlagd gurka, senap, ketchup och två skivor ost', 59.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Gränby Nord'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dubbel Cheeseburgare')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dubbel Cheeseburgare & Co', 'Dubbel cheeseburgare med valfri dryck och tillbehör.', 105.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Gränby Nord'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dubbel Cheeseburgare & Co')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Hamburgare', 'Nötkött med lök, inlagd gurka, ketchup och senap.', 28.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Gränby Nord'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Hamburgare')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Happy Meal 4 st Chicken McNuggets', 'Barnmeny med fyra kycklingnuggets och valbara tillbehör.', 75.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Gränby Nord'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Happy Meal 4 st Chicken McNuggets')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Maple BBQ & Bacon Double Quarter Pounder', 'Dubbel nötköttsburgare med cheddar, bacon, rostad lök, gurka och BBQ-majonnäs.', 149.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Gränby Nord'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Maple BBQ & Bacon Double Quarter Pounder')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Maple BBQ & Bacon Quarter Pounder', 'Nötkött med cheddar, bacon, rostad lök, gurka och rökig BBQ-majonnäs.', 112.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Gränby Nord'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Maple BBQ & Bacon Quarter Pounder')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'McCrispy Hot Honey', 'Krispig kycklingburgare med hot honey-smak.', 109.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Gränby Nord'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('McCrispy Hot Honey')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'McFlurry Caramel & Pretzel', 'Mjukglassdessert med karamell och pretzel.', 43.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Gränby Nord'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('McFlurry Caramel & Pretzel')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'McFlurry Chocolate & Pretzel', 'Mjukglassdessert med choklad och pretzel.', 43.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Gränby Nord'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('McFlurry Chocolate & Pretzel')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pommes Frites', 'Pommes frites.', 34.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Gränby Nord'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pommes Frites')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'QP Cheese & Co', 'Nötkött, cheddar, färsk lök, inlagd gurka, senap och ketchup, med dryck och tillbehör', 129.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Gränby Nord'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('QP Cheese & Co')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Trippel Cheeseburgare', 'Tre nötköttsburgare med ost, lök, gurka, ketchup och senap.', 72.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Gränby Nord'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Trippel Cheeseburgare')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Trippel Cheeseburgare & Co', 'Trippel cheeseburgare med valfri dryck och tillbehör.', 116.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Gränby Nord'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Trippel Cheeseburgare & Co')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT '20 st Chicken McNuggets', 'Panerade kycklingnuggets', 177.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('20 st Chicken McNuggets')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT '20 st Chicken McNuggets & Co', 'Kycklingnuggets med tillbehör och dryck', 199.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('20 st Chicken McNuggets & Co')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT '20 st Garlic & Black Pepper Chicken McNuggets', 'Nuggets med vitlök och svartpeppar', 179.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('20 st Garlic & Black Pepper Chicken McNuggets')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT '20 st Garlic & Black Pepper Chicken McNuggets & Co', 'Kycklingnuggets med vitlök och svartpeppar, tillbehör och dryck', 201.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('20 st Garlic & Black Pepper Chicken McNuggets & Co')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT '3 st Hot Wings', 'Kryddiga kycklingvingar', 39.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('3 st Hot Wings')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT '3 st Mozzarella Sticks', 'Panerade mozzarellastavar', 35.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('3 st Mozzarella Sticks')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT '4 st Chili Cheese Tops', 'Friterade ostbitar med jalapeño', 39.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('4 st Chili Cheese Tops')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT '4 st Garlic & Black Pepper Chicken McNuggets', 'Kycklingnuggets med vitlök och svartpeppar', 51.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('4 st Garlic & Black Pepper Chicken McNuggets')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT '4 st Veggie Nuggets', 'Vegetariska nuggets på veteprotein', 49.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('4 st Veggie Nuggets')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT '6 st Chicken McNuggets & Läsk', 'Sex nuggets, dip och läsk', 110.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('6 st Chicken McNuggets & Läsk')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT '6 st Garlic & Black Pepper Chicken McNuggets', 'Kycklingnuggets med vitlök och svartpeppar', 77.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('6 st Garlic & Black Pepper Chicken McNuggets')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT '6 st Garlic & Black Pepper Chicken McNuggets & Co', 'Nuggets med vitlök och svartpeppar, tillbehör och dryck', 117.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('6 st Garlic & Black Pepper Chicken McNuggets & Co')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT '6 st Garlic & Black Pepper Chicken McNuggets & Läsk', 'Sex kryddade nuggets och läsk', 112.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('6 st Garlic & Black Pepper Chicken McNuggets & Läsk')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT '9 st Chicken McNuggets & Co', 'Kycklingnuggets med tillbehör och dryck', 134.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('9 st Chicken McNuggets & Co')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT '9 st Garlic & Black Pepper Chicken McNuggets', 'Nuggets med vitlök och svartpeppar', 96.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('9 st Garlic & Black Pepper Chicken McNuggets')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT '9 st Garlic & Black Pepper Chicken McNuggets & Co', 'Nuggets med vitlök och svartpeppar, tillbehör och dryck', 136.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('9 st Garlic & Black Pepper Chicken McNuggets & Co')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Arla Ko Ekologisk Mjölk', 'Ekologisk mjölk', 32.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Arla Ko Ekologisk Mjölk')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Big Arch', 'Dubbel nötköttsburgare med vit cheddar, gurka, sallad och Big Arch-sås', 142.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Big Arch')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Big Arch & Co', 'Dubbel nötköttsburgare med vit cheddar och Big Arch-sås, tillbehör och dryck', 181.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Big Arch & Co')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Big Mac', 'Nötkött, cheddar, isbergssallad, lök, saltgurka och Big Mac-sås', 92.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Big Mac')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Big Mac & Co', 'Big Mac med valfritt tillbehör och dryck', 111.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Big Mac & Co')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Big Mac Megamenyn', 'Två Big Mac med valbara tillbehör och dryck', 203.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Big Mac Megamenyn')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Cheese & läsk Combo', 'Två cheeseburgare och valfri läsk', 93.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Cheese & läsk Combo')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Cheeseburgare', 'Nötkött, ost, lök, saltgurka, senap och ketchup', 29.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Cheeseburgare')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Cheeseburger McShaker Fries', 'Pommes med cheeseburgarkrydda', 44.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Cheeseburger McShaker Fries')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Cheeseburger McShaker krydda', 'Krydda med cheeseburgarsmak', 7.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Cheeseburger McShaker krydda')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chicken Burger', 'Krispig kyckling, sallad och McFeast-sås', 29.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chicken Burger')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chicken Burger & Co', 'Krispig kyckling, sallad och McFeast-sås, tillbehör och dryck', 81.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chicken Burger & Co')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Coca-Cola', 'Cola', 29.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Coca-Cola')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Coca-Cola Zero Sugar', 'Sockerfri cola', 29.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Coca-Cola Zero Sugar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Creamy Chicken Bowl', 'Kycklingsallad med ost, vitlök, kapris, bacon och krutonger', 124.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Creamy Chicken Bowl')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Creamy Chili Burger', 'Nötkött, vit cheddar, sallad och krämig chilisås', 32.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Creamy Chili Burger')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Creamy Chili Burger & Co', 'Nötkött, vit cheddar, sallad och chilisås, tillbehör och dryck', 89.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Creamy Chili Burger & Co')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Creamy Chili Chicken', 'Kycklingburgare med vit cheddar och chilisås', 32.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Creamy Chili Chicken')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dipsås BBQ', 'Rökig BBQ-dip', 15.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dipsås BBQ')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dipsås Bearnaise', 'Bearnaisedip', 16.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dipsås Bearnaise')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dipsås Cheddar', 'Ostdip', 16.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dipsås Cheddar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dipsås Curry', 'Currydip', 16.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dipsås Curry')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dipsås Garlic', 'Vitlöksdip', 16.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dipsås Garlic')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dipsås Hot Chili', 'Stark chilidip', 15.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dipsås Hot Chili')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dipsås McFeast', 'McFeast-dip', 16.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dipsås McFeast')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dipsås Szechuan', 'Söt och syrlig dip med soja, vitlök och ingefära', 18.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dipsås Szechuan')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dipsås Sötsur', 'Sötsur dip', 15.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dipsås Sötsur')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dipsås Tryffel', 'Tryffelmajonnäs', 18.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dipsås Tryffel')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dubbel Cheeseburgare', 'Två nötköttsburgare med ost, lök och saltgurka', 59.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dubbel Cheeseburgare')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dubbel Cheeseburgare & Co', 'Två nötköttsburgare med ost, tillbehör och dryck', 105.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dubbel Cheeseburgare & Co')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dubbel QP Cheese', 'Dubbel nötköttsburgare med cheddar, gurka, senap och ketchup', 144.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dubbel QP Cheese')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dubbel QP Cheese & Co', 'Dubbel nötköttsburgare med cheddar, gurka, senap och ketchup, tillbehör och dryck', 174.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dubbel QP Cheese & Co')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dubbel Tasty', 'Dubbel nötköttsburgare med vit cheddar och Tasty-sås', 154.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dubbel Tasty')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dubbel Tasty & Co', 'Dubbel nötköttsburgare med vit cheddar och Tasty-sås, tillbehör och dryck', 180.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dubbel Tasty & Co')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'El Maco', 'Nötköttsburgare med cheddar, tomat, sour cream och salsa', 102.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('El Maco')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'El Maco & Co', 'Nötköttsburgare med cheddar, tomat, sour cream och salsa, tillbehör och dryck', 129.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('El Maco & Co')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'El Maco Chicken', 'Krispig kyckling med cheddar, sour cream och salsa', 99.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('El Maco Chicken')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'El Maco Chicken & Co', 'Krispig kyckling med cheddar, sour cream och salsa, tillbehör och dryck', 129.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('El Maco Chicken & Co')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'El Maco McShaker Fries', 'Pommes med El Maco-krydda', 44.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('El Maco McShaker Fries')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'El Maco McShaker krydda', 'Extra El Maco-krydda', 5.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('El Maco McShaker krydda')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Filét-o-Fish', 'Fiskburgare med ost och tartarsås', 55.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Filét-o-Fish')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Filét-o-Fish & Co', 'Fiskburgare med ost och tartarsås, tillbehör och dryck', 93.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Filét-o-Fish & Co')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Fish McFeast', 'Fiskburgare med cheddar, sallad och McFeast-sås', 89.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Fish McFeast')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Fish McFeast & Co', 'Fiskburgare med cheddar, sallad och McFeast-sås, tillbehör och dryck', 129.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Fish McFeast & Co')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Fries & Dip', 'Stor pommes och valfri dip', 63.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Fries & Dip')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'God Morgon Apelsinjuice', 'Apelsinjuice', 42.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('God Morgon Apelsinjuice')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'God Morgon Äppeljuice', 'Äppeljuice', 39.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('God Morgon Äppeljuice')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Green Crush X Sprite Zero', 'Sprite Zero med grönt äpple', 31.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Green Crush X Sprite Zero')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Hamburgare', 'Nötkött, lök, saltgurka, senap och ketchup', 28.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Hamburgare')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Maple BBQ & Bacon Double Quarter Pounder & Co', 'Dubbel nötköttsburgare med cheddar, bacon, rostad lök och maple BBQ-majonnäs', 184.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Maple BBQ & Bacon Double Quarter Pounder & Co')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Maple BBQ & Bacon Quarter Pounder', 'Nötköttsburgare med cheddar, bacon och maple BBQ-majonnäs', 112.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Maple BBQ & Bacon Quarter Pounder')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Maple BBQ & Bacon Quarter Pounder & Co', 'Nötköttsburgare med cheddar, bacon och maple BBQ-majonnäs, tillbehör och dryck', 134.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Maple BBQ & Bacon Quarter Pounder & Co')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'McChicken', 'Kycklingburgare med isbergssallad och majonnäs', 85.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('McChicken')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'McChicken & Co', 'Kycklingburgare med isbergssallad och majonnäs, tillbehör och dryck', 119.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('McChicken & Co')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'McCrispy Hot Honey', 'Friterad kyckling med sallad, lök och hot honey-sås', 109.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('McCrispy Hot Honey')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'McCrispy Hot Honey & Co', 'Friterad kyckling med sallad, lök och hot honey-sås, tillbehör och dryck', 149.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('McCrispy Hot Honey & Co')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'McDonut Choklad', 'Donut med choklad', 39.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('McDonut Choklad')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'McFeast', 'Nötköttsburgare med cheddar, sallad och McFeast-sås', 99.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('McFeast')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'McFeast & Co', 'Nötköttsburgare med cheddar, sallad och McFeast-sås, tillbehör och dryck', 129.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('McFeast & Co')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'McFlurry Caramel & Pretzel', 'Mjukglass med karamellsås och pretzelbitar', 43.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('McFlurry Caramel & Pretzel')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'McFlurry Chocolate & Pretzel', 'Mjukglass med chokladsås och pretzelbitar', 43.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('McFlurry Chocolate & Pretzel')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'McFlurry Daim', 'Mjukglass med Daim', 42.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('McFlurry Daim')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'McFlurry Oreo', 'Mjukglass med Oreo', 42.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('McFlurry Oreo')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'McFlurry Smarties', 'Mjukglass med Smarties', 42.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('McFlurry Smarties')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'McVeggie Spicy', 'Vegetarisk burgare med cheddar och chilisås', 69.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('McVeggie Spicy')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'McVeggie Spicy & Co', 'Vegetarisk burgare med cheddar och chilisås, tillbehör och dryck', 99.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('McVeggie Spicy & Co')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'McWrap Classic Chicken', 'Wrap med kyckling, sallad, tomat och McFeast-sås', 78.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('McWrap Classic Chicken')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'McWrap Classic Chicken & Co', 'Wrap med kyckling, sallad, tomat och McFeast-sås, tillbehör och dryck', 115.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('McWrap Classic Chicken & Co')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Meal Deal Chicken Burger', 'Chicken Burger, liten pommes, läsk och fyra nuggets', 119.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Meal Deal Chicken Burger')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Meal Deal Creamy Chili Burger', 'Creamy Chili Burger, liten pommes, läsk och fyra nuggets', 119.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Meal Deal Creamy Chili Burger')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Meal Deal Dubbel Cheeseburgare', 'Dubbel cheeseburgare, liten pommes, läsk och fyra nuggets', 119.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Meal Deal Dubbel Cheeseburgare')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Milkshake Chokladsmak', 'Milkshake med chokladsmak', 47.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Milkshake Chokladsmak')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Milkshake Jordgubbssmak', 'Milkshake med jordgubbssmak', 47.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Milkshake Jordgubbssmak')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Milkshake Vaniljsmak', 'Milkshake med vaniljsmak', 47.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Milkshake Vaniljsmak')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Minimorötter', 'Små morötter', 32.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Minimorötter')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pommes Frites', 'Krispiga pommes frites', 34.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pommes Frites')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'QP Cheese', 'Nötköttsburgare med dubbel cheddar, lök och saltgurka', 99.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('QP Cheese')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'QP Cheese & Co', 'Nötköttsburgare med dubbel cheddar, lök och saltgurka, tillbehör och dryck', 129.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('QP Cheese & Co')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sallad Creamy Chicken Bowl & Co', 'Kycklingsallad med krämig dressing, tillbehör och dryck', 139.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sallad Creamy Chicken Bowl & Co')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Snack Wrap', 'Liten wrap med friterad kyckling, sallad och majonnäs', 39.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Snack Wrap')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sundae Choklad', 'Mjukglass med chokladsås', 29.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sundae Choklad')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sundae Kola', 'Mjukglass med kolasås', 29.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sundae Kola')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sundae Naturell', 'Mjukglass', 27.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sundae Naturell')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tasty', 'Nötköttsburgare med vit cheddar och Tasty-sås', 119.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tasty')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tasty & Co', 'Nötköttsburgare med vit cheddar och Tasty-sås, tillbehör och dryck', 149.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tasty & Co')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tasty Bacon', 'Nötköttsburgare med bacon, vit cheddar och Tasty-sås', 131.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tasty Bacon')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tasty Bacon & Co', 'Nötköttsburgare med bacon, vit cheddar och Tasty-sås, tillbehör och dryck', 161.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tasty Bacon & Co')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tasty Cheese', 'Nötköttsburgare med cheddar och Tasty-sås', 39.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tasty Cheese')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tasty Cheese & Co', 'Nötköttsburgare med cheddar och Tasty-sås, tillbehör och dryck', 89.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tasty Cheese & Co')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Te Pukka Earl Grey', 'Earl Grey-te', 33.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Te Pukka Earl Grey')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Te Pukka Lemon Ginger & Honey', 'Te med citron, ingefära och honung', 33.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Te Pukka Lemon Ginger & Honey')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Triple Chocolate Cookie', 'Kaka med tre sorters choklad', 39.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Triple Chocolate Cookie')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Trippel Cheeseburgare', 'Tre nötköttsburgare med ost', 72.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Trippel Cheeseburgare')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Trippel Cheeseburgare & Co', 'Tre nötköttsburgare med ost, tillbehör och dryck', 116.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Trippel Cheeseburgare & Co')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Varm Choklad', 'Varm choklad med O''Boy', 47.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Varm Choklad')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'World Menu Mission Madness', 'Kombination av internationella McDonalds-produkter', 251.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('World Menu Mission Madness')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Äppelbitar', 'Äppelklyftor', 32.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Äppelbitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Äppelpaj', 'Äppelpaj med kanel', 25.00, r.id
FROM restaurants r
WHERE r.name = 'McDonald''s Uppsala Vaksalagatan'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Äppelpaj')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Ayib', 'Traditionell smulost', 30.00, r.id
FROM restaurants r
WHERE r.name = 'Messob'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Ayib')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Blandad Allitcha', 'Potatis, morötter, paprika och haricots verts i örtsås', 137.00, r.id
FROM restaurants r
WHERE r.name = 'Messob'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Blandad Allitcha')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dorho Tsebhi/Doro Wot', 'Kyckling i berberesås och kryddsmör, med hårdkokt ägg', 147.00, r.id
FROM restaurants r
WHERE r.name = 'Messob'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dorho Tsebhi/Doro Wot')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Extra injerabröd', 'Traditionellt surdegsbröd med bland annat teff', 15.00, r.id
FROM restaurants r
WHERE r.name = 'Messob'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Extra injerabröd')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Hamli/Gomen', 'Spenat stekt i vitlöksolja och milda örter', 137.00, r.id
FROM restaurants r
WHERE r.name = 'Messob'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Hamli/Gomen')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Husets yoghurt', 'Yoghurt med vitlök och persilja', 15.00, r.id
FROM restaurants r
WHERE r.name = 'Messob'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Husets yoghurt')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Komidere/Timatim selata', 'Tomatsallad med lök, chili, citron, olja och örter', 75.00, r.id
FROM restaurants r
WHERE r.name = 'Messob'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Komidere/Timatim selata')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Minshetabish', 'Köttfärsgryta med östafrikanska kryddor och kryddsmör', 147.00, r.id
FROM restaurants r
WHERE r.name = 'Messob'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Minshetabish')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Shiro', 'Kikärtsgryta i mild berberesås', 137.00, r.id
FROM restaurants r
WHERE r.name = 'Messob'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Shiro')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Silsi/Tsom Wot', 'Berberesås med lök och husets kryddor', 137.00, r.id
FROM restaurants r
WHERE r.name = 'Messob'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Silsi/Tsom Wot')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sojafärsgryta', 'Sojafärs med lök, vitlök och örter', 137.00, r.id
FROM restaurants r
WHERE r.name = 'Messob'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sojafärsgryta')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sojagryta', 'Sojabitar i berberesås', 137.00, r.id
FROM restaurants r
WHERE r.name = 'Messob'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sojagryta')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tibs/Kulwa', 'Grytbitar med lök, tomat, grön chili, vitlök och kryddsmör', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Messob'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tibs/Kulwa')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Timtimo/Misr', 'Gula linser med lök, vitlök och örter', 137.00, r.id
FROM restaurants r
WHERE r.name = 'Messob'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Timtimo/Misr')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vitkålsallitcha', 'Vitkål, morötter och paprika med örter och vitlök', 137.00, r.id
FROM restaurants r
WHERE r.name = 'Messob'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vitkålsallitcha')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Zigni/Key Wot', 'Nötgryta med berberesås och kryddsmör, medelstark', 147.00, r.id
FROM restaurants r
WHERE r.name = 'Messob'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Zigni/Key Wot')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Arayes', 'Grillat bröd med kryddad lammfärs.', 109.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Arayes')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Ardishoki', 'Kronärtskockor marinerade med citron och vitlök.', 69.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Ardishoki')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Baba Ganoush', 'Aubergineröra med sesampasta, vitlök och citron.', 84.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Baba Ganoush')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Baklava', 'Dessert med pistagenötter och sirap i tunn filodeg, serveras med vaniljglass.', 89.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Baklava')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Baklawa', 'Filodegsdessert med pistagenötter och sirap, serverad med vaniljglass.', 74.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Baklawa')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Barndessert', 'Vaniljglass med chokladsås och topping.', 59.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Barndessert')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Batata Harra', 'Friterad klyftpotatis marinerad med persilja, harissa, vitlök och citron.', 79.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Batata Harra')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Beirut', 'Grillade lammracks serveras med krämig ost.', 359.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Beirut')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Calamare', 'Panerade bläckfiskringar med vitlöksdressing.', 89.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Calamare')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Cheesecake', 'Cheesecake med grädde eller vaniljglass.', 74.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Cheesecake')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chokladfondant', 'Serveras med vaniljglass.', 89.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chokladfondant')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chokladtryffel', 'Chokladtryffel.', 119.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chokladtryffel')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dolma', 'Fyllda vinblad eller grönsaker, libanesisk mezze.', 69.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dolma')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'En Kula Glass Eller Sorbet', 'En kula glass eller sorbet.', 45.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('En Kula Glass Eller Sorbet')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Ezme', 'Mixade färska grönsaker med mynta, persilja och granatäppelsirap.', 84.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Ezme')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Falafel', 'Egengjorda kroketter med kikärtor, lök, vitlök och bondbönor.', 79.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Falafel')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Falafelsallad', 'Blandsallad med tomat, gurka, paprika, morötter, granatäpple, valnötter, lök och granatäppelsirap.', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Falafelsallad')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Fatayer Sabanegh', 'Piroger fyllda med spenat och citron.', 84.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Fatayer Sabanegh')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Fattoush', 'Libanesisk bondsallad med friterade brödflarn.', 84.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Fattoush')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Friterad Camembert', 'Serveras med vaniljglass och hjortronsylt.', 89.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Friterad Camembert')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Friterad Halloumi', 'Friterad halloumiost.', 84.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Friterad Halloumi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grill & Meza Deluxe', 'Fyra varma och fyra kalla meza samt en stor grillmixtallrik med tillbehör, minst två personer.', 439.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grill & Meza Deluxe')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grill & Meza Mixtallrik', 'Fyra kalla meza med grillat spett: kefta, tawouk, salamon eller ticke.', 299.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grill & Meza Mixtallrik')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grill Mixtallrik', 'Kockens favoritspett på en grilltallrik.', 329.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grill Mixtallrik')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grillad Gambassallad', 'Blandsallad med tomat, gurka, paprika, morötter, granatäpple, valnötter, lök och granatäppelsirap.', 219.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grillad Gambassallad')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grillad Kycklingsallad', 'Blandsallad med tomat, gurka, paprika, morötter, granatäpple, valnötter, lök och granatäppelsirap.', 219.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grillad Kycklingsallad')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grillmix', 'Kockens egna favoritspett på en grilltallrik.', 329.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grillmix')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Halloumisallad', 'Blandsallad med tomat, gurka, paprika, morötter, granatäpple, valnötter, lök och granatäppelsirap.', 219.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Halloumisallad')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Hommous', 'Kikärtsröra med sesampasta och citron.', 84.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Hommous')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Hommous Bi Lahme', 'Hommous med stekt lammfärs och pinjenötter.', 119.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Hommous Bi Lahme')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Jawaneh', 'Marinerade kycklingvingar med vitlöksdressing.', 79.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Jawaneh')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Jibne Moshalale', 'Traditionellt flätad ost.', 84.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Jibne Moshalale')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kraydes Belhar', 'Chili- och vitlöksfrästa scampi.', 139.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kraydes Belhar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kraydes Beltoum', 'Paprika- och vitlöksfrästa scampi.', 139.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kraydes Beltoum')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kycklingspett', 'Grillat kycklingspett med klyftpotatis och labne.', 99.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kycklingspett')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kycklingspett Barnmeny', 'Grillat kycklingspett med klyftpotatis och labne.', 119.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kycklingspett Barnmeny')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Labne', 'Yoghurtsröra med krämig ost, mynta och olivolja.', 84.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Labne')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Libanesiska köttbullar', 'Kebbe Trabolsie med klyftpotatis, labne och hommous.', 99.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Libanesiska köttbullar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Maali', 'Friterade grönsaker marinerade i citron och vitlök.', 79.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Maali')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Magdous', 'Inlagda babyauberginer fyllda med valnötter, chili och paprika.', 79.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Magdous')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Meza Mixtallrik', 'Kockens egna vegetariska mezafavoriter på en stor tallrik.', 249.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Meza Mixtallrik')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Mhamara', 'Röra på rökt paprika och aubergine med olivolja och valnötter.', 84.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Mhamara')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pannkakor', 'Pannkakor från restaurangens meny.', 79.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pannkakor')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Rakkakat Beljibne', 'Libanesiska rullar fyllda med kryddig oströra.', 84.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Rakkakat Beljibne')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sambusak', 'Kycklingfyllda knyten.', 84.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sambusak')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sawar', 'Bulgur tillagad med färska grönsaker i tomatsås.', 69.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sawar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Shish Filé', 'Marinerade entrecôtespett.', 299.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Shish Filé')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Shish Gambas', 'Citronmarinerade scampi på spett.', 279.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Shish Gambas')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Shish Halloumi', 'Grillade färska grönsaker serveras med grillad halloumi.', 279.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Shish Halloumi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Shish Kefta', 'Kolgrillade kryddiga lammfärsspett med sallad, tzatziki och bulgur eller klyftpotatis.', 249.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Shish Kefta')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Shish Salamon', 'Marinerad laxfilé med färska limeskivor.', 279.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Shish Salamon')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Shish Salmon', 'Kolgrillad marinerad lax med lime, sallad, tzatziki och bulgur eller klyftpotatis.', 269.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Shish Salmon')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Shish Tawouk', 'Kolgrillade marinerade kycklingspett med sallad, tzatziki och bulgur eller klyftpotatis.', 249.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Shish Tawouk')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Shish Ticke', 'Marinerade lammsteksspett.', 279.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Shish Ticke')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Shish Tor', 'Marinerade oxfiléspett.', 319.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Shish Tor')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sudjok', 'Kryddig korvrätt i libanesisk stil.', 74.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sudjok')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tabouleh', 'Persiljesallad med vetekross, tomat, lök, citronolja, valnöt och granatäpple.', 89.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tabouleh')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Zeiton', 'Marinerade oliver.', 64.00, r.id
FROM restaurants r
WHERE r.name = 'Meza Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Zeiton')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Avokado nigiri 10 bitar', 'Nigiri med avokado, 10 bitar.', 149.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Avokado nigiri 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Barn yakitori', 'Två kycklingspett med ris och sallad', 59.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Barn yakitori')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Bento låda', 'Fyra bitar sushi, yakinikukött, två yakitorispett, ris och sallad', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Bento låda')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Bibimbap', 'Välj mellan kött, kyckling, lax eller vegetariskt. Marinerade grönsaker och stekt ägg serveras med ris och stark sås', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Bibimbap')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'California deluxe', 'Surimi sticks, avokado, gurka, gräslök, japansk majonnäs, räkor och halstrad fjordlax', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('California deluxe')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'California roll', 'Surimi sticks, avokado, gurka, gräslök, japansk majonnäs och räkor', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('California roll')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Ceviche', 'Sotad lax med avokado, gurka, majonnäs, stark sås och nachochips', 89.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Ceviche')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chicken nuggets 4 st', 'Fyra kycklingnuggets med ketchup', 49.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chicken nuggets 4 st')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chicken nuggets 6 st', 'Sex kycklingnuggets med ketchup', 69.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chicken nuggets 6 st')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chuka ika', 'Bläckfisksallad', 69.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chuka ika')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dumpling 9 st', 'Nio dumplings med kyckling eller vegetarisk fyllning, ångkokta eller stekta, med ris, sallad och dumplingsås', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dumpling 9 st')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Edamame', 'Kokta sojabönor med flingsalt', 59.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Edamame')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Friterad spicy kyckling roll', 'Kyckling, avokado, gurka och gräslök', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Friterad spicy kyckling roll')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Friterad spicy tuna roll', 'Välj mellan tonfisk eller lax, med avokado, gurka och koriander', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Friterad spicy tuna roll')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Gomawakame', 'Sjögrässallad med sesamfrön', 59.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Gomawakame')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Gyoza', '4 stekta dumplings med ris, sallad och dumplingsås; kyckling eller vegetarisk', 89.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Gyoza')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Hot shake roll', 'Friterad fjordlax, avokado, gurka och gräslök', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Hot shake roll')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Hot tuna roll', 'Friterad rulle med marinerad stark tonfisk, gurka och avokado', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Hot tuna roll')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Japansk schnitzel (Tonkotsu)', 'Friterat fläsk med sås, ris och sallad', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Japansk schnitzel (Tonkotsu)')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kappa maki', 'Friterade grönsaker, avokado och gurka, toppad med avokado', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kappa maki')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Karaage kyckling', 'Friterade kycklinglår med sweet chilisås, ris och sallad', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Karaage kyckling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kimchi', 'Koreanska fermenterade, kryddade grönsaker.', 69.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kimchi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kyckling roll', 'Kyckling, avokado, gurka, krispig sallad och gräslök', 155.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kyckling roll')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lax och avokado 10 bitar', '5 lax och 5 avokado', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lax och avokado 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lax och räkor 10 bitar', '5 lax och 5 räkor', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lax och räkor 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lax sushi 10 bitar', 'Sushi med lax, 10 bitar.', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lax sushi 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lax sushi 12 bitar', 'Sushi med lax, 12 bitar.', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lax sushi 12 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lax teriyaki', 'Stekt laxfilé med teriyakisås, ris och sallad', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lax teriyaki')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Liten sashimi', '5 bitar rå fiskfilé', 79.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Liten sashimi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Liten sashimi 10 bitar', '10 bitar sashimi', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Liten sashimi 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lyx 30 bitar sushi', '10 bitar special maki och 20 nigiri', 499.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lyx 30 bitar sushi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lyx 50 bitar sushi', '20 bitar special maki och 30 nigiri', 749.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lyx 50 bitar sushi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lyx 70 bitar sushi', '30 bitar special maki och 40 nigiri', 1099.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lyx 70 bitar sushi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Mirai roll', 'Friterad rulle med lax, gurka, avokado och surimi sticks', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Mirai roll')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Miso Ramen', 'Nudlar i misobaserad fläskbuljong med bräserat fläsk, ägg, salladslök och grönsaker', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Miso Ramen')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Nigiri combo 15 bitar', 'Blandade nigiribitar, 15 bitar.', 239.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Nigiri combo 15 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Nigiri mix 10 bitar', 'Blandade nigiribitar, 10 bitar.', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Nigiri mix 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Panko kyckling', 'Tre friterade kycklingspett med ris och sallad', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Panko kyckling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Poke bowl', 'Välj mellan lax, kyckling eller vegetarisk (friterad tofu), med ris och grönsaker', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Poke bowl')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pommes med ketchup', 'Pommes frites med ketchup', 49.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pommes med ketchup')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Ris', 'Ris', 20.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Ris')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Räkchips 8 st', 'Åtta räkchips', 39.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Räkchips 8 st')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Shoyu Ramen', 'Nudlar i sojabaserad kycklingbuljong med bräserat fläsk, ägg, salladslök, böngroddar och bambuskott', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Shoyu Ramen')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Spicy Miso Ramen', 'Nudlar i kryddig misobaserad fläskbuljong med bräserat fläsk, ägg, salladslök och grönsaker', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Spicy Miso Ramen')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Spicy tuna roll', 'Tonfisk, avokado, gurka och koriander', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Spicy tuna roll')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Stor sashimi 15 bitar', '15 bitar sashimi', 229.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Stor sashimi 15 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sushi 11 bitar', '4 maki och 7 nigiri', 149.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sushi 11 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sushi 13 bitar', '5 maki och 8 nigiri', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sushi 13 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sushi 16 bitar', '6 maki och 10 nigiri', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sushi 16 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sushi 20 bitar', '8 maki och 12 nigiri', 269.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sushi 20 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sushi 30 bitar', '10 maki och 20 nigiri', 399.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sushi 30 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sushi 50 bitar', '20 maki och 30 nigiri', 649.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sushi 50 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sushi 70 bitar', '30 maki och 40 nigiri', 929.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sushi 70 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sushi 9 bitar', '4 maki och 5 nigiri', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sushi 9 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sushi dumpling', 'Fem bitar sushi, yakinikukött, ris och sallad', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sushi dumpling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sushi yakiniku', 'Fem bitar sushi, yakinikukött, ris och sallad', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sushi yakiniku')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Taiwan Ramen', 'Nudlar i kycklingbuljong med kryddigt nötkött, vitlök, ägg, salladslök, böngroddar och gräslök', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Taiwan Ramen')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Takoyaki', 'Friterade bläckfiskbullar med sallad', 149.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Takoyaki')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Temaki', 'Sjögrässtrut med lax, tonfisk, avokado, gräslök och masagorom', 79.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Temaki')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tempura deluxe', 'Avokado, gurka, friterad jätteräka, krispiga grönsaker och halstrad fjordlax', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tempura deluxe')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tempura roll', 'Avokado, gurka, friterad jätteräka, krispiga grönsaker och gräslök', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tempura roll')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tonkotsu Ramen', 'Nudlar i rik fläskbuljong med bräserat fläsk, ägg, salladslök och böngroddar', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tonkotsu Ramen')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Twister roll', 'Avokado, gurka, philadelphiaost, gräslök, masagorom och halstrad lax', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Twister roll')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vanlig roll', 'Lax, avokado, gurka och surimi sticks', 149.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vanlig roll')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vegetarisk deluxe rulle', 'Avokado, gurka, sallad, marinerad rödlök och färskostkräm', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vegetarisk deluxe rulle')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vegetarisk Ramen', 'Nudlar i vegetarisk misobuljong med grönsaker', 149.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vegetarisk Ramen')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vegetarisk sushi 10 bitar', '6 nigiri och 4 vegetariska rullar', 139.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vegetarisk sushi 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vegetarisk sushi 12 bitar', '8 nigiri och 4 vegetariska rullar', 149.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vegetarisk sushi 12 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vegetarisk temaki', 'Sjögrässtrut med friterade grönsaker, avokado, gräslök och sallad', 79.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vegetarisk temaki')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vårrullar 6 st', 'Sex vårrullar', 59.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vårrullar 6 st')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Yakiniku', 'Finstrimlat kött med yakiniku-sås, ris och sallad', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Yakiniku')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Yakiniku roll', 'Yakiniku-kött, avokado, gurka och gräslök', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Yakiniku roll')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Yakisoba', 'Yakinikukött med teriyakisås, salladslök och udonnudlar', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Yakisoba')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Yakitori', '3 kycklingspett med ris och sallad', 89.00, r.id
FROM restaurants r
WHERE r.name = 'Mirai Sushi & Ramen'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Yakitori')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Ananas', 'Flambé, rom, kokos, rooibos', 160.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Ananas')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Anka', 'Rillette, plommon, ingefära, cosmopolitan', 195.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Anka')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'ASC räka', 'Tempura, chili-vitlök, ohitashi, lime', 185.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('ASC räka')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Avokado', 'Taco, ananas, shiso, shichimi', 185.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Avokado')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Black cod', 'Gratinée, den-miso, ingefära', 215.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Black cod')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Blomkål', 'Tempura, chili-vitlök, ohitashi, lime', 185.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Blomkål')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Choklad', 'Fondant, körsbär, thaibasilikaglass', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Choklad')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Eko tofu', 'Kushiyaki, gochujang, gomadare, gurka', 175.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Eko tofu')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Fläsksida', 'Bao, kimchi, hoisin, koriander', 180.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Fläsksida')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Glass / sorbet / mochi ice', 'Val mellan glass, sorbet och mochi-glass.', 50.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Glass / sorbet / mochi ice')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grand dessert', 'Rekommenderad för 4 personer', 495.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grand dessert')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Hummer', 'Taco, ananas, shiso, shichimi', 255.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Hummer')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kalventrecôte', 'Yakiniku, wakame, béarnaise, sesam', 205.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kalventrecôte')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lax', 'Tartar, jalapeño, forellrom, rättika', 205.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lax')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Löjrom', 'Nudlar, sudachi, smetana, dill', 235.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Löjrom')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Mango', 'Tearamisu, matcha, passionsfrukt', 130.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Mango')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Nishiki ris', 'Med Miss Voon furikake', 45.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Nishiki ris')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Omakase', 'Köksmästarens val, pris per person', 895.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Omakase')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Oxrygg', 'Råbiff, ingefära, rosélök, furikake', 195.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Oxrygg')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Skogssvamp', 'Dumpling, tryffel, nashipäron', 195.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Skogssvamp')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Skogssvamp (vegetarisk meny)', 'Dumpling, tryffel, nashipäron', 185.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Skogssvamp (vegetarisk meny)')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tempeh', 'Bao, kimchi, hoisin, koriander', 180.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tempeh')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tomat', 'Tartar, jalapeño, ponzu, rättika', 180.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tomat')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tonfisk', 'Crispy rice, avruga, wasabi, yuzusoja', 190.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tonfisk')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tångkaviar', 'Nudlar, sudachi, smetana, dill', 175.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tångkaviar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vegetarisk omakase', 'Avsmakningsmeny; innehållet kan ändras veckovis', 850.00, r.id
FROM restaurants r
WHERE r.name = 'Miss Voon Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vegetarisk omakase')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Bento låda', '3 sushibitar (rulle, lax, räka), yakiniku, kycklingspett, sallad, ris och kimchi', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Bento låda')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Bibimbap', 'Yakinikumarinerat nötkött eller vegetariskt, stekt ägg, ris, sallad, kimchi, gochujang', 149.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Bibimbap')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'California burritos', 'Surimi, avokado, gurka, gräslök, majonnäs, teriyakisås, ris och sjögräs', 165.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('California burritos')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'California rulle 10 bitar', 'Avokado, gurka, surimi, gräslök, majonnäs, sesamfrö, ris och sjögräs', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('California rulle 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chuka ika', 'Bläckfisksallad', 59.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chuka ika')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Crunchy rulle 10 bitar', 'Lax, avokado, gurka, surimi, rostad lök, chilimajonnäs, teriyakisås, sesamfrö, ris och sjögräs', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Crunchy rulle 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dragon rulle 10 bitar', 'Avokado, gurka, lax, surimi, grillad ål, teriyakisås, sesamfrö, ris och sjögräs', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dragon rulle 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Edamame', 'Edamamebönor', 49.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Edamame')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Extra chilimajonnäs', 'Extra chilimajonnäs', 10.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Extra chilimajonnäs')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Extra ingefära', 'Extra ingefära', 29.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Extra ingefära')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Extra valfri sushibit', '1 valfri sushibit', 15.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Extra valfri sushibit')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Goma wakame', 'Sjögrässallad', 40.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Goma wakame')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grillad lax rulle 10 bitar', 'Lax, avokado, gurka, röd lök, crabstick, chilimajonnäs, ris och sjögräs', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grillad lax rulle 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Gyoza 10 st', 'Välj kyckling, fläsk eller vegetariskt; ris och sallad', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Gyoza 10 st')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kimchi', 'Kimchi', 55.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kimchi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lax burritos', 'Lax, avokado, gurka, teriyakisås, chilimajonnäs, ris och sjögräs', 165.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lax burritos')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lax och avokado 10 bitar', '5 lax och 5 avokado', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lax och avokado 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Moriawase 10 bitar', '4 rullar, 3 lax, 1 räka, 1 tonfisk, 1 avokado', 122.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Moriawase 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Moriawase 12 bitar', '5 rullar, 3 lax, 1 räka, 1 tonfisk, 1 avokado, 1 yellowtail', 136.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Moriawase 12 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Natsu rulle friterad 10 bitar', 'Marinerad lax, avokado, gurka, surimi, gräslök, chilimajonnäs, sesamfrö, ris och sjögräs', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Natsu rulle friterad 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Nigiri avokado 10 bitar', '10 bitar avokado', 119.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Nigiri avokado 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Nigiri grillad lax 10 bitar', '10 bitar grillad lax', 155.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Nigiri grillad lax 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Nigiri grillad mix 10 bitar', '10 bitar grillad nigiri mix', 155.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Nigiri grillad mix 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Nigiri lax 10 bitar', '10 bitar lax', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Nigiri lax 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Nigiri lax och avokado 10 bitar', '10 bitar lax och avokado', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Nigiri lax och avokado 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Nigiri mix 10 bitar', '10 bitar nigiri mix', 139.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Nigiri mix 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Poké bowl', 'Välj lax, tonfisk, tempura, kyckling eller vegetariskt. Ris, sallad, gurka, morot, mango, edamame, sjögrässallad, avokado, ingefära, kimchi och rostad lök. Valfri sås ingår', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Poké bowl')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Poké bowl valfritt protein', 'Val av lax, tonfisk, tempura, kyckling eller vegetariskt; ris, sallad, gurka, morot, mango, edamame, sjögräs, avokado, ingefära, kimchi och rostad lök', 139.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Poké bowl valfritt protein')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Rainbow rulle 10 bitar', 'Avokado, gurka, lax, surimi, yellowtail, grillad ål, tonfisk, räka, chilimajonnäs, laxrom, sesamfrö, ris och sjögräs', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Rainbow rulle 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Räkchips 10 st', '10 stycken räkchips', 20.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Räkchips 10 st')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sashimi 15 bitar', 'Lax, tonfisk, tilapia, yellowtail, grillad ål, ika (calamari), tako (bläckfisk)', 195.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sashimi 15 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Spicy tuna rulle friterad 10 bitar', 'Tonfisk, avokado, gurka, gräslök, Philadelphiaost, chilimajonnäs, teriyakisås, sesamfrö, ris och sjögräs', 139.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Spicy tuna rulle friterad 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sushi extra stor 15 bitar', '4 rullar, 3 lax, 1 räka, 1 tonfisk, 1 avokado, 1 yellowtail, 1 tako, 1 grillad ål, 1 ika, 1 mussla', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sushi extra stor 15 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sushi familj mix 30 bitar', '8 rullar, 22 nigiri mix', 369.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sushi familj mix 30 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sushi fest mix 50 bitar', '15 rullar, 35 nigiri mix', 599.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sushi fest mix 50 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sushi liten 9 bitar', '3 rullar, 3 lax, 1 räka, 1 tonfisk, 1 avokado', 116.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sushi liten 9 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sushi mellan 11 bitar', '4 rullar, 3 lax, 1 räka, 1 tonfisk, 1 avokado, 1 yellowtail', 136.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sushi mellan 11 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sushi stor 13 bitar', '4 rullar, 3 lax, 1 räka, 1 tonfisk, 1 avokado, 1 yellowtail, 1 tako (bläckfisk), 1 grillad ål', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sushi stor 13 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sushi super mix 20 bitar', '5 rullar, 15 nigiri mix', 249.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sushi super mix 20 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tempura burritos', 'Friterad räka, avokado, gurka, gräslök, chilimajonnäs, teriyakisås, ris och sjögräs', 165.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tempura burritos')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tempura rulle 10 bitar', 'Avokado, gurka, gräslök, friterad räka, chilimajonnäs, rostad lök, teriyakisås, sesamfrö, ris och sjögräs', 135.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tempura rulle 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vegetarisk burritos', 'Avokado, gurka, tofu, rättika, teriyakisås, chilimajonnäs, ris och sjögräs', 165.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vegetarisk burritos')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vegetarisk rulle 10 bitar', 'Avokado, gurka, tofu, ägg, rättika, sesamfrö, ris och sjögräs', 119.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vegetarisk rulle 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vegetarisk spicy rulle friterad 10 bitar', 'Avokado, gurka, röd lök, ost, friterad tofu, chilimajonnäs, spicy teriyakisås, ris och sjögräs', 139.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vegetarisk spicy rulle friterad 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vegetarisk sushi 12 bitar', '5 rullar, 3 avokado, 1 pumpa, 2 inari och 1 friterad tofu', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vegetarisk sushi 12 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vegetarisk sushi liten 9 bitar', '3 vegetariska rullar, 3 avokado, 1 pumpa, 2 inari', 109.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vegetarisk sushi liten 9 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vegetarisk sushi mellan 11 bitar', '4 vegetariska rullar, 3 avokado, 1 pumpa, 2 inari, 1 friterad tofu', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vegetarisk sushi mellan 11 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vegetarisk sushi stor 13 bitar', '4 vegetariska rullar, 3 avokado, 1 pumpa, 3 inari, 2 friterad tofu', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vegetarisk sushi stor 13 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vegetariska vårrullar 6 st', '6 vegetariska vårrullar', 39.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vegetariska vårrullar 6 st')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Volcano rulle 10 bitar', 'Ananas, gurka, marinerad lax, rödlök, chilimajonnäs, teriyakisås, ris och sjögräs', 149.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Volcano rulle 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Yakiniku', 'Marinerad skivad entrecote, ris, sallad och kimchi', 139.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Yakiniku')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Yakiniku burritos', 'Marinerat skivat nötkött, avokado, gurka, teriyakisås, chilimajonnäs, ris och sjögräs', 165.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Yakiniku burritos')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Yakitori', 'Fem kycklingspett, ris, sallad och kimchi', 119.00, r.id
FROM restaurants r
WHERE r.name = 'Natsu Sushi City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Yakitori')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT '11 bitar sushi', '5 maki och 6 nigiri', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('11 bitar sushi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Bento låda med ris', 'Yakiniku, kycklingspett, gyoza, sushibitar och sallad', 219.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Bento låda med ris')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Biff bambuskott', 'Biff, grönsaker, soja och ostronsås', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Biff bambuskott')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Biff basilika', 'Biff, basilika, chili och lime', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Biff basilika')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Biff ingefära', 'Biff, ingefära, grönsaker och bambuskott', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Biff ingefära')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Biff nudlar', 'Äggnudlar, biff och grönsaker', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Biff nudlar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'California rolls', 'Krabbröra, avokado, gurka och sesam', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('California rolls')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'California rolls 10 bitar', 'Krabbstickröra med majonnäs, avokado, gurka, sesamfrön, olika toppings', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('California rolls 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chicken katsu med ris', 'Japansk kycklingschnitzel med sallad och sweet sås', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chicken katsu med ris')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Crispy rolls 10 bitar', 'Friterad rulle med lax, gurka, avokado och krabbstick, chilimajo, teriyakisås och sesamfrön', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Crispy rolls 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Crispy tempura roll', 'Friterad scampi, avokado, krispig sallad, gurka, gräslök, rostad lök, chilimajo och teriyakisås', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Crispy tempura roll')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Crispy vegetarisk roll', 'Gurka, avokado, krispig sallad, tofu, teriyakisås, gräslök och vegansk chilimajo', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Crispy vegetarisk roll')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Fisk bento låda med ris', 'Friterad lax, räkdumpling, pankopanerade räkor, sushibitar, sallad och valfri sås', 229.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Fisk bento låda med ris')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Friterad kyckling med ris', 'Friterad marinerad kyckling, sweet chilisås och sallad', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Friterad kyckling med ris')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Friterad scampi 3 st', 'Friterad marinerad scampi med sweet chilisås', 85.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Friterad scampi 3 st')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Friterad scampi med ris', 'Friterad marinerad scampi, sweet chilisås och sallad', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Friterad scampi med ris')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Friterade kyckling roll', 'Avokado, gurka, marinerad kyckling, picklad rödlök, ost, chilimajonnäs och teriyakisås', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Friterade kyckling roll')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Friterade yakiniku roll', 'Avokado, gurka, marinerat nötkött, picklad rödlök, ost, chilimajonnäs och teriyakisås', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Friterade yakiniku roll')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Futo maki rolls 10 bitar', 'Lax, krabbstickröra med majonnäs, avokado, gurka, olika toppings', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Futo maki rolls 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grön curry – anka', 'Grönsaker med grön currypasta, kokosmjölk, limeblad och bambuskott med ris', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grön curry – anka')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grön curry – biff', 'Grönsaker med grön currypasta, kokosmjölk, limeblad och bambuskott med ris', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grön curry – biff')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grön curry – kyckling', 'Grönsaker med grön currypasta, kokosmjölk, limeblad och bambuskott med ris', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grön curry – kyckling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grön curry – scampi', 'Grönsaker med grön currypasta, kokosmjölk, limeblad och bambuskott med ris', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grön curry – scampi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grön curry – tofu', 'Grönsaker med grön currypasta, kokosmjölk, limeblad och bambuskott med ris', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grön curry – tofu')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grön curry – vegetarisk', 'Grönsaker med grön currypasta, kokosmjölk, limeblad och bambuskott med ris', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grön curry – vegetarisk')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Gyoza dumpling 4 st', 'Friterade dumplings med sweet chilisås; kyckling, räkor, fläsk eller vegetarisk', 85.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Gyoza dumpling 4 st')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Gyoza dumplings med ris', '8 friterade dumplings, sweet chilisås, sallad och kimchi; kyckling, räkor, fläsk eller vegetarisk', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Gyoza dumplings med ris')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Halstrad bowl', 'Avokado, sallad, ingefära, sjögrässallad, rostad lök, chilimajonnäs, sriracha, mango, masago och sesamfrön; lax eller tonfisk', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Halstrad bowl')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Halstrad bowl med lax', 'Lax, edamame, ris och chilimajonnäs', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Halstrad bowl med lax')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Halstrad lax', '10 bitar nigiri', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Halstrad lax')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Hawaii bowl – kyckling', 'Avokado, sallad, edamame, ingefära, majs, sjögrässallad, chilimajo, mango, masago och sesamfrön', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Hawaii bowl – kyckling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Hawaii bowl – lax eller tuna', 'Avokado, sallad, edamame, ingefära, majs, sjögrässallad, chilimajo, mango, masago och sesamfrön', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Hawaii bowl – lax eller tuna')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Hawaii bowl – scampi', 'Avokado, sallad, edamame, ingefära, majs, sjögrässallad, chilimajo, mango, masago och sesamfrön', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Hawaii bowl – scampi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Japanese style bowl', 'Lätt halstrad lax, tonfisk, masago, sallad, wasabi, gari, äggula, avokado, chilimajonnäs, sjögrässallad, mango och sesamfrön', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Japanese style bowl')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Karaage kyckling med ris', 'Marinerad kyckling med japansk smak, karaage sweet sås och sallad', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Karaage kyckling med ris')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Korean salmon rolls 10 bitar', 'Lax, avokado, inlagd rödlök, gurka, halstrad lax, kimchi och koreansk chilisås', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Korean salmon rolls 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Korean style bowl – kyckling', 'Kimchi, zucchini, böngroddar, avokado, sallad, sesamfrön, edamame, ingefära, majs, sjögrässallad, chilimajo och mango', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Korean style bowl – kyckling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Korean style bowl – lax eller tuna', 'Kimchi, zucchini, böngroddar, avokado, sallad, sesamfrön, edamame, ingefära, majs, sjögrässallad, chilimajo och mango', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Korean style bowl – lax eller tuna')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Korean style bowl – scampi', 'Kimchi, zucchini, böngroddar, avokado, sallad, sesamfrön, edamame, ingefära, majs, sjögrässallad, chilimajo och mango', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Korean style bowl – scampi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kyckling rolls 10 bitar', 'Grillad kyckling, avokado, gurka, picklad rödlök, sesamfrön, chilimajo och teriyakisås', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kyckling rolls 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kyckling Satay', 'Kycklingspett med jordnötssås', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kyckling Satay')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kyckling Sichuan', 'Wokad kyckling med sichuanpeppar, soja och bambuskott', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kyckling Sichuan')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kyckling Vindaloo', 'Stark currysås, kokosmjölk och ris', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kyckling Vindaloo')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lax & avokado', '10 bitar nigiri', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lax & avokado')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lax sushi', '10 bitar nigiri', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lax sushi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lax teriyaki med ris', 'Wokade grönsaker, lax med teriyakisås och sallad med ris', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lax teriyaki med ris')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lax, räkor & avokado', '10 bitar nigiri', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lax, räkor & avokado')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Maguro special 10 bitar', 'Friterad rulle, avokado, gräslök, majonnäs, marinerad sotstekt tuna, honung, masago och chilimajo', 219.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Maguro special 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Malay nudlar', 'Äggnudlar, kyckling, grönsaker och vitlök', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Malay nudlar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Mellan pommes', 'Friterade potatisstrips med chilimajonnäs', 79.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Mellan pommes')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Mochi ice cream 1 st', 'Glass inbäddad i mjuk risdeg med chokladsås; valfri smak', 45.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Mochi ice cream 1 st')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Negai bowl', 'Grillad anka, avokado, sallad, edamame, ingefära, majs, sjögrässallad, mango, chilimajonnäs och sesamfrön', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Negai bowl')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Negai golden rolls 10 bitar', 'Halstrad lax, gurka, avokado, Philadelphiaost, teriyakisås, chilimajo, rostad lök, guldpulver', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Negai golden rolls 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Nigiri mix 10 bitar', '10 bitar nigiri', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Nigiri mix 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Nigiri mix 15 bitar', '15 bitar nigiri', 259.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Nigiri mix 15 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Ost rolls 10 bitar', 'Lax, gurka, avokado, krispig sallad, gräslök och Philadelphiaost', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Ost rolls 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pad graprao (basilika) – anka', 'Wokade grönsaker, färsk basilika, chili, vitlök, sambal oelek, limejuice, fisksås, ostronsås och sojasås med ris', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pad graprao (basilika) – anka')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pad graprao (basilika) – biff', 'Wokade grönsaker, färsk basilika, chili, vitlök, sambal oelek, limejuice, fisksås, ostronsås och sojasås med ris', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pad graprao (basilika) – biff')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pad graprao (basilika) – kyckling', 'Wokade grönsaker, färsk basilika, chili, vitlök, sambal oelek, limejuice, fisksås, ostronsås och sojasås med ris', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pad graprao (basilika) – kyckling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pad graprao (basilika) – scampi', 'Wokade grönsaker, färsk basilika, chili, vitlök, sambal oelek, limejuice, fisksås, ostronsås och sojasås med ris', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pad graprao (basilika) – scampi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pad graprao (basilika) – tofu', 'Wokade grönsaker, färsk basilika, chili, vitlök, sambal oelek, limejuice, fisksås, ostronsås och sojasås med ris', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pad graprao (basilika) – tofu')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pad graprao (basilika) – vegetarisk', 'Wokade grönsaker, färsk basilika, chili, vitlök, sambal oelek, limejuice, fisksås, ostronsås och sojasås med ris', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pad graprao (basilika) – vegetarisk')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pad king (ingefära) – anka', 'Wokade grönsaker, ingefära, sojasås, vitlök, fisksås och ostronsås med ris', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pad king (ingefära) – anka')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pad king (ingefära) – biff', 'Wokade grönsaker, ingefära, sojasås, vitlök, fisksås och ostronsås med ris', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pad king (ingefära) – biff')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pad king (ingefära) – kyckling', 'Wokade grönsaker, ingefära, sojasås, vitlök, fisksås och ostronsås med ris', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pad king (ingefära) – kyckling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pad king (ingefära) – scampi', 'Wokade grönsaker, ingefära, sojasås, vitlök, fisksås och ostronsås med ris', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pad king (ingefära) – scampi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pad king (ingefära) – tofu', 'Wokade grönsaker, ingefära, sojasås, vitlök, fisksås och ostronsås med ris', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pad king (ingefära) – tofu')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pad king (ingefära) – vegetarisk', 'Wokade grönsaker, ingefära, sojasås, vitlök, fisksås och ostronsås med ris', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pad king (ingefära) – vegetarisk')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pad med mamuang – anka', 'Wokade grönsaker, cashewnötter, räkchiliolja, sojasås, ostronsås, fisksås och ris', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pad med mamuang – anka')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pad med mamuang – biff', 'Wokade grönsaker, cashewnötter, räkchiliolja, sojasås, ostronsås, fisksås och ris', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pad med mamuang – biff')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pad med mamuang – kyckling', 'Wokade grönsaker, cashewnötter, räkchiliolja, sojasås, ostronsås, fisksås och ris', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pad med mamuang – kyckling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pad med mamuang – scampi', 'Wokade grönsaker, cashewnötter, räkchiliolja, sojasås, ostronsås, fisksås och ris', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pad med mamuang – scampi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pad med mamuang – tofu', 'Wokade grönsaker, cashewnötter, räkchiliolja, sojasås, ostronsås, fisksås och ris', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pad med mamuang – tofu')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pad med mamuang – vegetarisk', 'Wokade grönsaker, cashewnötter, räkchiliolja, sojasås, ostronsås, fisksås och ris', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pad med mamuang – vegetarisk')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Paneng curry – anka', 'Grönsaker med panengcurrypasta, kokosmjölk, limeblad och bambuskott med ris', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Paneng curry – anka')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Paneng curry – biff', 'Grönsaker med panengcurrypasta, kokosmjölk, limeblad och bambuskott med ris', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Paneng curry – biff')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Paneng curry – kyckling', 'Grönsaker med panengcurrypasta, kokosmjölk, limeblad och bambuskott med ris', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Paneng curry – kyckling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Paneng curry – scampi', 'Grönsaker med panengcurrypasta, kokosmjölk, limeblad och bambuskott med ris', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Paneng curry – scampi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Paneng curry – tofu', 'Grönsaker med panengcurrypasta, kokosmjölk, limeblad och bambuskott med ris', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Paneng curry – tofu')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Paneng curry – vegetarisk', 'Grönsaker med panengcurrypasta, kokosmjölk, limeblad och bambuskott med ris', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Paneng curry – vegetarisk')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Panko kyckling med ris', 'Panko-kycklingspett med chilimajo, teriyakisås, sallad, sesamfrön och gräslök med ris', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Panko kyckling med ris')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Phad thai kyckling', 'Risnudlar, kyckling, tofu och jordnötter', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Phad thai kyckling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Phad thai – anka', 'Wokade risnudlar med äggröra, grönsaker, böngroddar, tofu, hackade jordnötter, vitlök, limejuice, citron och koriander', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Phad thai – anka')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Phad thai – biff', 'Wokade risnudlar med äggröra, grönsaker, böngroddar, tofu, hackade jordnötter, vitlök, limejuice, citron och koriander', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Phad thai – biff')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Phad thai – kyckling', 'Wokade risnudlar med äggröra, grönsaker, böngroddar, tofu, hackade jordnötter, vitlök, limejuice, citron och koriander', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Phad thai – kyckling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Phad thai – scampi', 'Wokade risnudlar med äggröra, grönsaker, böngroddar, tofu, hackade jordnötter, vitlök, limejuice, citron och koriander', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Phad thai – scampi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Phad thai – tofu', 'Wokade risnudlar med äggröra, grönsaker, böngroddar, tofu, hackade jordnötter, vitlök, limejuice, citron och koriander', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Phad thai – tofu')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Phad thai – vegetarisk', 'Wokade risnudlar med äggröra, grönsaker, böngroddar, tofu, hackade jordnötter, vitlök, limejuice, citron och koriander', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Phad thai – vegetarisk')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Röd curry – anka', 'Grönsaker med röd currypasta, kokosmjölk, limeblad och bambuskott med ris', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Röd curry – anka')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Röd curry – biff', 'Grönsaker med röd currypasta, kokosmjölk, limeblad och bambuskott med ris', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Röd curry – biff')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Röd curry – kyckling', 'Grönsaker med röd currypasta, kokosmjölk, limeblad och bambuskott med ris', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Röd curry – kyckling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Röd curry – scampi', 'Grönsaker med röd currypasta, kokosmjölk, limeblad och bambuskott med ris', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Röd curry – scampi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Röd curry – tofu', 'Grönsaker med röd currypasta, kokosmjölk, limeblad och bambuskott med ris', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Röd curry – tofu')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Röd curry – vegetarisk', 'Grönsaker med röd currypasta, kokosmjölk, limeblad och bambuskott med ris', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Röd curry – vegetarisk')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sashimi liten', 'Sashimi, storlek enligt meny', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sashimi liten')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sashimi mellan', 'Sashimi, storlek enligt meny', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sashimi mellan')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sashimi stor', 'Sashimi, storlek enligt meny', 259.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sashimi stor')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Scampi basilika', 'Grönsaker, basilika, vitlök och scampi', 149.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Scampi basilika')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Scampi chopsoy', 'Scampi, grönsaker och ostronsås', 149.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Scampi chopsoy')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Scampi paneng curry', 'Scampi, grönsaker och kokosmjölk', 149.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Scampi paneng curry')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Spicy tuna rolls 10 bitar', 'Färsk tonfisk, avokado, gurka, chilimajo, teriyakisås, gräslök och stark sås', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Spicy tuna rolls 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Stekt nudlar – anka', 'Stekta äggnudlar med olika grönsaker', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Stekt nudlar – anka')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Stekt nudlar – biff', 'Stekta äggnudlar med olika grönsaker', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Stekt nudlar – biff')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Stekt nudlar – kyckling', 'Stekta äggnudlar med olika grönsaker', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Stekt nudlar – kyckling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Stekt nudlar – scampi', 'Stekta äggnudlar med olika grönsaker', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Stekt nudlar – scampi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Stekt nudlar – tofu', 'Stekta äggnudlar med olika grönsaker', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Stekt nudlar – tofu')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Stekt nudlar – vegetarisk', 'Stekta äggnudlar med olika grönsaker', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Stekt nudlar – vegetarisk')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Stekt ris – anka', 'Stekt ris med äggröra, hackade grönsaker, koriander och rostad lök', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Stekt ris – anka')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Stekt ris – biff', 'Stekt ris med äggröra, hackade grönsaker, koriander och rostad lök', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Stekt ris – biff')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Stekt ris – kyckling', 'Stekt ris med äggröra, hackade grönsaker, koriander och rostad lök', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Stekt ris – kyckling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Stekt ris – scampi', 'Stekt ris med äggröra, hackade grönsaker, koriander och rostad lök', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Stekt ris – scampi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Stekt ris – tofu', 'Stekt ris med äggröra, hackade grönsaker, koriander och rostad lök', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Stekt ris – tofu')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Stekt ris – vegetarisk', 'Stekt ris med äggröra, hackade grönsaker, koriander och rostad lök', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Stekt ris – vegetarisk')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sushi 12 bitar', '5 maki och 7 nigiri', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sushi 12 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sushi 15 bitar', '6 maki och 9 nigiri', 204.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sushi 15 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sushi 30 bitar', '10 maki och 20 nigiri', 419.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sushi 30 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sushi 50 bitar', '25 maki och 25 nigiri', 649.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sushi 50 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sushi 9 bitar', '4 maki och 5 nigiri', 149.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sushi 9 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sushi tempura rolls 10 bitar', 'Avokado, friterad räka och grönsaker', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sushi tempura rolls 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tempura bowl', 'Friterad scampi, avokado, sallad, edamame, ingefära, majs, sjögrässallad, chilimajonnäs, mango, masago och sesamfrön', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tempura bowl')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tempura rolls 10 bitar', 'Avokado, gurka, friterad jätteräka, krispig sallad, sesamfrön, chilimajo och teriyakisås', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tempura rolls 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tofu bowl', 'Friterad tofu, avokado, sallad, edamame, ingefära, majs, sjögrässallad, vegansk chilimajonnäs och sesamfrön', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tofu bowl')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Udon nudlar – anka', 'Wokade grönsaker, vitlök, sambal oelek, ostronsås och soja med udonnudlar', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Udon nudlar – anka')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Udon nudlar – biff', 'Wokade grönsaker, vitlök, sambal oelek, ostronsås och soja med udonnudlar', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Udon nudlar – biff')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Udon nudlar – kyckling', 'Wokade grönsaker, vitlök, sambal oelek, ostronsås och soja med udonnudlar', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Udon nudlar – kyckling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Udon nudlar – scampi', 'Wokade grönsaker, vitlök, sambal oelek, ostronsås och soja med udonnudlar', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Udon nudlar – scampi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Udon nudlar – tofu', 'Wokade grönsaker, vitlök, sambal oelek, ostronsås och soja med udonnudlar', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Udon nudlar – tofu')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Udon nudlar – vegetarisk', 'Wokade grönsaker, vitlök, sambal oelek, ostronsås och soja med udonnudlar', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Udon nudlar – vegetarisk')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vegetarisk rolls 10 bitar', 'Avokado, tofu, gurka, krispig sallad, sesamfrön och vegansk chilimajo', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vegetarisk rolls 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vegetarisk sushi 10 bitar', '4 vegetariska rullar och 6 nigiri', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vegetarisk sushi 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vegetarisk sushi 12 bitar', '5 vegetariska rullar och 7 nigiri', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vegetarisk sushi 12 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vegetarisk sushi 15 bitar', '6 vegetariska rullar och 9 nigiri', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vegetarisk sushi 15 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vegetariska vårrullar 12 st med ris', 'Friterade vårrullar med grönsaker, sweet chilisås och sallad', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vegetariska vårrullar 12 st med ris')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vegetariska vårrullar 6 st', 'Friterade vårrullar med sweet chilisås', 85.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vegetariska vårrullar 6 st')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Wokade grönsaker', 'Tofu, soja, vitlök och ris eller nudlar', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Wokade grönsaker')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Yakiniku med ris', 'Tunt skivat nötkött med teriyakisås, mixsallad, sesamfrön och gräslök med ris', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Yakiniku med ris')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Yakiniku rolls 10 bitar', 'Strimlat nötkött, avokado, gurka, picklad rödlök, sesamfrön och teriyakisås', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Yakiniku rolls 10 bitar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Yakitori med ris', 'Kycklingspett med teriyakisås, mixsallad, sesamfrön och gräslök med ris', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Yakitori med ris')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Birria Style Chicken Tacos', 'Två tortillas med birriamarinerad kyckling, gurksalsa och chimichurripotatis.', 259.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Birria Style Chicken Tacos')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Boston Bacon BBQ Burger dubbel', 'Dubbel burgare med bacon, friterad lök, sallad, BBQ-sås och cheddar.', 284.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Boston Bacon BBQ Burger dubbel')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Boston Bacon BBQ Burger enkel', 'Burgare med bacon, friterad lök, sallad, BBQ-sås och cheddar.', 229.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Boston Bacon BBQ Burger enkel')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Brownie', 'Brownie med chokladglass, nötter, grädde och chokladsås.', 109.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Brownie')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Cheddar Cheese Burger dubbel', 'Dubbel burgare med cheddar, sallad, pickles och karamelliserad lök.', 264.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Cheddar Cheese Burger dubbel')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Cheddar Cheese Burger enkel', 'Burgare med dubbel cheddar, sallad, pickles och karamelliserad lök.', 209.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Cheddar Cheese Burger enkel')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Classic Buffalo Wing', 'Friterade kycklingvingar med buffalosås, selleri och blue cheese-dipp', 119.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Classic Buffalo Wing')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Classic Buffalo Wings 10 st', 'Friterade kycklingvingar med buffalosås, selleri och blue cheese-dipp.', 179.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Classic Buffalo Wings 10 st')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Classic Buffalo Wings 15 st', 'Friterade kycklingvingar med buffalosås, selleri och blue cheese-dipp.', 229.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Classic Buffalo Wings 15 st')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Classic Buffalo Wings 5 st', 'Friterade kycklingvingar med buffalosås, selleri och blue cheese-dipp.', 119.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Classic Buffalo Wings 5 st')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Classic Pepper Steak', 'Oxfilé med pepparsås, potatisgratäng, tomater och friterad lök.', 369.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Classic Pepper Steak')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Classic Steak oxfilé', 'Oxfilé med tomater, timjansbakad lök, pommes, bearnaise och rödvinssås.', 359.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Classic Steak oxfilé')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Classic Steak ryggbiff', 'Ryggbiff med tomater, timjansbakad lök, pommes, bearnaise och rödvinssås.', 325.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Classic Steak ryggbiff')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Classic Sundae', 'Glass med grädde, choklad- och hallonsås samt nötkross.', 89.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Classic Sundae')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Creme Brulee', 'Klassisk crème brûlée.', 99.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Creme Brulee')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Crispy BBQ Burger', 'Växtbaserad burgare med BBQ-glaze, pico de gallo, sallad och cheddar.', 209.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Crispy BBQ Burger')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dirty Fries', 'Pommes frites med bacon, jalapeño, pico de gallo och ostsås.', 99.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dirty Fries')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Fire Kick Wings 10 st', 'Kycklingvingar med het chiliglaze och blue cheese-dipp.', 179.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Fire Kick Wings 10 st')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Fire Kick Wings 15 st', 'Kycklingvingar med het chiliglaze och blue cheese-dipp.', 229.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Fire Kick Wings 15 st')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Fire Kick Wings 5 st', 'Kycklingvingar med het chiliglaze och blue cheese-dipp.', 119.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Fire Kick Wings 5 st')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Fish n Chips', 'Friterad fisk med tartarsås, citron, slaw och pommes frites.', 219.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Fish n Chips')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Garlic & Cheese Bread', 'Surdegsbaguette med ost- och vitlökssmör, aioli', 69.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Garlic & Cheese Bread')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Herb Salmon', 'Ugnsbakad lax med chimichurri, grönsaker och persiljerostad potatis.', 319.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Herb Salmon')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Korean Fusion Burger dubbel', 'Dubbel burgare med koreansk BBQ-glaze, picklad gurka, slaw och chilimajonnäs.', 274.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Korean Fusion Burger dubbel')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Korean Fusion Burger enkel', 'Burgare med koreansk BBQ-glaze, picklad gurka, slaw, koriander och chilimajonnäs.', 219.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Korean Fusion Burger enkel')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Loaded Nachos', 'Nachos med pulled chicken, ostsås, mozzarella, cheddar, pico de gallo och guacamole.', 159.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Loaded Nachos')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Mini Rocky Road', 'Minibrownie med marshmallows, pecan- och valnötter samt kolasås.', 39.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Mini Rocky Road')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Nachos', 'Nachos med gräddfil, salsa och guacamole', 99.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Nachos')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Nothing Fishy n Chips', 'Friterade växtbaserade filéer med tartarsås, citron, slaw och pommes.', 219.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Nothing Fishy n Chips')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'O Learys BBQ Ribs', 'Baby back ribs med BBQ-sås, pommes frites, lökringar och coleslaw.', 279.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('O Learys BBQ Ribs')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'O Learys Caesar Salad friterad kyckling', 'Caesarsallad med friterad kyckling, bacon, krutonger, romansallad och parmesan.', 239.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('O Learys Caesar Salad friterad kyckling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'O Learys Caesar Salad grillad kyckling', 'Caesarsallad med grillad kyckling, bacon, krutonger, romansallad och parmesan.', 209.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('O Learys Caesar Salad grillad kyckling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'O Taco biff', 'Tortilla med biff, jalapeñopicklad slaw, gurksalsa och majonnäs.', 119.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('O Taco biff')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'O Taco vannameiräkor', 'Tortilla med räkor, jalapeñopicklad slaw, gurksalsa och majonnäs.', 109.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('O Taco vannameiräkor')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Oumph Tenders 3 st', 'Krispiga växtbaserade tenders.', 99.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Oumph Tenders 3 st')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Oumph Tenders 6 st', 'Krispiga växtbaserade tenders.', 169.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Oumph Tenders 6 st')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Oumph Tenders 9 st', 'Krispiga växtbaserade tenders.', 199.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Oumph Tenders 9 st')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Parmesan & Garlic Wings', 'Friterade kycklingvingar med parmesan- och vitlöksdressing', 119.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Parmesan & Garlic Wings')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Parmesan & Garlic Wings 10 st', 'Kycklingvingar med parmesan- och vitlöksdressing.', 179.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Parmesan & Garlic Wings 10 st')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Parmesan & Garlic Wings 15 st', 'Kycklingvingar med parmesan- och vitlöksdressing.', 229.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Parmesan & Garlic Wings 15 st')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Parmesan & Garlic Wings 5 st', 'Kycklingvingar med parmesan- och vitlöksdressing.', 119.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Parmesan & Garlic Wings 5 st')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pasta Alfredo biff', 'Pasta med grädde, parmesan, biff och pico de gallo.', 249.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pasta Alfredo biff')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pasta Alfredo kyckling', 'Pasta med grädde, parmesan, kyckling och pico de gallo.', 229.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pasta Alfredo kyckling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pasta Alfredo Oumph', 'Pasta med grädde, parmesan, Oumph och pico de gallo.', 219.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pasta Alfredo Oumph')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pasta Alfredo räkor', 'Pasta med grädde, parmesan, räkor och pico de gallo.', 239.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pasta Alfredo räkor')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pecan Cheesecake', 'Vaniljcheesecake med pecannötter, kolasås och hallonsås.', 99.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pecan Cheesecake')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pinsa Chicken BBQ', 'Pinsa med pulled chicken, bacon, karamelliserad lök, jalapeños och ost.', 209.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pinsa Chicken BBQ')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pinsa Verde', 'Pinsa med zucchini, oliver, tomater, sallad, picklad rödlök och ost.', 199.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pinsa Verde')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Quesadillas', 'Tortilla med pulled chicken, pico de gallo, mozzarella och cheddar, guacamole och gräddfil', 159.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Quesadillas')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Quesadillas with Chicken', 'Tortilla med pulled chicken, pico de gallo, ost, guacamole och gräddfil.', 169.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Quesadillas with Chicken')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Quesadillas with Oumph', 'Vegansk tortilla med Oumph, pico de gallo, vegansk ost, salsa och guacamole.', 169.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Quesadillas with Oumph')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Red Hot Wings', 'Kycklingvingar med kryddig dressing', 119.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Red Hot Wings')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Salted Caramel Donut Holes', 'Små donuts med vaniljglass och salt karamellsås.', 49.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Salted Caramel Donut Holes')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Shrimp Salad', 'Sallad med räkor, mango, mynta, gurka och limedressing.', 239.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Shrimp Salad')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sizzling Fajitas biff', 'Fajitakryddad biff med paprika, lök, tortillas, salsa och guacamole.', 319.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sizzling Fajitas biff')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sizzling Fajitas kyckling', 'Fajitakyckling med paprika, lök, tortillas, salsa och guacamole.', 269.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sizzling Fajitas kyckling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sizzling Fajitas Oumph', 'Fajitakryddad Oumph med paprika, lök, tortillas, salsa och guacamole.', 249.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sizzling Fajitas Oumph')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sizzling Fajitas räkor', 'Fajitakryddade räkor med paprika, lök, tortillas, salsa och guacamole.', 269.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sizzling Fajitas räkor')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Southern Chicken Burger', 'Friterad kyckling med BBQ-majonnäs, picklad rödlök, sallad och pickles.', 219.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Southern Chicken Burger')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Swicy Hot Burger dubbel', 'Dubbel burgare med swicy-majonnäs, hot honey, Doritos, pepper jack-ost och jalapeños.', 274.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Swicy Hot Burger dubbel')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Swicy Hot Burger enkel', 'Burgare med swicy-majonnäs, hot honey, Doritos, pepper jack-ost och jalapeños.', 219.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Swicy Hot Burger enkel')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Truffle Fries', 'Pommes med tryffelkrydda, parmesan, persilja och aioli.', 79.00, r.id
FROM restaurants r
WHERE r.name = 'O''Learys Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Truffle Fries')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Blodpudding på ren', 'Rökt sidfläsk, stekt äpple och rårörda lingon.', 239.00, r.id
FROM restaurants r
WHERE r.name = 'Peppar Peppar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Blodpudding på ren')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Blåbärsglass', 'Smulad mandelmassa, rostade mandlar och rårörda blåbär smaksatta med kardemumma.', 119.00, r.id
FROM restaurants r
WHERE r.name = 'Peppar Peppar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Blåbärsglass')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Crème brûlée', 'Klassisk dessert med vaniljkräm och karamelliserat sockertäcke.', 109.00, r.id
FROM restaurants r
WHERE r.name = 'Peppar Peppar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Crème brûlée')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Fjällröding', 'Potatispuré, beurre blanc, broccolini, regnbågsforellrom och dillolja.', 349.00, r.id
FROM restaurants r
WHERE r.name = 'Peppar Peppar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Fjällröding')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Gnudi (veg)', 'Kantareller, brynt smör smaksatt med salvia, svenska gröna ärtor och riven parmesan.', 279.00, r.id
FROM restaurants r
WHERE r.name = 'Peppar Peppar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Gnudi (veg)')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Gravad oxfilé', 'På svensk oxfilé. Serveras med pecorino, svampcrème på färskost samt brödsmulor smaksatta med timjan och vitlök.', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Peppar Peppar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Gravad oxfilé')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Jordärtskockssoppa', 'Kantareller och parmesankrisp.', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Peppar Peppar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Jordärtskockssoppa')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kaffe & avec', 'Två tryfflar, kaffe med 4 cl avec enligt menyn.', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Peppar Peppar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kaffe & avec')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kronhjort', 'Tender strips på kronhjort med potatis- och Västerbottenterrin, skysås, stuvad spetskål och smörstekta kantareller.', 369.00, r.id
FROM restaurants r
WHERE r.name = 'Peppar Peppar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kronhjort')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Morotskaka', 'Färskostcrème samt en blodapelsincrème.', 115.00, r.id
FROM restaurants r
WHERE r.name = 'Peppar Peppar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Morotskaka')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Nattbakad högrev', 'Boeuf bourguignon med potatispuré, rödvinssås, skogschampinjoner, steklök och rökt sidfläsk.', 349.00, r.id
FROM restaurants r
WHERE r.name = 'Peppar Peppar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Nattbakad högrev')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Oxfilé à la Peppar Peppar', 'Potatisgratäng, pepparsås och tomatsallad med sockerärtor.', 469.00, r.id
FROM restaurants r
WHERE r.name = 'Peppar Peppar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Oxfilé à la Peppar Peppar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pankofriterad kammussla', 'Sandefjordsås, regnbågsforellrom, syrad gurka och dillolja', 219.00, r.id
FROM restaurants r
WHERE r.name = 'Peppar Peppar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pankofriterad kammussla')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pankofriterade kammussla', 'Sandefjordsås, regnbågsforellrom, syrad gurka och dillolja.', 219.00, r.id
FROM restaurants r
WHERE r.name = 'Peppar Peppar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pankofriterade kammussla')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Peppars köttbullar', 'Potatispuré, gräddsås, pressgurka och rårörda lingon.', 249.00, r.id
FROM restaurants r
WHERE r.name = 'Peppar Peppar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Peppars köttbullar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Smörrebröd', 'Skagenröra på hembakat danskt rågbröd med ägg, krispsallad, dillolja, citron och pepparrot.', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Peppar Peppar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Smörrebröd')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Två hemgjorda chokladtryfflar', 'Två chokladtryfflar gjorda på restaurangen.', 55.00, r.id
FROM restaurants r
WHERE r.name = 'Peppar Peppar'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Två hemgjorda chokladtryfflar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Bacon & cheese burger', 'Burgare från restaurangens meny: Bacon & cheese burger.', 59.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Bacon & cheese burger')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Baked feta cheese', 'Rätt från restaurangens meny: Baked feta cheese.', 49.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Baked feta cheese')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Cantonese style ribs', 'Rätt från restaurangens meny: Cantonese style ribs.', 65.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Cantonese style ribs')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Cheezy garlic bread', 'Rätt från restaurangens meny: Cheezy garlic bread.', 29.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Cheezy garlic bread')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chicken & waffle', 'Kycklingrätt från restaurangens meny: Chicken & waffle.', 49.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chicken & waffle')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chili ch**se burger', 'Burgare från restaurangens meny: Chili ch**se burger.', 59.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chili ch**se burger')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Creamy gnocchi lasagna', 'Rätt från restaurangens meny: Creamy gnocchi lasagna.', 49.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Creamy gnocchi lasagna')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Crispy chicken', 'Kycklingrätt från restaurangens meny: Crispy chicken.', 59.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Crispy chicken')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Crispy torpedo shrimps', 'Rätt med räkor eller scampi: Crispy torpedo shrimps.', 45.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Crispy torpedo shrimps')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Crunchy ravioli', 'Rätt från restaurangens meny: Crunchy ravioli.', 49.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Crunchy ravioli')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Crème brûlée', 'Klassisk dessert med vaniljkräm och karamelliserat sockertäcke.', 59.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Crème brûlée')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Deep fried dumpling', 'Rätt från restaurangens meny: Deep fried dumpling.', 49.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Deep fried dumpling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Fish & chips', 'Fiskrätt från restaurangens meny: Fish & chips.', 59.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Fish & chips')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Greek salad', 'Sallad från restaurangens meny: Greek salad.', 45.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Greek salad')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grilled chicken skewers', 'Kycklingrätt från restaurangens meny: Grilled chicken skewers.', 49.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grilled chicken skewers')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kids burger', 'Burgare från restaurangens meny: Kids burger.', 45.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kids burger')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Loaded fries', 'Pommes frites i varianten Loaded fries.', 55.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Loaded fries')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Mediterranean fried scampi', 'Rätt med räkor eller scampi: Mediterranean fried scampi.', 65.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Mediterranean fried scampi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Mexican taco', 'Taco från restaurangens meny: Mexican taco.', 55.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Mexican taco')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Nocellara olives', 'Rätt från restaurangens meny: Nocellara olives.', 39.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Nocellara olives')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Oriental edamame', 'Rätt från restaurangens meny: Oriental edamame.', 45.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Oriental edamame')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Passion pavlova', 'Rätt från restaurangens meny: Passion pavlova.', 55.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Passion pavlova')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pinchos plank steak', 'Rätt från restaurangens meny: Pinchos plank steak.', 75.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pinchos plank steak')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pizza margherita', 'Pizza från restaurangens meny: Pizza margherita.', 39.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pizza margherita')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Potato fries', 'Pommes frites i varianten Potato fries.', 39.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Potato fries')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Raspberry sorbet', 'Fryst sorbet med smak av raspberry.', 45.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Raspberry sorbet')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Risotto italiano', 'Rätt från restaurangens meny: Risotto italiano.', 45.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Risotto italiano')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Small pancakes', 'Rätt från restaurangens meny: Small pancakes.', 39.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Small pancakes')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Smashed falafel taco', 'Taco från restaurangens meny: Smashed falafel taco.', 45.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Smashed falafel taco')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Smokey cauliflower', 'Rätt från restaurangens meny: Smokey cauliflower.', 45.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Smokey cauliflower')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Spanish churros', 'Friterat spanskt bakverk, churros.', 45.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Spanish churros')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Steamed pork bao', 'Rätt från restaurangens meny: Steamed pork bao.', 59.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Steamed pork bao')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sunny corn ribs', 'Rätt från restaurangens meny: Sunny corn ribs.', 45.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sunny corn ribs')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sushi-style salmon', 'Laxrätt från restaurangens meny: Sushi-style salmon.', 59.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sushi-style salmon')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Swedish meatballs', 'Rätt från restaurangens meny: Swedish meatballs.', 45.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Swedish meatballs')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tenderloin truffle pasta', 'Rätt från restaurangens meny: Tenderloin truffle pasta.', 69.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tenderloin truffle pasta')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'The kebab pizza', 'Pizza från restaurangens meny: The kebab pizza.', 49.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('The kebab pizza')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'The NYC Reuben', 'Rätt från restaurangens meny: The NYC Reuben.', 59.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('The NYC Reuben')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tokyo fried chicken', 'Kycklingrätt från restaurangens meny: Tokyo fried chicken.', 49.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tokyo fried chicken')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tzatziki', 'Rätt från restaurangens meny: Tzatziki.', 25.00, r.id
FROM restaurants r
WHERE r.name = 'Pinchos Uppsala City'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tzatziki')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Apelsinkyckling', 'Kyckling med apelsin', 188.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Apelsinkyckling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Arton Buddha', 'Blandade skogssvampar', 205.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Arton Buddha')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Bananasplit', 'Bananasplit', 95.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Bananasplit')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Bondens bönost', 'Hemgjord tofu enligt traditionellt recept', 79.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Bondens bönost')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Bärnstensvalnötter', 'Valnötter', 95.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Bärnstensvalnötter')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chao YouYu', 'Wokad bläckfisk med vinäger och chili', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chao YouYu')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chili Kyckling', 'Friterad kyckling med chili och sichuanpeppar', 188.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chili Kyckling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Cocosglass / Mangoglass', 'Kokos- eller mangoglass', 88.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Cocosglass / Mangoglass')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Come Back Fläsk', 'Fläskkött med kinesiska kryddor', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Come Back Fläsk')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Dragens ångkokta dumplings 6 st', 'Ångkokta jiao zi-dumplings enligt traditionellt recept', 109.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Dragens ångkokta dumplings 6 st')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Ekorrfisk', 'Hel benfri gös friterad med sötsur bönsås', 369.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Ekorrfisk')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Fem smakers jordnötter', 'Jordnötter kokade med fem kinesiska örter', 79.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Fem smakers jordnötter')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Fiskdoftande aubergine', 'Aubergine med sötsur stark sås', 195.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Fiskdoftande aubergine')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Fiskdoftande fläskstrimlor', 'Fläskstrimlor med kinesiska kryddor', 188.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Fiskdoftande fläskstrimlor')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Frasig gristarm', 'Frasig gristarm', 210.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Frasig gristarm')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Frasiga gröna bönor', 'Färska gröna bönor', 195.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Frasiga gröna bönor')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Friterad kyckling med ris', 'Friterad kyckling serverad med ris.', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Friterad kyckling med ris')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Friterade bananer med glass', 'Friterade bananer med glass', 75.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Friterade bananer med glass')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Friterade kycklingdumplings', 'Friterade dumplings med kyckling.', 75.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Friterade kycklingdumplings')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Friterade tempuraräkor med ris (10 st)', 'Tempuraräkor', 177.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Friterade tempuraräkor med ris (10 st)')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Friterade vårrullar (6 st)', 'Friterade vårrullar, sex stycken.', 65.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Friterade vårrullar (6 st)')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Gan Shao hel gös', 'Hel gös tillagad i olja', 335.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Gan Shao hel gös')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'General Biff', 'Kokt biff i sojasås och kinesiska kryddor. Serveras kall', 98.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('General Biff')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Genuin Pekinganka', 'Pekinganka i tre rundor med ankfilé, anksoppa och lotusspannkakor', 599.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Genuin Pekinganka')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Gongbao räkor', 'Räkor med jordnötter och lök', 210.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Gongbao räkor')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Grönt på vitt', 'Wokade grönsaker med tofu', 165.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Grönt på vitt')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Gula böngroddar', 'Böngroddar, tofu, sojapasta och gluten', 99.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Gula böngroddar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Guld & Silver ångat bröd i ost', 'Ångat bröd', 99.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Guld & Silver ångat bröd i ost')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Gurka med vitlöksmousse', 'Gurka med krämig vitlöksmousse', 89.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Gurka med vitlöksmousse')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Hemlagad månkaka', 'Kinesisk månkaka', 98.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Hemlagad månkaka')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Hemlagad tofu', 'Tofu enligt traditionellt recept', 185.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Hemlagad tofu')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kokta färska sojabönor', 'Marinerade färska sojabönor', 99.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kokta färska sojabönor')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kokta färska sojabönor gratis', 'Kokta färska sojabönor, högst en per bord', 29.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kokta färska sojabönor gratis')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Krapao biff', 'Thailändskinspirerad biff med kryddig krapaosmak.', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Krapao biff')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kryddad scampi', 'Friterad scampi med het chili', 219.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kryddad scampi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kyckling med cashewnötter', 'Kycklingrätt med cashewnötter.', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kyckling med cashewnötter')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kycklinggryta', 'Röd curry och kokosmjölk', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kycklinggryta')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lejonhuvud', 'Stora kinesiska köttbullar med fläskfärs', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lejonhuvud')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Louhan Zhai', 'Vegetarisk rätt med blandade grönsaker', 179.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Louhan Zhai')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Ma La Cou Kött', 'Kött med chili och sichuanska kryddor', 225.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Ma La Cou Kött')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Mangokräm', 'Mangokräm', 88.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Mangokräm')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Mao Anka', 'Anka enligt sichuansk tradition', 259.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Mao Anka')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Mapo Tofu', 'Tofu med sichuanska kryddor', 185.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Mapo Tofu')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Myror som klättrar i träd', 'Wokade glasnudlar med fläskfärs', 185.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Myror som klättrar i träd')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Oxfilé med champinjoner och bambuskott', 'Oxfilé med champinjoner och bambuskott', 219.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Oxfilé med champinjoner och bambuskott')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Oxfilé med Guoba', 'Oxfilé med krispigt ris', 218.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Oxfilé med Guoba')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Palatsväktarkyckling', 'Kyckling med chili och jordnötter', 188.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Palatsväktarkyckling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Parets biffskivor (mycket stark)', 'Kryddiga biffskivor med tunga, mage och lunga', 99.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Parets biffskivor (mycket stark)')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Revbensspjäll eller fläskfilé med cashewsås', 'Marinerat fläskkött grillat i fruktträdsrökt vedugn med cashewsås', 110.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Revbensspjäll eller fläskfilé med cashewsås')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sandstorms lammstek (benfri)', 'Lammstek med kryddor', 225.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sandstorms lammstek (benfri)')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sandstorms revbensspjäll', 'Grillade revbensspjäll med spiskummin och kryddor', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sandstorms revbensspjäll')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Seafoodgryta Yi Pin', 'Skaldjursgryta', 209.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Seafoodgryta Yi Pin')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Shanghaikål med shiitake-svamp', 'Shanghaikål med shiitake', 195.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Shanghaikål med shiitake-svamp')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sichuan Pickle', 'Friterade inlagda grönsaker med kinesiskt risbrännvin', 89.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sichuan Pickle')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Steknät fläsk med vårlök och bönsås', 'Fläskkött med vårlök och bönsås', 258.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Steknät fläsk med vårlök och bönsås')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Stekt ris', 'Stekt ris med kyckling', 159.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Stekt ris')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Surkåls fiskfilé', 'Fiskfilé med surkål och grönsaker', 248.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Surkåls fiskfilé')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Säsongens kammusslor per 5 st', 'Ångkokta kammusslor med rostad vitlöksmousse', 99.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Säsongens kammusslor per 5 st')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sötsur fläskfilé', 'Fläskfilé i sötsur sås', 188.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sötsur fläskfilé')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tangcu revbensspjäll', 'Revbensspjäll i sötsyrlig sås', 188.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tangcu revbensspjäll')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Taoyuan Trio', 'Traditionell kinesisk förrätt', 109.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Taoyuan Trio')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tofu gryta', 'Tofu i traditionell kinesisk gryta', 189.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tofu gryta')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tofu och grönsakssoppa', 'Soppa med tofu och grönsaker', 158.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tofu och grönsakssoppa')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tre färgers kyckling', 'Wokad kyckling med färsk chili och grönsaker', 188.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tre färgers kyckling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Triad Ice Cream', 'Glass med matcha, mandelskivor och röda bönor', 95.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Triad Ice Cream')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tusenårsägg', 'Marinerade ägg enligt traditionellt recept', 99.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tusenårsägg')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vattenkokt oxfilé', 'Oxfilé i stark sichuansk buljong', 219.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vattenkokt oxfilé')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Västra sjöns biffsoppa', 'Biffsoppa med kinesiska svampar', 199.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Västra sjöns biffsoppa')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Wokade potatisstrimlor med vinäger', 'Wokade potatisstrimlor med vinäger', 128.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Wokade potatisstrimlor med vinäger')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Xiang Su Anka', 'Krispig anka med kryddor', 258.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Xiang Su Anka')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'You Lin Kyckling', 'Kycklingrätt', 188.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang China Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('You Lin Kyckling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Anka', 'Ankbröst, palsternacka, endive och dragonsmörsås', 330.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Anka')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Blåbär & Hibiskusglass', 'Bovete', 65.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Blåbär & Hibiskusglass')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Brödservering', 'Nybakt kavring gjord på öl och bränt socker, DUOs eget syrade smör', 65.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Brödservering')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chips & Dipp', 'Potatischips smaksatta med dill och gräslök, amarillodipp', 60.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chips & Dipp')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Druvor & Brioche', 'Druvglass, brioche, brynt smör och krusbär', 110.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Druvor & Brioche')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Gurka & Smetana', 'Picklad Ulleråker-gurka, smetana, honung och bipollen', 60.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Gurka & Smetana')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Hallon & Lakrits', 'Lakritsglass, halloncoulis, mascarponekräm, hallongelé och rostad lakrits', 120.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Hallon & Lakrits')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Höeldad Tartar', 'Höeldat innanlår, dragon, puffat bovete, rotselleri, färskost och havsgus', 180.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Höeldad Tartar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kammussla', 'Gratinerad kammussla, picklad anchochili, rostad sesam och karamelliserad vitlök', 60.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kammussla')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'King Oyster', 'Misomajonnäs, broccoli och mandelskum, grillad King Oyster och jordärtskocka', 170.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('King Oyster')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kronärtskocka', 'Smörstekta kantareller, färskpotatis, dill, limeblad och curry', 295.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kronärtskocka')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kvällens Chark', '30 g svensk chark', 65.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kvällens Chark')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kvällens Ost', '60 g ost, marmelad och boveteknäcke', 110.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kvällens Ost')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lakrits', 'Lakrits, vit choklad, vaniljglass och karamell', 115.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lakrits')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lax', 'Gingravad lax, smetana, fläderblomma och pepparrot', 160.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lax')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Marconamandlar', 'Smaksatta med rökt paprika, lök och honung', 55.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Marconamandlar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Matjessill', 'Äggulekräm, smetana, saltgurka, stekt kavring och dill', 170.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Matjessill')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Oliver', 'Opastöriserade oliver smaksatta med enbär och rostad citron', 55.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Oliver')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Palt', 'Rökt champinjon, Karljohanskum, lök och kål', 295.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Palt')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pistage & Brynt Smör', 'Pistagekaka, brynt smörglass, lingon och pistagekaramell', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pistage & Brynt Smör')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Päron & Choklad', 'Päronglass, chokladmousse och citronkaka', 115.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Päron & Choklad')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Rapskotlett på ben', 'Sötpotatis, röda vinbär, rödvinssås, brysselkål och tryffel', 370.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Rapskotlett på ben')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Regnbåge', 'Smörstekt regnbåge, velouté, picklad morot, persiljerot och rostade hasselnötter', 370.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Regnbåge')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Rådjurstartar', 'Höstkantareller, lingon, majrova och enbärsmajonnäs', 165.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Rådjurstartar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Råraka', 'Friterad råraka, kryddostskum, hasselnötter och selleri', 155.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Råraka')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Rödräka', 'Halstrad rödräka, hollandaise, rostad majs, granatäpple och korianderkrasse', 175.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Rödräka')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Saffranskrabbelurer', 'Salmbär, vaniljglass och rostad havre', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Saffranskrabbelurer')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Stracciatella', 'Mortadella, pistage, tomat och thaibasilika', 155.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Stracciatella')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Svartrot', 'Friterad svartrot, Västerbottensostkräm, kvitten och hasselnötter', 55.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Svartrot')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Torsk', 'Lökkräm, rödbetor, gurka och vasslesås', 345.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Torsk')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vaniljglass', 'Vaniljglass, hasselnötsganache och olivolja', 60.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vaniljglass')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vildand', 'Semitorkad rödbeta, mesost och sherry, blåbär och Västerbottensost', 375.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vildand')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Älg', 'Älgentrecôte, smörbakad potatis, rödvinssås och tranbär', 360.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang DUO'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Älg')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Ankbröst', 'Morötter, rotselleri och enbärssky', 295.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Ankbröst')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Bakad fjällröding', 'Gulbetor, broccoli, misomajonnäs, picklad fänkål, regnbågsrom och brynt smör.', 335.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Bakad fjällröding')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Bakad röding', 'Rotselleri, broccoli, laxrom och brynt smör', 325.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Bakad röding')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Bakad svartrot', 'Kräm på efterglødost, citroninlagd steklök, kantareller, hasselnötter och dillolja.', 165.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Bakad svartrot')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Bakade gulbetor', 'Tryffelemulsion, hasselnötter, granskott och ost', 165.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Bakade gulbetor')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Bakade äpple', 'Vaniljglass, havresmulor och kondenserad mjölk.', 115.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Bakade äpple')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'En kula glass eller sorbet', 'En kula glass eller sorbet.', 45.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('En kula glass eller sorbet')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Fläskschnitzel', 'Potatis, smörsås och senapslök', 275.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Fläskschnitzel')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Gröna oliver', 'Gröna oliver som tilltugg.', 45.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Gröna oliver')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Handvevad tartar', 'Ryggbiff SRB, karljohansvamp, potatischips, picklade granskott och krasse.', 165.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Handvevad tartar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Handvevad tartar med friterad potatis', 'Ryggbiff SRB, friterad potatis, karljohansvamp, granskott och efterglødost.', 265.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Handvevad tartar med friterad potatis')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Handvevad tartar med potatis', 'Ryggbiff, rödbetor och hårdost', 265.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Handvevad tartar med potatis')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Hällristad ryggbiff SRB', 'Rotsellerikräm, rostad palsternacka, friterad purjolök och vinägersky.', 355.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Hällristad ryggbiff SRB')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Löjrom från Bottenviken', 'Potatis, rödlök, gräddfil och äggskum', 205.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Löjrom från Bottenviken')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Löjrom från Vänern', 'Potatis, rödlöksmarmelad, gräddfil och äggskum.', 205.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Löjrom från Vänern')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Marconamandlar', 'Saltade', 55.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Marconamandlar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Mörk chokladkräm', 'Havtornssorbet och honungskrisp', 115.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Mörk chokladkräm')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Ostar', 'Fikonmarmelad, pilsnerknäcke, Gammelknas och Den Hvite Dame från Arla Unika.', 145.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Ostar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Persiljerötter med ostronskivling', 'Blomkål, mandlar, ost och smörsås', 265.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Persiljerötter med ostronskivling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Rostade jordärtskockor', 'Ostronskivling, picklade tomater, mandlar, Havgus 12 ost och smörsås.', 265.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Rostade jordärtskockor')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Ryggbiff SRB', 'Timjanmajonnäs, potatis och endivsallad', 345.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Ryggbiff SRB')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Saffransglass', 'Havresmulor och salmbär', 115.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Saffransglass')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Saltade Marconamandlar', 'Saltade Marconamandlar.', 55.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Saltade Marconamandlar')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Smörstekt fläskschnitzel', 'Smörsås, friterad potatis, syrad spetskål och Havgus 12 ost.', 275.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Smörstekt fläskschnitzel')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Stekt ankbröst', 'Rostade jordärtskockor, picklade tomater, ostronskivling och smörad sky.', 315.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Stekt ankbröst')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sverres 3-rättersmeny', 'Bakad svartrot med efterglødost, stekt ankbröst med jordärtskockor och bakade äpple med vaniljglass.', 535.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sverres 3-rättersmeny')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sverres potatischips', 'Potatischips som tilltugg.', 45.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sverres potatischips')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sverres trerättersmeny', 'Gulbetor, ankbröst och saffransglass', 525.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sverres trerättersmeny')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vaniljbavaroise', 'Svartvinbärssorbet, mörk chokladganache och rostad vit choklad.', 115.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Sverre'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vaniljbavaroise')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Baklava', 'Grekisk bakelse med lättvispad grädde och färska bär', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Tzatziki'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Baklava')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Burger Ipografi', 'Nötfärsburgare med fetaost, tzatziki och bifftomat, friterad potatis', 225.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Tzatziki'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Burger Ipografi')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chokladtårta', 'Hembakad chokladtårta med hallonsås, grädde och bär', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Tzatziki'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chokladtårta')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Crème Caramelle', 'Grekisk brylépudding med lättvispad grädde och färska bär', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Tzatziki'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Crème Caramelle')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Fileto Rollo Gemisto', 'Fläskfilérullader med fetaoströra, rödvinssås, tzatziki och friterad potatis', 285.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Tzatziki'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Fileto Rollo Gemisto')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Garides Sfoliata', 'Smördegsinbakade vitlöksmarinerade räkor med pilaffris och tzatziki; pinjenötter', 325.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Tzatziki'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Garides Sfoliata')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Gemista', 'Risfylld paprika och tomat med grönsaker och mynta, tzatziki och friterad potatis', 245.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Tzatziki'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Gemista')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Giaourti me Meli', 'Grekisk yoghurt med valnötter, honung och färska bär', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Tzatziki'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Giaourti me Meli')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Husets sorbet', 'Två kulor sorbet; dagens smak', 95.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Tzatziki'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Husets sorbet')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Paidakia', 'Grillade lammracks med tzatziki och friterad potatis', 385.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Tzatziki'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Paidakia')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pikilia', 'Grekisk grilltallrik med lammracks, nötfärsbiff, fläskspett, tzatziki och friterad potatis', 325.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Tzatziki'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pikilia')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vaniljglass', 'Vaniljglass med hallonsås, grädde och färska bär', 110.00, r.id
FROM restaurants r
WHERE r.name = 'Restaurang Tzatziki'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vaniljglass')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT '100 Lagers Lasagne', 'Silkeslen lasagne med kalvragu, rödvin, muskotnöt, mozzarella, béchamelsås och 36 mån lagrad parmesan', 235.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('100 Lagers Lasagne')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Bruschetta alla Romana', 'Grillat vitlöksbröd, tomater, basilika, Prosciutto di San Daniele DOP, extra jungfruolivolja och balsamicoreduktion', 160.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Bruschetta alla Romana')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Bucatini Villa Romana', 'Vitlöksfräst scampi, chili, vitvinssås, pancetta, peperoncino och persilja', 250.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Bucatini Villa Romana')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Burrata e Mortadella', 'San Marzano tomater, mortadella di Bologna, krämig burrata, basilikapistou och rostade pistagenötter', 210.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Burrata e Mortadella')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Burrata Pugliese', 'Burrata från Puglia, rostade pinjenötter, basilikapistou, semitorkade datterini-tomater, extra jungfruolivolja och havssalt', 160.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Burrata Pugliese')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Caesarsallad', 'Kyckling, bacon, parmesan och caesardressing', 235.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Caesarsallad')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Caprino Bianco', 'Getost, rödlök, fikon och hasselnötter', 210.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Caprino Bianco')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Caprino Bianco (veg)', 'Chèvre, fior di latte, lök, fikonhonung, rostade hasselnötter och ruccola', 210.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Caprino Bianco (veg)')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Carbonara (barnmeny)', 'Mafaldine, bacon, parmesansås, muskotnöt, svartpeppar och parmesan', 95.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Carbonara (barnmeny)')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Carbonara alla Svedese', 'Mafaldine, bacon, parmesansås, muskotnöt, svartpeppar och äggula', 190.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Carbonara alla Svedese')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Carpaccio della Casa', 'Rökt och cognacsgravad oxfilé, friterad lök, karamelliserad lökmajonnäs, 36 mån lagrad parmesan och höstkrasse', 185.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Carpaccio della Casa')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Cioccolato e Nocciola', 'Vispad mousse på belgisk choklad, mörk rom, rostade hasselnötter, kataifi och havssalt', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Cioccolato e Nocciola')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Cotoletta alla Moda Nostra', 'Parmesanpanerad kalvschnitzel av kalvytterfilé, marsalasås, ndujasmör, gröna ärtor och pommes frites', 299.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Cotoletta alla Moda Nostra')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Diavola', 'San Marzano tomater, fior di latte, salami ventricina, chili, honungsolja och parmesan', 185.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Diavola')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Filetto al Pepe', 'Oxfilé, fyrpepparsås och friterad potatis', 399.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Filetto al Pepe')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Filetto al Pepe (pepparstek)', 'Grillad oxfilé med pepparsås med fyra sorters peppar och cognac, baconlindade haricots verts och pommes frites', 399.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Filetto al Pepe (pepparstek)')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Formaggio Caprino', 'Vispad getostkräm, brynt salviasmör, chili-honungsolja, hasselnötsjord, friterade salviablad och grillat levainbröd', 160.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Formaggio Caprino')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Frutti ai Mare', 'Bucatini med skaldjur, vitt vin och hummerbuljong', 260.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Frutti ai Mare')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Frutti di Mare', 'Vitlöksfrästa skaldjur, vitt vin, egenkokt hummerbuljong, peperoncino, körsbärstomater och persilja', 260.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Frutti di Mare')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Halibut Alpino', 'Hälleflundra, champagnesmörsås, karamelliserad jordärtskocka, lättpicklad gulbeta med citron och dragon samt duchessepotatis med Västerbottensost', 365.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Halibut Alpino')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lasagne (barnmeny)', 'En liten portion av husets lasagne', 95.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lasagne (barnmeny)')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lunette all Astice', 'Ravioli fylld med hummer och kräftstjärtar, skummad champagnesmörsås, löjrom, hummerolja och krasse', 299.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lunette all Astice')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lunette all’Astice', 'Ravioli med hummer och kräftstjärtar, champagnesmörsås och löjrom', 299.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lunette all’Astice')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Löjrom', 'Smetana, Västerbottensost, löjrom, rödlök, dill, citronolja och havssalt', 299.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Löjrom')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Mafaldine della Casa', 'Mafaldine, oxfilé, svamp, vit tryffelcrème, mascarpone och Parmigiano Reggiano', 260.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Mafaldine della Casa')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Mare in Padella', 'Het skaldjurspanna med scampi och vongole i sky med nduja, vitt vin, vitlök, citron, körsbärstomater, persilja och grillat vitlöksbröd', 185.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Mare in Padella')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Margherita', 'San Marzano-tomater, fior di latte och basilika', 160.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Margherita')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Margherita (veg)', 'San Marzano tomater, fior di latte, oregano, basilika och confiterade småtomater', 160.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Margherita (veg)')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Marängswiss', 'Hemgjord glass på Madagaskarvanilj, krossad maräng, vispad grädde, smörkola och rostade marconamandlar', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Marängswiss')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Mezzaluna in Brodo con Tartufo', 'Mezzelune fyllda med Karljohansvampkräm, Marsalasås med svart tryffel, smörstekt svamp, Parmigiano Reggiano och rostade marconamandlar', 299.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Mezzaluna in Brodo con Tartufo')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Panna Cotta', 'Vaniljpannacotta, apelsin, mandarin och citron i limoncellolag, basilika, kanderat citrusskal och krossade amarettikakor', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Panna Cotta')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pannkakor (barnmeny)', 'Amerikanska pannkakor, sylt, grädde och florsocker', 95.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pannkakor (barnmeny)')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pasta Pomodoro', 'Långkokt tomatsås, confiterad vitlök, körsbärstomater, basilika, extra jungfruolivolja och burrata', 220.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pasta Pomodoro')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Ravioli della Nonna', 'Ravioli fylld med ricotta, chèvre och mascarpone, brynt salviasmör, balsamicoreduktion, rostade hasselnötter, parmesan och friterad salvia', 260.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Ravioli della Nonna')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Risotto Piemontese', 'Risotto på Carnaroliris med svart tryffelcrème, smör, svampbuljong, skogssvamp, portabello och parmesan', 245.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Risotto Piemontese')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Salsiccia', 'Salsiccia, nduja, fänkål och lök i långkokt tomatsås, burrata och basilika', 240.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Salsiccia')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'San Daniele', 'San Marzano-tomatsås, Prosciutto di San Daniele DOP, stracciatella di burrata, ugnsrostade småtomater och ruccola', 245.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('San Daniele')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sorbetto', 'Husets sorbet med prosecco spumante', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sorbetto')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tartufo', 'Chokladpralin', 49.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tartufo')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tiramisu', 'Sockerkaka, espresso, marsalavin, cognac, vaniljmascarpone och kakao', 125.00, r.id
FROM restaurants r
WHERE r.name = 'Ristorante Villa Romana'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tiramisu')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Alitas', 'Sex friterade kycklingvingar med chipotlemajonnäs och persilja', 89.00, r.id
FROM restaurants r
WHERE r.name = 'Taquesitoz'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Alitas')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Loaded fries/nachos', 'Pommes eller nachos med val av birria, krispig kyckling eller halloumi', 139.00, r.id
FROM restaurants r
WHERE r.name = 'Taquesitoz'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Loaded fries/nachos')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Nachitos', 'Nachos med guacamole och salsa', 89.00, r.id
FROM restaurants r
WHERE r.name = 'Taquesitoz'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Nachitos')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pico de gallo', 'Tomat, gul lök, koriander och jalapeño med nachos', 59.00, r.id
FROM restaurants r
WHERE r.name = 'Taquesitoz'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pico de gallo')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Taquesitoz', 'Två majstortillas med färskost, halloumi och kalkon', 79.00, r.id
FROM restaurants r
WHERE r.name = 'Taquesitoz'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Taquesitoz')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT '3 Cheese Jalapeño Spread', 'Gratinerad färskost, vitlök, jalapeños, mozzarella, cheddar och parmesan. Texas toast', 99.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('3 Cheese Jalapeño Spread')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Bacon Wrapped Tenderloin', '180 g baconlindad oxfilé med crispy onion, majskolv och valfri side order', 399.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Bacon Wrapped Tenderloin')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Baked Potato', 'Bakad potatis', 59.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Baked Potato')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'BBQ Beef Ribs', 'Kalvribs med coleslaw, majskolv och pommes eller bakad potatis', 359.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('BBQ Beef Ribs')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'BBQ Ribs', 'Ribs med coleslaw, majskolv och pommes eller bakad potatis', 259.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('BBQ Ribs')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Bearnaise Texas Style', 'Bearnaisesås', 35.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Bearnaise Texas Style')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Belt Buster entrecôte 320 g', '320 g entrecôte med crispy onion, majskolv och valfri side order', 489.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Belt Buster entrecôte 320 g')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Beltbuster entrecôte 320 g', 'Entrecôte med crispy onion, majskolv och valfritt tillbehör', 489.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Beltbuster entrecôte 320 g')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Big Ass entrecôte 420 g', '420 g entrecôte med crispy onion, majskolv och valfri side order', 599.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Big Ass entrecôte 420 g')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Black Pepper Dip', 'Svartpeppardipp', 35.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Black Pepper Dip')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Caesar Salad', 'Romansallad, krutonger, parmesan och Caesardressing. Val av kyckling och bacon eller grillost', 215.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Caesar Salad')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Caesar Salad with Bacon', 'Tillbehör med bacon', 59.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Caesar Salad with Bacon')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Carne Casada Bontaña', 'Nachos med Texas no bean chili, jalapeño cheese sauce, rödlök, gräslök, gräddfil och jalapeños', 285.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Carne Casada Bontaña')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chicken Bontaña', 'Nachos med svarta bönor, jalapeño cheese sauce, grillad kycklingfilé, rödlök, gräslök och jalapeños', 279.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chicken Bontaña')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Chipotle Dip', 'Chipotledipp', 35.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Chipotle Dip')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Cocktail Ribs', 'Smakprov av ribs, serveras med coleslaw', 139.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Cocktail Ribs')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Coleslaw', 'Coleslaw', 35.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Coleslaw')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Crispy Chicken Salad', 'Majs, avokado, bacon, friterad kyckling, chipotledressing och gräslök', 220.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Crispy Chicken Salad')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Fried Onion Strings', 'Friterad lök', 49.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Fried Onion Strings')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Fries', 'Pommes frites', 39.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Fries')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Garlic Butter', 'Vitlökssmör', 35.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Garlic Butter')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Homemade Nachos 2 såser', 'Välj två av salsa, guacamole, jalapeño cheese sauce eller Texas no bean chili', 119.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Homemade Nachos 2 såser')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Homemade Nachos 3 såser', 'Välj tre av salsa, guacamole, jalapeño cheese sauce eller Texas no bean chili', 129.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Homemade Nachos 3 såser')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Homemade Nachos 4 såser', 'Salsa, guacamole, jalapeño cheese sauce och Texas no bean chili', 139.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Homemade Nachos 4 såser')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Jalapeño Cheese Sauce', 'Ostsås med jalapeño', 35.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Jalapeño Cheese Sauce')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Ladies entrecôte 220 g', '220 g entrecôte med crispy onion, majskolv och valfri side order', 349.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Ladies entrecôte 220 g')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Lamb Fillet', '200 g lammytterfilé med crispy onion, majskolv och valfri side order', 399.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Lamb Fillet')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Mac N Cheese', 'Tillbehör', 59.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Mac N Cheese')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'New York Cut Striploin 200 g', '200 g ryggbiff med crispy onion, majskolv och valfri side order', 359.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('New York Cut Striploin 200 g')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'New York Cut Striploin 300 g', '300 g ryggbiff med crispy onion, majskolv och valfri side order', 489.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('New York Cut Striploin 300 g')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'New York Cut Striploin 400 g', '400 g ryggbiff med crispy onion, majskolv och valfri side order', 639.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('New York Cut Striploin 400 g')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Ranch Dip', 'Ranchdipp', 35.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Ranch Dip')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sitting Bull Challenge', '1 kg ryggbiff', 999.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sitting Bull Challenge')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sizzling Chicken Fajitas', 'Grillad kycklingfilé på stekt lök och paprika; salsa, guacamole, gräddfil, svarta bönor och varma tortillas', 309.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sizzling Chicken Fajitas')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sizzling Steak Fajitas', 'Grillad steak på stekt lök och paprika; salsa, guacamole, gräddfil, svarta bönor och varma tortillas', 349.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sizzling Steak Fajitas')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sizzling Vegetarian Fajitas', 'Vegetariskt alternativ på stekt lök och paprika; salsa, guacamole, gräddfil, svarta bönor och varma tortillas', 309.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sizzling Vegetarian Fajitas')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Smoked Chicken Wings halv', 'Rökta kycklingvingar med blekselleri och ranch dip', 99.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Smoked Chicken Wings halv')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Smoked Chicken Wings hel', 'Rökta kycklingvingar med blekselleri och ranch dip', 169.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Smoked Chicken Wings hel')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Steak Bontaña', 'Nachos med svarta bönor, jalapeño cheese sauce, grillad skivad steak, rödlök, gräslök och jalapeños', 329.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Steak Bontaña')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Street Corn Salad', 'Majssallad', 49.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Street Corn Salad')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sweet Potato Fries', 'Sötpotatispommes', 49.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sweet Potato Fries')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'T-Bone Steak', '500 g eller mer ryggbiff och oxfilé med crispy onion, majskolv och valfri side order', 629.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('T-Bone Steak')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tater Tots', 'Tillbehör', 39.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tater Tots')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'The Beautiful Swede Burger', 'Grillost, guacamole, svarta bönor och crispy onion. Smoky red pepper sauce och tater tots eller pommes', 215.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('The Beautiful Swede Burger')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'The Texas Trinity för två', 'Steak, BBQ ribs, smoky BBQ jalapeñokorv, crispy onion, majskolv, coleslaw, Texas style bearnaise och mac n cheese', 645.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('The Texas Trinity för två')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'The Ugly American Burger', 'Signaturpatty, majonnäs, cheddar, karamelliserad lök, bacon, crispy onion och chipotledressing. Coleslaw och tater tots eller pommes', 235.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('The Ugly American Burger')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tomahawk Steak för två', '1 kg tomahawk steak med cowboy butter', 899.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tomahawk Steak för två')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Traditional Texas No Bean Chili', 'Köttgryta på högrev med salsa, guacamole, gräddfil, svarta bönor och vetetortillas', 255.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Traditional Texas No Bean Chili')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Tuna Steak', '200 g grillad cajunkryddad tonfisk, jalapeño pepper dressing och grillad citron', 335.00, r.id
FROM restaurants r
WHERE r.name = 'Texas Longhorn Uppsala'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Tuna Steak')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Ananassorbet', 'Sorbet med ananassmak', 45.00, r.id
FROM restaurants r
WHERE r.name = 'Uppsala Banh Mi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Ananassorbet')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Bánh mì grillad fläskkarré', 'Baguette med grillad fläskkarré, leverpaté, örter och grönsaker', 132.00, r.id
FROM restaurants r
WHERE r.name = 'Uppsala Banh Mi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Bánh mì grillad fläskkarré')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Bánh mì högrevsfärs', 'Baguette med högrevsfärs, nötleverpaté, grönsaker och nötter', 142.00, r.id
FROM restaurants r
WHERE r.name = 'Uppsala Banh Mi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Bánh mì högrevsfärs')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Bánh mì kyckling', 'Baguette med kyckling, leverpaté, grönsaker och nötter', 132.00, r.id
FROM restaurants r
WHERE r.name = 'Uppsala Banh Mi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Bánh mì kyckling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Bánh mì tofu', 'Baguette med tofu, vegetarisk paté, grönsaker och nötter', 132.00, r.id
FROM restaurants r
WHERE r.name = 'Uppsala Banh Mi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Bánh mì tofu')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Friterade vårrullar fläskfärs', 'Friterade vårrullar med fläskfärs, svamp, glasnudlar och grönsaker', 147.00, r.id
FROM restaurants r
WHERE r.name = 'Uppsala Banh Mi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Friterade vårrullar fläskfärs')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kokosglass', 'Glass med kokossmak', 45.00, r.id
FROM restaurants r
WHERE r.name = 'Uppsala Banh Mi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kokosglass')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pho kyckling', 'Vietnamesisk nudelsoppa med kyckling', 142.00, r.id
FROM restaurants r
WHERE r.name = 'Uppsala Banh Mi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pho kyckling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pho rostbiff och köttbulle', 'Vietnamesisk nudelsoppa med rostbiff och köttbulle', 162.00, r.id
FROM restaurants r
WHERE r.name = 'Uppsala Banh Mi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pho rostbiff och köttbulle')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Pho tofu och grönsaker', 'Vietnamesisk nudelsoppa med tofu och grönsaker', 142.00, r.id
FROM restaurants r
WHERE r.name = 'Uppsala Banh Mi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Pho tofu och grönsaker')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Risskål kyckling', 'Kyckling och ris med sallad, fisksås och jordnötter', 147.00, r.id
FROM restaurants r
WHERE r.name = 'Uppsala Banh Mi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Risskål kyckling')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Risskål tofu och svamp', 'Tofu och ris med svamp, grönsaker och sojasås', 157.00, r.id
FROM restaurants r
WHERE r.name = 'Uppsala Banh Mi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Risskål tofu och svamp')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sallad grön papaya och räkor', 'Grön papayasallad med räkor, jordnötter, chili, gurka, koriander och mango', 175.00, r.id
FROM restaurants r
WHERE r.name = 'Uppsala Banh Mi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sallad grön papaya och räkor')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sallad tofu och mango', 'Sallad med tofu, mango, grön papaya, gurka, chili, koriander och jordnötter', 147.00, r.id
FROM restaurants r
WHERE r.name = 'Uppsala Banh Mi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sallad tofu och mango')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vårrullar fläskkarré', 'Vårrullar med fläskkarré, nudlar, bönor och morot', 147.00, r.id
FROM restaurants r
WHERE r.name = 'Uppsala Banh Mi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vårrullar fläskkarré')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Vårrullar tofu', 'Vårrullar med tofu, gröna bönor, morot, nudlar och jordnötter', 147.00, r.id
FROM restaurants r
WHERE r.name = 'Uppsala Banh Mi'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Vårrullar tofu')));


-- Återställda rätter från äldre SQL-versioner
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Edamame bönor utan skal', NULL, 49.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Edamame bönor utan skal')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Extra nigiri bit', NULL, 25.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Extra nigiri bit')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Extra protein', NULL, 49.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Extra protein')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Extra ris', NULL, 35.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Extra ris')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Extra sojasås', NULL, 25.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Extra sojasås')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Kimchi sallad', NULL, 49.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Kimchi sallad')));
INSERT INTO dishes (name, description, price, restaurant_id) SELECT 'Sjögrässallad', NULL, 49.00, r.id
FROM restaurants r
WHERE r.name = 'Negai Restaurang'
  AND r.city = 'Uppsala'
  AND NOT EXISTS (SELECT 1 FROM dishes d
    WHERE d.restaurant_id = r.id
      AND LOWER(TRIM(d.name)) = LOWER(TRIM('Sjögrässallad')));

COMMIT;
