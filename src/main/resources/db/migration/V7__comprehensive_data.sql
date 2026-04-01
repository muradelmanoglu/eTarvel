-- ============================================================
-- V7: Tam yenidən yüklənmiş məlumat bazası
-- İstifadəçilər saxlanılır, qalan data təmizlənir
-- 10 ölkə, 10 şəhər/ölkə, restoranlar, abidələr əlavə edilir
-- ============================================================

-- 1. Yeni sütunlar (restoran əlaqə məlumatları)
ALTER TABLE business ADD COLUMN IF NOT EXISTS phone       VARCHAR(50);
ALTER TABLE business ADD COLUMN IF NOT EXISTS instagram   VARCHAR(255);
ALTER TABLE business ADD COLUMN IF NOT EXISTS website     VARCHAR(255);
ALTER TABLE business ADD COLUMN IF NOT EXISTS menu        TEXT;

-- 2. Köhnə data təmizlənir (istifadəçilər saxlanılır)
TRUNCATE TABLE bookings                    RESTART IDENTITY CASCADE;
TRUNCATE TABLE tour_offers                 RESTART IDENTITY CASCADE;
TRUNCATE TABLE monument                    RESTART IDENTITY CASCADE;
TRUNCATE TABLE business                    RESTART IDENTITY CASCADE;
TRUNCATE TABLE cities                      RESTART IDENTITY CASCADE;
TRUNCATE TABLE countries                   RESTART IDENTITY CASCADE;

-- ============================================================
-- 3. ÖLKƏLƏR (ID 1-10)
-- ============================================================
INSERT INTO countries (id, name, description, dominant_languages, currency_code, iso_code) VALUES
(1,  'Azərbaycan',
 'Azərbaycan — Xəzər dənizinin qərb sahilində yerləşən, zəngin tarix və mədəniyyətə sahib Cənubi Qafqaz dövlətidir. Qədim İpək Yolu üzərindəki bu ölkə, Atəşgah məbədi və İçərişəhər kimi dünya şöhrətli irslərə malikdir. Zəfəran, xalça toxuculuğu və muğam musiqisi Azərbaycanın milli simvollarıdır. Kür və Araz çayları vadisindəki münbit ovalar kənd təsərrüfatının əsasını təşkil edir.',
 'Azərbaycanca', 'AZN', 'AZ'),
(2,  'Türkiyə',
 'Türkiyə — Asiya ilə Avropanı birləşdirən körpü ölkəsidir. Osmanlı imperiyasının varisi olan bu dövlət, İstanbul, Kapadokya, Efes kimi dünya miqyasında tanınan turizm mərkəzlərinə malikdir. Egey və Aralıq dənizi sahilləri, Anadolunun dağlıq iqlimi, lezzetli mətbəxi ilə hər il milyonlarla turist cəlb edir. Türk hamam mədəniyyəti, bazarlar və tarixi camelər ölkənin simvoludur.',
 'Türkcə', 'TRY', 'TR'),
(3,  'İtaliya',
 'İtaliya — Aralıq dənizindəki yarımada dövləti, dünya sivilizasiyasının beşiyidir. Roma imperiyasının varisi, İntibah dövrünün mərkəzi olan bu ölkə, Kolizey, Vatikan, Venesiya kanalları ilə UNESCO-nun qorunduğu irslərə malikdir. İtalyan mətbəxi — pizza, pasta, riçotto dünya boyunca seviliр. Moda, dizayn və avtomobil sənayesinin paytaxtı Milan isə müasir İtaliyanın simvoludur.',
 'İtalyanca', 'EUR', 'IT'),
(4,  'Fransa',
 'Fransa — Qərbi Avropanın ən böyük ölkəsi, incəsənət, moda və qastronomiyanın dünya mərkəzidir. Paris — Eyfel qülləsi, Luvr muzeyi və Sena çayı ilə dünyanın ən çox ziyarət edilən şəhəridir. Fransız şərabı, pendiri, croissantı dünya mədəniyyətinin bir parçasına çevrilib. Provans kəndləri, Fransız Rivyerası, Alplar — Fransanın coğrafi müxtəlifliyini əks etdirir.',
 'Fransızca', 'EUR', 'FR'),
(5,  'İspaniya',
 'İspaniya — Pireney yarımadasında yerləşən, Aralıq dənizi mədəniyyətinin incisi olan ölkədir. Qaudinın memarlıq şedevri Saqrada Familya, Qranadadakı Alhambra sarayı, flamenco rəqsləri İspaniyanın simvollarıdır. İspaniya mətbəxi — paella, tapas, churros dünya boyunca məşhurdur. Real Madrid, FC Barcelona kimi futbol klubları isə ölkəni sportda da tanıdır.',
 'İspanca', 'EUR', 'ES'),
(6,  'Yaponiya',
 'Yaponiya — Sakit okeanın qərb hissəsindəki ada ölkəsidir. Qədim samuray mədəniyyəti ilə müasir texnologiyanı bir arada yaşadan unikal sivilizasiya mərkəzidir. Fuji dağı, Kioto məbədləri, Tokyo-nun işıqlı gecələri Yaponiyanın simvollarıdır. Sakura mövsümündə çiçəklənən albalı ağacları ölkəni dünya gözəlliyinin zirvəsinə çıxarır. Suşi, ramen, matcha mədəniyyəti bütün dünyanı fəth edib.',
 'Yaponca', 'JPY', 'JP'),
(7,  'Böyük Britaniya',
 'Böyük Britaniya — İngiltərə, Şotlandiya, Uels və Şimali İrlandiyadan ibarət ada padşahlığıdır. Böyük Maqna Karta-nın vətəni, sənaye inqilabının beşiyi, demokratiyanın anası olan bu ölkə, dünya tarixinə dərin iz buraxıb. London — Bukingem sarayı, Tauer körpüsü, Vest-Minstr abbasiyası ilə dünyanın ən zəngin mədəni paytaxtlarından biridir. Şekspirin, Nyutonun, Darvinin yurdu olan Britaniya elmə və incəsənətə böyük töhfə verib.',
 'İngilis', 'GBP', 'GB'),
(8,  'Almaniya',
 'Almaniya — Mərkəzi Avropanın iqtisadi güc mərkəzi, müasir mühəndisliyin vətənidir. Bavariya şatoları, Reyn çayı vadisi, Qara Meşə kimi coğrafi gözəlliklər ilə zəngindir. Berlin — tarixi divar, Brandenburq qapısı, müasir incəsənət səhnəsi ilə Avropanın ən dinamik paytaxtlarından biridir. Oktoberfesr pivə festivalı, Böjr Muzeyləri, Bayx, Bethoven kimi dahilərin vətəni Almaniya.',
 'Almanca', 'EUR', 'DE'),
(9,  'BƏƏ',
 'Birləşmiş Ərəb Əmirlikləri — Farsınqörfəzi sahilindəki federal dövlət, dünyanın ən sürətli inkişaf edən turizm mərkəzidir. Dubai — Burc Xəlifə, Palm adaları, lüks ticarət mərkəzləri ilə gələcəyin şəhəridir. Abu Dabi — Şeyx Zayid Məscidi, Formula 1 pisti, Luvr filialı ilə mədəniyyət mərkəzidir. Səhranın ortasında qurulan bu şəhərlər insan əzminin simvoluna çevrilib.',
 'Ərəbcə', 'AED', 'AE'),
(10, 'Hindistan',
 'Hindistan — Cənubi Asiyanın ən böyük demokratiyası, qədim sivilizasiyaların beşiyidir. Tac Mahal, Varanasinin qat pilləkənləri, Himalay dağları, Kerala tropik ormanları — Hindistanın coğrafi müxtəlifliyinin simvolu. Bollywood filmlər sənayesi, yoga, ayurveda, hinduizm fəlsəfəsi dünyaya Hindistandan yayılıb. Ədliyyəsiz zəngin ədviyyat mətbəxi — kari, naan, biryani dünya mədəniyyətinin bir parçasıdır.',
 'Hindi, İngilis', 'INR', 'IN');

SELECT setval('countries_id_seq', 10);

-- ============================================================
-- 4. ŞƏHƏRLƏR (10 ölkə × 10 şəhər = 100 şəhər)
-- ============================================================

-- Azərbaycan (country_id=1) → ID 1-10
INSERT INTO cities (id, country_id, name, description) VALUES
(1,  1, 'Bakı',       'Azərbaycanın paytaxtı. Xəzər dənizi sahilindəki bu şəhər, qədim İçərişəhər, Alov Qüllələri və müasir bulvar ilə Şərqin ən gözəl şəhərlərindən biridir. Geniş boulevard, dünya mətbəxi restoranları, mədəniyyət mərkəzləri ilə dinamik bir metropoldur.'),
(2,  1, 'Gəncə',      'Azərbaycanın ikinci böyük şəhəri, böyük şair Nizami Gəncəvinin vətəni. Şəhər mərkəzindəki Nizami məqbərəsi, köhnə rus kilsəsi, geniş parkları ilə tanınır. Gəncə çayı vadisindəki bu şəhər, zəngin memarlıq irsinə malikdir.'),
(3,  1, 'Şəki',       'Şimal Azərbaycanın dağlıq rayonunda yerləşən Şəki, Xan Sarayı ilə UNESCO dünya irsinin bir hissəsidir. Şəkinin paxlavası, ipək toxuculuğu və tarixi karvansaralar bu şəhəri unikal edir. Dağ havasının xoş ətri, fındıq bağları şəhərin simasını əks etdirir.'),
(4,  1, 'Qəbələ',     'Azərbaycanın turizm incisi, Böyük Qafqazın ətəyindəki Qəbələ, dağ çayları, şəlalələr və yaylaq turizmi ilə məşhurdur. Nohur gölü, Tufandağ qış-yay kurort kompleksi, zəngin meşələri ilə hər mövsüm turistləri cəlb edir.'),
(5,  1, 'Quba',       'Kuzey Azərbaycanda yerləşən Quba, alma bağları, rəngli xalçaları və qədim qalanın xarabalıqları ilə tanınır. Qırmızı Qəsəbə Qubaya bitişik unikal bir yaşayış yeridir. Xəzər boyu yaşayan tat icması burada yaşayır.'),
(6,  1, 'Sumqayıt',   'Xəzər sahilindəki sənaye şəhəri, eyni zamanda müasir istirahət zonaları ilə tanınır. Son illərdə parklar, ticarət mərkəzləri, sahil bulvarı ilə turistik cəhətdən yeniləşib. Bakıya yaxın olması onu günlük ekskursiya mərkəzinə çevirir.'),
(7,  1, 'Lənkəran',   'Xəzərin cənubunda, İran sərhədinə yaxın yerləşən Lənkəran, subtropik iqlimi, çay plantasiyaları, narhəngif bağları ilə məşhurdur. Lənkəran çayı, Hirkan Milli Parkı, Lerik uzunömürlülər kəndi bu rayonun turizm xəritəsindədir.'),
(8,  1, 'Naxçıvan',   'Azərbaycanın muxtariyyəti, Arazın sahilindəki qədim şəhər. Momine Xatun türbəsi, Əshabi-Kəhf ziyarətgahı, Alıncaqala qalası tarixi-dini turizmin mərkəzidir. Naxçıvan tuz mağaraları müalicəvi turizm üçün məşhurdur.'),
(9,  1, 'Şamaxı',     'Qafqaz Albaniyasının paytaxtı olmuş qədim şəhər. Yeddi günbəz türbəsi, Gülüstan qala xarabalıqları, üzüm bağları Şamaxını xüsusi edir. Dağ havası, şərab zavodu, astrofizika rəsədxanası şəhərin turizm dəyərlərindəndir.'),
(10, 1, 'Mingəçevir', 'Kür çayı üzərindəki böyük Mingəçevir su anbarı ilə məşhur olan şəhər. Azərbaycanın işıq şəhəri adlandırılan Mingəçevir, enerji istehsalının mərkəzidir. Çay kənarındakı istirahət zonaları, balıqçılıq cənnəti olaraq da tanınır.');

