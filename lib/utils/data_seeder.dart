
class DataSeeder {

  //SORULAR
  static final List<Map<String, String>> kelimelerPaketi = [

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

    //--- AZALTMAK / TÜKETMEK / HAFİFLETMEK ---
    {
      "question": "Decrease",
      "answer": "Anlamı: Azaltmak, azalmak\nEşanlam: diminish, reduce, deplete, wane, decline"
    },
    {
      "question": "Diminish",
      "answer": "Anlamı: Azaltmak, eksiltmek\nEşanlam: decrease, reduce, deplete, wane, decline"
    },
    {
      "question": "Reduce",
      "answer": "Anlamı: Azaltmak, düşürmek\nEşanlam: decrease, diminish, deplete, wane, decline"
    },
    {
      "question": "Decline",
      "answer": "Anlamı: Azaltmak, düşürmek\nEşanlam: decrease, diminish, deplete, wane, reduce"
    },
    {
      "question": "Appease",
      "answer": "Anlamı: Rahatlatmak, yatıştırmak\nEşanlam: alleviate, mitigate, relieve, wind down, calm down"
    },
    {
      "question": "Alleviate",
      "answer": "Anlamı: Hafifletmek, dindirmek\nEşanlam: appease, mitigate, relieve, wind down, calm down"
    },
    {
      "question": "Wind down/ Calm down",
      "answer": "Anlamı: Hafifletmek, dindirmek\nEşanlam: appease, mitigate, relieve, alleviate"
    },
    {
      "question": "Mitigate",
      "answer": "Anlamı: Hafifletmek, azaltmak\nEşanlam: appease, alleviate, relieve, wind down, calm down"
    },
    {
      "question": "Relieve",
      "answer": "Anlamı: Rahatlatmak, hafifletmek\nEşanlam: appease, alleviate, mitigate, wind down, calm down"
    },
    {
      "question": "Deplete",
      "answer": "Anlamı: Azaltmak, tüketmek\nEşanlam: exhaust, consume, decrease"
    },
    {
      "question": "Wane",
      "answer": "Anlamı: Azalmak, küçülmek\nEşanlam: decrease, diminish, reduce, decline\nDetay: Zıt anlamlısı 'Wax' (artmak)"
    },
    {
      "question": "Fade away",
      "answer": "Anlamı: Solup gitmek, yavaşça kaybolmak\nEşanlam: decline, wane"
    },
    {
      "question": "Exhaust",
      "answer": "Anlamı: Tüketmek, bitirmek\nEşanlam: deplete, consume"
    },
    {
      "question": "Consume",
      "answer": "Anlamı: Tüketmek\nEşanlam: deplete, exhaust"
    },

    // --- İLGİLENMEK / YATIRIM YAPMAK ---
    {
      "question": "Invest in",
      "answer": "Anlamı: Yatırım yapmak"
    },
    {
      "question": "Interest in",
      "answer": "Anlamı: ...ile ilgilenmek"
    },

    // --- GİBİ GÖZÜKMEK / ALGILAMAK ---
    {
      "question": "Appear",
      "answer": "Anlamı: Gibi gözükmek, ortaya çıkmak\nEşanlam: come out, seem, look"
    },
    {
      "question": "Perceive",
      "answer": "Anlamı: Algılamak, farkına varmak\nEşanlam: notice, discern"
    },
    {
      "question": "Sound",
      "answer": "Anlamı: Kulağa ... gibi gelmek\nEşanlam: appear, look"
    },
    {
      "question": "Behave",
      "answer": "Anlamı: Davranmak, hareket etmek"
    },
    {
      "question": "Look",
      "answer": "Anlamı: Gibi görünmek\nEşanlam: appear, seem"
    },
    {
      "question": "As if / As though",
      "answer": "Anlamı: -mış gibi\nDetay: Kendisinden sonra cümle alır."
    },

    // --- OLUŞTURMAK / AÇIKLAMAK ---
    {
      "question": "Make up",
      "answer": "Anlamı: Oluşturmak, uydurmak\nEşanlam: compose of, constitute, consist of, account for\nDetay: 'Make up for' = compensate for (telafi etmek)"
    },
    {
      "question": "Compose of",
      "answer": "Anlamı: -den oluşmak\nEşanlam: make up, constitute, consist of, account for"
    },
    {
      "question": "Constitute",
      "answer": "Anlamı: Oluşturmak, teşkil etmek\nEşanlam: make up, compose of, consist of, account for"
    },
    {
      "question": "Account for",
      "answer": "Anlamı: Oluşturmak, açıklamak, sorumlu olmak\nEşanlam: make up, constitute\nDetay: Açıklamak anlamında 'elucidate' veya 'explain' ile eşanlamlıdır."
    },
    {
      "question": "Consist of",
      "answer": "Anlamı: -den meydana gelmek, oluşmak\nEşanlam: make up, compose of, constitute"
    },
    {
      "question": "Construction",
      "answer": "Anlamı: İnşa etmek, oluşturmak, yapılandırma\nEşanlam: building, formation"
    },
    {
      "question": "Inconsistent",
      "answer": "Anlamı: Tutarsız, çelişkili"
    },

    // --- TELAFİ ETMEK ---

    {
      "question": "Make up for/ Compensate for",
      "answer": "Anlamı: Telafi etmek"
    },
    // --- TERCİH ETMEK / YERİNE ---
    {
      "question": "Rather than",
      "answer": "Anlamı: -den ziyade\nEşanlam: instead of, in place of"
    },
    {
      "question": "Instead of",
      "answer": "Anlamı: Yerine\nEşanlam: rather than, in place of"
    },
    {
      "question": "In place of",
      "answer": "Anlamı: Yerine\nEşanlam: instead of, rather than"
    },

    // --- ZITLIK / -E RAĞMEN ---
    {
      "question": "Although",
      "answer": "Anlamı: -e rağmen, -se de\nEşanlam: even though, much as, though, despite, in spite of, notwithstanding, for all, albeit"
    },
    {
      "question": "Though",
      "answer": "Anlamı: -e rağmen, -se de\nEşanlam: even though, much as, although, despite, in spite of, notwithstanding, for all, albeit"
    },
    {
      "question": "Even though",
      "answer": "Anlamı: -e rağmen\nEşanlam: although, much as, though, despite, in spite of, notwithstanding, for all, albeit"
    },
    {
      "question": "Much as",
      "answer": "Anlamı: Her ne kadar ...-se de\nEşanlam: although, even though, though, despite"
    },
    {
      "question": "Despite / In spite of",
      "answer": "Anlamı: -e rağmen\nEşanlam: although, even though, notwithstanding, for all, albeit\nDetay: Kendisinden sonra isim (noun) veya Ving alırlar."
    },
    {
      "question": "Notwithstanding",
      "answer": "Anlamı: -e rağmen, yine de\nEşanlam: despite, in spite of, for all, albeit"
    },
    {
      "question": "Albeit",
      "answer": "Anlamı: Gerçi, -e rağmen\nEşanlam: although, even though, despite, in spite of"
    },
    {
      "question": "Given that",
      "answer": "Anlamı: -den dolayı, farz edersek"
    },

    // --- ERTELEMEK / ASKIYA ALMAK ---
    {
      "question": "Hold off",
      "answer": "Anlamı: Ertelemek, uzak tutmak\nEşanlam: set aside, put off, put aside, suspend, delay"
    },
    {
      "question": "Set aside",
      "answer": "Anlamı: Bir kenara koymak, ertelemek\nEşanlam: hold off, put off, put aside, suspend, delay"
    },
    {
      "question": "Put off",
      "answer": "Anlamı: Ertelemek\nEşanlam: hold off, set aside, put aside, suspend, delay"
    },
    {
      "question": "Suspend",
      "answer": "Anlamı: Askıya almak, ertelemek\nEşanlam: hold off, set aside, put off, put aside, delay"
    },
    {
      "question": "Delay",
      "answer": "Anlamı: Geciktirmek, ertelemek\nEşanlam: hold off, set aside, put off, put aside, suspend"
    },

    // --- BAŞLATMAK / BENİMSEMEK ---
    {
      "question": "Start / Begin",
      "answer": "Anlamı: Başlatmak, başlamak\nEşanlam: initiate, launch, commence, introduce, set off, embark on"
    },
    {
      "question": "Introduce",
      "answer": "Anlamı: Başlatmak, başlamak\nEşanlam: initiate, launch, commence, start, begin, set off, embark on"
    },
    {
      "question": "Initiate",
      "answer": "Anlamı: Başlatmak, girişmek\nEşanlam: start, begin, launch, commence, introduce, set off, embark on"
    },
    {
      "question": "Launch",
      "answer": "Anlamı: Başlatmak (kampanya vb.), fırlatmak (roket vb.)\nEşanlam: start, begin, initiate, commence, introduce, set off, embark on"
    },
    {
      "question": "Commence",
      "answer": "Anlamı: Başlamak, başlatmak\nEşanlam: start, begin, initiate, launch, introduce, set off, embark on"
    },
    {
      "question": "Set off",
      "answer": "Anlamı: Başlatmak, tetiklemek\nEşanlam: start, begin, initiate, launch, commence, embark on"
    },
    {
      "question": "Embark on",
      "answer": "Anlamı: Başlamak, girişmek (yeni bir işe), benimsemek\nEşanlam: start, begin, initiate, launch, commence, set off"
    },
    {
      "question": "Take on",
      "answer": "Anlamı: Üstlenmek, benimsemek\nEşanlam: take over, adopt, embark on"
    },
    {
      "question": "Take over",
      "answer": "Anlamı: Devralmak, benimsemek\nEşanlam: take on, adopt, embark on"
    },
    {
      "question": "Adopt",
      "answer": "Anlamı: Benimsemek, evlat edinmek\nEşanlam: take on, take over, embark on"
    },

    // --- ENGELLEMEK / BALTALAMAK ---
    {
      "question": "Hinder",
      "answer": "Anlamı: Engellemek\nEşanlam: hamper, interfere with, impede, avert"
    },
    {
      "question": "Hamper",
      "answer": "Anlamı: Engellemek, köstek olmak\nEşanlam: hinder, interfere with, impede, avert"
    },
    {
      "question": "Interfere with",
      "answer": "Anlamı: Müdahale etmek, engellemek\nEşanlam: hinder, hamper, impede, avert"
    },
    {
      "question": "Impede",
      "answer": "Anlamı: Engellemek, sekte vurmak\nEşanlam: hinder, hamper, interfere with, avert"
    },
    {
      "question": "Avert",
      "answer": "Anlamı: Önlemek, engellemek (tehlikeyi vb.)\nEşanlam: hinder, hamper, interfere with, impede"
    },
    {
      "question": "Undermine",
      "answer": "Anlamı: Baltalamak, zayıflatmak\nEşanlam: set back"
    },
    {
      "question": "Set back",
      "answer": "Anlamı: Baltalamak, geciktirmek\nEşanlam: undermine"
    },
    {
      "question": "Constrain",
      "answer": "Anlamı: Kısıtlamak, zorlamak\nEşanlam: restrict, limit"
    },
    {
      "question": "Impermissible",
      "answer": "Anlamı: Yasak, kabul edilemez, izin verilemez"
    },

    // --- SÜRDÜRMEK ---
    {
      "question": "Maintain",
      "answer": "Anlamı: Sürdürmek, korumak\nEşanlam: sustain, retain, remain, perpetuate, persist, continue, keep on, go on, resume"
    },
    {
      "question": "Sustain",
      "answer": "Anlamı: Sürdürmek, devam ettirmek\nEşanlam: maintain, retain, remain, perpetuate, persist, continue, keep on, go on, resume"
    },
    {
      "question": "Retain",
      "answer": "Anlamı: Tutmak, korumak, sürdürmek\nEşanlam: maintain, sustain, remain, perpetuate, persist, continue, keep on, go on, resume"
    },
    {
      "question": "Perpetuate",
      "answer": "Anlamı: Sürdürmek, ebedileştirmek\nEşanlam: maintain, sustain, retain, persist, continue, keep on, go on, resume"
    },
    {
      "question": "Persist",
      "answer": "Anlamı: Israr etmek, devam etmek, sürdürmek\nEşanlam: maintain, sustain, retain, perpetuate, continue, keep on, go on, resume"
    },
    {
      "question": "Resume",
      "answer": "Anlamı: Kaldığı yerden devam etmek, sürdürmek\nEşanlam: continue, keep on, go on"
    },

    // --- ARAŞTIRMAK / İNCELEMEK ---
    {
      "question": "Inspect",
      "answer": "Anlamı: İncelemek, denetlemek\nEşanlam: seek out, examine, investigate, inquire, scrutinize, probe, delve into, look for/into, search for"
    },
    {
      "question": "Examine",
      "answer": "Anlamı: İncelemek, muayene etmek\nEşanlam: inspect, seek out, investigate, inquire, scrutinize, probe, delve into, look for/into, search for"
    },
    {
      "question": "Investigate",
      "answer": "Anlamı: Araştırmak, soruşturmak\nEşanlam: inspect, seek out, examine, inquire, scrutinize, probe, delve into, look for/into, search for"
    },
    {
      "question": "Inquire",
      "answer": "Anlamı: Soruşturmak, bilgi almak\nEşanlam: inspect, seek out, examine, investigate, scrutinize, probe, delve into, look for/into, search for"
    },
    {
      "question": "Scrutinize",
      "answer": "Anlamı: Dikkatle incelemek, irdelemek\nEşanlam: inspect, seek out, examine, investigate, inquire, probe, delve into, look for/into, search for"
    },
    {
      "question": "Delve into",
      "answer": "Anlamı: Derinlemesine incelemek\nEşanlam: inspect, examine, investigate, scrutinize, probe, look into"
    },
    {
      "question": "Probe",
      "answer": "Anlamı: İncelemek, sondaj yapmak\nEşanlam: inspect, examine, investigate, scrutinize, delve into, look into"
    },

    // --- YOK ETMEK ---
    {
      "question": "Destruct",
      "answer": "Anlamı: Yok etmek, tahrip etmek\nEşanlam: destroy, wipe out, do away with, annihilate, eradicate, eliminate, root out, demolish, terminate, ravage, rule out, devastate"
    },
    {
      "question": "Destroy",
      "answer": "Anlamı: Yok etmek, tahrip etmek\nEşanlam: destruct, wipe out, do away with, annihilate, eradicate, eliminate, root out, demolish, terminate, ravage, rule out, devastate"
    },
    {
      "question": "Devastate",
      "answer": "Anlamı: Yok etmek, tahrip etmek\nEşanlam: destroy, destruct, wipe out, do away with, annihilate, eradicate, eliminate, root out, demolish, terminate, ravage, rule out"
    },
    {
      "question": "Terminate",
      "answer": "Anlamı: Yok etmek, tahrip etmek\nEşanlam: destruct, destroy, wipe out, do away with, annihilate, eradicate, eliminate, root out, demolish, ravage, rule out, devastate"
    },
    {
      "question": "Wipe out",
      "answer": "Anlamı: Silip süpürmek, yok etmek\nEşanlam: destruct, destroy, do away with, annihilate, eradicate, eliminate, root out, demolish, terminate, ravage, rule out, devastate"
    },
    {
      "question": "Do away with",
      "answer": "Anlamı: Yürürlükten kaldırmak, yok etmek\nEşanlam: destruct, destroy, wipe out, annihilate, eradicate, eliminate, root out, demolish, terminate, ravage, rule out, devastate"
    },
    {
      "question": "Annihilate",
      "answer": "Anlamı: İmha etmek, yok etmek\nEşanlam: destruct, destroy, wipe out, do away with, eradicate, eliminate, root out, demolish, terminate, ravage, rule out, devastate"
    },
    {
      "question": "Eradicate",
      "answer": "Anlamı: Kökünü kazımak, yok etmek\nEşanlam: destruct, destroy, wipe out, do away with, annihilate, eliminate, root out, demolish, terminate, ravage, rule out, devastate"
    },
    {
      "question": "Demolish",
      "answer": "Anlamı: Yıkmak (bina vb.), yok etmek\nEşanlam: destruct, destroy, wipe out, do away with, annihilate, eradicate, eliminate, root out, terminate, ravage, rule out, devastate"
    },
    {
      "question": "Ravage",
      "answer": "Anlamı: Yıkıp geçmek, harap etmek\nEşanlam: destruct, destroy, wipe out, annihilate, eradicate, demolish, devastate"
    },
    {
      "question": "Rule out",
      "answer": "Anlamı: Göz ardı etmek, yok saymak, ihtimal dışı bırakmak"
    },

    // --- UYGULAMAK / YERİNE GETİRMEK ---
    {
      "question": "Implement",
      "answer": "Anlamı: Uygulamak, yerine getirmek\nEşanlam: fulfill, perform, conduct, execute, carry out, apply"
    },
    {
      "question": "Fulfill",
      "answer": "Anlamı: Yerine getirmek (söz, görev vb.)\nEşanlam: implement, perform, conduct, execute, carry out, apply"
    },
    {
      "question": "Perform",
      "answer": "Anlamı: Uygulamak, yerine getirmek\nEşanlam: fulfill, implement, conduct, execute, carry out, apply"
    },
    {
      "question": "Conduct",
      "answer": "Anlamı: Yürütmek (deney vb.), uygulamak\nEşanlam: implement, fulfill, perform, execute, carry out, apply"
    },
    {
      "question": "Execute",
      "answer": "Anlamı: Yürütmek, gerçekleştirmek\nEşanlam: implement, fulfill, perform, conduct, carry out, apply"
    },
    {
      "question": "Feasible / Viable",
      "answer": "Anlamı: Uygulanabilir, yapılabilir"
    },

    // --- SEBEP OLMAK / TETİKLEMEK ---
    {
      "question": "Yield",
      "answer": "Anlamı: Sebep olmak, ürün vermek\nEşanlam: foster, lead to, result in, bring about/on/along, induce, trigger, stimulate, ignite, spark, pave the way for, give rise to, urge, contribute to, prompt"
    },
    {
      "question": "Foster",
      "answer": "Anlamı: Teşvik etmek, sebep olmak\nEşanlam: yield, lead to, result in, bring about, induce, trigger, stimulate, ignite, spark, pave the way for, give rise to, urge, contribute to, prompt"
    },
    {
      "question": "Ignite",
      "answer": "Anlamı: Teşvik etmek, sebep olmak\nEşanlam: yield, lead to, result in, bring about, induce, trigger, stimulate, foster, spark, pave the way for, give rise to, urge, contribute to, prompt"
    },
    {
      "question": "Stimulate",
      "answer": "Anlamı: Teşvik etmek, sebep olmak\nEşanlam: yield, lead to, result in, bring about, induce, trigger, ignite, foster, spark, pave the way for, give rise to, urge, contribute to, prompt"
    },
    {
      "question": "Spark",
      "answer": "Anlamı: Teşvik etmek, sebep olmak\nEşanlam: yield, lead to, result in, bring about, induce, trigger, ignite, foster, stimulate, pave the way for, give rise to, urge, contribute to, prompt"
    },
    {
      "question": "Urge",
      "answer": "Anlamı: Teşvik etmek, sebep olmak\nEşanlam: yield, lead to, result in, bring about, induce, trigger, ignite, foster, stimulate, pave the way for, give rise to, spark, contribute to, prompt"
    },
    {
      "question": "Give rise to",
      "answer": "Anlamı: Teşvik etmek, sebep olmak\nEşanlam: yield, lead to, result in, bring about, induce, trigger, ignite, foster, stimulate, pave the way for, urge, spark, contribute to, prompt"
    },
    {
      "question": "Contribute to",
      "answer": "Anlamı: Katkıda bulunmak, sebep olmak\nEşanlam: yield, lead to, result in, bring about, induce, trigger, ignite, foster, stimulate, pave the way for, urge, spark, give rise to, prompt"
    },
    {
      "question": "Lead to / Result in",
      "answer": "Anlamı: -e yol açmak, sebep olmak\nEşanlam: yield, foster, bring about, induce, trigger, stimulate, ignite, spark, pave the way for, give rise to, urge, contribute to, prompt"
    },
    {
      "question": "Bring about / on / along",
      "answer": "Anlamı: Beraberinde getirmek, sebep olmak\nEşanlam: yield, foster, lead to, result in, induce, trigger, stimulate, ignite, spark, pave the way for, give rise to, urge, contribute to, prompt"
    },
    {
      "question": "Induce",
      "answer": "Anlamı: İkna etmek, sebep olmak, tetiklemek\nEşanlam: yield, foster, lead to, result in, bring about, trigger, stimulate, ignite, spark, pave the way for, give rise to, urge, contribute to, prompt"
    },
    {
      "question": "Trigger / Spark / Ignite",
      "answer": "Anlamı: Tetiklemek, başlatmak\nEşanlam: yield, foster, lead to, result in, bring about, induce, stimulate, pave the way for, give rise to, urge, contribute to, prompt"
    },
    {
      "question": "Pave the way for",
      "answer": "Anlamı: Zemin hazırlamak, sebep olmak\nEşanlam: yield, foster, lead to, result in, bring about, induce, trigger, stimulate, ignite, spark, give rise to, urge, contribute to, prompt"
    },
    {
      "question": "Prompt",
      "answer": "Anlamı: Sebep olmak, tetiklemek (Fiil)\nDetay: Sıfat (Adjective) olarak kullanıldığında 'ani, hızlı' anlamına gelir (Eşanlam: sudden, rapid, swift, instant)."
    },

    // --- ANİ / HIZLI ---
    {
      "question": "Sudden",
      "answer": "Anlamı: Ani, beklenmedik\nEşanlam: rapid, swift, instant, prompt"
    },
    {
      "question": "Swift",
      "answer": "Anlamı: Çabuk, süratli, hızlı\nEşanlam: sudden, rapid, instant, prompt"
    },

// --- ONAYLAMAK / KABUL ETMEK ---
    {
      "question": "Approve",
      "answer": "Anlamı: Onaylamak\nEşanlam: verify, validate, certify, admit, acknowledge, affirm, confirm"
    },
    {
      "question": "Verify",
      "answer": "Anlamı: Doğrulamak, onaylamak\nEşanlam: approve, validate, certify, admit, acknowledge, affirm, confirm"
    },
    {
      "question": "Validate",
      "answer": "Anlamı: Geçerli kılmak, onaylamak\nEşanlam: verify, approve, certify, admit, acknowledge, affirm, confirm"
    },
    {
      "question": "Certify",
      "answer": "Anlamı: Belgelemek, onaylamak\nEşanlam: verify, validate, approve, admit, acknowledge, affirm, confirm"
    },
    {
      "question": "Admit",
      "answer": "Anlamı: İtiraf etmek, kabul etmek, onaylamak\nEşanlam: verify, validate, certify, approve, acknowledge, affirm, confirm"
    },
    {
      "question": "Acknowledge",
      "answer": "Anlamı: Kabul etmek, onaylamak\nEşanlam: verify, validate, certify, admit, approve, affirm, confirm"
    },
    {
      "question": "Affirm",
      "answer": "Anlamı: Doğrulamak, onaylamak\nEşanlam: verify, validate, certify, admit, acknowledge, approve, confirm"
    },
    {
      "question": "Confirm",
      "answer": "Anlamı: Onaylamak, teyit etmek\nEşanlam: verify, validate, certify, admit, acknowledge, affirm, approve"
    },

    // --- DENEYİMLEMEK ---
    {
      "question": "Undergo",
      "answer": "Anlamı: Başından geçmek, maruz kalmak, deneyimlemek\nEşanlam: experience"
    },
    {
      "question": "Experience",
      "answer": "Anlamı: Deneyimlemek, başından geçmek\nEşanlam: undergo"
    },

    // --- ADAMAK ---
    {
      "question": "Commit",
      "answer": "Anlamı: Adamak, kalkışmak (suç işlemek vb.)\nEşanlam: dedicate, sacrifice, devote\nDetay: commit crime (suç işlemek), commit to (adamak)"
    },
    {
      "question": "Sacrifice",
      "answer": "Anlamı: Feda etmek, adamak\nEşanlam: dedicate, commit, devote"
    },
    {
      "question": "Dedicate",
      "answer": "Anlamı: Adamak, ithaf etmek\nEşanlam: sacrifice, commit, devote"
    },
    {
      "question": "Devote",
      "answer": "Anlamı: Adamak, tahsis etmek\nEşanlam: dedicate, commit, sacrifice"
    },

    // --- KARŞILAŞMAK ---
    {
      "question": "Encounter",
      "answer": "Anlamı: Karşılaşmak, rastlamak\nEşanlam: bump into, run across, face, run into"
    },
    {
      "question": "Bump into",
      "answer": "Anlamı: Çarpışmak, tesadüfen karşılaşmak\nEşanlam: encounter, run across, face, run into"
    },
    {
      "question": "Run across",
      "answer": "Anlamı: Tesadüfen bulmak, karşılaşmak\nEşanlam: encounter, bump into, face, run into"
    },
    {
      "question": "Face",
      "answer": "Anlamı: Yüzleşmek, karşılaşmak\nEşanlam: bump into, run across, encounter, run into"
    },
    {
      "question": "Run into",
      "answer": "Anlamı: Rastlamak, karşılaşmak\nEşanlam: encounter, bump into, run across, face"
    },

    // --- YAYGIN ---
    {
      "question": "Ubiquitous",
      "answer": "Anlamı: Her yerde birden bulunan, yaygın\nEşanlam: common, prevalent"
    },
    {
      "question": "Common",
      "answer": "Anlamı: Yaygın, sıradan, ortak\nEşanlam: ubiquitous, prevalent"
    },
    {
      "question": "Prevalent",
      "answer": "Anlamı: Yaygın, hakim olan\nEşanlam: common, ubiquitous"
    },

    // --- ZORLAYICI ---
    {
      "question": "Elusive",
      "answer": "Anlamı: Zorlu, yakalanması/anlaşılması zor, zorlayıcı\nEşanlam: compelling"
    },
    {
      "question": "Compelling",
      "answer": "Anlamı: Zorlayıcı, ikna edici\nEşanlam: elusive"
    },

    // --- YORUCU ---
    {
      "question": "Arduous",
      "answer": "Anlamı: Yorucu, çetin, güç\nEşanlam: tedious"
    },
    {
      "question": "Tedious",
      "answer": "Anlamı: Yorucu, sıkıcı, bıktırıcı\nEşanlam: arduous"
    },

    // --- TALEP ETMEK / GEREKTİRMEK ---
    {
      "question": "Call for",
      "answer": "Anlamı: Talep etmek, gerektirmek\nEşanlam: require, entail, warrant"
    },
    {
      "question": "Require",
      "answer": "Anlamı: Gerektirmek, ihtiyaç duymak\nEşanlam: call for, entail, warrant"
    },
    {
      "question": "Entail",
      "answer": "Anlamı: Beraberinde getirmek, gerektirmek\nEşanlam: require, call for, warrant"
    },
    {
      "question": "Warrant",
      "answer": "Anlamı: Gerektirmek, haklı çıkarmak, garanti etmek\nEşanlam: require, entail, call for"
    },

    // --- DİĞER KELİMELER ---
    {
      "question": "Immersive",
      "answer": "Anlamı: Sürükleyici, içine çeken"
    },
    {
      "question": "Sparingly",
      "answer": "Anlamı: Seyrek, tutumlu bir şekilde\nEşanlam: infrequently"
    },
    {
      "question": "Bear with",
      "answer": "Anlamı: Katlanmak, dayanmak, sabretmek"
    },
    {
      "question": "Unbearably",
      "answer": "Anlamı: Dayanılmaz bir şekilde, çekilmez biçimde"
    },
    {
      "question": "Get by",
      "answer": "Anlamı: Geçiştirmek, (kıt kanaat) idare etmek"
    },

    // --- GEREKTİRMEK / GEREKLİ KILMAK ---
    {
      "question": "Entail",
      "answer": "Anlamı: Gerekli kılmak, gerektirmek\nEşanlam: necessitate, require, warrant"
    },
    {
      "question": "Necessitate",
      "answer": "Anlamı: Gerekli kılmak, mecbur etmek\nEşanlam: entail, require, warrant"
    },
    {
      "question": "Require",
      "answer": "Anlamı: Gerektirmek, ihtiyaç duymak\nEşanlam: entail, necessitate, warrant"
    },
    {
      "question": "Warrant",
      "answer": "Anlamı: Gerektirmek, garantilemek (ensure)\nEşanlam: entail, necessitate, require\nÖrnek: Warrant attention (Dikkat gerektirmek)"
    },

    // --- DAĞITMAK ---
    {
      "question": "Disperse",
      "answer": "Anlamı: Dağıtmak, dağılmak\nEşanlam: distribute, deliver, dispel, disseminate"
    },
    {
      "question": "Distribute",
      "answer": "Anlamı: Dağıtmak, bölüştürmek\nEşanlam: disperse, deliver, dispel, disseminate"
    },
    {
      "question": "Deliver",
      "answer": "Anlamı: Dağıtmak, teslim etmek\nEşanlam: disperse, distribute, dispel, disseminate"
    },
    {
      "question": "Dispel",
      "answer": "Anlamı: Dağıtmak, gidermek (korku, şüphe vb.)\nEşanlam: disperse, distribute, deliver, disseminate"
    },
    {
      "question": "Disseminate",
      "answer": "Anlamı: Dağıtmak, yaymak (bilgi, fikir vb.)\nEşanlam: disperse, distribute, deliver, dispel"
    },

    // --- YAYMAK ---
    {
      "question": "Spread",
      "answer": "Anlamı: Yaymak, yayılmak\nEşanlam: give off, emit, release\nDetay: spread into"
    },
    {
      "question": "Give off",
      "answer": "Anlamı: Yaymak, salmak (koku, ısı vb.)\nEşanlam: spread, emit, release"
    },
    {
      "question": "Emit",
      "answer": "Anlamı: Yaymak, dışarı vermek\nEşanlam: spread, give off, release"
    },
    {
      "question": "Release",
      "answer": "Anlamı: Yaymak, serbest bırakmak\nEşanlam: spread, give off, emit\nDetay: release into"
    },

    // --- ALIKOYMAK ---
    {
      "question": "Prevent from",
      "answer": "Anlamı: Bir şey yapmaktan alıkoymak, engellemek\nEşanlam: stop from, keep from\nÖrnek: prevent from doing sth"
    },
    {
      "question": "Stop from",
      "answer": "Anlamı: Bir şey yapmaktan alıkoymak, durdurmak\nEşanlam: prevent from, keep from\nÖrnek: stop from doing sth"
    },
    {
      "question": "Keep from",
      "answer": "Anlamı: Bir şey yapmaktan alıkoymak, sakınmak\nEşanlam: prevent from, stop from\nÖrnek: keep from doing sth"
    },

    // --- KORUMAK ---
    {
      "question": "Preserve",
      "answer": "Anlamı: Korumak, muhafaza etmek\nEşanlam: conserve, protect"
    },
    {
      "question": "Conserve",
      "answer": "Anlamı: Korumak, tasarruflu kullanmak\nEşanlam: preserve, protect"
    },
    {
      "question": "Protect",
      "answer": "Anlamı: Korumak, müdafaa etmek\nEşanlam: preserve, conserve"
    },

    // --- GÖSTERMEK / İŞARET ETMEK ---
    {
      "question": "Signify",
      "answer": "Anlamı: Göstermek, işaret etmek\nEşanlam: manifest, indicate, demonstrate, display, illustrate, show"
    },
    {
      "question": "Manifest",
      "answer": "Anlamı: Göstermek, belli etmek\nEşanlam: signify, indicate, demonstrate, display, illustrate, show"
    },
    {
      "question": "Indicate",
      "answer": "Anlamı: Göstermek, belirtmek\nEşanlam: signify, manifest, demonstrate, display, illustrate, show"
    },
    {
      "question": "Demonstrate",
      "answer": "Anlamı: Göstermek, kanıtlamak\nEşanlam: signify, manifest, indicate, display, illustrate, show"
    },
    {
      "question": "Display",
      "answer": "Anlamı: Göstermek, sergilemek\nEşanlam: signify, manifest, indicate, demonstrate, illustrate, show"
    },
    {
      "question": "Illustrate",
      "answer": "Anlamı: Göstermek, örneklerle açıklamak\nEşanlam: signify, manifest, indicate, demonstrate, display, show"
    },

    // --- ELDE ETMEK / EDİNMEK ---
    {
      "question": "Obtain",
      "answer": "Anlamı: Elde etmek, edinmek\nEşanlam: attain, gain, acquire"
    },
    {
      "question": "Attain",
      "answer": "Anlamı: Elde etmek, ulaşmak, başarmak\nEşanlam: obtain, gain, acquire"
    },
    {
      "question": "Gain",
      "answer": "Anlamı: Elde etmek, kazanmak\nEşanlam: obtain, attain, acquire"
    },
    {
      "question": "Acquire",
      "answer": "Anlamı: Elde etmek, edinmek (bilgi, beceri vb.)\nEşanlam: obtain, attain, gain"
    },

    // --- DEĞERLENDİRMEK ---
    {
      "question": "Evaluate",
      "answer": "Anlamı: Değerlendirmek\nEşanlam: assess"
    },
    {
      "question": "Assess",
      "answer": "Anlamı: Değerlendirmek, değer biçmek\nEşanlam: evaluate"
    },

    // --- DİĞER ÖNEMLİ KELİMELER ---
    {
      "question": "Responsible for",
      "answer": "Anlamı: Bir şeyden sorumlu olmak\nÖrnek: responsible for doing sth"
    },
    {
      "question": "Responsible to",
      "answer": "Anlamı: Birine karşı sorumlu olmak\nÖrnek: responsible to somebody"
    },
    {
      "question": "Enact",
      "answer": "Anlamı: Kanunlaştırmak\nDetay: act = kanun"
    },
    {
      "question": "Evacuate",
      "answer": "Anlamı: Tahliye etmek, boşaltmak"
    },
    {
      "question": "Elaborate",
      "answer": "Anlamı: Ayrıntılandırmak, detaylandırmak"
    },
    // --- MÜCADELE ETMEK / ÜSTESİNDEN GELMEK ---
    {
      "question": "Surmount",
      "answer": "Anlamı: Mücadele etmek, üstesinden gelmek\nEşanlam: overcome, tackle, handle, deal with, cope with, struggle"
    },
    {
      "question": "Overcome",
      "answer": "Anlamı: Üstesinden gelmek, aşmak\nEşanlam: surmount, tackle, handle, deal with, cope with, struggle"
    },
    {
      "question": "Tackle",
      "answer": "Anlamı: Çözmeye çalışmak, mücadele etmek\nEşanlam: surmount, overcome, handle, deal with, cope with, struggle"
    },
    {
      "question": "Handle",
      "answer": "Anlamı: Başa çıkmak, halletmek\nEşanlam: surmount, overcome, tackle, deal with, cope with, struggle"
    },
    {
      "question": "Deal with",
      "answer": "Anlamı: Ele almak, başa çıkmak\nEşanlam: surmount, overcome, tackle, handle, cope with, struggle"
    },
    {
      "question": "Cope with",
      "answer": "Anlamı: Başa çıkmak, üstesinden gelmek\nEşanlam: surmount, overcome, tackle, handle, deal with, struggle"
    },
    {
      "question": "Struggle",
      "answer": "Anlamı: Çabalamak, zorluk çekmek, mücadele etmek\nEşanlam: surmount, overcome, tackle, handle, deal with, cope with"
    },

    // --- MEYDANA GELMEK / KAYNAKLANMAK ---
    {
      "question": "Emerge from",
      "answer": "Anlamı: -den meydana gelmek, ortaya çıkmak\nEşanlam: arise from, derive from, stem from, originate from, result from, arise out of"
    },
    {
      "question": "Arise from",
      "answer": "Anlamı: -den kaynaklanmak, meydana gelmek\nEşanlam: emerge from, derive from, stem from, originate from, result from, arise out of"
    },
    {
      "question": "Derive from",
      "answer": "Anlamı: -den türemek, kaynaklanmak\nEşanlam: emerge from, arise from, stem from, originate from, result from, arise out of"
    },
    {
      "question": "Stem from",
      "answer": "Anlamı: -den ileri gelmek, kaynaklanmak\nEşanlam: emerge from, arise from, derive from, originate from, result from, arise out of"
    },
    {
      "question": "Originate from",
      "answer": "Anlamı: -den köken almak, doğmak\nEşanlam: emerge from, arise from, derive from, stem from, result from, arise out of"
    },
    {
      "question": "Result from",
      "answer": "Anlamı: -den kaynaklanmak, sonucu olmak\nEşanlam: emerge from, arise from, derive from, stem from, originate from, arise out of"
    },
    {
      "question": "Arise out of",
      "answer": "Anlamı: -dan ortaya çıkmak\nEşanlam: emerge from, arise from, stem from"
    },

    // --- DAĞITMAK ---
    {
      "question": "Distribute",
      "answer": "Anlamı: Dağıtmak\nEşanlam: disseminate, deliver\nDetay: Genellikle 'evenly/unevenly' (eşit/eşit olmayan bir şekilde) zarflarıyla kullanılır."
    },
    {
      "question": "Disseminate",
      "answer": "Anlamı: Yaymak, dağıtmak (bilgi vb.)\nEşanlam: distribute, deliver"
    },
    {
      "question": "Deliver",
      "answer": "Anlamı: Teslim etmek, dağıtmak\nEşanlam: distribute, disseminate"
    },

    // --- PAYLAŞMAK / TAHSİS ETMEK ---
    {
      "question": "Allocate",
      "answer": "Anlamı: Tahsis etmek, ayırmak, paylaştırmak\nEşanlam: share"
    },
    {
      "question": "Share",
      "answer": "Anlamı: Paylaşmak, paylaştırmak\nEşanlam: allocate"
    },

    // --- ARTTIRMAK ---
    {
      "question": "Enhance",
      "answer": "Anlamı: Arttırmak, geliştirmek (kalite vb.)\nEşanlam: boost, improve"
    },
    {
      "question": "Boost",
      "answer": "Anlamı: Arttırmak, yükseltmek\nEşanlam: enhance, improve"
    },
    {
      "question": "Improve",
      "answer": "Anlamı: Geliştirmek, iyileştirmek, arttırmak\nEşanlam: enhance, boost"
    },

    // --- DİĞER ÖNEMLİ KELİMELER ---
    {
      "question": "Depicting",
      "answer": "Anlamı: Tasvir edilen, betimleyen\nDetay: 'Depict' fiilinin Ving almış halidir."
    },
    {
      "question": "Interpretation",
      "answer": "Anlamı: Yorumlama, çeviri"
    },

    // --- TARTIŞILABİLİR / KESİN OLMAYAN ---
    {
      "question": "Disputable",
      "answer": "Anlamı: Tartışılabilir, kesin olmayan\nEşanlam: questionable, contentious, contradict, controversial, inconclusive"
    },
    {
      "question": "Questionable",
      "answer": "Anlamı: Şüpheli, tartışılabilir\nEşanlam: disputable, contentious, contradict, controversial, inconclusive"
    },
    {
      "question": "Contentious",
      "answer": "Anlamı: Çekişmeli, tartışmalı\nEşanlam: disputable, questionable, contradict, controversial, inconclusive"
    },
    {
      "question": "Contradict",
      "answer": "Anlamı: Çekişmeli, tartışmalı\nEşanlam: disputable, questionable, contentious, controversial, inconclusive"
    },
    {
      "question": "Controversial",
      "answer": "Anlamı: Tartışmalı\nEşanlam: disputable, questionable, contradict, contentious, inconclusive"
    },
    {
      "question": "Inconclusive",
      "answer": "Anlamı: Kesin olmayan, sonuçsuz\nEşanlam: disputable, questionable, contradict, contentious, controversial"
    },
    {
      "question": "Discuss",
      "answer": "Anlamı: Tartışmak, görüşmek\nEşanlam: debate"
    },
    {
      "question": "Debate",
      "answer": "Anlamı: Tartışmak, müzakere etmek\nEşanlam: discuss"
    },

    // --- MUĞLAK / BELİRSİZ ---
    {
      "question": "Ambiguous",
      "answer": "Anlamı: Muğlak, belirsiz\nEşanlam: obscure, vague, uncertain"
    },
    {
      "question": "Obscure",
      "answer": "Anlamı: Muğlak, anlaşılması güç\nEşanlam: ambiguous, vague, uncertain"
    },
    {
      "question": "Vague",
      "answer": "Anlamı: Belirsiz, hayal meyal\nEşanlam: ambiguous, obscure, uncertain"
    },
    {
      "question": "Uncertain",
      "answer": "Anlamı: Kesin olmayan, belirsiz\nEşanlam: ambiguous, obscure, vague"
    },

    // --- BOŞUNA / BEYHUDE ---
    {
      "question": "Futile",
      "answer": "Anlamı: Boşuna, beyhude\nEşanlam: vain"
    },
    {
      "question": "Vain",
      "answer": "Anlamı: Boşuna, beyhude (in vain)\nEşanlam: futile"
    },

    // --- GELENEKSEL ---
    {
      "question": "Conventional",
      "answer": "Anlamı: Geleneksel, alışılagelmiş\nEşanlam: traditional"
    },
    {
      "question": "Traditional",
      "answer": "Anlamı: Geleneksel\nEşanlam: conventional"
    },

    // --- SERT ---
    {
      "question": "Harsh",
      "answer": "Anlamı: Sert, kaba, acımasız\nEşanlam: severe, tough"
    },
    {
      "question": "Severe",
      "answer": "Anlamı: Sert, şiddetli\nEşanlam: harsh, tough"
    },
    {
      "question": "Tough",
      "answer": "Anlamı: Zorlu, sert, dayanıklı\nEşanlam: harsh, severe"
    },

    // --- YETERLİ ---
    {
      "question": "Adequate",
      "answer": "Anlamı: Yeterli\nEşanlam: enough, sufficient"
    },
    {
      "question": "Enough",
      "answer": "Anlamı: Yeterli, kafi\nEşanlam: adequate, sufficient"
    },
    {
      "question": "Sufficient",
      "answer": "Anlamı: Yeterli\nEşanlam: adequate, enough"
    },

    // --- ZORUNLU ---
    {
      "question": "Compulsory",
      "answer": "Anlamı: Zorunlu, mecburi\nEşanlam: imperative, mandatory, compulsive, obligatory"
    },
    {
      "question": "Imperative",
      "answer": "Anlamı: Zorunlu, elzem\nEşanlam: compulsory, mandatory, compulsive, obligatory"
    },
    {
      "question": "Mandatory",
      "answer": "Anlamı: Zorunlu, şart\nEşanlam: compulsory, imperative, compulsive, obligatory"
    },
    {
      "question": "Compulsive",
      "answer": "Anlamı: Zorlayıcı, dürtüsel (zorunlu)\nEşanlam: compulsory, imperative, mandatory, obligatory"
    },
    {
      "question": "Obligatory",
      "answer": "Anlamı: Zorunlu, mecburi\nEşanlam: compulsory, imperative, mandatory, compulsive"
    },

    // --- TEMEL / GELİŞMEK ---
    {
      "question": "Fundamental",
      "answer": "Anlamı: Temel, esas\nEşanlam: basic, essential"
    },
    {
      "question": "Flourished",
      "answer": "Anlamı: Gelişti, büyüdü, serpildi"
    },

    // --- İMA ETMEK / GİZLİ ANLAM ---
    {
      "question": "Imply",
      "answer": "Anlamı: İma etmek, anlamına gelmek"
    },
    {
      "question": "Implicit",
      "answer": "Anlamı: Üstü örtülü, imalı, kesin olarak ifade edilmemiş"
    },
    {
      "question": "Subtle",
      "answer": "Anlamı: İlk göze çarpmayan, ince, zor fark edilen"
    },

    {
      "question": "Indispensable",
      "answer": "Anlamı: Vaz geçilemeyen, zorunlu"
    },
    // --- ANLAMAK / ÇÖZMEK (Phrasal Verbs) ---
    {
      "question": "Take in",
      "answer": "Anlamı: Anlamak, kavramak, içermek\nEşanlam: figure out, make out, find out, grasp, comprehend, sort out, work out"
    },
    {
      "question": "Figure out",
      "answer": "Anlamı: Çözmek, anlamak\nEşanlam: take in, make out, find out, grasp, comprehend, sort out, work out"
    },
    {
      "question": "Make out",
      "answer": "Anlamı: Anlamak, fark etmek (zorlukla)\nEşanlam: take in, figure out, find out, grasp, comprehend, sort out, work out"
    },
    {
      "question": "Find out",
      "answer": "Anlamı: Öğrenmek, bulmak, anlamak\nEşanlam: take in, figure out, make out, grasp, comprehend, sort out, work out"
    },
    {
      "question": "Grasp",
      "answer": "Anlamı: Kavramak, anlamak\nEşanlam: take in, figure out, make out, find out, comprehend, sort out, work out"
    },
    {
      "question": "Comprehend",
      "answer": "Anlamı: İdrak etmek, anlamak\nEşanlam: take in, figure out, make out, find out, grasp, sort out, work out"
    },
    {
      "question": "Sort out",
      "answer": "Anlamı: Çözmek, halletmek, sınıflandırmak\nEşanlam: take in, figure out, make out, find out, grasp, comprehend, work out"
    },
    {
      "question": "Work out",
      "answer": "Anlamı: Çıkarım yapmak, çözmek, antrenman yapmak\nEşanlam: take in, figure out, make out, find out, grasp, comprehend, sort out"
    },

    // --- DİĞER "TAKE" FİİLLERİ ---
    {
      "question": "Take off",
      "answer": "Anlamı: 1) Uçağın havalanması 2) Popüler olmak, aniden başarılı olmak 3) Kıyafet çıkarmak"
    },
    {
      "question": "Take up",
      "answer": "Anlamı: Hobi edinmek, bir şeye başlamak, yer/zaman kaplamak"
    },

    // --- DIŞLAMAK / HARİÇ TUTMAK ---
    {
      "question": "Take out",
      "answer": "Anlamı: Çıkarmak, dışlamak\nEşanlam: leave out, exclude"
    },
    {
      "question": "Leave out",
      "answer": "Anlamı: Dışarıda bırakmak, dahil etmemek\nEşanlam: take out, exclude"
    },
    {
      "question": "Exclude",
      "answer": "Anlamı: Hariç tutmak, dışlamak\nEşanlam: take out, leave out"
    },

    // --- BENİMSEMEK / ÜSTLENMEK ---
    {
      "question": "Take on",
      "answer": "Anlamı: Üstlenmek, benimsemek (sorumluluk vb.)\nEşanlam: take over, embark on"
    },
    {
      "question": "Take over",
      "answer": "Anlamı: Devralmak, üstlenmek\nEşanlam: take on, embark on"
    },
    {
      "question": "Embark on",
      "answer": "Anlamı: Başlamak, girişmek (set off)\nEşanlam: take on, take over"
    },

    // --- ODAKLANMAK ---
    {
      "question": "Center on",
      "answer": "Anlamı: Merkeze almak, odaklanmak\nEşanlam: dwell on, focus on"
    },
    {
      "question": "Dwell on",
      "answer": "Anlamı: Üzerine aşırı düşünmek, durmak\nEşanlam: center on, focus on"
    },
    {
      "question": "Focus on",
      "answer": "Anlamı: Odaklanmak\nEşanlam: center on, dwell on"
    },

    // --- VAZGEÇİLEBİLİR ---
    {
      "question": "Dispensable",
      "answer": "Anlamı: Vazgeçilebilir, zorunlu olmayan\nDetay: Zıt anlamlısı 'Indispensable' (Vazgeçilmez)"
    },

    // --- ESKİ / DEMODE ---
    {
      "question": "Obsolete",
      "answer": "Anlamı: Demode, modası geçmiş, eski\nEşanlam: out of date"
    },
    {
      "question": "Out of date",
      "answer": "Anlamı: Tarihi geçmiş, eski\nEşanlam: obsolete"
    },

    // --- KALICI ---
    {
      "question": "Abiding",
      "answer": "Anlamı: Kalıcı, sürekli\nEşanlam: permanent, persistent"
    },
    {
      "question": "Permanent",
      "answer": "Anlamı: Kalıcı, daimi\nEşanlam: abiding, persistent\nDetay: Zıt anlamlısı 'Temporary' (Geçici)"
    },
    {
      "question": "Persistent",
      "answer": "Anlamı: Israrcı, kalıcı, sürekli\nEşanlam: abiding, permanent"
    },

    // --- HASSAS / SAVUNMASIZ ---
    {
      "question": "Vulnerable",
      "answer": "Anlamı: Savunmasız, hassas\nEşanlam: susceptible, fragile, sensitive, delicate (to)"
    },
    {
      "question": "Susceptible",
      "answer": "Anlamı: Duyarlı, kolay etkilenen\nEşanlam: vulnerable, fragile, sensitive, delicate (to)"
    },
    {
      "question": "Fragile",
      "answer": "Anlamı: Kırılgan, hassas\nEşanlam: vulnerable, susceptible, sensitive, delicate (to)"
    },
    {
      "question": "Sensitive",
      "answer": "Anlamı: Hassas, duyarlı\nEşanlam: vulnerable, susceptible, fragile, delicate (to)"
    },
    {
      "question": "Delicate",
      "answer": "Anlamı: Narin, hassas\nEşanlam: vulnerable, susceptible, fragile, sensitive\nDetay: Genellikle 'to' edatı ile kullanılır (delicate to)."
    },

    // --- ZORLU / BIKTIRICI ---
    {
      "question": "Arduous",
      "answer": "Anlamı: Zorlu, çetin\nEşanlam: tedious, elusive, debilitating"
    },
    {
      "question": "Tedious",
      "answer": "Anlamı: Bıktırıcı, usandırıcı, sıkıcı\nEşanlam: arduous, elusive, debilitating"
    },
    {
      "question": "Elusive",
      "answer": "Anlamı: Zorlu, yakalanması/anlaşılması zor\nEşanlam: arduous, tedious, debilitating"
    },
    {
      "question": "Debilitating",
      "answer": "Anlamı: Zayıflatıcı, zorlu, takatten düşürücü\nEşanlam: arduous, tedious, elusive"
    },

    // --- İLETİŞİM / İLİŞKİ ---
    {
      "question": "Get along with",
      "answer": "Anlamı: ...ile iyi geçinmek\nEşanlam: go along with"
    },
    {
      "question": "Go along with",
      "answer": "Anlamı: ...ile iyi geçinmek, onaylamak\nEşanlam: get along with"
    },
    {
      "question": "Get away with",
      "answer": "Anlamı: Yanına kâr kalmak, ceza almadan kurtulmak"
    },

    // --- UZAK DURMAK ---
    {
      "question": "Abstain from",
      "answer": "Anlamı: -den uzak durmak, kaçınmak\nEşanlam: refrain from, avoid from"
    },
    {
      "question": "Refrain from",
      "answer": "Anlamı: -den sakınmak, uzak durmak\nEşanlam: abstain from, avoid from"
    },
    {
      "question": "Avoid from",
      "answer": "Anlamı: -den kaçınmak\nEşanlam: abstain from, refrain from"
    },

    // --- SINIFLANDIRMAK / BÖLMEK ---
    {
      "question": "Classify into",
      "answer": "Anlamı: -e sınıflandırmak\nEşanlam: divide into, fall into, separate into, break down"
    },
    {
      "question": "Divide into",
      "answer": "Anlamı: Bölmek, ayırmak\nEşanlam: classify into, fall into, separate into, break down"
    },
    {
      "question": "Fall into",
      "answer": "Anlamı: Sınıfına girmek, bölünmek\nEşanlam: classify into, divide into, separate into, break down"
    },
    {
      "question": "Separate into",
      "answer": "Anlamı: Ayırmak, parçalara ayırmak\nEşanlam: classify into, divide into, fall into, break down"
    },
    {
      "question": "Break down",
      "answer": "Anlamı: Kırmak, parçalamak, yok etmek, bozulmak\nEşanlam: classify into, divide into, fall into, separate into"
    },

    // --- UYGUN / MAKUL ---
    {
      "question": "Proper",
      "answer": "Anlamı: Uygun, düzgün\nEşanlam: suitable, convenient, appropriate"
    },
    {
      "question": "Suitable",
      "answer": "Anlamı: Uygun, elverişli\nEşanlam: proper, convenient, appropriate"
    },
    {
      "question": "Convenient",
      "answer": "Anlamı: Uygun, kullanışlı\nEşanlam: proper, suitable, appropriate"
    },
    {
      "question": "Appropriate",
      "answer": "Anlamı: Uygun, yerinde\nEşanlam: proper, suitable, convenient"
    },

    // --- AKLA YATKIN / MANTIKLI ---
    {
      "question": "Plausible",
      "answer": "Anlamı: Akla yatkın, makul\nEşanlam: rational, logical, reasonable"
    },
    {
      "question": "Rational",
      "answer": "Anlamı: Akılcı, mantıklı\nEşanlam: plausible, logical, reasonable"
    },
    {
      "question": "Logical",
      "answer": "Anlamı: Mantıklı\nEşanlam: plausible, rational, reasonable"
    },
    {
      "question": "Reasonable",
      "answer": "Anlamı: Makul, mantıklı\nEşanlam: plausible, rational, logical"
    },

    // --- DOĞRU / KESİN ---
    {
      "question": "Precise",
      "answer": "Anlamı: Kesin, tam, doğru\nEşanlam: accurate, conclusive"
    },
    {
      "question": "Accurate",
      "answer": "Anlamı: Doğru, isabetli\nEşanlam: precise, conclusive"
    },
    {
      "question": "Conclusive",
      "answer": "Anlamı: Kesin, son, inandırıcı\nEşanlam: precise, accurate\nÖrnek: Conclusive evidence (Kesin kanıt)"
    },

    // --- EŞİ GÖRÜLMEMİŞ / GERİ DÖNÜLMEZ ---
    {
      "question": "Unprecedented",
      "answer": "Anlamı: Eşi benzeri görülmemiş\nEşanlam: a level of precise"
    },
    {
      "question": "Irreparably",
      "answer": "Anlamı: Onarılamaz/eskiye döndürülemez biçimde\nEşanlam: irreversible"
    },
    {
      "question": "Irreversible",
      "answer": "Anlamı: Geri döndürülemez\nEşanlam: irreparably"
    },
    {
      "question": "Reverse",
      "answer": "Anlamı: Tersine çevirmek, geri gitmek"
    },

    // --- AYIRT ETMEK ---
    {
      "question": "Distinguish",
      "answer": "Anlamı: Ayırt etmek\nEşanlam: distinct from"
    },
    {
      "question": "Distinct from",
      "answer": "Anlamı: -den farklı, ayırt edici\nEşanlam: distinguish"
    },
    {
      "question": "Distinctive",
      "answer": "Anlamı: Ayırt edici, belirgin"
    },

    // --- VAZGEÇİLMEZ / HAYATİ ---
    {
      "question": "Indispensable",
      "answer": "Anlamı: Vazgeçilmez\nEşanlam: vital, pivotal, essential"
    },
    {
      "question": "Vital",
      "answer": "Anlamı: Hayati, çok önemli\nEşanlam: indispensable, pivotal, essential"
    },
    {
      "question": "Pivotal",
      "answer": "Anlamı: Merkezi, çok önemli, eksen\nEşanlam: indispensable, vital, essential"
    },
    {
      "question": "Essential",
      "answer": "Anlamı: Gerekli, temel, elzem\nEşanlam: indispensable, vital, pivotal"
    },

    // --- KÂR / VERİM ---
    {
      "question": "Profitable",
      "answer": "Anlamı: Kârlı\nDetay: İsim hali 'Profit' (Kâr), olumsuzu 'Unprofitable' (Kârsız)."
    },
    {
      "question": "Prolific",
      "answer": "Anlamı: Verimli, üretken"
    },

    // --- KOLAYLAŞTIRMAK / TESİS ---
    {
      "question": "Facilitate",
      "answer": "Anlamı: Kolaylaştırmak"
    },
    {
      "question": "Facility",
      "answer": "Anlamı: Tesis, imkan, olanak"
    },
    {
      "question": "Feasible",
      "answer": "Anlamı: Uygulanabilir, yapılabilir\nEşanlam: viable"
    },
    {
      "question": "Viable",
      "answer": "Anlamı: Uygulanabilir, yaşayabilir\nEşanlam: feasible"
    },

    // --- KAPSAMLI / DETAYLI ---
    {
      "question": "Comprehensive",
      "answer": "Anlamı: Kapsamlı, detaylı\nEşanlam: elaborate, meticulous, painstaking"
    },
    {
      "question": "Elaborate",
      "answer": "Anlamı: Detaylandırmak, ayrıntılı\nEşanlam: comprehensive, meticulous, painstaking"
    },
    {
      "question": "Meticulous",
      "answer": "Anlamı: Titiz, kılı kırk yaran\nEşanlam: comprehensive, elaborate, painstaking"
    },
    {
      "question": "Painstaking",
      "answer": "Anlamı: Özenli, çok dikkatli\nEşanlam: comprehensive, elaborate, meticulous"
    },
    {
      "question": "Thoroughly",
      "answer": "Anlamı: Detaylıca, derinlemesine (Zarf)"
    },

    // --- DİĞER SIFATLAR & FİİLLER ---
    {
      "question": "Accessible",
      "answer": "Anlamı: Erişilebilir, ulaşılabilir"
    },
    {
      "question": "Variable",
      "answer": "Anlamı: Değişken (Sıfat/İsim)\nEşanlam: vary (Fiil: değişmek, farklılık göstermek)"
    },
    {
      "question": "Conclude",
      "answer": "Anlamı: Sonuca varmak, sonuçlandırmak"
    },
    {
      "question": "Superficial",
      "answer": "Anlamı: Yüzeysel, üstünkörü"
    },
    {
      "question": "Manageable",
      "answer": "Anlamı: Yönetilebilir, idare edilebilir"
    },

    // --- BOŞUNA / BEYHUDE ---
    {
      "question": "Vain",
      "answer": "Anlamı: Boşuna, beyhude (in vain)\nEşanlam: futile, (vain attempts: boş girişimler)"
    },
    {
      "question": "Futile",
      "answer": "Anlamı: Nafile, boşuna\nEşanlam: vain"
    },

    // --- ÖLÜMCÜL / YOĞUN ---
    {
      "question": "Terminal",
      "answer": "Anlamı: Ölümcül, son aşama\nEşanlam: fatal"
    },
    {
      "question": "Fatal",
      "answer": "Anlamı: Ölümcül, kaçınılmaz\nEşanlam: terminal"
    },
    {
      "question": "Extensive",
      "answer": "Anlamı: Yoğun, geniş çaplı"
    },
    {
      "question": "Successive",
      "answer": "Anlamı: Ardışık, peşi sıra"
    },
    {
      "question": "Insurmountable",
      "answer": "Anlamı: Aşılamaz, çözülemeyen"
    },

    // --- TUTKU / ARZU ---
    {
      "question": "Ambition",
      "answer": "Anlamı: Hırs, tutku\nEşanlam: desire, willing, eager"
    },
    {
      "question": "Desire",
      "answer": "Anlamı: Arzu, istek\nEşanlam: ambition, willing, eager"
    },
    {
      "question": "Willing",
      "answer": "Anlamı: İstekli, gönüllü\nEşanlam: ambition, desire, eager"
    },
    {
      "question": "Eager",
      "answer": "Anlamı: İstekli, hevesli\nEşanlam: ambition, desire, willing"
    },

    // --- KISITLAMAK ---
    {
      "question": "Restrictive",
      "answer": "Anlamı: Kısıtlayıcı\nEşanlam: constrain, restrain, strict, limit"
    },
    {
      "question": "Constrain",
      "answer": "Anlamı: Kısıtlamak, zorlamak\nEşanlam: restrictive, restrain, strict, limit"
    },
    {
      "question": "Restrain",
      "answer": "Anlamı: Dizginlemek, zapt etmek, kısıtlamak\nEşanlam: restrictive, constrain, strict, limit"
    },
    {
      "question": "Strict",
      "answer": "Anlamı: Katı, sıkı\nEşanlam: restrictive, constrain, restrain, limit"
    },
    {
      "question": "Limit",
      "answer": "Anlamı: Sınır, sınırlamak\nEşanlam: restrictive, constrain, restrain, strict"
    }
]    ;
//--- SEBEP BAĞLAÇLARI (Cümle Alanlar) ---
static final List<Map<String, String>> baglaclarPaketi = [

    {
      "question": "As",
      "answer": "Anlamı: İçin, çünkü, -den dolayı\nEşanlam: since, because, now that, given that, seeing that, in that\nDetay: Kendisinden sonra tam cümle (fiil) alır."
    },
    {
      "question": "Since",
      "answer": "Anlamı: İçin, çünkü, -den dolayı\nEşanlam: as, because, now that, given that, seeing that, in that\nDetay: Kendisinden sonra tam cümle (fiil) alır."
    },
    {
      "question": "Because",
      "answer": "Anlamı: İçin, çünkü, -den dolayı\nEşanlam: as, since, now that, given that, seeing that, in that\nDetay: Kendisinden sonra tam cümle (fiil) alır."
    },
    {
      "question": "Now that",
      "answer": "Anlamı: Madem ki, -dığı için, çünkü\nEşanlam: as, since, because, given that, seeing that, in that\nDetay: Kendisinden sonra tam cümle (fiil) alır."
    },
    {
      "question": "Given that",
      "answer": "Anlamı: -den dolayı, farz edersek\nEşanlam: as, since, because, now that, seeing that, in that\nDetay: Kendisinden sonra tam cümle (fiil) alır."
    },
    {
      "question": "Seeing that",
      "answer": "Anlamı: -dığına göre, madem ki\nEşanlam: as, since, because, now that, given that, in that\nDetay: Kendisinden sonra tam cümle (fiil) alır."
    },
    {
      "question": "In that",
      "answer": "Anlamı: Bakımından, şu açıdan, çünkü\nEşanlam: as, since, because, now that, given that, seeing that\nDetay: Kendisinden sonra tam cümle (fiil) alır."
    },

    // --- SONUÇ BAĞLAÇLARI ---
    {
      "question": "Thus",
      "answer": "Anlamı: Bu nedenle, bu yüzden\nEşanlam: therefore, hence, thereby, so"
    },
    {
      "question": "Therefore",
      "answer": "Anlamı: Bu nedenle, bu yüzden\nEşanlam: thus, hence, thereby, so"
    },
    {
      "question": "Hence",
      "answer": "Anlamı: Bu nedenle, bundan dolayı\nEşanlam: thus, therefore, thereby, so"
    },
    {
      "question": "Thereby",
      "answer": "Anlamı: Böylece, bu sayede, bu nedenle\nEşanlam: thus, therefore, hence, so"
    },
    {
      "question": "So",
      "answer": "Anlamı: Bu yüzden, bu nedenle\nEşanlam: thus, therefore, hence, thereby"
    },

    // --- SEBEP BAĞLAÇLARI (İsim Alanlar) ---
    {
      "question": "Because of",
      "answer": "Anlamı: -den dolayı, yüzünden\nEşanlam: owing to, due to, on account of, on the ground of\nDetay: Kendisinden sonra cümle DEĞİL, isim (noun) alırlar."
    },
    {
      "question": "Owing to",
      "answer": "Anlamı: -den dolayı, yüzünden\nEşanlam: because of, due to, on account of, on the ground of\nDetay: Kendisinden sonra cümle DEĞİL, isim (noun) alırlar."
    },
    {
      "question": "Due to",
      "answer": "Anlamı: -den dolayı, yüzünden\nEşanlam: because of, owing to, on account of, on the ground of\nDetay: Kendisinden sonra cümle DEĞİL, isim (noun) alırlar."
    },
    {
      "question": "On account of",
      "answer": "Anlamı: -den dolayı, yüzünden\nEşanlam: because of, owing to, due to, on the ground of\nDetay: Kendisinden sonra cümle DEĞİL, isim (noun) alırlar."
    },
    {
      "question": "On the ground of",
      "answer": "Anlamı: -e dayanarak, -den dolayı\nEşanlam: because of, owing to, due to, on account of\nDetay: Kendisinden sonra cümle DEĞİL, isim (noun) alırlar."
    },

    // --- DİĞER BAĞLAÇLAR ---
    {
      "question": "In view of",
      "answer": "Anlamı: Göz önüne alındığında\nEşanlam: given"
    },
    {
      "question": "Given",
      "answer": "Anlamı: Göz önüne alındığında, farz edersek\nEşanlam: in view of"
    },
    {
      "question": "As a result of",
      "answer": "Anlamı: Sonuç olarak, -in sonucu olarak\nEşanlam: as a consequence of"
    },
    {
      "question": "As a consequence of",
      "answer": "Anlamı: Sonuç olarak, -in sonucu olarak\nEşanlam: as a result of"
    },
    {
      "question": "Thanks to",
      "answer": "Anlamı: Sayesinde, -den dolayı"
    },
    {
      "question": "Eventually",
      "answer": "Anlamı: Nihayetinde, sonunda\nEşanlam: as a result"
    },
    {
      "question": "By means of",
      "answer": "Anlamı: Vasıtasıyla, aracılığıyla"
    },
  // --- AMACIYLA / UĞRUNA / -SIN DİYE ---
  {
    "question": "With the aim of",
    "answer": "Anlamı: Amacıyla"
  },
  {
    "question": "With the aid of",
    "answer": "Anlamı: Yardımıyla\nEşanlam: with the help of, thanks to, by means of"
  },
  {
    "question": "With the help of",
    "answer": "Anlamı: Yardımıyla\nEşanlam: with the aid of, thanks to, by means of"
  },
  {
    "question": "Thanks to",
    "answer": "Anlamı: Sayesinde, yardımıyla\nEşanlam: with the aid of, with the help of, by means of"
  },
  {
    "question": "By means of",
    "answer": "Anlamı: Vasıtasıyla, aracılığıyla\nEşanlam: with the aid of, with the help of, thanks to"
  },
  {
    "question": "So that",
    "answer": "Anlamı: -sın diye, amacıyla\nEşanlam: in order that\nDetay: Olumsuz bağlamda (kötü bir şey olmasın diye) nadir kullanılır."
  },
  {
    "question": "In order that",
    "answer": "Anlamı: -sın diye\nEşanlam: so that"
  },
  {
    "question": "With the purpose of",
    "answer": "Anlamı: Amacıyla\nEşanlam: with the aim of"
  },
  {
    "question": "In search of",
    "answer": "Anlamı: Arayışında\nEşanlam: in pursuit of"
  },
  {
    "question": "In pursuit of",
    "answer": "Anlamı: Peşinde, arayışında\nEşanlam: in search of"
  },
  {
    "question": "For the sake of",
    "answer": "Anlamı: Uğruna, hatırına\nEşanlam: on behalf of"
  },
  {
    "question": "On behalf of",
    "answer": "Anlamı: Adına, namına\nEşanlam: for the sake of"
  },

  // --- UYUMLU / PARALEL (İsim - Durum Bağlaçları) ---
  {
    "question": "In conjunction with",
    "answer": "Anlamı: -ile bağlantılı olarak, birlikte\nEşanlam: in line with, in accordance with"
  },
  {
    "question": "In line with",
    "answer": "Anlamı: -ile uyumlu, paralel\nEşanlam: in conjunction with, in accordance with"
  },
  {
    "question": "In accordance with",
    "answer": "Anlamı: -ile uyumlu, -e uygun olarak\nEşanlam: in conjunction with, in line with"
  },

  // --- UYUM SAĞLAMAK (Fiiller) ---
  {
    "question": "Comply with",
    "answer": "Anlamı: -ile uyumlu olmak, itaat etmek\nEşanlam: conform with, align with"
  },
  {
    "question": "Conform with",
    "answer": "Anlamı: -ile uyumlu olmak, uymak\nEşanlam: comply with, align with"
  },
  {
    "question": "Align with",
    "answer": "Anlamı: -ile aynı hizada olmak, uyumlu olmak\nEşanlam: comply with, conform with"
  },

  // --- ZAMAN BAĞLAÇLARI (Dığında / Ermez) ---
  {
    "question": "Once",
    "answer": "Anlamı: -dığında, -den sonra, er/armaz\nEşanlam: when, after, as soon as"
  },
  {
    "question": "When",
    "answer": "Anlamı: -dığında, -dığı zaman\nEşanlam: once"
  },
  {
    "question": "After",
    "answer": "Anlamı: -den sonra\nEşanlam: once"
  },
  {
    "question": "As soon as",
    "answer": "Anlamı: -er ermez (hemen sonra)\nEşanlam: once, no sooner...than, hardly...when, barely...when, scarcely...when"
  },
  {
    "question": "No sooner ... than",
    "answer": "Anlamı: Tam ...-mıştı ki ... oldu (-er ermez)\nEşanlam: as soon as, hardly...when, barely...when, scarcely...when"
  },
  {
    "question": "Hardly ... when",
    "answer": "Anlamı: Tam ...-mıştı ki ... oldu (-er ermez)\nEşanlam: as soon as, no sooner...than, barely...when, scarcely...when"
  },
  {
    "question": "Barely ... when",
    "answer": "Anlamı: Tam ...-mıştı ki ... oldu (-er ermez)\nEşanlam: as soon as, no sooner...than, hardly...when, scarcely...when"
  },
  {
    "question": "Scarcely ... when",
    "answer": "Anlamı: Tam ...-mıştı ki ... oldu (-er ermez)\nEşanlam: as soon as, no sooner...than, hardly...when, barely...when"
  },

  // --- İLE İLGİLİ / HAKKINDA ---
  {
    "question": "In relation to",
    "answer": "Anlamı: -ile ilgili olarak, hakkında\nEşanlam: regarding, concerning, with respect to, with reference to, as regards, as to, about"
  },
  {
    "question": "Regarding",
    "answer": "Anlamı: -ile ilgili, hakkında\nEşanlam: in relation to, concerning, with respect to, with reference to, as regards, as to, about"
  },
  {
    "question": "Concerning",
    "answer": "Anlamı: -ile ilgili, hakkında\nEşanlam: in relation to, regarding, with respect to, with reference to, as regards, as to, about"
  },
  {
    "question": "With respect to",
    "answer": "Anlamı: -e gelince, -ile ilgili olarak\nEşanlam: in relation to, regarding, concerning, with reference to, as regards, as to, about"
  },
  {
    "question": "With reference to",
    "answer": "Anlamı: -e atıfta bulunarak, -ile ilgili\nEşanlam: in relation to, regarding, concerning, with respect to, as regards, as to, about"
  },
  {
    "question": "As regards",
    "answer": "Anlamı: -e gelince, ile ilgili\nEşanlam: in relation to, regarding, concerning, with respect to, with reference to, as to, about"
  },
  {
    "question": "As to",
    "answer": "Anlamı: -e dair, -ile ilgili\nEşanlam: in relation to, regarding, concerning, with respect to, with reference to, as regards, about"
  },
  {
    "question": "About",
    "answer": "Anlamı: Hakkında, ile ilgili\nEşanlam: in relation to, regarding, concerning, with respect to, with reference to, as regards, as to"
  },
  {
    "question": "In terms of",
    "answer": "Anlamı: Bakımından, açısından"
  },

  // --- ZITLIK / AKSİNE ---
  {
    "question": "Contrary to",
    "answer": "Anlamı: -in aksine\nEşanlam: in contrast to, as opposed to\nDetay: Genellikle 'common belief, popular belief' ifadeleriyle birlikte zıtlığa gider."
  },
  {
    "question": "In contrast to",
    "answer": "Anlamı: -in aksine, -e kıyasla\nEşanlam: contrary to, as opposed to"
  },
  {
    "question": "As opposed to",
    "answer": "Anlamı: -in aksine, -den farklı olarak\nEşanlam: contrary to, in contrast to"
  },
  // --- KOŞUL / ŞART (Eğer) ---
  {
    "question": "If",
    "answer": "Anlamı: Eğer\nEşanlam: supposing that, only if, provided that, providing that, as long as, on condition that"
  },
  {
    "question": "Supposing that",
    "answer": "Anlamı: Farz edelim ki, eğer\nEşanlam: if, only if, provided that, providing that, as long as, on condition that"
  },
  {
    "question": "Only if",
    "answer": "Anlamı: Sadece eğer, şartıyla\nEşanlam: if, supposing that, provided that, providing that, as long as, on condition that"
  },
  {
    "question": "Provided that",
    "answer": "Anlamı: Şartıyla, eğer\nEşanlam: if, supposing that, only if, providing that, as long as, on condition that"
  },
  {
    "question": "Providing that",
    "answer": "Anlamı: Şartıyla\nEşanlam: if, supposing that, only if, provided that, as long as, on condition that"
  },
  {
    "question": "As long as",
    "answer": "Anlamı: -dığı sürece, şartıyla\nEşanlam: if, supposing that, only if, provided that, providing that, on condition that"
  },
  {
    "question": "On condition that",
    "answer": "Anlamı: Şartıyla\nEşanlam: if, supposing that, only if, provided that, providing that, as long as"
  },
  {
    "question": "Unless",
    "answer": "Anlamı: -medikçe, -mezse (if not)\nDetay: Bulunduğu cümle (+) yapıda olsa da anlamca (-) olur."
  },
  {
    "question": "Otherwise",
    "answer": "Anlamı: Aksi takdirde, yoksa\nDetay: Kendisinden sonra genellikle 'will, would, be going to' gelir."
  },
  {
    "question": "If only",
    "answer": "Anlamı: Keşke"
  },
  {
    "question": "Wherever",
    "answer": "Anlamı: Her nerede olursa olsun"
  },
  // --- ZITLIK / İKEN / RAĞMEN ---
  {
    "question": "While",
    "answer": "Anlamı: -iken, -dığı halde (Zıtlık / Zaman)\nEşanlam: whereas"
  },
  {
    "question": "Whereas",
    "answer": "Anlamı: Oysa, -iken (Kıyaslama zıtlığı)\nEşanlam: while"
  },
  {
    "question": "Although",
    "answer": "Anlamı: -e rağmen\nEşanlam: even though, much as, though, despite, in spite of, notwithstanding, albeit"
  },
  {
    "question": "Even though",
    "answer": "Anlamı: -e rağmen\nEşanlam: although, much as, though, despite, in spite of"
  },
  {
    "question": "Even if",
    "answer": "Anlamı: -sa bile (Zıtlık)\nEşanlam: even so (yine de)"
  },
  {
    "question": "Even so",
    "answer": "Anlamı: Öyle olsa bile, yine de\nEşanlam: even if (-sa bile)"
  },
  {
    "question": "Despite / In spite of",
    "answer": "Anlamı: -e rağmen\nDetay: Kendisinden sonra cümle DEĞİL, isim veya Ving alırlar."
  },
  // --- EK OLARAK / AYRICA ---
  {
    "question": "In addition (to)",
    "answer": "Anlamı: Ek olarak, ilaveten\nEşanlam: besides, along with, together with, furthermore, moreover"
  },
  {
    "question": "Besides",
    "answer": "Anlamı: Ayrıca, -in yanı sıra\nEşanlam: in addition, along with, together with, furthermore, moreover"
  },
  {
    "question": "Along with",
    "answer": "Anlamı: -ile birlikte, -in yanı sıra\nEşanlam: in addition, besides, together with, furthermore, moreover"
  },
  {
    "question": "Together with",
    "answer": "Anlamı: -ile beraber, ek olarak\nEşanlam: in addition, besides, along with, furthermore, moreover"
  },
  {
    "question": "Furthermore",
    "answer": "Anlamı: Dahası, üstelik\nEşanlam: in addition, besides, along with, together with, moreover"
  },
  {
    "question": "Moreover",
    "answer": "Anlamı: Dahası, ayrıca\nEşanlam: in addition, besides, along with, together with, furthermore"
  },
  // --- KISACA / YANİ ---
  {
    "question": "In brief",
    "answer": "Anlamı: Kısaca, özetle\nEşanlam: to sum up, briefly"
  },
  {
    "question": "To sum up",
    "answer": "Anlamı: Özetlemek gerekirse\nEşanlam: in brief, briefly"
  },
  {
    "question": "Briefly",
    "answer": "Anlamı: Kısaca\nEşanlam: in brief, to sum up"
  },
  {
    "question": "That is",
    "answer": "Anlamı: Yani, demek ki\nEşanlam: namely"
  },
  {
    "question": "Namely",
    "answer": "Anlamı: Yani, şöyle ki\nEşanlam: that is"
  },
  // --- İKİLİ BAĞLAÇLAR (Correlative) ---
  {
    "question": "Neither ... nor",
    "answer": "Anlamı: Ne ... ne de\nDetay: Cümleyi yapıca olumlu, anlamca olumsuz (-) yapar."
  },
  {
    "question": "Both ... and",
    "answer": "Anlamı: Hem ... hem de"
  },
  {
    "question": "Not only ... but also",
    "answer": "Anlamı: Sadece ... değil, aynı zamanda ..."
  },
  {
    "question": "Whether ... or",
    "answer": "Anlamı: İster ... ister, -ıp ıpmadığı\nDetay: Cümle başında veya ortasında 'S+V' alabilir."
  },
  {
    "question": "The more ... the more",
    "answer": "Anlamı: Ne kadar çok ... o kadar çok\nDetay: Kendisinden sonra mutlaka S+V (Özne+Fiil) gelir."
  },
  {
    "question": "So ... that",
    "answer": "Anlamı: O kadar ... ki / Öyle ... ki\nDetay: Araya Sıfat veya Zarf alır."
  },
  {
    "question": "Such ... that",
    "answer": "Anlamı: O kadar ... ki / Öyle ... ki\nDetay: Araya isim (veya sıfat tamlaması) alır. Sonrasına S+V gelmez / devrik olur."
  },

  // --- KARŞILAŞTIRMA VE BENZERLİK ---
  {
    "question": "As ... as",
    "answer": "Anlamı: ... kadar (Eşitlik/Karşılaştırma)\nDetay: Araya sıfat/zarf alır. (+) ve (-) cümlelerde kullanılır."
  },
  {
    "question": "So ... as",
    "answer": "Anlamı: ... kadar\nDetay: Araya sıfat/zarf alır. SADECE olumsuz (-) cümlelerde kullanılır."
  },
  {
    "question": "Just as ... so",
    "answer": "Anlamı: Tıpkı ... gibi (Benzerlik)\nDetay: just as + normal cümle, so + devrik cümle yapısı çok yaygındır."
  },
  {
    "question": "Just as",
    "answer": "Anlamı: Tıpkı ... gibi\nEşanlam: likewise, as if"
  },
  {
    "question": "Likewise",
    "answer": "Anlamı: Aynı şekilde, tıpkı\nEşanlam: just as"
  },
  {
    "question": "As if / As though",
    "answer": "Anlamı: -mış gibi\nDetay: Gerçek dışı bir durumdan bahsediyorsa past tense alır."
  },
  // --- DURUMUNDA / TEDBİR ---
  {
    "question": "In case of",
    "answer": "Anlamı: -durumunda (Tedbir amaçlı)\nEşanlam: in the event of\nDetay: Genellikle yangın, kaza gibi olumsuz durumlar için önlem bildirir."
  },
  {
    "question": "In the event of",
    "answer": "Anlamı: -durumunda, halinde\nEşanlam: in case of"
  },

  // --- PAHASINA / UĞRUNA ---
  {
    "question": "At the expense of",
    "answer": "Anlamı: -pahasına, uğruna\nEşanlam: at the cost of, for the sake of"
  },
  {
    "question": "At the cost of",
    "answer": "Anlamı: -pahasına\nEşanlam: at the expense of, for the sake of"
  },

  // --- BAKIMINDAN / AÇISINDAN ---
  {
    "question": "In terms of",
    "answer": "Anlamı: Açısından, bakımından"
  },
  {
    "question": "With regard to / As for",
    "answer": "Anlamı: -e gelince, ile ilgili\nEşanlam: regarding, concerning, as to"
  },

  // --- AKSİNE / TERSİNE (Yeni Eklenenler) ---
  {
    "question": "Unlike",
    "answer": "Anlamı: Aksine, -den farklı olarak\nEşanlam: conversely, in contrast with, contrary to"
  },
  {
    "question": "Conversely",
    "answer": "Anlamı: Aksine, tersine\nEşanlam: unlike, in contrast with, as opposed to"
  },

  // --- SADECE / YALNIZCA ---
  {
    "question": "Merely",
    "answer": "Anlamı: Sadece, yalnızca\nEşanlam: exclusively, only, solely\nDetay: Sorularda bu kelimeler varsa cevap olarak 'rather than, instead of' kalıpları gelebilir."
  },
  {
    "question": "Exclusively",
    "answer": "Anlamı: Sadece, özel olarak, yalnızca\nEşanlam: merely, only"
  },

  // --- DAYANARAK / TEMELİNDE ---
  {
    "question": "On the basis of",
    "answer": "Anlamı: -e dayanarak, temelinde"
  },

  // --- HARİCİNDE / DIŞINDA ---
  {
    "question": "With the exception of",
    "answer": "Anlamı: -haricinde, istisnasıyla\nEşanlam: except for"
  },
  {
    "question": "Except for",
    "answer": "Anlamı: -den başka, haricinde\nEşanlam: with the exception of"
  },

  // --- BAKILMAKSIZIN ---
  {
    "question": "Regardless of",
    "answer": "Anlamı: -e bakılmaksızın, gözetmeksizin\nEşanlam: irrespective of"
  },
  {
    "question": "Irrespective of",
    "answer": "Anlamı: -e bakılmaksızın\nEşanlam: regardless of"
  },

  // --- ÖNCESİ ---
  {
    "question": "Prior to",
    "answer": "Anlamı: -den öncesi\nEşanlam: before"
  },

  // --- EKLEME (-DE, -DA) ---
  {
    "question": "As well",
    "answer": "Anlamı: -de, -da (Ekleme yapar)\nEşanlam: also, too\nDetay: Genellikle cümlenin en sonuna gelir."
  },

  // --- ASLINDA / DOĞRUSU ---
  {
    "question": "In fact",
    "answer": "Anlamı: Aslında, doğrusu\nEşanlam: indeed, actually\nDetay: Önceki cümleyi desteklemek (pekiştirmek) veya tam tersi bir zıtlık (diretme) yaratmak için kullanılır."
  },
  {
    "question": "Indeed",
    "answer": "Anlamı: Aslında, gerçekten de\nEşanlam: in fact, actually"
  }
  ];
  // --- HAP BİLGİLER / DERS NOTLARI ---
  static final List<Map<String, String>> gramerNotlari = [
    {
      "title": "📌 Boşluk Sonrası Aktif / Pasif Kontrolü",
      "rule": "Boşluktan hemen sonra bir edat (as, by, in, on vb.) geliyorsa cevap genellikle PASİF olur. Eğer boşluktan sonra bir nesne (a/an/the, every, any, their vb.) geliyorsa cevap AKTİF olur.",
      "tip": "'____ by' veya '____ as' -> Pasif (V3) ara. '____ the system' -> Aktif (Ving) ara.",
      "example": "The building was constructed by the new company. (Pasif) / They are constructing the new building. (Aktif)"
    },
    {
      "title": "📌 Virgül (,) Sonrası Ving Kuralı",
      "rule": "Cümle ortasında virgülden sonra fiil aranıyorsa çoğunlukla aktif yapı olan '-ing' (Ving) gelir.",
      "tip": "Eğer virgülden sonra boşluk ve nesne (the, a...) varsa %100 Aktif (Ving) olur. Ancak virgülden sonra 'by' varsa Pasif yapı  yani pasif Ving aranır (driving -> driven / have been driven).",
      "example": "🟢 Aktif (Nesne almış): The new policy was announced, influencing the entire market.\n\n🔴 Pasif ('by' almış): He arrived late, delayed by heavy traffic.\n\n🔴 Pasif ('by the' almış): The city was ruined, have been hitten by the massive earthquake."

    },
    {
      "title": "📌 The First, The Best ve 'To' Kuralı",
      "rule": "Boşluktan hemen önce 'the first, the second, the last, the best, the most' gibi sıra sayıları veya üstünlük (superlative) ifadeleri varsa, devamında gelen fiil daima 'to' alır (to V1 / to be V3).",
      "tip": "Bu yapılarda şıklarda 'Ving' arama, doğrudan 'to' ile başlayan şıklara yönel.",
      "example": "Neil Armstrong was the first man to walk on the moon."
    },
    {
      "title": "📌 Edatlardan (Prepositions) Sonra Gelen Fiil",
      "rule": "İngilizcede edatlardan (in, on, at, of, for, with, about vb.) sonra fiil geliyorsa, o fiil her zaman '-ing' takısı alır.",
      "tip": "'To' edatı bir istisnadır. Bağlaç olan 'to' fiilin yalın halini (V1) alabilir.",
      "example": "She is interested in learning new languages."
    },
    {
      "title": "📌 Kendisinden Sonra 'To' Alan Kelimeler",
      "rule": "Believe, inspire, force, recommend, require, advise, aim, allow, struggle, program ifadelerinden ve soru kelimelerinden (how, why, what, when) sonra 'to' gelir.",
      "tip": "'Ability, inability, unable, responsibility' gibi isim ve sıfatlardan sonra da her zaman 'to' gelir.",
      "example": "I have no idea how to solve this problem."
    },
    {
      "title": "📌 Pasif Aktarım Fiilleri",
      "rule": "Pasif aktarım fiillerinden (is believed, is known, is thought, is expected) sonra her zaman 'to' yapısı gelir.",
      "tip": "am/is/are + believed + TO",
      "example": "The pyramids are known to have been built thousands of years ago."
    },
    {
      "title": "📌 Zaman İfadeleri (FIDOW Kuralı)",
      "rule": "Cümlede 'For, In, During, Over, Within' (FIDOW) + the last/past ifadeleri varsa her zaman 'have/has V3' (Present Perfect) aranır.",
      "tip": "'Each year, every day' gibi ifadeler varsa bunlar cümleye present'lık (geniş zaman) katar. 'in 1990' Simple Past (V2) iken, 'in the last 10 years' Present Perfect'tir!",
      "example": "Over the past few decades, technology has developed rapidly."
    },
    {
      "title": "📌 Cümle Başı Kuralları",
      "rule": "Eğer cümle genel bir bilgi, tanım veya açıklama veriyorsa (geniş zaman bağlamı varsa) ve boşluk cümlenin en başındaysa, şıklardaki 'Having V3' genellikle elenir.",
      "tip": "Unutma: Cümle başına (amaca yönelik değilse) genelde 'to' da gelmez.",
      "example": "Knowing the rules is important for the exam. (Having known the rules... denmez)."
    },
    {
      "title": "📌 Pasiflik (Passive) Göstergeleri",
      "rule": "Şıklarda 'be V3, been V3, being V3' varsa bunlar kesinlikle PASİF yapılardır. İçinde be/been/being geçmeyen 'have V3, had V3, has V3' yapıları (veya am/is/are + Ving) ise AKTİFTİR.",
      "tip": "Genelde şıklardaki sadece 'to be V3' seçeneği doğru cevap olmaz.",
      "example": "The car has been repaired. (Pasif) / I have repaired the car. (Aktif)"
    },
    {
      "title": "📌 Date back, Trace back Kuralı",
      "rule": "'Date back, trace back, go back, stretch back' (geçmişe uzanmak/dayanmak) fiilleri her zaman Basit Geniş Zaman (S + V1/Vs) ile kullanılır.",
      "tip": "Cümlede geçmiş bir tarih (ör: 15th century) yazsa bile cevap kesinlikle V2 (dated back) OLMAZ. Her zaman 'dates back' olur!",
      "example": "The history of this ancient city dates back to the Roman Empire."
    }
  ];

