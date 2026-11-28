-- CraveIT: example images for restaurants and dishes in Stockholm and Uppsala.
-- Images from Unsplash: https://unsplash.com/
-- Regular Unsplash images are normally covered by the Unsplash License: https://unsplash.com/license
-- The license allows free use, including commercial use, with some limits.
-- Unsplash+ (premium images) are not included.
-- These are example images, not verified photos of the actual restaurants or dishes.
-- The image_url column must exist in restaurants and dishes.
SET NAMES utf8mb4;
START TRANSACTION;

-- ============================================================
-- 1. RESTAURANTS
-- ============================================================

-- Match the restaurant category. CASE selects the first matching image group.
-- ELT and MOD select different images based on the restaurant ID.
-- Use a general restaurant image if no category matches.

UPDATE restaurants
SET image_url = CASE
                    WHEN LOWER(TRIM(COALESCE(category, ''))) REGEXP 'fine dining|steakhouse' THEN ELT(
                            MOD(id, 9) + 1,
                            'https://images.unsplash.com/photo-1773100627019-20a9d4e4c4f7?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1770319675767-9e97855ef639?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1559329007-40df8a9345d8?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1574966739987-65e38db0f7ce?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1550966871-3ed3cdb5ed0c?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1602232037779-30b01ac3c457?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1509710398975-6454dcdf049f?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1643101570532-88c8ecc07c1f?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1552960226-639240203497?q=80&w=600&auto=format&fit=crop'
                                                                                                  )
                    WHEN LOWER(TRIM(COALESCE(category, ''))) REGEXP 'hamburgare' THEN ELT(
                            MOD(id, 2) + 1,
                            'https://images.unsplash.com/photo-1602748828157-6cb2b371e881?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1616420812082-1ff2334daf57?q=80&w=600&auto=format&fit=crop'
                                                                                      )
                    WHEN LOWER(TRIM(COALESCE(category, ''))) REGEXP 'pizza' THEN ELT(
                            MOD(id, 3) + 1,
                            'https://images.unsplash.com/photo-1767713362918-d6db856570ba?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1494346480775-936a9f0d0877?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1542018508502-daaee0fb76c2?q=80&w=600&auto=format&fit=crop'
                                                                                 )
                    WHEN LOWER(TRIM(COALESCE(category, ''))) REGEXP 'ramen' THEN ELT(
                            MOD(id, 3) + 1,
                            'https://images.unsplash.com/photo-1608060146923-7b8ab13e22bb?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1767265581515-afe9ff46ad76?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1778071073381-1a4dc5650727?q=80&w=600&auto=format&fit=crop'
                                                                                 )
                    WHEN LOWER(TRIM(COALESCE(category, ''))) REGEXP 'sushi|japanskt' THEN ELT(
                            MOD(id, 3) + 1,
                            'https://images.unsplash.com/photo-1787462160120-9d018028c245?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1783447036642-90a65ff85a0f?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1502364271109-0a9a75a2a9df?q=80&w=600&auto=format&fit=crop'
                                                                                          )
                    WHEN LOWER(TRIM(COALESCE(category, ''))) REGEXP 'indiskt|bengaliskt' THEN ELT(
                            MOD(id, 3) + 1,
                            'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1537047902294-62a40c20a6ae?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1763626080059-523898c7ffef?q=80&w=600&auto=format&fit=crop'
                                                                                              )
                    WHEN LOWER(TRIM(COALESCE(category, ''))) REGEXP 'kebab|libanesiskt|mellan.stern' THEN ELT(
                            MOD(id, 2) + 1,
                            'https://images.unsplash.com/photo-1609534655988-3f5225c13553?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1771574205963-0c1d84ac7354?q=80&w=600&auto=format&fit=crop'
                                                                                                          )
                    WHEN LOWER(TRIM(COALESCE(category, ''))) REGEXP 'mexikanskt|tacos' THEN ELT(
                            MOD(id, 3) + 1,
                            'https://images.unsplash.com/photo-1771308354374-3d9ad8970483?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1625167171750-419e95f877d8?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1653084019129-1f2303bb5bc0?q=80&w=600&auto=format&fit=crop'
                                                                                            )
                    WHEN LOWER(TRIM(COALESCE(category, ''))) REGEXP 'fisk|skaldjur' THEN ELT(
                            MOD(id, 3) + 1,
                            'https://images.unsplash.com/photo-1581349485608-9469926a8e5e?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1778694276945-a3ee92331709?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1758580815151-254c8aa7ce75?q=80&w=600&auto=format&fit=crop'
                                                                                         )
                    WHEN LOWER(TRIM(COALESCE(category, ''))) REGEXP 'caf.|brunch|frukost|bakverk' THEN ELT(
                            MOD(id, 2) + 1,
                            'https://images.unsplash.com/photo-1542372147193-a7aca54189cd?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1567880905822-56f8e06fe630?q=80&w=600&auto=format&fit=crop'
                                                                                                       )
                    WHEN LOWER(TRIM(COALESCE(category, ''))) REGEXP 'italienskt' THEN ELT(
                            MOD(id, 3) + 1,
                            'https://images.unsplash.com/photo-1618597017017-7ce39f28eb41?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1772645521066-fc021da69250?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1582799003180-7a63b6216d8c?q=80&w=600&auto=format&fit=crop'
                                                                                      )
                    WHEN LOWER(TRIM(COALESCE(category, ''))) REGEXP 'asiatisk|thail.ndskt|vietnamesiskt|kinesiskt|sydostasiatiskt|pok[eé]' THEN ELT(
                            MOD(id, 3) + 1,
                            'https://images.unsplash.com/photo-1587574293340-e0011c4e8ecf?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1659202132574-162a2f147082?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1738115476880-3821794c8539?q=80&w=600&auto=format&fit=crop'
                                                                                                                                                )
                    WHEN LOWER(TRIM(COALESCE(category, ''))) REGEXP 'sallad|h.lsomat|vegetariskt|veganskt' THEN ELT(
                            MOD(id, 2) + 1,
                            'https://images.unsplash.com/photo-1533777857889-4be7c70b33f7?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1681219916726-036039b9b20d?q=80&w=600&auto=format&fit=crop'
                                                                                                                )
                    WHEN LOWER(TRIM(COALESCE(category, ''))) REGEXP 'bistro|franskt' THEN ELT(
                            MOD(id, 1) + 1,
                            'https://images.unsplash.com/photo-1556745750-68295fefafc5?q=80&w=600&auto=format&fit=crop'
                                                                                          )
                    ELSE ELT(MOD(id, 3) + 1, 'https://images.unsplash.com/photo-1552566626-52f8b828add9?q=80&w=600&auto=format&fit=crop', 'https://images.unsplash.com/photo-1578474846511-04ba529f0b88?q=80&w=600&auto=format&fit=crop', 'https://images.unsplash.com/photo-1766832255363-c9f060ade8b0?q=80&w=600&auto=format&fit=crop')
    END