-- Türkiyə (country_id=2) → ID 11-20
INSERT INTO cities (id, country_id, name, description) VALUES
(11, 2, 'İstanbul',   'İki qitəni — Avropanı və Asiyanı birləşdirən unikal metropol. Ayasofya, Topqapı Sarayı, Qrand Bazar, Boğaz körpüsü dünya şöhrətli abidələrdir. İstanbul Boğazı üzərindəki səfər, zəngin Osmanlı mətbəxi, canlı bazar həyatı şəhəri unudulmaz edir.'),
(12, 2, 'Ankara',     'Müasir Türkiyənin paytaxtı. Atatürkün məqbərəsi Anıtkabir, Anadolu Sivilizasiyaları Muzeyi, geniş bulvarlar şəhərin əsas cəlbedici yerlərindəndir. Tarixi Ulusa rayonu köhnə Ankara qalanı ilə birlikdə zəngin tarixi atmosfer yaradır.'),
(13, 2, 'İzmir',      'Egey dənizinin incisi, qədim Smirna şəhərinin varisi. Kordon sahil xiyabanı, Kemeraltı çarşısı, əfsanəvi Efes xarabalıqlarına yaxınlığı ilə tanınır. Liberal, kosmopolit atmosferi ilə Türkiyənin ən yaşayışı rahat şəhərlərindən biridir.'),
(14, 2, 'Antalya',    'Dəniz, qum və günəşin paytaxtı. Türkiyənin ən böyük turizm mərkəzi, Aralıq dənizi sahilindəki bu şəhər, qədim Kaleiçi, Düden şəlaləsi, uzanan çimərliklər ilə hər il milyonlarla turist cəlb edir.'),
(15, 2, 'Bursa',      'Osmanlı imperiyasının ilk paytaxtı. Ulu Cami, Kapalı Çarşı, ipəkçilik ənənəsi ilə tarixi zənginliyi qoruyur. Uludağ dağ kurortuna yaxınlığı, döhşətsiz döner kebabı ilə məşhurdur.'),
(16, 2, 'Kapadokya',  'Pəri bacaları — vulkanik tuf süxurlarından yaranan unikal coğrafi formasiyalar. Yeraltı şəhərlər, kilsə mağaraları, hava şarı turları — Kapadokyanı dünyanın ən unikal turizm məkanına çevirir. Göreme Milli Parkı UNESCO dünya irsidir.'),
(17, 2, 'Trabzon',    'Qara dəniz sahilindəki yaşıllıq içindəki şəhər. Sümela Monastırı, Uzungöl dağ gölü, fındıq bağları Trabzonun simvollarıdır. Karadeniz mətbəxi — hamsi balığı, mısır çörəyi şəhərin qastronomiyanı əks etdirir.'),
(18, 2, 'Bodrum',     'Egey dənizinin lüks kurort şəhəri. Dünyanın yeddi möcüzəsindən biri olan Mavzoley xarabalıqları, Bodrum Qalası, ağ evlər şəhəri silueti, gümüş kristal sularda yatxing həyatı şəhəri dünya elitasının sevimlisi edir.'),
(19, 2, 'Konya',      'Mövlanənin şəhəri, Sema ayininin vətəni. Mövlana Türbəsi dünyadan gələn ziyarətçilərin axını ilə islami sivilizasiyannın ruhani mərkəzidir. Konya ovasının zəngin kənd təsərrüfatı, enerji sektoru ilə də tanınır.'),
(20, 2, 'Efes',       'Antik dünyanın ən böyük şəhərlərindən birinin xarabalıqları. Artemida məbədi, Böyük Teatr, Celsus Kitabxanası — bu qədim şəhər hər il milyonlarla tarix həvəskarını cəlb edir. İzmir yaxınlığındakı Efes, Türkiyənin ən önəmli arxeoloji məkanıdır.');

-- İtaliya (country_id=3) → ID 21-30
INSERT INTO cities (id, country_id, name, description) VALUES
(21, 3, 'Roma',        'Əbədi şəhər, dünya tarixinin müqəddəs mərkəzi. Kolizey, Panteon, Vatikan, Trevi çeşməsi, Roma forumu — bu şəhər açıq hava muzeyidir. Bol günəş, aperitivo mədəniyyəti, gözəl pitsa ilə Roma hər ziyarəti unudulmaz edir.'),
(22, 3, 'Venesiya',    'Su üzərindəki sehirli şəhər. 118 adacıqda 400-dən çox körpü ilə bağlı olan Venesiya, gondol gəzintisi, Doj sarayı, Müqəddəs Mark meydanı ilə dünyanın ən romantik şəhəridir. Karnavalı ilə dünyaya məşhurdur.'),
(23, 3, 'Milan',       'Dünya modasının və dizaynının paytaxtı. Leonardo da Vincinin Son Şam tablosu, La Scala opera teatrı, Duomo katedralı şəhərin incəsənət xəzinəsidir. Moda həftəsi, Serie A futbolu, maliyyə mərkəzi olaraq müasir İtaliyanı təmsil edir.'),
(24, 3, 'Florensiya',  'İntibah dövrünün beşiyi. Uffizi Qalereyası, Ponte Vecchio körpüsü, Duomo katedralı, Mikelancelonun David heykəli Florensiyada yaşayır. Toskanın zəncəfilli dağlıq torpaqlarında yetişən şərab üzümləri, zeytun ağacları şəhərə xüsusi atmosfer verir.'),
(25, 3, 'Neapol',      'Napolitanlıların enerji dolu şəhəri. Dünya pizza mədəniyyətinin doğulduğu yer — margherita Neapolda icad olunub. Vezuv vulkanı, Pompei xarabalıqları, Napoli milli arxeologiya muzeyi şəhərin ətrafındadır. Napolitanın şən həyat tərzi italyan ruhunu simvolizə edir.'),
(26, 3, 'Bolonya',     'İtaliyanın qastronomi paytaxtı. Dünyada ən qədim universitetin şəhəri — Bologna Universiteti 1088-ci ildə qurulub. Taqlia telli makaron, mortadella, parmezan pendir bu şəhərdən çıxıb. Qırmızı dam örtüklü qüllələr şəhərin siluetini müəyyən edir.'),
(27, 3, 'Turin',       'Savoy krallığının keçmiş paytaxtı, müasir avtomobil sənayesinin mərkəzi. Fiat şirkətinin məkanı, 2006 qış Olimpiadası şəhəri. Mole Antonelliana qülləsi, Krallıq sarayı, Sindonun saxlandığı kafedral turizm məkanlarındandır.'),
(28, 3, 'Amalfi',      'Aralıq dənizi sahilindəki uçurumlar üstündə qurulmuş nağılvari şəhər. Amalfi Sahili UNESCO dünya irsidir. Limon bağları, turquaz dəniz, rəngarəng evlər, dar küçələr — Amalfi İtaliyanın ən gözəl sahil manzərəsidir.'),
(29, 3, 'Siena',       'Orta əsr Toskanasının qorunmuş incisi. Piazza del Campo meydanında keçirilən Palio at yarışı 800 illik tarixə malikdir. Siena Katedralının mərmərdən naxışlı fasadı, qüllə evlər şəhərə xüsusi estetika verir.'),
(30, 3, 'Piza',        'Dünyaya məşhur Əyri Qüllənin şəhəri. Mucizələr Meydanı — Əyri Qüllə, Katedral, Vəftizxana birlikdə UNESCO irsini təşkil edir. Arno çayı boyunca gəzinti, orta əsr arxitekturası Pizanı bir gün turizm məkanına çevirir.');

-- Fransa (country_id=4) → ID 31-40
INSERT INTO cities (id, country_id, name, description) VALUES
(31, 4, 'Paris',       'İşıqlar şəhəri, romantikanın paytaxtı. Eyfel qülləsi, Luvr muzeyi, Notre-Dame katedrası, Monmartır yüksəkliyi, Sena çayı keçidləri Parisi dünyanın ən ziyarət edilən şəhərinə çevirir. Fransız mətbəxi, yüksək moda, kafeteryaların atmosferi şəhərin ruhunu əks etdirir.'),
(32, 4, 'Marsel',      'Aralıq dənizinin limanı, Fransanın ikinci böyük şəhəri. Bouillabaisse balıq şorbası, Şateau d''If adası, Nötr-Dam de la Qard bazilika, zəngin limanı ilə çoxmillətli kosmopolit şəhərdir. Fransanın ən qədim şəhəri — yunan koloniyası 600 BC-dən bəri burada var.'),
(33, 4, 'Lion',        'Fransanın qastronomi paytaxtı, Avropa siyasi tarixinin ayrılmaz bir parçası. Paul Bocuse kimi dahi aşpazların yurdu, bouchon restoran mədəniyyəti, lyonez ərzaq bazarları şəhərin şöhrətini qoruyur. Roma dövrü qalıqları, orta əsr mahalı Viyö Lion UNESCO irsidir.'),
(34, 4, 'Nitsa',       'Fransız Rivyerasının parlaq incisi. Promenade des Anglais, Matiss Muzeyi, köhnə şəhər Viyö Nis, Ezi dağ kəndi şəhərin romantikasını artırır. Yay festivalları, Aralıq dənizinin mavi suları Nitsanı Avropanın ən populyar istirahət məkanlarından birinə çevirib.'),
(35, 4, 'Bordo',       'Dünya şərab mədəniyyətinin mərkəzi. UNESCO-nun qorunduğu şəhər mərkəzi, Aqvitenin qalası, Bordeaux şərab turları ziyarətçiləri cəlb edir. Qaron çayı sahilindəki 18-ci əsr arxitekturası Bordonun estetik dəyərini artırır.'),
(36, 4, 'Strasburq',   'Avropa Parlamentinin şəhəri, Fransa-Almaniya sərhədindəki kosmopolit məkan. Petite France su dəyirmanı kvartalı, Notre-Dame katedrası, Avropa sarayları şəhəri xüsusi edir. Alsas mətbəxi — choucroute, tarte flambée iki mədəniyyətin qovşağında formalaşıb.'),
(37, 4, 'Lil',         'Şimali Fransanın Flamand ruhlu şəhəri. Böyük Yer meydanı, Lalə festivalı, zəngin Flamand memarlıq irsi şəhərin görünüşünü müəyyən edir. Louvre-Lens məşhur muzeyin filialı burada yerləşir.'),
(38, 4, 'Nant',        'Atlantik sahilindəki dinamik şəhər, Jules Verne-nin doğma yurdu. Maşın adaları — nəhəng mexaniki fil heykəli, yaradıcı sənət məkanları şəhərə futuristik obraz verir. Bretanyanın önündəki keçid nöqtəsi kimi tarixi əhəmiyyəti var.'),
(39, 4, 'Monpelye',    'Cənubi Fransanın gənc universiteti şəhəri. Aralıq dənizinin zəngin bitki örtüyünə yaxın, isti iqlimli bu şəhər hər il minlərlə tələbəni cəlb edir. Faber d''Eqlanten meydanı, Fabre Muzeyi, yeni tram şəbəkəsi şəhərin modern simasını yaradır.'),
(40, 4, 'Reims',       'Fransız taxt varislərinin tac geydiyi şəhər. Reims Katedrası 25 Fransız kralının tacqoyma mərasiminin keçirildiyi UNESCO irsidir. Şampan şərabının kəşf edildiyi bu bölgə, dünyadan gələn şərab həvəskarlarını cəlb edir.');