  //BAĞLAÇLAR DERS NOTLARI PAKETİ (Bağlaçlar dersi Hap Bilgiler ekranı için)
  static final List<Map<String, String>> baglacNotlari = [
    {
      "title": "📌 Neden-Sonuç Bağlaçları (Cümle Alanlar)",
      "rule": "'As, since, because, now that, given that, seeing that, in that' bağlaçları cümleye 'için, çünkü, -den dolayı' anlamı katar.",
      "tip": "Bu bağlaçlar kendilerinden sonra tam cümle (Özne + Fiil + Nesne) alırlar. Çevirilerde bazen 'gibi, diye' şeklinde de toparlanabilirler.",
      "example": "Since it was raining heavily, we decided to stay at home."
    },
    {
      "title": "📌 Neden-Sonuç Bağlaçları (İsim Alanlar)",
      "rule": "'Because of, owing to, due to, on account of, on the ground of' bağlaçları cümleye '-den dolayı, yüzünden' anlamı katar.",
      "tip": "ÇOK ÖNEMLİ: Bu gruptaki bağlaçlar kendilerinden sonra CÜMLE ALMAZLAR, doğrudan isim (noun) veya Ving alırlar.",
      "example": "The match was cancelled due to heavy rain. (due to it was raining denmez)"
    },
    {
      "title": "📌 Sonuç Bildiren Bağlaçlar (Bu yüzden)",
      "rule": "'Thus, therefore, hence, thereby, so' bağlaçları 'bu nedenle, bu yüzden, böylece' anlamlarına gelir.",
      "tip": "'As a result of' ve 'as a consequence of' (...-in sonucunda) kendinden sonra isim alırken; 'eventually' (nihayetinde) zarf olarak kullanılır.",
      "example": "He didn't study hard; therefore, he failed the exam."
    },
    {
      "title": "📌 Zaman Bağlaçları (-er ermez)",
      "rule": "'As soon as, no sooner...than, hardly...when, barely...when, scarcely...when' yapıları bir eylemin hemen ardından diğerinin gerçekleştiğini gösterir (tam ...mıştı ki ... oldu).",
      "tip": "'Once', 'when' ve 'after' ile yakın anlamlıdır. Bu yapılar cümlenin başına gelirse cümleyi devrik (inversion) yaparlar.",
      "example": "No sooner had I left the house than it started to rain."
    },
    {
      "title": "📌 'İle İlgili / Hakkında' Yapıları",
      "rule": "'In relation to, regarding, concerning, with respect to, with reference to, as regards, as to, about' ifadeleri bir konuya atıfta bulunurken kullanılır.",
      "tip": "Paragraf ve cümle tamamlama sorularında konu daraltmak veya spesifik bir noktaya odaklanmak için güçlü bir ipucudur. 'In terms of' (bakımından) yapısı da bu gruba çok yakındır.",
      "example": "He refused to answer any questions regarding his private life."
    },
    {
      "title": "📌 Popüler İnanç ve Zıtlık Taktiği",
      "rule": "Cümlede 'common wisdom', 'common belief' veya 'popular belief' (yaygın inanç, genel kanı) ifadeleri varsa, cümlenin devamında yüksek ihtimalle bir ZITLIK (farklı bir gerçek) gelir.",
      "tip": "Bu kalıpları gördüğünde şıklarda doğrudan 'contrary to, in contrast to, as opposed to' (-in aksine) gibi zıtlık yapılarını aramalısın.",
      "example": "Contrary to popular belief, bats are not blind."
    },
    {
      "title": "📌 Uyum ve Paralellik",
      "rule": "'In conjunction with, in line with, in accordance with' ifadeleri 'ile uyumlu, paralel, bağlantılı olarak' anlamı taşır.",
      "tip": "Bunların fiil hali karşılıkları 'comply with, conform with, align with' (uyum sağlamak, itaat etmek) şeklindedir.",
      "example": "The project was completed in accordance with the new environmental regulations."
    },
    {
      "title": "📌Yardım ve Araç (Vasıtasıyla)",
      "rule": "'With the aid of, with the help of, thanks to' (yardımıyla/sayesinde) ve 'by means of' (vasıtasıyla, aracılığıyla) bir hedefe ulaşırken kullanılan aracı belirtir.",
      "tip": "Karıştırma: 'With the aim of' (amacıyla) farklıdır ve kendisinden sonra Ving alır.",
      "example": "They achieved their final goal by means of hard work."
    },
    {
      "title": "📌 Koşul (If) ve Zaman Bağlaçları",
      "rule": "'If, unless, as long as, provided that' gibi koşul bağlaçları ve 'when, as soon as, once' gibi zaman bağlaçları kullanıldığında iki taraf arasında Tense (Zaman) uyumu olmak zorundadır.",
      "tip": "ÇOK ÖNEMLİ: Bu bağlaçların hemen arkasından gelen yan cümlede (bağlacın olduğu tarafta) ASLA 'will, would, be going to' (gelecek zaman) kullanılmaz!",
      "example": "If it rains tomorrow, we will stay at home. (If it will rain denmez!)"
    },
    {
      "title": "📌 Unless (If Not) Kuralı",
      "rule": "'Unless' bağlacı '-medikçe, -mezse' anlamına gelir ve 'if ... not' yapısının tek kelimelik halidir.",
      "tip": "Unless'in bulunduğu yan cümle yapıca olumlu (+) olmak zorundadır, fakat cümleye her zaman anlamca olumsuzluk (-) katar. __(-)__,unless__(+)__ yada unless__(+)__,__(-)__ şeklinde kullanılmalıdır.",
      "example": "You cannot pass the exam unless you study hard. (...unless you don't study denmez.)"
    },
    {
      "title": "📌 As ... as ve So ... as Farkı",
      "rule": "İkisi de arasına 'sıfat' veya 'zarf' alarak '... kadar' anlamında karşılaştırma yapar.",
      "tip": "'As ... as' hem olumlu hem olumsuz cümlelerde kullanılabilir. Ancak 'So ... as' SADECE olumsuz (-) cümlelerde kullanılır.",
      "example": "He is not so tall as his brother. / He is as tall as his brother."
    },
    {
      "title": "📌 Ek Bilgi (Paralellik) Bağlaçları",
      "rule": "'In addition, besides, along with, together with, furthermore, moreover' gibi bağlaçlar önceki cümleye paralel bir fikir ekler.",
      "tip": "Bu bağlaçlar (+) ise (+) devam eder, (-) ise (-) devam eder. Kesinlikle zıtlık yaratmazlar.",
      "example": "The car is beautiful; moreover, it is very cheap."
    },
    {
      "title": "📌 So ... that ve Such ... that Farkı",
      "rule": "İkisi de 'o kadar ... ki' veya 'öyle ... ki' anlamına gelir.",
      "tip": "'So ... that' arasına SIFAT veya ZARF alır. 'Such ... that' ise arasına mutlaka bir İSİM (veya sıfat tamlaması) alır.",
      "example": "It was so cold that we couldn't go out. / It was such a cold day that we stayed in."
    },
    {
      "title": "📌 İkili Bağlaçlar (Correlatives)",
      "rule": "'Neither...nor' (ne...ne de), 'Both...and' (hem...hem de), 'Not only...but also' (sadece...değil, aynı zamanda) yapıları paralellik ister.",
      "tip": "'Neither...nor' cümleyi yapıca olumlu, ancak anlamca olumsuz (-) yapar. 'Whether...or' (ister...ister / -ıp ıpmadığı) ise hem isim hem de tam cümle (S+V) alabilir.",
      "example": "He drinks neither tea nor coffee."
    },
    {
      "title": "📌 The more ..., the more ...",
      "rule": "'Ne kadar çok ..., o kadar çok ...' anlamı veren bu yapı, orantılı bir artış veya azalış bildirir.",
      "tip": "Bu kalıptan sonra, her iki tarafta da her zaman tam cümle (S+V) veya devrik yapı gelir.",
      "example": "The more you read, the more you learn."
    },
    {
      "title": "📌 Otherwise (Aksi takdirde)",
      "rule": "'Otherwise', 'yoksa, aksi takdirde' anlamına gelen gizli bir if (koşul) cümlesidir.",
      "tip": "Genellikle öncesinde 'must, should, have to, had better, need' gibi bir zorunluluk/tavsiye modalı bulunur; kendisinden sonraki cümlede ise 'will, would, be going to' kullanılır.",
      "example": "We must hurry up; otherwise, we will miss the train."
    },
    {
      "title": "📌 Benzerlik (Tıpkı ... gibi)",
      "rule": "'Just as ... so' kalıbı 'Tıpkı ... olduğu gibi, ... da öyledir' anlamında iki farklı durumu birbirine benzetir.",
      "tip": "'Just as' normal bir cümle alırken, cümlenin 'so' ile başlayan ikinci kısmı genellikle devrik (inversion) yapılır. 'Likewise' (aynı şekilde) zarfı da aynı mantıkla kullanılır.",
      "example": "Just as the body needs food, so does the mind need books."
    },
    {
      "title": "📌 Tedbir (Önlem) Bağlaçları",
      "rule": "'In case of' ve 'in the event of' bağlaçları '-durumunda, ihtimaline karşı' anlamı taşır ve genellikle olası kötü senaryolara karşı alınacak önlemleri anlatır.",
      "tip": "Bu bağlaçların yanında genellikle olumsuz (-) bir durum (kaza, yangın, acil durum vb.) bulunur; ana cümlede ise alınacak tedbir (+) yer alır. __(tedbir/+),in case of__(-)__ ya da incase of__(-)__,__(tedbir/+),",
      "example": "In case of a fire, please use the stairs instead of the elevator."
    },
    {
      "title": "📌 'Sadece' ve 'Yerine' Taktiği",
      "rule": "Eğer soru kökünde veya cümlede 'merely, only, exclusively' (sadece, yalnızca) gibi sınırlayıcı zarflar vurgulanıyorsa, cümle genellikle bir alternatif sunmaya hazırlanıyordur.",
      "tip": "Bu kelimeleri gördüğünde, şıklarda 'rather than, instead of, in place of' (yerine, -den ziyade) gibi alternatif belirten kalıpları öncelikli olarak dene.",
      "example": "The fund should be used exclusively for education, rather than administrative costs."
    },
    {
      "title": "📌 İstisna ve Durumdan Bağımsızlık",
      "rule": "'With the exception of' ve 'except for' (-in haricinde, dışında) bir şeyi gruptan hariç tutarken; 'regardless of' ve 'irrespective of' (-e bakılmaksızın) var olan koşulların sonucu değiştirmeyeceğini vurgular.",
      "tip": "Bu bağlaçlar cümleye değil isme bağlanır (kendisinden sonra noun/isim öbeği alırlar). 'Regardless of' kalıbı sınavlarda çok sık doğru cevap olur.",
      "example": "Everyone is welcome to join the club, regardless of their age or background."
    },
    {
      "title": "📌 Amaç, Uğruna ve Pahasına",
      "rule": "'So that' ve 'in order that' (sın diye, böylece) cümle (S+V) alarak amaç bildirir. 'With the aim of / purpose of' (amacıyla) ve 'for the sake of' (uğruna) kalıpları da hedef belirtir.",
      "tip": "'At the expense of' ve 'at the cost of' (... pahasına) ise genellikle ortada bir fedakarlık veya kayıp olduğunda kullanılır.",
      "example": "He achieved great success in his career, but at the expense of his health."
    },
    {
      "title": "📌 Çift İşlevli Pekiştiriciler (In fact / Indeed)",
      "rule": "'In fact, indeed, actually' (aslında, doğrusu, gerçekten de) zarfları cümlede iki farklı amaçla kullanılabilir.",
      "tip": "1) PEKİŞTİRME: Önceki cümleyi desteklemek ve daha güçlü bir örnek vermek için. \n2) ZITLIK: Sanılanın aksine diyerek gizli bir zıtlık yaratmak için.",
      "example": "It's very cold today; in fact, it's freezing! (Pekiştirme)\nHe seems quiet; actually, he is very talkative. (Zıtlık)"
    },
    {
      "title": "📌 Bağlaç Çeviri Taktikleri",
      "rule": "İngilizcede 'be' (am/is/are) fiili tek başına isim veya sıfatlarla kullanıldığında cümleye 'olmak' veya '-dır/-dir' anlamı katar. Ancak bu yapı bağlaçlarla birleştiğinde Türkçe çevirisi bağlaca göre esneklik gösterir.",
      "tip": "Bağlaç + 'it is + Sıfat' kalıplarını kalıp olarak okumaya alışmalısın. 'Although it is' (... olsa da), 'Because it is' (... olduğu için), 'When it is' (... olduğunda), 'If it is' (... olursa) şeklinde çevrilir.",
      "example": "• Although it is imperative: Zorunlu olsa da\n• Because it is expensive: Pahalı olduğu için\n• When it is convenient: Uygun olduğunda\n• If it is obligatory: Zorunlu olursa"
    }
  ];

