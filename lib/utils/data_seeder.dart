
class DataSeeder {

  static final List<Map<String, String>> benimOzelDersim = [

    /*
    {"question": "Küçük kaynarca hangi devletle imzalanmaıştır?", "answer": "Osmanlı - Rusya"},
    {"question": "Kırımın bağımısz olduğu anlaşma nedir", "answer": "Küçük Kaynarca"},
    {"question": "Küçük kaynarca hangi devletle imzalanmaıştır?", "answer": "Osmanlı - Rusya"},
    {"question": "Karadeniz Türk gölü özelliğini hangi olayla kaybetti?", "answer": "Küçük Kaynarca Anlaşması- Kırım'ın bağımısz olması"},
    {"question": "Osmanlı'nın kaybettiği İLK müslüman toplarğı nedir?", "answer": "Kırım - Küçük Kaynarca Anlaşması"},
    {"question": "Rusya hangi anlaşmayla İstanbul'da İLK kez konolosluk hakkı açmaya hak kazanmıştır?", "answer": "Küçük Kaynarca Anlaşması"},
    {"question": "Rusya hangi anlaşma ile İLK kez kapütilasyonlardan faydalanmıştır?", "answer": "Küçük Kaynarca Anlaşması"},
    {"question": "Osmanlı İLK kez hangi anlaşma ile savaş tazminatı ödemeyş kabul etmiştir?", "answer": "Küçük Kaynarca Anlaşması"},
    {"question": "Osmanlı İLK kez ne zaman Esham Senetlerinden (iç borçlanma) yararlanmıştır", "answer": "Küçük Kaynarca Anlaşması - Savaş tazminatı ödemeyi kabul ettiği için"},
    {"question": "Hangi anlaşmada Fransız Ihtilali ile ortaya çıkan milliyetçilik akımı Avusturyayı etkilerken Osmanlı'yı o deönem etkilememiştir? ", "answer": "Ziştovi Anlaşması"},
    {"question": "Hangi anlaşma ile Kırım resmen Rusya'ya bağlanmıştır?", "answer": "Yaş Anlaşması"},
    {"question": "Osmanlı hangi dönemde Batının üstünlüğünü kabul etmiştir", "answer": "Gerileme Dönemi - 18. Yüzyıl"},
    {"question": "Osmanlının gerileme döneminde (18. Yüzyıl) mücadele  ettiği kutsal ittifak devletleri kimlerdir?", "answer": "•	Kutsal İttifak (Venedik, Avusturya, Rusya, Lehistan, Malta) (VARLM)"},
    {"question": "Hnagi anlaşma sonraıs Lale Devri başlar", "answer": "Pasarofça Anlaşması- Avusturya - Venedik"},
    {"question": "Osmanlı'nın batıdan eklenmeye başladığı anlaşma?", "answer": "Pasarofça Anlaşması"},
    {"question": "Günümüz İran sınırını belirleyen anlaşma?", "answer": "Kars-ı Şirin Anlaşması - IV Murat"},
    {"question": "Karadeniz'in son kez Türk gölü olduğu anlaşma hangisidir?", "answer": "Belgrad Anlaşmaları - Rusya - Avustırya - I. Mahmud - Fransa arabulucu"},
    {"question": "Osmanlı, Humbaracı Ahmed Paşa (Comte de Bonneval) sayesinde başarı kazandığı anlaşma?", "answer": "Belgrad Anlaşmaları - Rusya - Avustırya - I. Mahmud - Fransa arabulucu"},
    {"question": "Fransa'nın kapütülasyonları süreklilik kazandığı anlaşmanedir?", "answer": "Belgrad Anlaşmaları - Rusya - Avustırya - I. Mahmud - Fransa arabulucu"},
    {"question": "Matbaa hangi dönemde gelmiştir", "answer": "Lale Devri - İbrahim Müteferrika - Said Efendi"},
    {"question": "Avrupa'ya İLK geçiçi elçilikler ne zaman gönderilmiştir?", "answer": "Lale Devri - Paris - 28 Mehmet Çelebi - III.Selim"},
    {"question": "Lale Devri hangi isyanla son bulmuştur?", "answer": "1730 Patrona Halil İsyanı - III. Ahmet yeniçeriler tarafından öldürldü"},
    {"question": "Lale Devrinde yapılan refermlar askeri alandadır (D/Y)?", "answer": "Yanlış, Kültürel ve sosyal alandadır"},
    {"question": "Cülüş Bahşişi en son hangi dönemde dağıtılmıştır", "answer": "III. Mustafa - Gerileme Dönemi"},
    {"question": "Cülüş Bahşişini kaldıran ve yeni çeri sayımı yapılan dönem nedir?", "answer": "I.Abdülhamit - Gerileme Dönemi"},
    {"question": "Nizam-ı Cedid Ordusu kuran padişah kimdir?", "answer": "III.Selim"},
    {"question": "Kabakçı Mustafa İsyanı ile öldürülen padişah?", "answer": "III.Selim"},
    {"question": "Seyhülislamın yetkilerini hangi padişah kısıtlandı?", "answer": "III.Selim (Siyasi değişim)"},
    {"question": "Mesveret Meclisi kurulduğunda (III. Selim) halk yönetime katıldı mı?", "answer": "Hayır"},
    {"question": "Nizam-ı Cedid Ordusu'nda (18.Yüzyıl) Avrupadan etkilenilmiş midir?", "answer": "Evet"},
    {"question": "III. Seim hangi alanlara islahatlar yapmıştır?", "answer": "Askeri ve idari"},
    {"question": "III. Selim'in Ebubekir Ratıp Efendi'den devlette görülen bozulmaları gösteren rapor istemiştir. Bu rapora nedir?", "answer": "Lahiya"},
    {"question": "Osmanlı'nın Şark Meselesi nedir?", "answer": "Osmanlı için Şark Meselesi, devletin doğusundaki Ermeni meselesidir"},
    {"question": "Avrupa'nın Şark Meselesi nedir?", "answer": "Avrupalı devletlerin Osmanlı Devleti'ni kendi aralarında paylaşamaması meselesidir."},
    {"question": "Osmanlı Dnege siyasetini hangi yüzyıllarda kullanmıştır", "answer": "18 ve 19. Yüzyıllar"},
    {"question": "19. Yüzyılda Osmnalı neden avusturya ile hiç savaşmamıştır", "answer": " AvusturyaFransız İhtilali'nin yaydığı Milliyetçilik akımından en çok etkilenen devlettir. Bu dönemde kendi iç isyanlarıyla uğraştığı için Osmanlı ile pek uğraşmaz."},
    {"question": "Osmanlıya İlk isyan eden azınlık hangisidir?", "answer": "Sırplar - 19.Yüzyıl"},
    {"question": "Osmanlıya İlk bağımsız olan azınlık hangisidir?", "answer": "Yunanalılar - 19. Yüzyıl"},
    {"question": "19. Yüzyılda Sırplar ilk isyan etmesine rağmen neden Yunanlılar ilk bağımsızlığını almıştır?", "answer": "Avrupa arkalarında olduğu için"},
    {"question": "19. Yüzyıl Edirne Anlaşmasının önemi nedir?", "answer": "Yunanistan BAĞIMSIZ oldu. (Osmanlı'dan ayrılıp bağımsız olan İLK azınlık Rumlardır).Sırplar ÖZERK oldu. (Yarı bağımsızlık kazandılar)."},
    {"question": "Boğazlar Sorunu hangi antlaşma ile başladı.?", "answer": "Hünkar İstekelsi Anlaşması - Osmanlı - Rusya - Osmanlı, Boğazlar üzerindeki EGEMENLİK HAKKINI SON KEZ TEK BAŞINA kullandı. (Bundan sonra boğazlar uluslararası karar olacak)."},
    {"question": "Osmanlı, Boğazlar üzerindeki EGEMENLİK HAKKINI SON KEZ TEK BAŞINA kullanığı anlaşma?", "answer": "Hünkar İstekelsi Anlaşması - Osmanlı - Rusya - Bundan sonra boğazlar uluslararası karar olacak"},
    {"question": "Kavalalı Mehmet Ali Paşa tehlikesi yüzünden Osmanlı İngiltere'den yardım istemiştir. Bunun sonucunda hangi anlaşma imzalanmıştır?", "answer": "Balta Limanı"},
    {"question": "İngiltere ile imzalanan Balta Limanı Anlaşması'nın önemi nedir?", "answer": "İngiliz tüccarlardan alınan gümrük vergileri düşürüldü, iç gümrük kaldırıldı. İngiliz malı yerli maldan ucuza geldi.	Osmanlı pazarları İngiliz mallarıyla doldu. Lonca (esnaf) teşkilatı çöktü. Osmanlı, Avrupa'nın Yarı Sömürgesi / Açık Pazarı haline geldi.	Kodlama: Ticaretin BALTAlandığı Liman."},
    {"question": "Boğazlar sorunu nasıl başlayıp bitmiştir", "answer": "•	Boğazlar Sorunu: 1833 Hünkar İskelesi ile başladı, 1841 Londra Boğazlar Sözleşmesi ile uluslararası statü kazandı (çözüldü demiyoruz, statü kazandı), 1936 Montrö ile tamamen çözüldü."},
    {"question": "Ruslar Kırım Harbinde nerede Osmanlı donanmasını yakmıştır", "answer": "Sinop."},
    {"question": "Tarihimizde donanmanın yakıldığı 4. ve son yer?", "answer": "İNEBAHTI - ÇEŞME - NAVARİN - SİNOP)"},
    {"question": "Osmanlı İLK dış borcunu hangi anlaşmada almıştır?", "answer": "Kırım Harbi - İngiltere'den"},
    {"question": "Florence Nightingale (Lambalı Kadın) kimdir? (Kırım Harbi).", "answer": "Modern hemşireliğin kurucusu. İngiltere'den gelip Selimiye Kışlası'nda Osmanlı askerlerini tedavi etti."},
    {"question": "Kırım Harbi sonrası imzalanan 1856 Paris Anlaşmasında Osmanlı, İngiltere ve Fransa ile birleşip Rusya'yı yendi. Ancak masada diplomaside kazanacak kadar güçlü değildi. Buna göre ""Karadeniz tarafsız olacak. Osmanlı ve Rusya, Karadeniz'de tersane ve donanma bulunduramayacak"" maddesinden çıkarılacak yorum nedir?", "answer": "Osmanlı savaşı kazanmasına rağmen ""Yenik Devlet"" muamelesi görmüştür. Egemenlik hakları kısıtlanmıştır."},
    {"question": "Kırım Harbi sonrası imzalanan 1856 Paris Anlaşmasında ""Osmanlı Devleti bir Avrupa Devleti sayılacak ve toprak bütünlüğü Avrupalı devletlerin kefilliği altında olacak.""maddesinden çıkarılacak yorum nedir?", "answer": "Osmanlı İLK KEZ Avrupa devleti sayıldı ve Avrupa hukukundan yararlandı. Kendi topraklarını tek başına koruyamayacağını kabul etti."},
    {"question": "Sultan Abdülmecit neden Londra Konferansından önce Tanzimati hemen ilan etmiştir", "answer": "Fıransız İhtilai ile oluşan milliyetçilik akımından daha az etkilenmek, Avrupalıların azınlıkları kışkrıtmasının önüne geçmek için"},
    {"question": "Kırım Harbi sonrası imzalanan 1856 Paris Anlaşmasında ""Osmanlı, Islahat Fermanı'nı ilan edip uygulayacak."" maddesinden neden dış baskı vardır ?", "answer": " Antlaşma metninde geçtiği için Islahat Fermanı'nda Dış Baskı vardır. (Tanzimat Fermanı'nı Londra Konferansı öncesi kendimiz ilan etmiştik ama Islahat Fermanı Paris Antlaşması'na şart olarak konuldu)."},
    {"question": "Osmanlı İLK dış borcunu hangi anlaşmada almıştır?", "answer": "Kırım Harbi - İngiltere'den"},
    {"question": "Osmanlı İLK dış borcunu hangi anlaşmada almıştır?", "answer": "Kırım Harbi - İngiltere'den"},
    {"question": "Osmanlı İLK dış borcunu hangi anlaşmada almıştır?", "answer": "Kırım Harbi - İngiltere'den"},
    {"question": "Osmanlı İLK dış borcunu hangi anlaşmada almıştır?", "answer": "Kırım Harbi - İngiltere'den"},
    {"question": "Osmanlı İLK dış borcunu hangi anlaşmada almıştır?", "answer": "Kırım Harbi - İngiltere'den"},
    {"question": "Osmanlı İLK dış borcunu hangi anlaşmada almıştır?", "answer": "Kırım Harbi - İngiltere'den"},
    {"question": "Osmanlı İLK dış borcunu hangi anlaşmada almıştır?", "answer": "Kırım Harbi - İngiltere'den"},
    {"question": "Osmanlı İLK dış borcunu hangi anlaşmada almıştır?", "answer": "Kırım Harbi - İngiltere'den"},
    {"question": "Osmanlı İLK dış borcunu hangi anlaşmada almıştır?", "answer": "Kırım Harbi - İngiltere'den"},
    {"question": "Osmanlı İLK dış borcunu hangi anlaşmada almıştır?", "answer": "Kırım Harbi - İngiltere'den"},
    {"question": "Osmanlı İLK dış borcunu hangi anlaşmada almıştır?", "answer": "Kırım Harbi - İngiltere'den"},
    {"question": "Osmanlı İLK dış borcunu hangi anlaşmada almıştır?", "answer": "Kırım Harbi - İngiltere'den"},
    {"question": "Osmanlı İLK dış borcunu hangi anlaşmada almıştır?", "answer": "Kırım Harbi - İngiltere'den"},
    {"question": "Osmanlı İLK dış borcunu hangi anlaşmada almıştır?", "answer": "Kırım Harbi - İngiltere'den"},
    {"question": "Osmanlı İLK dış borcunu hangi anlaşmada almıştır?", "answer": "Kırım Harbi - İngiltere'den"},
    {"question": "Osmanlı İLK dış borcunu hangi anlaşmada almıştır?", "answer": "Kırım Harbi - İngiltere'den"},

*/

    {
      "question": "Cessation",
      "answer": "Anlamı: Durdurma, kesilme, son verme\nEşanlam: stop, halt, ending\nÖrnek: The experimental results showed a complete cessation of bacterial growth after theapplication of the new antibiotic. (Deneysel sonuçlar, yeni antibiyotiğin uygulanmasından sonra bakteri büyümesinin tamamen durduğunu gösterdi.)"
    },
    {
      "question": "Exploitation",
      "answer": "Anlamı: Sömürü, faydalanma, işletme\nEşanlam: utilization, use, misuse, abuse\nÖrnek: The exploitation of renewable energy sources, such as solar and wind power, is essential to reduce dependence on fossil fuels. (Güneş ve rüzgar enerjisi gibi yenilenebilir enerji kaynaklarından faydalanılması, fosil yakıtlara olan bağımlılığı azaltmak için şarttır.)"
    },
    {
      "question": "Deterioration",
      "answer": "Anlamı: Kötüleşme, bozulma\nEşanlam: worsening, decay, degradation\nÖrnek: The chemical deterioration of plastic materials in the ocean poses a severe threat to marine ecosystems. (Plastik malzemelerin okyanustaki kimyasal bozulması, deniz ekosistemleri için ciddi bir tehdit oluşturmaktadır.)"
    },
    {
      "question": "Reduction",
      "answer": "Anlamı: Azalma, indirim\nEşanlam: decrease, decline, cutback, lessening\nÖrnek: A reduction in air pressure is typically observed as one climbs higher into the atmosphere. (Atmosferde yukarı doğru tırmandıkça, hava basıncında bir azalma gözlemlenir.)"
    },
    {
      "question": "Fluctuation",
      "answer": "Anlamı: Dalgalanma, değişim\nEşanlam: instability\nÖrnek: Seasonal fluctuation in temperature affects the migration patterns of many bird species. (Sıcaklıktaki mevsimsel dalgalanma, birçok kuş türünün göç yollarını etkiler.)"
    },
    {
      "question": "Construction",
      "answer": "Anlamı: İnşa, yapım, yapı\nEşanlam: building, structure, formation\nÖrnek: Engineers are studying the construction of termite mounds to design buildings that naturally regulate internal temperature. (Mühendisler, iç sıcaklığı doğal olarak düzenleyen binalar tasarlamak için termit yuvalarının yapısını inceliyorlar.)"
    },
    {
      "question": "Exclusion",
      "answer": "Anlamı: Dışlama, hariç tutma\nEşanlam: omission, rejection, keeping out\nÖrnek: The exclusion of light from the deep ocean layers means that organisms living there must rely on chemosynthesis. (Işığın okyanusun derin katmanlarından mahrum kalması (hariç tutulması), orada yaşayan canlıların kemosenteze güvenmek zorunda olduğu anlamına gelir.)"
    },
    {
      "question": "Disruption",
      "answer": "Anlamı: Aksama, bozulma, kargaşa\nEşanlam: disturbance, interruption, disorder\nÖrnek: Natural disasters like volcanic eruptions can cause significant disruption to the local climate for several years. (Volkanik patlamalar gibi doğal afetler, yerel iklimde birkaç yıl)"
    },
    {
      "question": "Validation",
      "answer": "Anlamı: Onaylama, geçerli kılma, doğrulama\nEşanlam: confirmation, approval, verification\nÖrnek: Peer review is a critical step in the validation of scientific research before it is published in journals. (Akran denetimi, bilimsel araştırmaların dergilerde yayınlanmadan öncedoğrulanmasında kritik bir adımdır.)"
    },
    {
      "question": "Utilisation",
      "answer": "Anlamı: Kullanım, faydalanma\nEşanlam: usage, use, application, employment\nÖrnek: The utilisation of solar panels has increased significantly as the technology has become more affordable. (Teknoloji daha uygun maliyetli hale geldikçe güneş panellerinin kullanımı önemli ölçüde artmıştır.)"
    },
    {
      "question": "Obscure",
      "answer": "Anlamı: Belirsiz, anlaşılması güç, gizlemek\nEşanlam: vague, unclear, ambiguous, hidden\nÖrnek: Massive clouds of interstellar dust can obscure our view of distant stars and galaxies. (Yıldızlararası tozun devasa bulutları, uzak yıldız ve galaksilere dair görüşümüzü engelleyebilir/gizleyebilir.)"
    },
    {
      "question": "Plausible",
      "answer": "Anlamı: Makul, akla yatkın\nEşanlam: reasonable, believable, credible\nÖrnek: One plausible theory for the extinction of dinosaurs is the impact of a massive asteroid. (Dinozorların neslinin tükenmesine dair akla yatkın bir teori, devasa bir asteroidin çarpmasıdır.)"
    },
    {
      "question": "Fundamental",
      "answer": "Anlamı: Temel, esas\nEşanlam: basic, essential, primary, core\nÖrnek: Gravity is one of the four fundamental forces of nature that govern the movement of celestial bodies. (Yerçekimi, gök cisimlerinin hareketini yöneten doğanın dört temel kuvvetinden biridir.)"
    },
    {
      "question": "Adequate",
      "answer": "Anlamı: Yeterli, kafi\nEşanlam: sufficient, enough, satisfactory\nÖrnek: Without adequate sunlight, plants cannot perform photosynthesis effectively to produce energy. (Yeterli güneş ışığı olmadan, bitkiler enerji üretmek için fotosentezi etkili bir şekilde gerçekleştiremezler.)"
    },
    {
      "question": "Compulsory",
      "answer": "Anlamı: Zorunlu\nEşanlam: mandatory, obligatory, required\nÖrnek: Strict adherence to safety protocols is compulsory when working with hazardous chemicals in the laboratory. (Laboratuvarda tehlikeli kimyasallarla çalışırken güvenlik protokollerine sıkı sıkıya uyulması zorunludur.)"
    },
    {
      "question": "Eminently",
      "answer": "Anlamı: Fazlasıyla, gayet, dikkat çekecek derecede\nEşanlam: highly, extremely, notably\nÖrnek: Renewable energy sources are eminently practical alternatives to fossil fuels in reducing carbon emissions. (Yenilenebilir enerji kaynakları, karbon emisyonlarını azaltmada fosil yakıtlara karşı fazlasıyla pratik alternatiflerdir.)"
    },
    {
      "question": "Excessively",
      "answer": "Anlamı: Aşırı derecede\nEşanlam: overly\nÖrnek: When a star becomes excessively massive, it may eventually collapse into a black hole. (Bir yıldız aşırı derecede kütleli hale geldiğinde, sonunda bir kara deliğe dönüşebilir.)"
    },
    {
      "question": "Severely",
      "answer": "Anlamı: Şiddetli bir şekilde, ciddi olarak\nEşanlam: harshly\nÖrnek: The ecosystem was severely disrupted when a non-native species was introduced to the lake. (Göle yerli olmayan bir tür getirildiğinde, ekosistem şiddetli bir şekilde bozuldu.)"
    },
    {
      "question": "Promptly",
      "answer": "Anlamı: Derhal, hemen, vakit kaybetmeden\nEşanlam: immediately, instantly, quickly\nÖrnek: When the sensors detect a leak, the safety valves are designed to close promptly. (Sensörler bir sızıntı tespit ettiğinde, emniyet valfleri derhal kapanacak şekilde tasarlanmıştır.)"
    },
    {
      "question": "Concisely",
      "answer": "Anlamı: Kısa ve öz bir şekilde\nEşanlam: briefly, shortly, succinctly\nÖrnek: Scientific abstracts should state the research findings concisely to provide a quick overview for readers. (Bilimsel özetler, okuyuculara hızlı bir genel bakış sunmak için araştırma bulgularını kısa ve öz bir şekilde belirtmelidir.)"
    },
    {
      "question": "Retain",
      "answer": "Anlamı: Tutmak, muhafaza etmek, sürdürmek\nEşanlam: keep, maintain, preserve, hold\nÖrnek: Dark-colored surfaces tend to retain more heat from sunlight than light-colored ones. (Koyu renkli yüzeyler, güneş ışığından gelen ısıyı açık renkli olanlara göre daha fazla tutma eğilimindedir.)"
    },
    {
      "question": "Examine",
      "answer": "Anlamı: İncelemek\nEşanlam: inspect, investigate, analyze\nÖrnek: Geologists examine rock samples to determine the geological history of a specific region. (Jeologlar, belirli bir bölgenin jeolojik geçmişini belirlemek için kaya örneklerini incelerler.)"
    },
    {
      "question": "Mitigate",
      "answer": "Anlamı: Hafifletmek, azaltmak\nEşanlam: alleviate, relieve, lessen, ease\nÖrnek: Planting trees is an effective strategy to mitigate the rise in atmospheric carbon dioxide. (Ağaç dikmek, atmosferdeki karbondioksit artışını azaltmak için etkili bir stratejidir.)"
    },
    {
      "question": "Induce",
      "answer": "Anlamı: Sebep olmak, tetiklemek\nEşanlam: cause, trigger, provoke, lead to\nÖrnek: A changing magnetic field can induce an electric current in a nearby wire. (Değişen bir manyetik alan, yakındaki bir telde elektrik akımı tetikleyebilir.)"
    },
    {
      "question": "Substitute",
      "answer": "Anlamı: Yerine koymak, değiştirmek\nEşanlam: replace, exchange, take the place of\nÖrnek: In many industrial processes, manufacturers try to substitute toxic chemicals with safer alternatives. (Pek çok endüstriyel süreçte üreticiler, toksik kimyasalları daha güvenli alternatiflerle değiştirmeye çalışır.)"
    },
    {
      "question": "Call for",
      "answer": "Anlamı: Gerektirmek, çağrıda bulunmak\nEşanlam: require, demand, necessitate\nÖrnek: Dealing with nuclear waste calls for highly specialized storage facilities. (Nükleer atıklarla ilgilenmek, son derece uzmanlaşmış depolama tesisleri gerektirir.)"
    },
    {
      "question": "Make up",
      "answer": "Anlamı: Oluşturmak\nEşanlam: constitute, compose, account for\nÖrnek: Hydrogen and helium make up the vast majority of the visible matter in the universe. (Hidrojen ve helyum, evrendeki görünür maddenin büyük çoğunluğunu oluşturur.)"
    },
    {
      "question": "Pass on",
      "answer": "Anlamı: Aktarmak, iletmek\nEşanlam: transmit, transfer, hand down\nÖrnek: Some materials easily pass on heat, while others act as insulators. (Bazı maddeler ısıyı kolayca aktarırken, diğerleri yalıtkan görevi görür.)"
    },
    {
      "question": "Interfere with",
      "answer": "Anlamı: Müdahale etmek, engel olmak\nEşanlam: obstruct, hamper, inhibit, hinder\nÖrnek: Large buildings can interfere with radio signals in urban environments. (Büyük binalar, kentsel ortamlarda radyo sinyallerine müdahale edebilir.)"
    },
    {
      "question": "Stem from",
      "answer": "Anlamı: -den kaynaklanmak\nEşanlam: result from, arise from, derive from\nÖrnek: The Earth's magnetic field is believed to stem from the movement of molten iron in its core. (Dünya'nın manyetik alanının, çekirdeğindeki erimiş demirin hareketinden kaynaklandığına inanılır.)"
    },
    {
      "question": "Substantial",
      "answer": "Anlamı: Önemli, büyük ölçüde\nEşanlam: considerable, significant, major\nÖrnek: A substantial amount of energy is released during a nuclear fission reaction. (Nükleer fisyon reaksiyonu sırasında büyük miktarda enerji açığa çıkar.)"
    },
    {
      "question": "Vulnerable",
      "answer": "Anlamı: Savunmasız, hassas\nEşanlam: susceptible, defenseless, sensitive\nÖrnek: Some bird species are highly vulnerable to changes in their natural habitats. (Bazı kuş türleri, doğal yaşam alanlarındaki değişikliklere karşı oldukça hassastır.)"
    },
    {
      "question": "Dormant",
      "answer": "Anlamı: Uyku halinde, pasif\nEşanlam: inactive, passive, latent\nÖrnek: A dormant volcano is one that has not erupted for a long time but is expected to erupt again. (Uykudaki bir volkan, uzun süredir patlamamış olan ancak tekrar patlaması beklenen volkandır.)"
    },
    {
      "question": "Rapid",
      "answer": "Anlamı: Hızlı\nEşanlam: fast, quick, swift\nÖrnek: The rapid cooling of lava results in the formation of volcanic glass. (Lavanın hızlı soğuması, volkanik cam oluşumuyla sonuçlanır.)"
    },
    {
      "question": "Appropriate",
      "answer": "Anlamı: Uygun\nEşanlam: suitable, fit, proper, convenient\nÖrnek: Scientists must select the appropriate tools to measure small changes in atmospheric pressure. (Bilim insanları, atmosfer basıncındaki küçük değişiklikleri ölçmek için uygun araçları seçmelidir.)"
    },
    {
      "question": "Alleviate",
      "answer": "Anlamı: Hafifletmek, azaltmak\nEşanlam: ease, soothe, mitigate, relieve\nÖrnek: Proper drainage systems can alleviate the risk of soil erosion during heavy rains. (Doğru drenaj sistemleri, şiddetli yağmurlar sırasında toprak erozyonu riskini azaltabilir.)"
    },
    {
      "question": "Transmit",
      "answer": "Anlamı: İletmek, bulaştırmak\nEşanlam: send, broadcast, pass on\nÖrnek: Copper wires are commonly used to transmit electricity due to their high conductivity. (Bakır teller, yüksek iletkenlikleri nedeniyle elektrik iletmek için yaygın olarak kullanılır.)"
    },
    {
      "question": "Receive",
      "answer": "Anlamı: Almak, teslim almak\nEşanlam: get, acquire, obtain, accept\nÖrnek: Large telescopes are designed to receive faint light signals from distant galaxies. (Büyük teleskoplar, uzak galaksilerden gelen zayıf ışık sinyallerini almak için tasarlanmıştır.)"
    },
    {
      "question": "Deplete",
      "answer": "Anlamı: Tüketmek, azaltmak\nEşanlam: exhaust, use up, drain, consume\nÖrnek: Certain chemicals can deplete the ozone layer, leading to increased UV radiation. (Bazı kimyasallar ozon tabakasını tüketebilir ve bu da artan UV radyasyonuna yol açar.)"
    },
    {
      "question": "Enhance",
      "answer": "Anlamı: Artırmak, geliştirmek\nEşanlam: improve, boost, increase, enrich\nÖrnek: Adding specific alloys can enhance the strength and durability of steel. (Belirli alaşımlar eklemek, çeliğin gücünü ve dayanıklılığını artırabilir.)"
    },
  ];
}