-- İspaniya (country_id=5) → ID 41-50
INSERT INTO cities (id, country_id, name, description) VALUES
(41, 5, 'Madrid',      'İspaniyanın paytaxtı, Avropanın ürəyindəki canlı metropol. Prado Muzeyi, Thyssen-Bornemisza, Kral Sarayı şəhəri incəsənət mərkəzinə çevirir. Real Madrid futbol klubunun yurdu, tapas bar mədəniyyəti, gecikmişki axşam naharı Madrid həyat ritmini xarakterizə edir.'),
(42, 5, 'Barselona',   'Qaudinin möcüzəvi şəhəri. Saqrada Familya, Parq Güell, La Pedrera, Barseloneta çimərliklərini olan bu şəhər, La Rambla xiyabanı, Qotik kvartal ilə birlikdə dünya turizmin zirvəsindədir. Katalon mədəniyyəti, futbol həvəsi, yaradıcı mətbəx şəhəri unikal edir.'),
(43, 5, 'Valensiya',   'Paellanın doğma şəhəri, incəsənət və elm mərkəzi. Santiago Kalatrava''nın futuristik Arts and Sciences kompleksi, Xunta Mərkəzi Bazarı, köhnə şəhər şəhərin mədəni zənginliyini əks etdirir. Las Fallas festivalı hər il mart ayında milyonları cəlb edir.'),
(44, 5, 'Sevilya',     'Flamenko rəqslərinin ana vətəni, Erkən İslam dövrünün xatirəsi. Xiraldə qülləsi, Reales Alkasarlar sarayı (UNESCO), Kolumbun məqbərəsi şəhərdədir. Tapas mədəniyyəti, apreldə Feria de Abril festivalı, portağal ağacları döşənmiş küçələr şəhərin özəlliyi.'),
(45, 5, 'Bilbao',      'Müasir incəsənətin şəhəri, Bask mədəniyyətinin mərkəzi. Quqgenheym Bilbao Muzeyi Frank Gehry''nin titanium örtüklü şedevri dünyanı heyrətə gətirib. San Sebastiandan gün gəzintisi, basklı pintxos yeməyi, Nerviyon çayı üzərindəki müasir körpülər şəhərin cazibəsini artırır.'),
(46, 5, 'Qranada',     'Alhambra — İspaniyanın ən böyük tarixi abidəsi. Nəsriyyilər sarayının nəzakətli mimi arxitekturası, Generalife bağları, Albaicin morisk kvartalı şəhəri dünya irsinin zirvəsinə qoyub. Sierra Nevada zirvələrinə yaxınlığı qar sportu üçün əla fürsət yaradır.'),
(47, 5, 'Kordova',     'İslam mədəniyyətinin qərbdəki incisinini şəhəri. Kordova Məscidi — Mezquita — xristianlıq katedralı ilə birlikdə UNESCO irsini təşkil edir. Yəhudi məhəlləsi, Çiçəkli xaçyolları, Romalı körpü şəhərin tarixi zənginliyini göstərir.'),
(48, 5, 'Toledo',      'Orta əsrin üç dinin — xristianlıq, islam, yəhudiliyin — bir arada mövcud olduğu şəhər. El Qrekonun şəhəri, qılınc ustalarının emalatxanaları, katedral şəhəri incəsənət muzeyinə çevirir. Taho çayı ilə əhatə olunmuş qaya üzərindəki şəhər panoraması möhtəşəmdir.'),
(49, 5, 'Salamanka',   'İspaniyanın ən qədim universitetinin şəhəri (1134-cü ildən). Plaza Mayor meydanı, iki katedral, müqəddəs köhnə şəhər İspaniyanın incisi hesab olunur. Erasmus tələbə şəhəri, zəngin tələbə həyatı, gecə həyatı şəhəri canlı edir.'),
(50, 5, 'Malaqa',      'Picassonun doğma şəhəri. Costa del Sol-un qapısı, Aralıq dənizinin isti günəşi, uzanan çimərliklər şəhəri turizm mərkəzi edir. Malaqeta qalası, Pikasso Muzeyi, şəhər mərkəzinin daşlı küçələri Malaqanı qısa turların gözəl məqsədinə çevirir.');

-- Yaponiya (country_id=6) → ID 51-60
INSERT INTO cities (id, country_id, name, description) VALUES
(51, 6, 'Tokio',       'Dünyanın ən böyük metropolu, gələcəyin şəhəri. Sibuya keçidi, Tokio Qülləsi, Asakusa məbədi, Akihabara texnologiya məhəlləsi, Şinjuku gecə həyatı şəhəri sonsuz kəşflər üçün dəvət edir. Yapon mətbəxinin paytaxtı, suşi, ramen, tempura üçün cənnət.'),
(52, 6, 'Kioto',       'Min il Yaponiya imperatorlarının paytaxtı, qədim məbəd şəhəri. Fushimi İnari torii qapıları, Kinkakuji qızıl pavilyon, Arashiyama bambuk meşəsi, geyşa məhəlləsi Qion şəhərin simasını yaradır. Sakura mövsümündə Kioto cənnətə çevrilir.'),
(53, 6, 'Osaka',       'Yaponların "mədə paytaxtı", kulinariya cənnəti. Takoyaki, okonomiyaki, kushikatsu — Osaka küçə yeməkləri dünya şöhrəti qazanıb. Dotonbori gecə həyatı, Osaka qalası, Universal Studios Japan şəhəri ziyarətçilər üçün paytaxta bərabər edir.'),
(54, 6, 'Hiroshima',   'Dünya sülhünün simvolu. 1945-ci ildəki atom bombası faciəsindən doğan Sülh Abidəsi Parkı, Sülh Anıt Muzeyi dünya şüurunu oyatmağa davam edir. Miyajima adasındaki dənizdən yüksəlmiş torii qapısı UNESCO dünya irsidir.'),
(55, 6, 'Nara',        'Yaponiyada imperator paytaxtı olmağa başlaması 710-cu ilə gedib çıxır. Tōdai-ji məbədinin 16 metrlik Buda heykəli, sərbəst dolaşan maral sürüləri, Kasuga Taisha ziyarətgahı Naranı unikal edir. Gün turunda Kiotoya yaxın yerləşir.'),
(56, 6, 'Sapporo',     'Hokkaydo adasının paytaxtı, Yaponiyanın qar şəhəri. Qış Olimpiadası 1972-ci ildə burada keçirilib. Sapporo Qar Festivalı hər yanvar-fevralda nəhəng qar heykəllər ilə milyonları cəlb edir. Sapporo pivəsi, zənci mücrülər, xaş yeməyi şəhərin qastronomi simvolu.'),
(57, 6, 'Yokohama',    'Tokioya qonşu liman şəhəri. Yaponiya Çin məhəlləsinin ən böyüyü burada yerləşir. Minato Mirai 21 müasir liman kompleksi, köhnə anbar binaları Akarenga, dəniz qırağı gezintisi şəhərə unikal hava verir.'),
(58, 6, 'Kobe',        'Limon kimi şəhər, ən yaxşı Kobe əti dünyaya buradan gedib. Qərblilərin 19-cu əsrdə yaşadığı Kitano Ijinkan evlər məhəlləsi, Rokko dağı, Arima istilik çimər yeri şəhərin turizm cəhətidir. Hanshin zəlzələsindən sonra yenilənmiş Kobe dirçəliyin simvoluna çevrilib.'),
(59, 6, 'Fukuoka',     'Kore yarımadasına ən yaxın Yaponiya şəhəri, Kyuşu adasının paytaxtı. Ohori parkı, Fukuoka qalası, Qion Yamakasa festivalı, tonkotsu ramen şəhəri Yaponiyada həyat keyfiyyəti baxımından həmişə yüksəkdə dəyərləndirilib.'),
(60, 6, 'Nikko',       'Cənub Tokionun müqəddəs dağ şəhərciyi. Toshogu ziyarətgahı — Tokaqavalar sülalıənin mürəkkəb naxışlı türbəsi — UNESCO dünya irsidir. Kegon şəlaləsi, Çuzenji gölü, ətrafındakı acer meşələri payız turistlərinin buraya axınını artırır.');