  // 5. PREPOSITION (EDAT) KELİME PAKETİ
  static final List<Map<String, String>> prepositionPaketi = [
    {
      "question": "Over",
      "answer": "Anlamı: Yerine (kıyaslama: X over Y), Üzerine (soyut)\nÖrnek: They chose him over the other candidates."
    },
    {
      "question": "On / Upon",
      "answer": "Anlamı: Üzerine, -e dair\nDetay: 'place on, burden on, limitation on, constrain on' gibi baskı ve sınır bildiren kelimelerle sık kullanılır."
    },
    {
      "question": "Above",
      "answer": "Anlamı: Üzerinde (Seviyesel olarak)\nDetay: Zıt anlamlısı 'Below' (Seviyesel altında)."
    },
    {
      "question": "Against",
      "answer": "Anlamı: -e karşı (Zıtlık, tepki)\nÖrnek: We must fight against climate change."
    },
    {
      "question": "Between vs Among",
      "answer": "Anlamı: Arasında\nDetay: 'Between' kesin olarak bilinen iki şey (X and Y) arasında, 'Among' ise çoklu gruplar arasındadır."
    },
    {
      "question": "Through",
      "answer": "Anlamı: Vasıtasıyla (via, by) / -den geçerek\nDetay: 'Pass through' (içinden geçmek) eylemiyle sık kullanılır."
    },
    {
      "question": "About",
      "answer": "Anlamı: Hakkında\nDetay: Ancak 'go about, get about, travel about, move about' fiilleriyle kullanıldığında 'etrafında, gezinmek' anlamı katar."
    },
    {
      "question": "Beyond",
      "answer": "Anlamı: Ötesinde\nÖrnek: The situation is beyond our control. (Durum kontrolümüzün ötesinde.)"
    },
    {
      "question": "Into",
      "answer": "Anlamı: İçine, -e/a\nDetay: 'Insight into' (-e dair içgörü) kalıbı sınavlarda çok sorulur."
    },
    {
      "question": "Within",
      "answer": "Anlamı: İçinde (Zaman veya alan sınırı)\nÖrnek: You must finish the test within 2 hours."
    },
    {
      "question": "Across / Throughout",
      "answer": "Anlamı: Her yerinde (mekansal), Boyunca (zamansal)\nDetay: 'across the world, across lifespan, across different cultures' kalıpları çok yaygındır."
    },
    {
      "question": "Under",
      "answer": "Anlamı: Altında (Genelde soyut durumlarda)\nDetay: 'under observation, under surveillance, under pressure, under conditions' (gözlem/baskı/şartlar altında)."
    },
    {
      "question": "Behind",
      "answer": "Anlamı: Gerisinde, ardında\nDetay: 'Cause behind, impetus behind, reason behind' (arkasındaki sebep/itici güç) kalıplarıyla sık sorulur."
    },
    {
      "question": "At",
      "answer": "Anlamı: -de, -da (Nokta vurgusu)\nDetay: 'at the center, at the beginning, at risk, at stake, at puberty' gibi tam nokta bildiren isimlerle kullanılır."
    },
    {
      "question": "Along",
      "answer": "Anlamı: Boyunca (Çizgisel/Fiziksel)\nDetay: Sadece nehir, sahil, yol, tünel gibi uzun fiziki çizgilerle kullanılır (along the river, along the coast)."
    },
  ];