WHERE LOWER(TRIM(city)) IN ('stockholm', 'uppsala');


-- ============================================================
-- 2. DISHES
-- ============================================================

-- Match the dish name and update matching images.
-- Keep existing images if no group matches.
UPDATE dishes
SET image_url = CASE
                    WHEN LOWER(TRIM(COALESCE(name, ''))) REGEXP 'carbonara' THEN ELT(
                            MOD(id, 6) + 1,
                            'https://images.unsplash.com/photo-1693609930472-cf329a4d691b?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1600345968497-bb0c69de64f8?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1649263746184-1caa94023fe9?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1655349201068-df8ff56f8a40?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1588013273468-315fd88ea34c?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1611270629569-8b357cb88da9?q=80&w=600&auto=format&fit=crop'
                                                                                 )
                    WHEN LOWER(TRIM(COALESCE(name, ''))) REGEXP 'pizza|margherita|vesuvio|capricciosa|calzone|quattro formaggi|diavola' THEN ELT(
                            MOD(id, 5) + 1,
                            'https://images.unsplash.com/photo-1579751626657-72bc17010498?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1590947132387-155cc02f3212?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1573821663912-569905455b1c?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1716237389458-be18cf75fafe?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1513104890138-7c749659a591?q=80&w=600&auto=format&fit=crop'
                                                                                                                                             )
                    WHEN LOWER(TRIM(COALESCE(name, ''))) REGEXP 'r.biff|tartare|tartar' THEN ELT(
                            MOD(id, 4) + 1,
                            'https://images.unsplash.com/photo-1623962470284-f6850cb9f528?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1770210627300-d4fa9b75dbb7?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1676664778856-b48a7d87d831?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1661331312661-150b7338aeef?q=80&w=600&auto=format&fit=crop'
                                                                                             )
                    WHEN LOWER(TRIM(COALESCE(name, ''))) REGEXP 'burgare|burger' THEN ELT(
                            MOD(id, 4) + 1,
                            'https://images.unsplash.com/photo-1757834787931-ddd70f3379a5?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1551782450-17144efb9c50?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1460306855393-0410f61241c7?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1561758033-d89a9ad46330?q=80&w=600&auto=format&fit=crop'
                                                                                      )
                    WHEN LOWER(TRIM(COALESCE(name, ''))) REGEXP 'ramen' THEN ELT(
                            MOD(id, 2) + 1,
                            'https://images.unsplash.com/photo-1779453873118-0321c47aa1fd?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1602273660127-a0000560a4c1?q=80&w=600&auto=format&fit=crop'
                                                                             )
                    WHEN LOWER(TRIM(COALESCE(name, ''))) REGEXP 'sushi|nigiri|sashimi|maki|uramaki' THEN ELT(
                            MOD(id, 6) + 1,
                            'https://images.unsplash.com/photo-1553621042-f6e147245754?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1579871494447-9811cf80d66c?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1617196034796-73dfa7b1fd56?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1512132411229-c30391241dd8?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1579584425555-c3ce17fd4351?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1611143669185-af224c5e3252?q=80&w=600&auto=format&fit=crop'
                                                                                                         )
                    WHEN LOWER(TRIM(COALESCE(name, ''))) REGEXP 'taco|burrito|quesadilla|enchilada' THEN ELT(
                            MOD(id, 2) + 1,
                            'https://images.unsplash.com/photo-1599974579688-8dbdd335c77f?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1613514785940-daed07799d9b?q=80&w=600&auto=format&fit=crop'
                                                                                                         )
                    WHEN LOWER(TRIM(COALESCE(name, ''))) REGEXP 'kebab|shawarma|gyros|falafel' THEN ELT(
                            MOD(id, 3) + 1,
                            'https://images.unsplash.com/photo-1530469912745-a215c6b256ea?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1638537125835-82acb38d3531?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1699728088614-7d1d4277414b?q=80&w=600&auto=format&fit=crop'
                                                                                                    )
                    WHEN LOWER(TRIM(COALESCE(name, ''))) REGEXP 'pasta|spaghetti|linguine|tagliatelle|penne|rigatoni|ravioli|lasagn|pappardelle|gnocchi|fettuccine|tartufo' THEN ELT(
                            MOD(id, 6) + 1,
                            'https://images.unsplash.com/photo-1693609930472-cf329a4d691b?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1600345968497-bb0c69de64f8?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1649263746184-1caa94023fe9?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1655349201068-df8ff56f8a40?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1588013273468-315fd88ea34c?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1611270629569-8b357cb88da9?q=80&w=600&auto=format&fit=crop'
                                                                                                                                                                                 )
                    WHEN LOWER(TRIM(COALESCE(name, ''))) REGEXP 'sallad|salad' THEN ELT(
                            MOD(id, 2) + 1,
                            'https://images.unsplash.com/photo-1600335895229-6e75511892c8?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1505253716362-afaea1d3d1af?q=80&w=600&auto=format&fit=crop'
                                                                                    )
                    WHEN LOWER(TRIM(COALESCE(name, ''))) REGEXP 'pannkak|pancake|cr.pe' THEN ELT(
                            MOD(id, 2) + 1,
                            'https://images.unsplash.com/photo-1587314168485-3236d6710814?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1593424718424-cf4d83f3def1?q=80&w=600&auto=format&fit=crop'
                                                                                             )
                    WHEN LOWER(TRIM(COALESCE(name, ''))) REGEXP 'dessert|tiramisu|cheesecake|glass|gelato|brownie|panna cotta|chokladfondant|cr.me br.l' THEN ELT(
                            MOD(id, 3) + 1,
                            'https://images.unsplash.com/photo-1761637604927-e3656dc81383?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1759146233677-292a2f1a2236?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1495147466023-ac5c588e2e94?q=80&w=600&auto=format&fit=crop'
                                                                                                                                                              )
                    WHEN LOWER(TRIM(COALESCE(name, ''))) REGEXP 'tikka|masala|korma|vindaloo|biryani|palak paneer|butter chicken|dal makhani' THEN ELT(
                            MOD(id, 3) + 1,
                            'https://images.unsplash.com/photo-1585937421612-70a008356fbe?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1728910156510-77488f19b152?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1682862279256-b2a9e4f3d22c?q=80&w=600&auto=format&fit=crop'
                                                                                                                                                   )
                    WHEN LOWER(TRIM(COALESCE(name, ''))) REGEXP 'pad thai|pad see|wok|curry|pok.|bowl|tom yum|tom kha|satay|pho|dumpling' THEN ELT(
                            MOD(id, 4) + 1,
                            'https://images.unsplash.com/photo-1788016487976-83c66e2d602c?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1655091273851-7bdc2e578a88?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1679541946014-a47f1ec0dc1a?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1763647818427-326fa8e6699f?q=80&w=600&auto=format&fit=crop'
                                                                                                                                               )
                    WHEN LOWER(TRIM(COALESCE(name, ''))) REGEXP 'r.kor|scampi|hummer|musslor|skaldjur|krabba|shrimp|lobster' THEN ELT(
                            MOD(id, 2) + 1,
                            'https://images.unsplash.com/photo-1785304968643-e73c3ad004d3?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1765100479761-2359e22fbe16?q=80&w=600&auto=format&fit=crop'
                                                                                                                                  )
                    WHEN LOWER(TRIM(COALESCE(name, ''))) REGEXP 'lax|torsk|r.ding|fisk|salmon|tonfisk|seabass|h.lleflundra' THEN ELT(
                            MOD(id, 2) + 1,
                            'https://images.unsplash.com/photo-1467003909585-2f8a72700288?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1668839746861-d66c73802a47?q=80&w=600&auto=format&fit=crop'
                                                                                                                                 )
                    WHEN LOWER(TRIM(COALESCE(name, ''))) REGEXP 'entrec.te|oxfil.|ryggbiff|steak|biff|ribeye|sirloin' THEN ELT(
                            MOD(id, 2) + 1,
                            'https://images.unsplash.com/photo-1615937657715-bc7b4b7962c1?q=80&w=600&auto=format&fit=crop',
                            'https://images.unsplash.com/photo-1761138785048-9dae4abb0a0c?q=80&w=600&auto=format&fit=crop'
                                                                                                                           )
                    ELSE image_url
    END
WHERE restaurant_id IN (
    SELECT id FROM restaurants
    WHERE LOWER(TRIM(city)) IN ('stockholm', 'uppsala')
);

-- Use the restaurant image if the dish still has no image.
UPDATE dishes d
    JOIN restaurants r ON d.restaurant_id = r.id
    SET d.image_url = r.image_url
WHERE (d.image_url IS NULL OR d.image_url = '')
  AND r.image_url IS NOT NULL AND r.image_url <> ''
  AND LOWER(TRIM(r.city)) IN ('stockholm', 'uppsala');

COMMIT;

-- Check how many restaurants and dishes have image links.

SELECT COUNT(*) AS restaurants_with_image FROM restaurants WHERE image_url IS NOT NULL AND image_url <> '';
SELECT COUNT(*) AS dishes_with_image FROM dishes WHERE image_url IS NOT NULL AND image_url <> '';
SELECT COUNT(*) AS dishes_without_image FROM dishes WHERE image_url IS NULL OR image_url = '';