-- Böyük Britaniya (country_id=7) → ID 61-70
INSERT INTO cities (id, country_id, name, description) VALUES
(61, 7, 'London',      'Dünya maliyyəsinin, mədəniyyətinin və tarixinin mərkəzi. Buckingham sarayı, Tauer körpüsü, Vest-Minstr abbasiyası, British Muzey, National Gallery — Londonun xəzinələri sonsuz. Temza çayı, köhnə pub mədəniyyəti, müasir Kanary Vorf finans mərkəzi şəhərin zənginliyini əks etdirir.'),
(62, 7, 'Edinburq',    'Şotlandiyanın paytaxtı, orta əsr qalanın şəhəri. Kral Mil xiyabanı, Edinburq Qalası, Holyroodhouse sarayı şəhərin tarixi oxunu təşkil edir. Hər avqustdakı Festival şəhəri dünyanın ən böyük sənət fəaliyyəti məkanına çevirir. Vist mövsümü, skotç viski, bagpipes — Şotlandiya mədəniyyəti.'),
(63, 7, 'Mançester',   'Sənaye inqilabının məkanı, müasir muzikanın şəhəri. Manchester United, Manchester City futbol klubları dünya şöhrəti qazanıb. Ancoats sənaye irsi, Northern Quarter yaradıcı rayon, Hallé Orkestrası şəhərin mədəni cəhətidir. Mançester yağışı artıq əfsanədir.'),
(64, 7, 'Liverpul',    'Beatlzın doğma şəhəri, Mərkəzi Britaniya limanı. Albert Dok, Kavern Club, Beatles Muzeyi şəhəri musiqi turizminin paytaxtına çevirir. Albert Dok riverfront sahili UNESCO dünya irsidir. Liverpool FC futbol klubu ilə dünya futbolu tarixinə daxil olub.'),
(65, 7, 'Bristol',     'Avropanın ən yaradıcı şəhərlərindən biri. Banksy-nin doğma yurdu, köhnə dəniz limanı, Clifton asma körpüsü şəhərin simvolları. Müstəqil mağazalar, rəngarəng qraffiti divarlar, müasir musiqi səhnəsi şəhərə gənc nəfəs verir.'),
(66, 7, 'Bəth',        'Roma hamam mədəniyyətinin yaşayan muzeyı. 2000 il əvvəl romalıların tikdiyi isti su hamamları hələ işlək vəziyyətdədir. Jorj dövrü arxitekturası, Kiral Kresentin şəkli, Jeyns Ostin Muzeyı şəhəri UNESCO dünya irsinə layiq görmüşdür.'),
(67, 7, 'Kembric',     'Dünyanın ən nüfuzlu universitetinin şəhəri. Kembric Universiteti İzaak Nyuton, Çarlz Darvin, Stiven Hokinq kimi dahilərin yurdu olub. Kəm çayında xəsrəngə polo oyunu, qədim kolleji binaları, King''s College şapeli şəhəri tarixlə nəfəs alır.'),
(68, 7, 'Oksford',     'Dünyanın ən qədim universitetinin şəhəri — Oxford 1096-dan bəri mövcuddur. Radklif Kamera, Bodliyan Kitabxanası, Kristian Kilsəsi kolleji (Harri Potterin filmləndiyi yer) şəhərin simvolları. Oks çayında gəzinti, qədim binaların hər qazandan yüksəlmə atmosferi şəhəri unikal edir.'),
(69, 7, 'York',        'Romalı, Vikinq, Norman izlərini qoruyan orta əsr şəhəri. York Minster gotik katedrali, şəhər divarları, Shambles dar küçəsi şəhəri zamana atılmış kapsul kimi hiss etdirir. Yorkshire qorxuları, Halloween festivalları, National Railway Muzeyı şəhəri canlı edir.'),
(70, 7, 'Kardifdə',    'Uelsin paytaxtı, Kardifdə qalası şəhərin ürəyindədir. Millenium Stadion, Teknik Muzey, zəngin Uels tarixi şəhəri cəlbedici edir. Cardiff dastanları, Uels operası, dəniz kənarındakı Karte Docklands məhəlləsi modern Kardifin simvolu.');

-- Almaniya (country_id=8) → ID 71-80
INSERT INTO cities (id, country_id, name, description) VALUES
(71, 8, 'Berlin',      'Almaniya paytaxtı, Avropanın mədəniyyət mərkəzi. Brandenburq Qapısı, Berlin Divarı xatirəsi, Muzey adası (UNESCO), Reichstag binası şəhərin tarixi simvolları. Kreuzberg, Prenslaur Berq yaradıcı məhəllələri, elektronika musiqisi, sanat qalereya səhnəsi Berlin''i gənclərin mekkanına çevirib.'),
(72, 8, 'Münhen',      'Bavariya krallığının köhnə paytaxtı. Oktoberfest, BMW Muzeyı, Marienplatz mərkəz meydanı, Nymphenburg sarayı şəhərin mühüm məkanlarıdır. Alp dağlarına yaxınlığı, bavar pivə mədəniyyəti, FC Bayern futbol kulübü Münheni turistlərin sevimlisinə çevirib.'),
(73, 8, 'Hamburg',     'Almaniyann dəniz qapısı, Şimali Avropanın ikinci böyük limanı. Elbphilharmonie konsert binası, Speicherstadt anbar kompleksi (UNESCO), Reeperbahn əyləncə məhəlləsi şəhərin müxtəlif üzlərini göstərir. Beatlzın 1960-larda ilk konsertlərini verdiyi şəhər.'),
(74, 8, 'Köln',        'Reyn çayının sahilindəki tarixi şəhər. Köln Katedrali — Almaniyanın ən məşhur gotik binası, UNESCO dünya irsidir. Kaosq 4711 Köln suyu, Karnaval festivalı, roman kilsələri şəhəri ziyarəti vacib edir. Reyn boyunca gəzinti, köhnə şəhər bazarları şəhərin ruhu.'),
(75, 8, 'Frankfurt',   'Avropanın maliyyə paytaxtı. Avropa Mərkəzi Bankı, göydələnlər silsiləsi şəhəri Avropanın Manhattan''ına çevirib. Römer tarixi bina kompleksi, Şteydel İncəsənət Enstitüsü, Qote Evinin Muzeyi şəhərin tarixi-mədəni mirası. Beynəlxalq kitab yarmarkası hər oktyabrda keçirilir.'),
(76, 8, 'Drezden',     'Elba Florensiyası, Barokko arxitekturasının Almaniyadakı zirvəsi. Zvinqer saray kompleksi, Semperoper opera binası, Fransız köşkü şəhəri muzeyə çevirir. II Dünya Müharibəsindən sonra yenidən bərpa edilmiş Frauenkirche katedralı sülhün simvolu.'),
(77, 8, 'Heidelberg',  'Romantik Almaniyann şəhəri. Xarabalıq qalası, Nekar çayı üzərindəki körpü, qədim üniversitet (1386-dan) şəhərə öz cəzibəsini verir. Mark Tven bu şəhəri sevib, Goethe isə burada eşqi tapmışdır. İspan basamaqları, köhnə şəhər küçəsi şəhər estetikasının zirvəsidir.'),
(78, 8, 'Nürnberq',    'Orta əsrin ticarət mərkəzi, Hollandalı ustaların şəhəri. Kaiserburq qalanı, Nürnberq tərəfdarlar meydanı, Germanisches Nationalmuseum şəhərin mühüm məkanları. Milad bazarı — Christkindlesmarkt — Avropanın ən məşhur Noel bazarıdır. Lebkuchen — zəncəfilli kəksi şəhərdən bütün Avropaya yayılıb.'),
(79, 8, 'Ştutqart',    'Mercedes-Benz, Porsche şirkətlərinin yurdu. Avtomobildəki Almaniya ruhunun simvolu. Güclü maliyyəvi bazası olan bu şəhərin Mercedes-Benz Muzeyı, Porsche Muzeyı mühəndislik şaheserləri. Veynsberq üzüm bağları, Süababik Milli Parkı şəhərə xoş kənar yaradır.'),
(80, 8, 'Frayburq',    'Qara Meşənin darvazası, Almaniyanın ən günəşli şəhəri. Gotik katedral Münster, Bähle — şəhəri əhatə edən su kanalları, tramvay şəbəkəsi şəhəri ekoloji nümunəyə çevirir. Şvarc Orman kənd evi turları, dağ velosipedi, Titizee gölü turizminin mərkəzidir.');

-- BƏƏ (country_id=9) → ID 81-90
INSERT INTO cities (id, country_id, name, description) VALUES
(81, 9, 'Dubai',       'Dünyanın ən hündür binası Burc Xəlifənin şəhəri, gələcəyin metropolu. Palm Jumeirah süni adası, Dubai Mall alış-veriş mərkəzi, İstiqamət Açıq Dəniz sahəsi (The World), çöl safari turları şəhəri hər il milyonlarca ziyarətçi cəlb edir. Lüks, ixtiraçılıq, gündüz çölün istisinə gecə neonların parıltısı.'),
(82, 9, 'Abu Dabi',    'BƏƏ-nin paytaxtı, neftin paytaxtı, mədəniyyətin yüksələn ulduzı. Şeyx Zayid Böyük Məscidi — dünyanın ən böyük məscidlərindən biri, Louvre Abu Dhabi muzeyi, Yas Marina Formula 1 pisti şəhərin mühüm məkanları. Madina Zayed alış-veriş mərkəzi, Qasr əl-Hosn qalanın xatirəsi.'),
(83, 9, 'Şərca',       'BƏƏ-nin mədəniyyət paytaxtı. Şərca İncəsənət Muzeyi, İslam Sivilizasiyası Muzeyi, Hərtə çarşısı şəhərin mədəni zənginliyini göstərir. 2019-cu ildə Ərəb Mədəniyyətinin paytaxtı seçilmiş Şərca dini turizm üçün də populyardır.'),
(84, 9, 'Acman',       'BƏƏ-nin ən kiçik əmirliyi, amma böyük charm-a malik olan şəhər. Acman Qalası, sahil bazarı, balıqçılıq limanı şəhərə ənənəvi Ərəb körfəz atmosferi verir. Dubai-nin yaxınlığında ucuz qalmaq üçün seçilən şəhər son illərdə turizm infrastrukturunu inkişaf etdirib.'),
(85, 9, 'Ras əl-Xeymə', 'Qədim tarix, müasir istirahət. Dirk Qalası xarabalıqları, Jais dağı (BƏƏ-nin ən hündür nöqtəsi), zip-line turizmi, Mina əl-Ərəb istirahət mərkəzi şəhəri seçkin turizm məkanına çevirir. Zirə sahilindəki çimərliklər, dağ havası fərqliliyi şəhəri populyar edir.'),
(86, 9, 'Fuceyrə',     'BƏƏ-nin Hind okeanına açılan pəncərəsi. Xor Fəkkan şəhəri, mərcan riflərinin dalış turizmi, Fuceyrə qalası, Wadi Wurayah şəlaləsi şəhərə unikal xarakter verir. Dubai-nın kütlə turizminə alternativ olan sakitcə çimərliklər, dağlıq səfər.'),
(87, 9, 'Umm əl-Qeyvəyn', 'Körfəzin ən sakit əmirliyi. Umm əl-Qeyvəyn Qalası, Ərəb Xörəkləri Müsabiqəsi, Dreamland Aqua Park su əyləncə parkı şəhərin simvolları. Mangrove meşəliyindəki kənar gəzintilər ekoturizm üçün mükəmməldir.'),
(88, 9, 'Al Ayn',       'BƏƏ-nin daxilindəki vahat şəhəri, UNESCO dünya irsi. Al Ayn vahatı, Jebel Hafeet dağı, Sultanlıq sarayı, heyvanlar bağı şəhəri ailə turizmi üçün əla edir. Xurma bağları, qədim falaj sulama sistemi şəhərə qədim Ərəb sivilizasiyasının nəfəsini gətirir.'),
(89, 9, 'Xorfakkan',   'Fuceyrənin Xor Fəkkan körfəzindəki subu şəhər. Hind okeanının kristal suları, zəngin mərcan rifləri, Şimali Fuceyrənin gözəl manzərəsi şəhəri snorkel və dalış turizminin paytaxtına çevirir. Ənənəvi balıq bazarı, bərrəsi sahili şəhərin ruhunu verir.'),
(90, 9, 'Dibba',       'Fuceyrənin körfəzin şimalında yerləşən kiçik şəhər. Üç ayrı inzibati hissəsə bölünmüş bu unikal şəhər — Dibba əl-Hosn (Şərca), Dibba əl-Fcih (Fuceyrə), Dibba əl-Beyah (Oman). Dağ qoyunculuğu, dəniz balıqçılığı, dağ iqlimi şəhəri fərqli edir.');