  // ---------------------------------------------------------
  // 6. PREPOSITION (EDAT) DERS NOTLARI PAKETİ
  // ---------------------------------------------------------
  static final List<Map<String, String>> prepositionNotlari = [
    {
      "title": "📌 'At' Edatı ve Nokta/Seviye Vurgusu",
      "rule": "'At' edatı İngilizcede tam bir noktayı, seviyeyi, oranı veya net bir zaman evresini belirtmek için kullanılır.",
      "tip": "Şu kelimeleri gördüğünde cevap büyük ihtimalle 'at'tir: core, center, location, stage, beginning, end, level, degree, speed, pace, rate, temperature, risk, danger, stake (tehlikede), puberty (ergenlik).",
      "example": "The disease spreads at an alarming rate."
    },
    {
      "title": "📌 Across ve Throughout Kardeşliği",
      "rule": "İkisi de kullanıldıkları isme göre hem mekansal (her yerinde) hem de zamansal (boyunca) anlam verebilir.",
      "tip": "Mekansal: across the world, across different cultures (dünyanın/kültürlerin her yerinde). Zamansal: across life span, throughout history (ömür/tarih boyunca).",
      "example": "English is spoken across the world."
    },
    {
      "title": "📌 'Under' Edatının Soyut Kullanımı",
      "rule": "'Under' sadece fiziksel olarak bir masanın altı demek değildir. Sınavlarda %90 SOYUT ('bir durumun etkisi altında') anlamıyla sorulur.",
      "tip": "Gözetim Grubu: under observation, under monitoring, under surveillance, under supervision, under inspection.\nBaskı/Şart Grubu: under conditions, under pressure.",
      "example": "The patient is currently under medical observation."
    },
    {
      "title": "📌 'On' İsteyen Yük / Sınır Kelimeleri",
      "rule": "Birinin veya bir şeyin 'üzerine' yük, baskı veya sınır koyan isim ve fiiller daima 'on' edatıyla çalışır.",
      "tip": "place on (üzerine koymak), burden on (üzerine yük olmak), limitation on (sınırlama), restrain/constrain on (kısıtlama).",
      "example": "The government imposed a strict limitation on water usage."
    },
    {
      "title": "📌 Önem ve Öncelik Bildiren Sıfatlar",
      "rule": "Significant, vital, important, pivotal, critical gibi bir şeyin 'önemli' olduğunu belirten sıfatlar arkalarından 'to' veya 'for' alırlar.",
      "tip": "Şıklarda ikisi de varsa ÖNCELİK her zaman 'TO' edatındadır. (vital to > vital for).",
      "example": "Vitamins are vital to our health."
    },
    {
      "title": "📌 Dönüşüm ve Maruz Kalma ('To' ve 'Into')",
      "rule": "Bir şeyi başka bir şeye dönüştüren fiiller (transform, convert) daima 'into' (veya 'to') alır. Bir şeye maruz kalma durumları ise 'to' alır.",
      "tip": "Transform into (dönüşmek), Expose to (maruz bırakmak), Be exposed to (maruz kalmak). 'Insight into' (içyüzünü anlama) kalıbı da çok sorulur.",
      "example": "Children should not be exposed to violence on TV."
    },
    {
      "title": "📌 Behind (Arkasındaki Sebep)",
      "rule": "'Behind' sadece 'arkasında' demek değildir. Bir olayın 'arkasındaki sebep, itici güç' anlamında soyut olarak da kullanılır.",
      "tip": "Özellikle 'cause behind, impetus behind, reason behind' tamlamalarına dikkat et.",
      "example": "The main reason behind his success is hard work."
    },
    {
      "title": "📌 Along (Çizgisel Boyunca)",
      "rule": "'Along' edatı fiziksel bir hat (çizgi) boyunca ilerlemeyi anlatır. Soyut veya zamansal durumlarda KULLANILMAZ.",
      "tip": "Sadece river (nehir), coast/shore (sahil), line (hat), tunnel (tünel) gibi çizgisel ifadelerle birlikte ara.",
      "example": "We walked along the river for two hours."
    },
    {
      "title": "📌 Dünya Gezegeni ile Edatlar",
      "rule": "Dünya'dan bahsederken kullanılan isme göre edat değişir.",
      "tip": "'Earth' kelimesi 'ON' alır (On the Earth). 'World' kelimesi ise 'IN, AT, THROUGHOUT veya ACROSS' alır (In the world).",
      "example": "There are billions of people on the Earth."
    },
    {
      "title": "📌 'IN' Alan Katılım ve Artış Kelimeleri",
      "rule": "İngilizcede bir olaya dahil olma, katılım sağlama veya bir şeyin içindeki oransal artış/azalış durumları genellikle 'IN' edatı ile kullanılır.",
      "tip": "Katılım Grubu: play a role IN, take part IN, include IN, participate IN, engage IN.\nArtış/Azalış Grubu: increase IN, decrease IN, rise IN.",
      "example": "Students are encouraged to participate in extracurricular activities."
    },
    {
      "title": "📌 'ON' Alan Odaklanma ve Durum Fiilleri",
      "rule": "Bir konunun üzerine düşme, odaklanma bildiren fiiller ve bazı süreç/durum ifadeleri 'ON' edatı ile kullanılır.",
      "tip": "Odaklanma: focus ON, center ON, dwell ON (üzerine aşırı düşünmek), embark ON (başlamak).\nDurum: ON the rise (yükselişte), ON the decline (düşüşte).",
      "example": "Instead of dwelling on the past, we should focus on the future."
    },
    {
      "title": "📌 'TO' İsteyen Eğilim ve Tepki Kelimeleri",
      "rule": "Bir şeye karşı verilen tepki, bir şeyin anahtarı/cevabı ve 'eğilim' bildiren kelimelerin büyük çoğunluğu 'TO' edatı alır.",
      "tip": "Tepki/Cevap: react TO, response TO, answer TO, key TO, guide TO, switch TO.\nEğilim Grubu: tendency TO, inclination TO, disposition TO, predisposition TO. (DİKKAT İSTİSNA: 'propensity' kelimesi FOR alır!).",
      "example": "He has a strong tendency to avoid difficult questions."
    },
    {
      "title": "📌 'INTO' Alan Dönüşüm ve Bölünme Fiilleri",
      "rule": "Bir bütünü parçalara ayırma eylemleri veya bir şeyi yapısal olarak başka bir şeye dönüştürme eylemleri 'INTO' edatı gerektirir.",
      "tip": "Bölünme: classify INTO, divide INTO, fall INTO, separate INTO.\nDönüşüm: transform INTO, convert INTO, alter INTO.",
      "example": "The history of the empire is divided into three main periods."
    },
    {
      "title": "📌 'AT' Edatının Nokta/Seviye Listesi",
      "rule": "Soyut veya somut olarak kesin bir nokta, fiyat, seviye veya an belirten ifadeler kalıp olarak her zaman 'AT' ile kullanılır.",
      "tip": "Sınavlarda en çok çıkanlar: at point, at spot, at cost, at price, at level, at stage, at temperature, at degree, at high, at current, at risk, at the beginning, at the end of.",
      "example": "Water boils at a temperature of 100 degrees Celsius."
    },
    {
      "title": "📌 Kendisinden Sonra Daima 'TO' Alan Yapılar",
      "rule": "Yetenek, zorunluluk, yönlendirme bildiren belirli isim ve fiillerden sonra ve genellikle sıfatlardan sonra 'TO' (Infinitive) yapısı gelir.",
      "tip": "Fiiller: believe, struggle, force, recommend, require, advise, aim, allow.\nİsimler: ability, inability, responsibility.\nKalıplar: enough TO, sıfat + TO (Örn: hard to do, easy to understand).",
      "example": "It is our primary responsibility to protect the environment."
    }
  ];

