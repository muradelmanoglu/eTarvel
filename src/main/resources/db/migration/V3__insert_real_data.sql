TRUNCATE TABLE bookings, business, tour_offers, monument, cities, countries RESTART IDENTITY CASCADE;

-- 1. ÖLKƏLƏR (İD-ləri sərt şəkildə özümüz veririk)
INSERT INTO countries (id, name, description, dominant_languages) VALUES
                                                                      (1, 'Azərbaycan', 'Odlar Yurdu, zəngin tarix və füsunkar təbiət.', 'Azərbaycan'),
                                                                      (2, 'Türkiyə', 'Mədəniyyətlərin qovuşduğu, bənzərsiz sahillərə malik ölkə.', 'Türk'),
                                                                      (3, 'İtaliya', 'Tarix, incəsənət və mükəmməl mətbəx mərkəzi.', 'İtalyan'),
                                                                      (4, 'Fransa', 'Romantika, moda və incəsənətin vətəni.', 'Fransız'),
                                                                      (5, 'İspaniya', 'Ehtiraslı rəqslər, tarixi abidələr və isti iqlim.', 'İspan');

-- Növbəti əlavələr üçün ID ardıcıllığını bərpa edirik
SELECT setval('countries_id_seq', 5);

-- 2. ŞƏHƏRLƏR (İD-ləri sərt şəkildə özümüz veririk)
INSERT INTO cities (id, country_id, name, description) VALUES
                                                           (1, 1, 'Bakı', 'Küləklər şəhəri, müasir və tarixi arxitekturanın vəhdəti.'),
                                                           (2, 1, 'Gəncə', 'Nizaminin yurdu, qədim mədəniyyət mərkəzi.'),
                                                           (3, 1, 'Şəki', 'Xan sarayı və şirniyyatları ilə məşhur şəhər.'),
                                                           (4, 1, 'Qəbələ', 'Füsunkar təbiəti ilə turizm mərkəzi.'),
                                                           (5, 1, 'Quba', 'Alma bağları və xalçaları ilə tanınan bölgə.'),
                                                           (6, 2, 'İstanbul', 'İki qitəni birləşdirən meqapolis.'),
                                                           (7, 2, 'Antalya', 'Dəniz, qum və günəşin paytaxtı.'),
                                                           (8, 2, 'İzmir', 'Egey dənizinin incisi.'),
                                                           (9, 2, 'Kapadokya', 'Pəri bacaları və hava şarları ilə nağıllar diyarı.'),
                                                           (10, 2, 'Ankara', 'Müasir Türkiyənin siyasi mərkəzi və paytaxtı.'),
                                                           (11, 3, 'Roma', 'Açıq hava muzeyi olan Qədim Şəhər.'),
                                                           (12, 3, 'Venesiya', 'Kanallar və qayıqlar şəhəri.'),
                                                           (13, 3, 'Milan', 'Dünya modasının və dizaynının mərkəzi.'),
                                                           (14, 3, 'Florensiya', 'İntibah dövrünün beşiyi.'),
                                                           (15, 3, 'Neapol', 'Əsl İtalyan pizzası və vulkanik mənzərələr.'),
                                                           (16, 4, 'Paris', 'İşıqlar və romantika şəhəri.'),
                                                           (17, 4, 'Marsel', 'Aralıq dənizi sahilində səs-küylü liman şəhəri.'),
                                                           (18, 4, 'Lion', 'Fransanın qastronomiya paytaxtı.'),
                                                           (19, 4, 'Nitsa', 'Fransız Rivyerasının incisi.'),
                                                           (20, 4, 'Bordo', 'Dünyaca məşhur şərabçılıq mərkəzi.'),
                                                           (21, 5, 'Madrid', 'İspaniyanın canlı paytaxtı və kral sarayları.'),
                                                           (22, 5, 'Barselona', 'Qaudinin memarlıq inciləri və Aralıq dənizi.'),
                                                           (23, 5, 'Valensiya', 'Paelya, incəsənət və elm mərkəzi.'),
                                                           (24, 5, 'Sevilya', 'Flamenko rəqslərinin ana vətəni.'),
                                                           (25, 5, 'Bilbao', 'Müasir incəsənət və Quggenhaym muzeyi.');

-- Növbəti əlavələr üçün ID ardıcıllığını bərpa edirik
SELECT setval('cities_id_seq', 25);

-- 3. MƏKANLAR / HOTELLƏR (Real Koordinatlar və Şəkillərlə)
INSERT INTO business (city_id, name, type, commission_rate, contact_info, is_active, image_url, latitude, longitude) VALUES
                                                                                                                         (1, 'Fairmont Baku Flame Towers', 'HOTEL', 10.00, '+994 12 565 48 48', TRUE, 'https://images.unsplash.com/photo-1541890289-b86df5bafd81', 40.3605, 49.8269),
                                                                                                                         (1, 'Hilton Baku', 'HOTEL', 12.00, '+994 12 464 50 00', TRUE, 'https://images.unsplash.com/photo-1566073771259-6a8506099945', 40.3734, 49.8535),
                                                                                                                         (6, 'Çırağan Palace Kempinski', 'HOTEL', 15.00, '+90 212 326 46 46', TRUE, 'https://images.unsplash.com/photo-1551882547-ff40c0d129df', 41.0428, 29.0207),
                                                                                                                         (11, 'Hotel Artemide Roma', 'HOTEL', 10.00, '+39 06 489911', TRUE, 'https://images.unsplash.com/photo-1578683010236-d716f9a3f461', 41.9015, 12.4960),
                                                                                                                         (16, 'Four Seasons Hotel Paris', 'HOTEL', 20.00, '+33 1 49 52 70 00', TRUE, 'https://images.unsplash.com/photo-1517840901100-8179e982acb7', 48.8688, 2.3005);

-- 4. TURLAR (Real Şəkillərlə)
INSERT INTO tour_offers (title, price, start_date, end_date, description, city_id, image_url, manager_id) VALUES
                                                                                                              ('Qədim Bakı Turu', 50.00, '2026-05-01', '2026-05-03', 'İçərişəhər, Qız Qalası və Şirvanşahlar Sarayı gəzintisi.', 1, 'https://images.unsplash.com/photo-1601581875309-fafbf2d3ed3a', NULL),
                                                                                                              ('İstanbul Boğazı Turu', 120.00, '2026-06-10', '2026-06-15', 'Gəmi ilə boğaz turu, Ayasofya və Topqapı sarayı ziyarəti.', 6, 'https://images.unsplash.com/photo-1522230182583-b78864f1db1f', NULL),
                                                                                                              ('Romantik Paris Gəzintisi', 450.00, '2026-07-05', '2026-07-10', 'Eyfel qülləsi, Luvr muzeyi və Sena çayında qayıqla gəzinti.', 16, 'https://images.unsplash.com/photo-1502602898657-3e91760cbb34', NULL),
                                                                                                              ('Roma İmperiyası İzləri', 300.00, '2026-08-12', '2026-08-18', 'Kolizey, Panteon və Vatikan turu daxildir.', 11, 'https://images.unsplash.com/photo-1552832230-c0197dd311b5', NULL);