-- Hindistan (country_id=10) → ID 91-100
INSERT INTO cities (id, country_id, name, description) VALUES
(91, 10, 'Dehli',      'Hindistanın paytaxtı, tarixi imperiya şəhəri. Qırmızı Qala, Hindistan Qapısı, Qutb Minar, Humayunun türbəsi, Lotus Məbədi şəhərin müxtəlif tarixi qatlarını əks etdirir. Eski Delhi-nin dar küçələri, ədviyyatlı Çandni Çowk bazarı, Konaught Place müasir rayonu şəhərin zidlərini yaradır.'),
(92, 10, 'Mumbay',     'Hindistanın maliyyə paytaxtı, Bollywood kino sənayesinin mərkəzi. Hind Qapısı (Gateway of India), Çatrapati Şivaci Terminus (UNESCO), Elephanta mağara məbədləri şəhərin simvolları. Marine Drive sahil xiyabanı, Bandra-Worli Deniz Körpüsü, Juhu çimərliklər şəhərə müasir cazibə əlavə edir.'),
(93, 10, 'Kolkata',    'Britaniya Hindistanının keçmiş paytaxtı, Rabindranat Taqorenin şəhəri. Victoria Memorialı, Hovra körpüsü, Kalighat məbədi, Durga Puja festivalı şəhəri Hindistanın mədəniyyət mərkəzinə çevirir. Hustqa çayı, köhnə tram sistemi, məktub küçəsi şəhərin ənənəvi ruhunu qoruyur.'),
(94, 10, 'Çennay',     'Cənub Hindistanın mədəni paytaxtı. Marina Çimərliyı — dünyanın ikinci ən uzun şəhər çimərliyı. Kapaleeswarar məbədi, Fort St. George, Güney Hindistan klassik rəqsi bharatanatyam bu şəhərdə yaşayır. Karnatik musiqi, Tamil ədəbiyyatı, avtomoboil sənayesi şəhərin simvolu.'),
(95, 10, 'Bangalore',  'Hindistanın Silikon Vadisi, texnologiya paytaxtı. IT şirkətlərinin mərkəzi, müasir gənc nəslin şəhəri. Kübban parkı, Lal Bağı botanika bağı, Vidhana Soudha hökumət binası şəhərin yaşıl şəkərini qoruyur. Pub mədəniyyəti, start-up ekosisteması şəhəri canlı edir.'),
(96, 10, 'Hyderabad',  'Nizamların şəhəri, Biryani cənnəti. Çarminar — şəhərin simgəsi olan 400 il əvvəlki dört minarəli qapı. Qolkonda Qalası, Salar Junq Muzeyi, Hussain Sagar gölü şəhərə tarixi əzəmət verir. Hyderabadı biryani yeməyi bütün Hindistanda tanınır.'),
(97, 10, 'Aqra',       'Dünyanın gözəlliyinin simvolu Tac Mahalın şəhəri. Şah Cahanın sevgi hadisəsi — Mumtaz Mahal üçün tikdirdiyi Tac Mahal UNESCO dünya irsidir. Aqra Qalası, Fatehpur Sikri — Böyük Moğol sülaləsinin xatirəsi şəhərə dərin tarixi dəyər verir.'),
(98, 10, 'Ceypur',     'Hindistanın Pembeye Şəhəri, Racputana krallığının mirası. Həva Mahalı (Sarayı), Amber Qalası, Şəhər Sarayı, Jantar Mantar astronomiya məqamı şəhərin simvolları. Hindistanın ən rəngarəng şəhər meydanları, zərgərlik, toxuculuq bazarları şəhəri alış-veriş cənnətinə çevirir.'),
(99, 10, 'Varanasi',   'Dünyanın ən qədim yaşayan şəhəri, hinduizmin ən müqəddəs yeri. Qanq çayı qırağındakı ghat pilləkənlərindəki dini ayinlər, ölülərin yandırıldığı Manikarnika Qhat Hindistanın ruhani qatlarını açır. Sarnath — Budanın ilk xütbəsini verdiyi yer yaxınlıqdadır.'),
(100,10, 'Koçi',       'Kerala eyaləti paytaxtına yaxın liman şəhəri, Ərəb dənizinin sahili. Çin balıqçı torları, Fort Kochi köhnə Portekiz məhəlləsi, Katakali rəqs göstərişləri, Periyar çayı houseboat gecələri şəhəri egzotik turizmin parlayan ulduzu edir. Tropik hava, Malabar ədviyyatları, hint masajı mədəniyyəti.');

SELECT setval('cities_id_seq', 100);

-- ============================================================
-- 5. RESTORANLAR (city_id-lərə görə, sahibsiz - owner NULL)
-- Otel YOX — onu biznes sahibi yaradacaq
-- ============================================================

-- Bakı restoranları (city_id=1)
INSERT INTO business (city_id, name, type, commission_rate, is_active, description, image_url, latitude, longitude, phone, instagram, website, menu) VALUES
(1, 'Qarabağ Mətbəxi', 'RESTAURANT', 0, TRUE,
 'Azərbaycani klassik mətbəxin ən yaxşı nümunəsi. Ev bişirməsi üslubunda hazırlanan plov, dolma, qutab, bozbash şorbaları ilə tanınır. Qarabağ musiqi canlı çalınan axşamlarda şəhərin ən gözəl atmosferlərindən biri.',
 'https://images.unsplash.com/photo-1555396273-367ea4eb4db5', 40.3690, 49.8320,
 '+994 12 498 11 22', '@qarabag_metbexi', 'www.qarabagmetbexi.az',
 '🍲 Piti (Şuşa üsulu) — 12 AZN | 🥘 Qoyun plovü — 18 AZN | 🫓 Əti qutab — 5 AZN | 🥗 Kükü (göyərti kükü) — 8 AZN | 🍖 Lülə kabab — 14 AZN | 🍵 Dəmli çay (çaydanlıqla) — 3 AZN'),
(1, 'Xəzər Balıq Evi', 'RESTAURANT', 0, TRUE,
 'Xəzər dənizinin təzə balıqlarından hazırlanan ekskluziv menyusu ilə şəhərin ən məşhur balıq restoranıdır. Kənar terras Xəzər mənzərəsini təqdim edir. Nərə balığı, kürü meze, balıq şorbası şef restoranın imza yeməkləri.',
 'https://images.unsplash.com/photo-1544551763-46a013bb70d5', 40.3615, 49.8350,
 '+994 12 437 88 00', '@xezerbalig', 'www.xezerbaliqevi.az',
 '🐟 Nərə balığı (100q) — 25 AZN | 🦐 Qızardılmış karides — 20 AZN | 🍜 Balıq şorbası — 10 AZN | 🥗 Kürü meze — 35 AZN | 🐡 Cari balıq filesi — 18 AZN | 🍋 Limonlu Xəzər salamı — 15 AZN'),
(1, 'İçərişəhər Kafesi', 'RESTAURANT', 0, TRUE,
 'Tarixi İçərişəhərin daş divarları içindəki kolorlu kafe. Şərq çayı mədəniyyəti, gülabı reçelləri, müxtəlif növ Azərbaycan şirni ilə tanınır. Alışveriş turları arasında istirahət üçün ideal.',
 'https://images.unsplash.com/photo-1565299507177-b0ac66763828', 40.3662, 49.8312,
 '+994 50 321 44 55', '@icherisheherkafesi', NULL,
 '☕ Dəmli çay — 4 AZN | 🫖 Müxtəlif ot çayları — 5 AZN | 🍰 Paklavalar (porsiya) — 8 AZN | 🍡 Şəkərbura — 3 AZN | 🥐 Qogal — 2 AZN | 🧃 Narınc şirəsi — 4 AZN');

-- Gəncə restoranları (city_id=2)
INSERT INTO business (city_id, name, type, commission_rate, is_active, description, image_url, latitude, longitude, phone, instagram, website, menu) VALUES
(2, 'Nizami Süfrəsi', 'RESTAURANT', 0, TRUE,
 'Gəncənin ən köklü ailəvi restoranı. Nizami bağına baxan terrasda ev yemkləri, kənd pendir lövhəsi, qovurma — Gəncəlinin ruhu bu yeməklərdə yaşayır.',
 'https://images.unsplash.com/photo-1414235077428-338989a2e8c0', 40.6820, 46.3607,
 '+994 22 256 33 11', '@nizamisufresi', 'www.nizamisufresi.com',
 '🥘 Ev plovü (toyuq) — 14 AZN | 🍖 Qovurma — 16 AZN | 🧀 Kənd pendir lövhəsi — 10 AZN | 🫓 Yağlı qutab — 4 AZN | 🍲 Cır toyuq şorbası — 8 AZN | 🍵 Çay dəsti — 5 AZN');

-- İstanbul restoranları (city_id=11)
INSERT INTO business (city_id, name, type, commission_rate, is_active, description, image_url, latitude, longitude, phone, instagram, website, menu) VALUES
(11, 'Boğaz Balık', 'RESTAURANT', 0, TRUE,
 'İstanbul Boğazını seyrederek yemek yiyebileceğiniz eşsiz konumda balık restoranı. Günlük taze Boğaz balıkları, İstanbul mezeleri, rakı sofrası ile tarihi bir deneyim sunar.',
 'https://images.unsplash.com/photo-1414235077428-338989a2e8c0', 41.0430, 29.0060,
 '+90 212 244 18 86', '@bogazbalik_istanbul', 'www.bogazbalik.com.tr',
 '🐟 Lüfer Balığı — 180 TRY | 🦑 Kalamar Tava — 120 TRY | 🥗 Atom Meze — 45 TRY | 🍅 Tarama — 40 TRY | 🫙 Midye Dolma (12 adet) — 80 TRY | 🍋 Limonlu Çipura — 160 TRY'),