  // ---------------------------------------------------------
  // 7. SORU ÇÖZÜM TAKTİKLERİ DERS NOTLARI PAKETİ
  // ---------------------------------------------------------
  static final List<Map<String, String>> soruCozumNotlari = [
    {
      "title": "📌 Sınav Stratejisi: Soru Dağılımı ve Süre",
      "rule": "YÖKDİL Sınavı 180 dakikadır ve dağılım şöyledir:\nKelime+Gramer: 20 | Cloze Test: 10 | Cümle Tamamlama: 11 | Çeviri: 12 | Paragraf Tamamlama: 6 | Anlam Akışı: 6 | Paragraf: 15 Soru.",
      "tip": "Süreyi iyi yönetmek için özellikle 'Çeviri' ve 'Cümle Tamamlama' gibi teknik taktiklerle çözülebilen sorularda zaman kazanmalısın.",
    },
    {
      "title": "📌 Taktik 1: Cümle Tamamlama (11 Soru)",
      "rule": "Bu sorularda referans ifadelere (this, that, these, such) kesinlikle öncelik ver. Şıklarda zıtlık bağlaçları (however, although vb.) varsa öncelikli olarak onları test et.",
      "tip": "Şıklardaki 'also' kelimesine çok dikkat et; hem zıtlık hem de ekleme (paralellik) yapabileceği için doğru cevap olma ihtimali çok yüksektir.",
    },
    {
      "title": "📌 Taktik 2: Paragraf Tamamlama (6 Soru)",
      "rule": "Boşluğun hemen öncesi ve sonrasındaki cümlelere odaklan. Şıklarda bağlaçlı veya referans (atıf) kelimesi içeren cümlelere her zaman öncelik ver.",
      "tip": "Bazen bağlaç cümlenin en başında değil, içinde gizlenmiş olabilir. Sadece konu bütünlüğüne değil, gramer ve zamir takibine (Örn: They -> kim bu they?) odaklan.",
    },
    {
      "title": "📌 Taktik 3: Anlam Akışını Bozan Cümle (6 Soru)",
      "rule": "Roma rakamlı sorularda konu bütünlüğüne ve 'atıf' ifadelerine dikkat edilmelidir. Şıkların altına hızlıca (+/-) veya kısa notlar alarak ilerlemek işini kolaylaştırır.",
      "tip": "'This situation...' diyorsa bir önceki cümlede kesinlikle o durumdan bahsedilmiş olmalıdır. Zıtlık bağlaçlarının geçişlerine çok dikkat et.",
      "example": "1, 2 ve 3. cümleler teknolojinin faydalarından (+), 4. cümle zararlarından (-), 5. cümle tekrar faydalarından (+) bahsediyorsa cevap 4'tür."
    },
    {
      "title": "📌 Taktik 4: Çeviri Sorularına Yaklaşım (12 Soru)",
      "rule": "Önce cümlenin ana bağlacını bul. Sonra Özne ve Yüklem'i belirle. Şıkları elerken tam çeviri yapma, kelime eşleştirmesi yap. Pasif (edilgen) veya Aktif (etken) yapıları mutlaka kontrol et.",
      "tip": "Genellikle birbirine çok benzeyen iki şık arasında kalırsın, doğru cevap %90 o iki şıktan biridir.",
      "example": "Ana cümlede 'because' varsa, şıklarda '-dığı için / çünkü' ara. Yüklem pasif (was developed) ise şıklarda 'geliştirildi' ara ('geliştirdi' olanları ele)."
    },
    {
      "title": "📌 Taktik 5: Çeviri Sorularında Hayati Ekler",
      "rule": "İngilizcedeki belirli yapıların Türkçe çeviri standartları vardır:\n• -dığı/-diği -> Relative Clause (RC) kalıbıdır.\n• -an/-en -> Ving kalıbıdır.\n• -mesi/-ması gerçeği -> 'the fact that' kalıbıdır.",
      "tip": "Cümle sonundaki '-dır/-dir' ifadeleri 'There is/are', '-dı/-di' ifadeleri ise 'There was/were' kalıplarına işaret eder.",
      "example": "• Bilim insanlarının geliştirdiği sıvı -> The liquid 'that' scientists developed.\n• Etkileyen faktörler -> Factors 'influencing'..."
    },
    {
      "title": "📌 Taktik 6: Paragraf Sorularına Yaklaşım (15 Soru)",
      "rule": "Paragrafı okumadan önce KESİNLİKLE ilk olarak soruları oku. Soruda senden ne istendiğini bilirsen, tüm paragrafı boşa okumak zorunda kalmazsın.",
      "tip": "Paragrafın tamamını çevirmeye çalışma, sadece sorunun işaret ettiği spesifik yerlere odaklan. Paragraf içindeki bağlaçlı (özellikle zıtlık) veya neden-sonuç içeren cümleler genellikle cevabı barındırır.",
      "example": "Soru 'According to the passage, Einstein...' diyorsa, doğrudan paragrafta Einstein'ın adının geçtiği yere ve o cümlenin bağlacına odaklan."
    },
    {
      "title": "📌 Taktik 7: Yazarın Tutumu (Attitude) Soruları",
      "rule": "Paragraf sorularında yazarın konuya tutumunu (attitude toward...) soran kelimelerin anlamlarını bilmek şıkları elemeyi çok hızlandırır.",
      "tip": "Sık Çıkan Tutumlar:\n• Degrading -> Aşağılayıcı, olumsuz\n• Biased -> Ön yargılı\n• Appreciative -> Takdir edici (+)\n• Sarcastic -> İğneleyici, alaycı\n• Sceptical -> Şüpheci",
      "example": "Eğer yazar sürekli risklerden ve tehlikelerden bahsediyorsa tutumu 'Sceptical' veya 'Negative' olabilir."
    },
    {
      "title": "📌 Taktik 8: Kelime Sorularında (+ / -) Kuralı",
      "rule": "Kelime sorularında paragrafı okumadan önce mutlaka şıkları çevir ve kelimeleri olumlu (+) veya olumsuz (-) olarak gruplandır.",
      "tip": "Eğer 4 şık olumlu (+), 1 şık olumsuz (-) anlamdaysa (veya tam tersi 4 olumsuz, 1 olumlu), cevap büyük ihtimalle o 'farklı' olan şıktır.",
      "example": "Şıklarda 'improve, develop, enhance, foster' (+) kelimelerinin yanında 'deteriorate' (-) varsa, cevap büyük ihtimalle deteriorate'tir."
    },
    {
      "title": "📌 Taktik 9: Kelime Soruları (Kelime ve dil bilgisi 20 soru)",
      "rule": "Kelime sorularında uzun bir cümleyi baştan sona çevirmeye çalışarak vakit kaybetmek büyük bir hatadır.",
      "tip": "Doğrudan boşluğun hemen önüne ve hemen arkasına (özellikle edatlara) odaklan. Çoğu zaman sadece sağındaki veya solundaki kelime, cümlenin tamamını anlamadan bile doğru şıkkı verir.",
      "example": "Boşluktan hemen sonra 'on' edatı varsa cümlenin tamamını okumadan şıklardaki 'rely, depend, focus' gibi 'on' ile çalışan kelimeleri test et."
    },
    {
      "title": "📌 Taktik 10: Gramer ve İkili Boşluk (X / Y) Soruları",
      "rule": "Şıkların (X / Y) şeklinde verildiği tense, bağlaç veya gramer sorularında asla tek bir tarafa bakarak kesin karar verme.",
      "tip": "Bir taraf için iki veya daha fazla şık gramer olarak uygun olabilir. Bu durumda eleyici ve belirleyici olan kısım her zaman DİĞER taraftır. Şıkları mutlaka iki tarafıyla birlikte cümlenin bütününde test et.",
      "example": "İlk boşluk için hem A hem C şıkkı (to V1) uyuyor olabilir. Bu durumda hemen ikinci boşluğun aktif/pasif veya zaman uyumuna (tense) bakarak eleme yap."
    }
  ];
}