(11, 'Sultanahmet Dürümcü', 'RESTAURANT', 0, TRUE,
 'Sultanahmet meydanına yürüyüş mesafesinde, 50 yıllık geleneksel Türk dürüm ve kebap lokantası. Simit çayı geleneksel Türk kahvaltısı ve öğle tatil kebapları için meşhur.',
 'https://images.unsplash.com/photo-1561651823-34feb02250e4', 41.0054, 28.9768,
 '+90 212 520 77 10', '@sultanahmetdurumcu', NULL,
 '🌯 Adana Dürüm — 85 TRY | 🥙 Urfa Kebap — 90 TRY | 🫓 Lahmacun — 40 TRY | 🥗 Piyaz — 35 TRY | 🍵 Türk Çayı — 15 TRY | 🧁 Baklava (2 parça) — 60 TRY');

-- Roma restoranları (city_id=21)
INSERT INTO business (city_id, name, type, commission_rate, is_active, description, image_url, latitude, longitude, phone, instagram, website, menu) VALUES
(21, 'Trattoria da Marco', 'RESTAURANT', 0, TRUE,
 'Pante yakınında aile işletmesi trattoria. 1972den beri gerçek Roma lezzetleri: carbonara, cacio e pepe, supplì. Turistik olmayan otantik atmosfer.',
 'https://images.unsplash.com/photo-1414235077428-338989a2e8c0', 41.8986, 12.4766,
 '+39 06 688 01 660', '@trattoriadamarco_roma', 'www.trattoriadamarco.it',
 '🍝 Spaghetti Carbonara — €14 | 🧀 Cacio e Pepe — €13 | 🍅 Bucatini Amatriciana — €13 | 🍢 Supplì al Telefono — €4 | 🥗 Insalata di Campo — €8 | ☕ Espresso Romano — €1.50'),
(21, 'Pizzeria Baffetto', 'RESTAURANT', 0, TRUE,
 'Roma''nın efsanevi pizza lokantası, 1967 den beri aynı adres. İnce hamurlu, odun fırınında pişirilmiş Roma pizzasının simgesi. Uzun kuyruklar oluşabilir — değer.',
 'https://images.unsplash.com/photo-1565299507177-b0ac66763828', 41.8975, 12.4716,
 '+39 06 686 1617', '@pizzeriabaffetto', NULL,
 '🍕 Margherita — €9 | 🍕 Baffetto Speciale — €12 | 🍕 Funghi e Salsiccia — €11 | 🍕 Quattro Stagioni — €12 | 🥤 Birra alla Spina — €5 | 🍷 Vino della Casa — €4');

-- Paris restoranları (city_id=31)
INSERT INTO business (city_id, name, type, commission_rate, is_active, description, image_url, latitude, longitude, phone, instagram, website, menu) VALUES
(31, 'Bistrot du Marais', 'RESTAURANT', 0, TRUE,
 'Le Marais kültür mahalindeki otantik Fransız bistrosu. Günlük pazar menüsü, Fransız doğal şarapları, kaldırım kenarı masaları ile Paris ruhunu yansıtıyor.',
 'https://images.unsplash.com/photo-1414235077428-338989a2e8c0', 48.8608, 2.3564,
 '+33 1 42 77 03 15', '@bistrotdumarais', 'www.bistrotdumarais.fr',
 '🥐 Croissant beurre — €2.50 | 🧅 Soupe à l''oignon — €9 | 🥩 Steak-frites — €22 | 🐸 Cuisses de grenouille — €18 | 🧀 Plateau de fromages — €14 | 🍷 Verre de Bordeaux — €8'),
(31, 'Crêperie Bretonne', 'RESTAURANT', 0, TRUE,
 'Saint-Germain-des-Prés semtinde otantik Breton galette ve crepe evi. Karabuğday galette ve tatlı krepler, Breton elma şarabı ile tamamlanıyor.',
 'https://images.unsplash.com/photo-1565299507177-b0ac66763828', 48.8534, 2.3340,
 '+33 1 43 26 02 16', '@creperiebretonnesg', NULL,
 '🥞 Galette Complète (jambon, œuf, fromage) — €12 | 🥞 Galette Saumon-Épinards — €14 | 🍫 Crêpe Chocolat-Noisette — €8 | 🍎 Crêpe Pomme-Cannelle — €7 | 🍺 Cidre Breton (bol) — €7 | ☕ Café Noisette — €3');

-- Madrid restoranları (city_id=41)
INSERT INTO business (city_id, name, type, commission_rate, is_active, description, image_url, latitude, longitude, phone, instagram, website, menu) VALUES
(41, 'Casa de las Tapas', 'RESTAURANT', 0, TRUE,
 'La Latina mahalinde, tarihi taş binada geleneksel Madrid tapas bari. Her gün değişen kalem listesi, kaliteli Rioja şarapları ve canlı Flamenko müziği ile.',
 'https://images.unsplash.com/photo-1414235077428-338989a2e8c0', 40.4148, -3.7091,
 '+34 91 364 05 70', '@casadelastapas_madrid', 'www.casadelastapas.es',
 '🥘 Patatas Bravas — €5 | 🦑 Calamares a la Romana — €8 | 🥓 Jamón Ibérico (por ración) — €16 | 🧀 Queso Manchego — €7 | 🍤 Gambas al Ajillo — €12 | 🍷 Copa Rioja — €4'),
(41, 'Mercado de San Miguel', 'RESTAURANT', 0, TRUE,
 'Madrid''in ikonik kapalı pazarı, 1916 tarihli tarihi demir-cam yapısı içinde. Pinxtos, suşi, deniz ürünleri, şarap — yeme-içmenin canlı festivali.',
 'https://images.unsplash.com/photo-1565299507177-b0ac66763828', 40.4153, -3.7089,
 '+34 91 542 49 36', '@mercadosanmiguel', 'www.mercadodesanmiguel.es',
 '🦪 Ostra fresca (1 pieza) — €3.50 | 🍢 Pinxto de Bacalao — €3 | 🥩 Croqueta de Jamón — €2.50 | 🍕 Tosta de Anchoas — €4 | 🍷 Vermut de barril — €4 | 🧃 Gazpacho andaluz — €5');

-- Tokio restoranları (city_id=51)
INSERT INTO business (city_id, name, type, commission_rate, is_active, description, image_url, latitude, longitude, phone, instagram, website, menu) VALUES
(51, 'Sukiyabashi Honten', 'RESTAURANT', 0, TRUE,
 'Ginza''nın kalbinde geleneksel Edo-style suşi. Tezgahta oturup ustanın önünde hazırladığı omakase suşi ile Tokyo''nun ruhunu yaşayın. Reservasyon önerilir.',
 'https://images.unsplash.com/photo-1579871494447-9811cf80d66c', 35.6694, 139.7639,
 '+81 3 3571 9700', '@sukiyabashihonten', 'www.sukiyabashi.co.jp',
 '🍣 Omakase Set (12 parça) — ¥8,000 | 🍣 Nigiri Uni — ¥800 | 🍣 Otoro Nigiri — ¥1,200 | 🍱 Chirashi Don — ¥3,500 | 🍵 Agari (çay) — ücretsiz | 🍶 Junmai Sake (1 kade) — ¥900'),
(51, 'Ichiran Ramen Shibuya', 'RESTAURANT', 0, TRUE,
 'Her müşteriye özel bölmede kişiselleştirilmiş tonkotsu ramen deneyimi. Bireysel kabinler, özel sos ayarı, tam konsantrasyon — Japon ramen felsefesinin özü.',
 'https://images.unsplash.com/photo-1569718212165-3a8278d5f624', 35.6591, 139.7022,
 '+81 3 3463 3667', '@ichiranramen_official', 'www.ichiran.com',
 '🍜 Tonkotsu Ramen — ¥890 | 🍜 + Kaedama (ekstra erişte) — ¥130 | 🥚 Ajitsuke Tamago — ¥130 | 🥓 Yakibuta Topping — ¥200 | 🍱 Gyoza Set — ¥390 | 🥤 Oolong Çayı — ¥200');

-- London restoranları (city_id=61)
INSERT INTO business (city_id, name, type, commission_rate, is_active, description, image_url, latitude, longitude, phone, instagram, website, menu) VALUES
(61, 'The Ivy Chelsea Garden', 'RESTAURANT', 0, TRUE,
 'Chelsea''nin butik yemek bahçesi. Taze mevsim menüsü, İngiliz klasikleri ve güzel bahçe ortamı ile Londra''nın sevilen buluşma noktası. Sunday Roast efsanevidir.',
 'https://images.unsplash.com/photo-1414235077428-338989a2e8c0', 51.4878, -0.1649,
 '+44 20 3301 0300', '@theivychelsea', 'www.theivychelseagarden.com',
 '🥩 Sunday Roast (Beef) — £28 | 🐟 Pan-Fried Sea Bass — £26 | 🥗 Truffle Arancini — £12 | 🍮 Sticky Toffee Pudding — £9 | ☕ English Breakfast Tea — £4 | 🍸 Pimm''s Cup — £12'),
(61, 'Dishoom Covent Garden', 'RESTAURANT', 0, TRUE,
 'Bombay''in 1960''lar irani kafelerinden ilham alınan Dishoom, Londra''nın en sevilen Hint restoranı. Keema per eedu, black dal, Bombay brunch — İngiliz-Hint mutfağının zirvesi.',
 'https://images.unsplash.com/photo-1565299507177-b0ac66763828', 51.5117, -0.1220,
 '+44 20 7420 9320', '@dishoom', 'www.dishoom.com',
 '🥚 Keema per Eedu — £11.90 | 🫛 House Black Dal — £9.90 | 🫓 Cheese Naan — £5.50 | 🍗 Chicken Ruby — £14.90 | 🥭 Mango Lassi — £4.50 | ☕ Masala Chai — £3.80');

-- Berlin restoranları (city_id=71)
INSERT INTO business (city_id, name, type, commission_rate, is_active, description, image_url, latitude, longitude, phone, instagram, website, menu) VALUES
(71, 'Zur letzten Instanz', 'RESTAURANT', 0, TRUE,
 'Berlin''in en eski restoranı (1621). Prenzlauer Berg''de tarihi bina içinde otantik Alman mutfağı. Eisbein, Schnitzel, sauerkraut ve Berliner Weisse bira ile köklü deneyim.',
 'https://images.unsplash.com/photo-1414235077428-338989a2e8c0', 52.5162, 13.4122,
 '+49 30 242 5528', '@zurletzteninstanz', 'www.zurletzteninstanz.de',
 '🦵 Eisbein mit Sauerkraut — €18.50 | 🍖 Berliner Schnitzel — €15 | 🌭 Currywurst mit Pommes — €8.50 | 🥗 Berliner Linseneintopf — €9 | 🍺 Berliner Weisse (rot) — €4.50 | 🧁 Berliner Pfannkuchen — €3.50'),
(71, 'Mustafa''s Gemüse Kebap', 'RESTAURANT', 0, TRUE,
 'Kreuzberg''in efsanevi sokak döner standı. 2 saat kuyruk normal — taze sebzeli, sarı biber soslu, halloumi peynirli bu döneri tatmayanlar Berlin''i görmedik sayılır.',
 'https://images.unsplash.com/photo-1561651823-34feb02250e4', 52.4983, 13.3884,
 '+49 171 388 2541', '@mustafasgemuse', NULL,
 '🌯 Gemüse Döner (normal) — €7 | 🌯 Gemüse Döner (büyük) — €9 | 🌯 Tavuk Döner — €7.50 | 🥤 Ayran — €2 | 🧃 Meyveli Su — €2 | 🌯 Lavaş Ekmekli Özel — €8');

-- Dubai restoranları (city_id=81)
INSERT INTO business (city_id, name, type, commission_rate, is_active, description, image_url, latitude, longitude, phone, instagram, website, menu) VALUES
(81, 'Pierchic', 'RESTAURANT', 0, TRUE,
 'Umm Suqeim sahilinden denize uzanan iskelede, Burc el-Arab manzarasında deniz mahsulleri restoranı. Dubai''nin en romantik yemek deneyimlerinden biri.',
 'https://images.unsplash.com/photo-1544551763-46a013bb70d5', 25.1322, 55.1854,
 '+971 4 432 3232', '@pierchic_dubai', 'www.pierchic.com',
 '🦞 Grilled Lobster — AED 380 | 🐟 Pan Seared Hammour — AED 195 | 🦐 Tiger Prawns — AED 165 | 🥗 Burrata Caprese — AED 85 | 🍷 House White Wine — AED 75 | ☕ Arabic Coffee with Dates — AED 35'),
(81, 'Al Ustad Special Kabab', 'RESTAURANT', 0, TRUE,
 'Deira''nın geleneksel mahalleside 40 yıllık tarihi ile Dubai''nin en otantik İranlı-Arap kebap evi. Yerli halkın favorisi, abartısız lezzetin adresi.',
 'https://images.unsplash.com/photo-1561651823-34feb02250e4', 25.2697, 55.3094,
 '+971 4 225 0504', '@alustad_kabab', NULL,
 '🍖 Mixed Grill Platter — AED 85 | 🥩 Joojeh Kabab — AED 55 | 🥩 Koobideh Kabab — AED 45 | 🫓 Barbari Bread — AED 5 | 🥗 Shirazi Salad — AED 20 | 🧃 Doogh (Persian Yogurt Drink) — AED 12');

-- Dehli restoranları (city_id=91)
INSERT INTO business (city_id, name, type, commission_rate, is_active, description, image_url, latitude, longitude, phone, instagram, website, menu) VALUES
(91, 'Bukhara ITC Maurya', 'RESTAURANT', 0, TRUE,
 'Dünya''nın en iyi restoranları listesinde sürekli yer alan efsanevi Kuzey Hindistan restoranı. Dal Bukhara — 30 saat pişirilmiş mercimek, tandır eti — yemek sanatının zirvesi.',
 'https://images.unsplash.com/photo-1414235077428-338989a2e8c0', 28.5985, 77.1710,
 '+91 11 2611 2233', '@bukharaofficial', 'www.itchotels.com/bukhara',
 '🍲 Dal Bukhara — ₹850 | 🥩 Sikandari Raan (lamb leg) — ₹3,200 | 🍗 Murgh Malai Tikka — ₹1,100 | 🫓 Tandoori Roti — ₹120 | 🥗 Kachumber Salad — ₹380 | 🧃 Fresh Lime Soda — ₹280'),
(91, 'Karim''s Old Delhi', 'RESTAURANT', 0, TRUE,
 'Jama Masjid yanında 1913''ten beri aynı ailesi tarafından işletilen Mughal mutfağı mirası. Nihari, korma, biryani — tarihin en eski lezzet sürekliliğini yaşatan yer.',
 'https://images.unsplash.com/photo-1565299507177-b0ac66763828', 28.6507, 77.2332,
 '+91 11 2326 4981', '@karimsolddelhi', 'www.karimsofindia.com',
 '🍲 Mutton Nihari — ₹280 | 🍗 Chicken Jahangiri — ₹320 | 🍚 Mutton Biryani — ₹350 | 🫓 Roomali Roti — ₹40 | 🥘 Mutton Korma — ₹310 | 🧃 Shahi Tukda (dessert) — ₹120');

-- ============================================================
-- 6. ABİDƏLƏR / TARİXİ MƏKANLAR
-- ============================================================

-- Azərbaycan abidələri
INSERT INTO monument (name, history, type, city_id, image_url, latitude, longitude) VALUES
('Qız Qalası',
 'Bakının simvolu, UNESCO dünya irsi. XII əsrə aid olan bu silindr şəkilli qüllə İçərişəhərdədir. Nə məqsədlə tikildiyi hələ müzakirə mövzusudur — müdafiə qüllə, atəşgah, astronomiya məkanı kimi müxtəlif fərziyyələr var. 29.5 metr hündürlüyündəki bu qüllə Bakı şəhərinin hər yerindən görünür.',
 'TOWER', 1, 'https://images.unsplash.com/photo-1601581875309-fafbf2d3ed3a', 40.3663, 49.8353),
('Şirvanşahlar Sarayı',
 'XV əsrdə tikilmiş Şirvanşah dövlətinin saray kompleksi. UNESCO dünya irsi olan bu kompleks saray, türbə, hamam, məscid, divan-xanadan ibarətdir. İçərişəhərin içindədir. Şirvanşahların son dövrünü anladan bu memarlıq incisi dövrdən-dövrə bərpa edilib.',
 'PALACE', 1, 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64', 40.3669, 49.8330),
('Atəşgah Məbədi',
 'Abşeron yarımadasındakı Suraxanı kəndindəki zərdüşt atəş məbədi. XVIII əsrdə Hind tacirlər tərəfindən tikilmiş, yer altından çıxan təbii qazın alovlandığı müqəddəs yer. İndi muzey kimi qorunur, ziyaretçileri dini-tarixi cəhətdən maraqlandırır.',
 'TEMPLE', 1, 'https://images.unsplash.com/photo-1567439498497-ab8f8c3c6b44', 40.4094, 50.0003),
('Şəki Xan Sarayı',
 'XVIII əsrdə Şəki xanlarının yazlıq iqamətgahı. Heç dırnaqlı boya işlədilmədən şüşəbənd pəncərələri, divar rəsmləri, şəbəkə işi ilə dekorativ sənətin şedevridir. UNESCO dünya irsinə daxildir. Hər kvadrat sm divar boyalı freskalarla bəzənib.',
 'PALACE', 3, 'https://images.unsplash.com/photo-1578662996442-48f60103fc96', 41.1945, 47.1705),
('Momine Xatun Türbəsi',
 'Naxçıvanda Əcəmi Naxçıvani tərəfindən 1186-cı ildə tikilmiş on iki tərəfli türbə. Azərbaycan memarlığının şah əsəri, UNESCO potensial irsi. 25 metr hündürlükdəki türbənin kərpic naxışları dünya memarlıq tarixinin nadir nümunəsidir.',
 'MAUSOLEUM', 8, 'https://images.unsplash.com/photo-1601581875309-fafbf2d3ed3a', 39.2094, 45.4121);

-- Türkiyə abidələri
INSERT INTO monument (name, history, type, city_id, image_url, latitude, longitude) VALUES
('Ayasofya',
 '537-ci ildən bəri ayaqda duran Bizans dövrünün möhtəşəm kilsəsi, sonra osmanlı məscidi, sovet dövründə muzey, indi yenidən məscid. 1500 il boyunca insan əzm, sənətkarlıq, siyasətin simvolu. 55 metrin üzərindəki qubbəsi dövrünün mühəndis şedevridir. UNESCO dünya irsidir.',
 'MOSQUE', 11, 'https://images.unsplash.com/photo-1524231757912-21f4fe3a7200', 41.0086, 28.9802),
('Topqapı Sarayı',
 'Osmanlı imperatorluğunun 400 il boyunca əsas sarayı. İstanbul Boğazını gözləyən bu nəhəng kompleksdə İslam dünyasının ən qiymətli xəzinələri — Hz. Muhəmmədin qılıncı, mantosu, Topkapi Xəncəri, nəhəng Kaşon almaz saxlanılır. Hər il milyonlar ziyarət edir.',
 'PALACE', 11, 'https://images.unsplash.com/photo-1524231757912-21f4fe3a7200', 41.0115, 28.9833),
('Efes Xarabalıqları',
 'Antik dünyanın ən böyük şəhərlərindən birinin xarabalıqları. Dünyanın yeddi möcüzəsindən Artemida Məbədi buradaydı. Böyük Teatr 25,000 tamaşaçı tuturdu. Celsus Kitabxanası qədim dünyanın üçüncü ən böyük kitabxanası idi. Hz. Məryəmin evi də bölgədədir.',
 'RUINS', 20, 'https://images.unsplash.com/photo-1524231757912-21f4fe3a7200', 37.9395, 27.3417),
('Kapadokya Yeraltı Şəhəri',
 'Vulkanik tuf qayalardan oyulmuş nəhəng yeraltı şəhər. Derinkuyu 85 metr dərinliyə, 20,000 insanı sığışdırmağa icazə verirdi. Erkən xristianlar roman zülmündən buraya sığınırdı. Pəri bacaları adlanan mağara formasiyaları Kapadokyanı planetin ən unikal manzərəsinə çevirir.',
 'UNDERGROUND', 16, 'https://images.unsplash.com/photo-1533130061792-64b345e4a833', 38.3742, 34.8291);

-- İtaliya abidələri
INSERT INTO monument (name, history, type, city_id, image_url, latitude, longitude) VALUES
('Kolizey',
 '70-80-ci illərdə tikilmiş Roma imperiyasının ən böyük amfiteatrı. 50,000 tamaşaçı tutabilirdi. Qladiator döyüşləri, canavarlarla mübarizə, hətta su ilə doldurulub dəniz döyüşü simulyasiyası burada keçirilirdi. UNESCO dünya irsi, dünyanın yeni 7 möcüzəsindən biri.',
 'AMPHITHEATER', 21, 'https://images.unsplash.com/photo-1552832230-c0197dd311b5', 41.8902, 12.4922),
('Vatikan Müqəddəs Pyotr Bazilkası',
 'Xristian dünyasının ən müqəddəs kilsəsi. Mikelancelo tərəfindən dizayn edilmiş 136 metr yüksəkliyindəki qübbə əvvəl-əzəl miqyası dəyişdi. Sistina şapelindəki Mikelancelo freskaları — İlahi Yaradılış — insanlığın ən böyük sənət əsərlərindən biridir.',
 'CHURCH', 21, 'https://images.unsplash.com/photo-1578662996442-48f60103fc96', 41.9022, 12.4539),
('Pizanın Əyri Qülləsi',
 'VIII əsrdə tikilməyə başlayan, yarımçıq inşaat zamanı torpaq çökmüşdüyündən əyilmiş katedral çan qülləsi. Hündürlüyü 56 metr, əyilmə açısı 3.97 dərəcədir. Galileo Galilei buradan güllə düşürüb yerçəkimi qanununu sübut etmişdir.',
 'TOWER', 30, 'https://images.unsplash.com/photo-1485738422979-f5c462d49f74', 43.7230, 10.3966);

-- Fransa abidələri
INSERT INTO monument (name, history, type, city_id, image_url, latitude, longitude) VALUES
('Eyfel Qülləsi',
 '1889-cu ilin Dünya Sərgisinə hazırlanmış, Qustav Eyfel tərəfindən layihələndirilmiş dəmir konstruksiyalı qüllə. O vaxt onu çirkin tapanlar çox idi, indi isə dünyanın ən tanınan memarlıq simvoludur. 330 metr hündürlüyündə, hər il 7 milyondan çox ziyarətçi qəbul edir.',
 'TOWER', 31, 'https://images.unsplash.com/photo-1502602898657-3e91760cbb34', 48.8584, 2.2945),
('Luvr Muzeyi',
 'Dünyanın ən böyük sənət muzeyi, keçmiş Fransız kral sarayı. 380,000 əsər, 35,000 sərgi obyektindən ibarətdir. Leonardo da Vincinin Mona Liza tablosu, Venera de Milon heykəli burada. Piramidavari şüşə girişi 1989-cu ildə müasir memarlığa meydan oxudu.',
 'MUSEUM', 31, 'https://images.unsplash.com/photo-1544413660-299165566b1d', 48.8606, 2.3376),
('Versal Sarayı',
 'Günəş Kral Lui XIV-nin möhtəşəm sarayı. 700 otaqlı bu nəhəng saray kompleksi 1682-1789 arası Fransanın siyasi mərkəzi idi. 800 hektarın üzərindəki bağlar, Güzgülü Salon, kral ailəsinin özel bölmələri — Avropanın ən görkəmli sarayı.',
 'PALACE', 31, 'https://images.unsplash.com/photo-1551986782-d0169b3f8fa7', 48.8049, 2.1204);

-- İspaniya abidələri
INSERT INTO monument (name, history, type, city_id, image_url, latitude, longitude) VALUES
('Saqrada Familya',
 '1882-dən bəri tikintisi davam edən Antoni Qaudinın baş şedevri. Hələ tamamlanmamış bu ekspressionist katedral UNESCO dünya irsidir. Naturaya ilham almış fasadlar, rəngli şüşə pəncərələr, organik formalar onu yer üzündəki ən unikal binaya çevirir. 2026-da tamamlanması gözlənilir.',
 'CHURCH', 42, 'https://images.unsplash.com/photo-1539037116277-4db20889f2d4', 41.4036, 2.1744),
('Alhambra Sarayı',
 'Qranadada yerləşən Nəsriyyilər sülalısinin XIV əsr saray kompleksi. Müasir sənətin ruhunu şüarlandıran nəzakətli mücrü arxitekturası, Generalife bağları, Divan Qülləsindən Siyerra Nevada mənzərəsi — İspaniyanın ən çox ziyarət edilən abidəsi.',
 'PALACE', 46, 'https://images.unsplash.com/photo-1543783207-ec64e4d95325', 37.1760, -3.5880);

-- Yaponiya abidələri
INSERT INTO monument (name, history, type, city_id, image_url, latitude, longitude) VALUES
('Fushimi İnari Taisha',
 'Kiotoda minlərlə turuncu torii qapısının ardı-ardınca düzüldüyü dağ ziyarətgahı. Ticarətin tanrısı İnariya həsr olunmuş şinto məbədi. 4 km uzunluğundakı qapı yolu dağın zirvəsinə qədər uzanır. Ən populyar fotoğraf nöqtələrindən biri.',
 'SHRINE', 52, 'https://images.unsplash.com/photo-1528360983277-13d401cdc186', 34.9671, 135.7727),
('Hiroshima Sülh Anıtı',
 '1945-ci il avqustun 6-da atılan atom bombası kurbanlarına həsr olunmuş memorial park. A-Dome — partlayışdan sağ qalan yeganə bina — UNESCO dünya irsidir. Sülh Muzeyinin sərgisi savaş fəlakətini gözlər önündə canlandırır. Hər il avqustun 6-da anma mərasimi keçirilir.',
 'MEMORIAL', 54, 'https://images.unsplash.com/photo-1528360983277-13d401cdc186', 34.3953, 132.4553);

-- Böyük Britaniya abidələri
INSERT INTO monument (name, history, type, city_id, image_url, latitude, longitude) VALUES
('Tauer (London Qalası)',
 '1066-cı ildən bəri ayaqda duran tarixi qala. Qanlı Qüllə, Zümrüd Qalereyası, Kraliçanın Zinətləri, Ravens — Londonu Taueri olmadan düşünmək olmaz. Orta əsrlərdə həbsxana, sikkə zavodu, silah anbarı, krallıq iqamətgahı olub. UNESCO dünya irsidir.',
 'CASTLE', 61, 'https://images.unsplash.com/photo-1513635269975-59663e0ac1ad', 51.5081, -0.0759),
('Stounhenc',
 'Neolitik dövrdə — təxminən 3000 BC-dən 1500 BC-ə qədər — tikilmiş daş dairəsi. Bu nəhəng daşların necə gətirildiyi, nə məqsədlə qurulduğu hər zaman sirr olaraq qalır. Yay günəşi sırasında günəş qülləyə birbaşa tərəf girir. UNESCO dünya irsidir.',
 'MONUMENT', 66, 'https://images.unsplash.com/photo-1545853332-6a4c6d7c1ba4', 51.1789, -1.8262);

-- Almaniya abidələri
INSERT INTO monument (name, history, type, city_id, image_url, latitude, longitude) VALUES
('Brandenburq Qapısı',
 '1791-ci ildə tikilmiş Berlinin simvolu. Soyuq müharibə dövründə Berlin Divarı arxasında qalmış, 1989-da divarın yıxılmasından sonra Avropanın yenidən birləşməsinin simvoluna çevrilmişdir. Kvadriqavari — dördatlı arabada Sülh ilahəsi — qapının üstündədir.',
 'GATE', 71, 'https://images.unsplash.com/photo-1560969184-10fe8719e047', 52.5163, 13.3777),
('Noyşvanştayn Qalası',
 'Bavariya Kral II Lui tərəfindən 1869-cu ildə Alp dağlarında tikdirməyə başlanan romantik qaladır. Disney şatolarının ilhamsıdır. Tamamlanmamış buna baxmayaraq hər il 1.4 milyondan çox ziyarətçi qəbul edir. Füssen şəhərindən görünən silueti möhtəşəmdir.',
 'CASTLE', 72, 'https://images.unsplash.com/photo-1467269204594-9661b134dd2b', 47.5576, 10.7498);

-- BƏƏ abidələri
INSERT INTO monument (name, history, type, city_id, image_url, latitude, longitude) VALUES
('Burc Xəlifə',
 '828 metr hündürlüyündə dünyanın ən uzun binası. 2010-cu ildə açılmış bu göydələn 163 mərtəbəlidir. 124 və 148-ci mərtəbələrdəki müşahidə məntəqəsindən 95 km radiusda görünür. Mərtəbə 122-dəki "At the Top Sky" restoranı dünyanın ən hündür restoranıdır.',
 'SKYSCRAPER', 81, 'https://images.unsplash.com/photo-1512453979798-5ea266f8880c', 25.1972, 55.2744),
('Şeyx Zayid Böyük Məscidi',
 'Abu Dabida yerləşən dünyanın ən böyük məscidlərindən biri. 40,000 namaz qılan yerə malikdir. Ağ mərmərdən inşa edilmiş, 82 qubbəsi var. Daxili bəzəkdəki nəhəng xalı 5,625 m2 sahəni örtür — dünyanın ən böyük əl toxuması xalısıdır. Turistlər ziyarət edə bilər.',
 'MOSQUE', 82, 'https://images.unsplash.com/photo-1512453979798-5ea266f8880c', 24.4129, 54.4750);

-- Hindistan abidələri
INSERT INTO monument (name, history, type, city_id, image_url, latitude, longitude) VALUES
('Tac Mahal',
 'Aqrada yerləşən, Moğol İmperatoru Şah Cahanın vəfat etmiş həyat yoldaşı Mumtaz Mahal üçün 1632-1653 illərdə tikdirdiyi ağ mərmər türbə. UNESCO dünya irsi, dünyanın yeni 7 möcüzəsindən biri. 22,000 işçi tərəfindən inşa edilmiş bu sonsuz eşq abidəsi hər gün qürubu ilə rəng dəyişdirir.',
 'MAUSOLEUM', 97, 'https://images.unsplash.com/photo-1564507592333-c60657eea523', 27.1751, 78.0421),
('Qırmızı Qala',
 'Dehlidəki Moğol imperatorlarının XVII əsr saray-qalası. Çatrapati Şivaci şadmanə qalası da adlanır. 1638-ci ildə tikintisi tamamlanmış. Hər il Hindistan müstəqillik günü — 15 avqust — burada İlk Nazir çıxış edir. UNESCO dünya irsidir.',
 'FORT', 91, 'https://images.unsplash.com/photo-1587474260584-136574528ed5', 28.6562, 77.2410);

-- ============================================================
-- 7. Valyuta kodlarının yenilənməsi (V6 backup)
-- ============================================================
UPDATE countries SET currency_code = 'AZN' WHERE name = 'Azərbaycan';
UPDATE countries SET currency_code = 'TRY' WHERE name = 'Türkiyə';
UPDATE countries SET currency_code = 'EUR' WHERE name = 'İtaliya';
UPDATE countries SET currency_code = 'EUR' WHERE name = 'Fransa';
UPDATE countries SET currency_code = 'EUR' WHERE name = 'İspaniya';
UPDATE countries SET currency_code = 'JPY' WHERE name = 'Yaponiya';
UPDATE countries SET currency_code = 'GBP' WHERE name = 'Böyük Britaniya';
UPDATE countries SET currency_code = 'EUR' WHERE name = 'Almaniya';
UPDATE countries SET currency_code = 'AED' WHERE name = 'BƏƏ';
UPDATE countries SET currency_code = 'INR' WHERE name = 'Hindistan';
