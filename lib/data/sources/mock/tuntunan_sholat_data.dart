import '../../models/tuntunan_sholat.dart';

final tuntunanSholatList = [
  TuntunanSholat(
    id: 'subuh',
    name: 'Sholat Subuh',
    description: 'Panduan sholat Subuh (2 Rakaat) dengan doa Qunut.',
    steps: [
      SholatStep(
        title: 'Niat',
        arabic: 'أُصَلِّى فَرْضَ الصُّبْحِ رَكْعَتَيْنِ مُسْتَقْبِلَ الْقِبْلَةِ أَدَاءً لِلَّهِ تَعَالَى',
        latin: "Ushalli fardhash shubhi rak'ataini mustaqbilal qiblati adaa-an lillaahi ta'aalaa.",
        translation: 'Aku niat shalat fardhu Subuh dua rakaat menghadap kiblat karena Allah Ta\'ala.',
      ),
      SholatStep(
        title: 'Takbiratul Ihram',
        arabic: 'اللهُ أَكْبَرُ',
        latin: 'Allahu Akbar',
        translation: 'Allah Maha Besar',
      ),
      SholatStep(
        title: 'Doa Iftitah',
        arabic: 'اللَّهُ أَكْبَرُ كَبِيرًا، وَالْحَمْدُ لِلَّهِ كَثِيرًا، وَسُبْحَانَ اللَّهِ بُكْرَةً وَأَصِيلًا. إِنِّي وَجَّهْتُ وَجْهِيَ لِلَّذِي فَطَرَ السَّمَاوَاتِ وَالْأَرْضَ حَنِيفًا مُسْلِمًا وَمَا أَنَا مِنَ الْمُشْرِكِينَ. إِنَّ صَلَاتِي وَنُسُكِي وَمَحْيَايَ وَمَمَاتِي لِلَّهِ رَبِّ الْعَالَمِينَ. لَا شَرِيكَ لَهُ وَبِذَلِكَ أُمِرْتُ وَأَنَا مِنَ الْمُسْلِمِينَ',
        latin: "Allaahu akbar kabiiraa, wal hamdu lillaahi katsiiraa, wa subhaanallaahi bukrataw wa ashiilaa. Innii wajjahtu wajhiya lilladzii fatharas samaawaati wal ardha haniifam muslimaw wa maa ana minal musyrikiin. Inna shalaatii wa nusukii wa mahyaaya wa mamaatii lillaahi rabbil 'aalamiin. Laa syariika lahu wa bidzaalika umirtu wa ana minal muslimiin.",
        translation: 'Allah Maha Besar dengan sebesar-besarnya, segala puji bagi Allah dengan pujian yang banyak, dan Maha Suci Allah pada waktu pagi dan petang. Sesungguhnya aku hadapkan wajahku kepada (Allah) yang menciptakan langit dan bumi dengan penuh kepasrahan (sebagai) seorang muslim dan aku bukanlah termasuk orang-orang musyrik. Sesungguhnya shalatku, ibadahku, hidupku dan matiku hanyalah milik Allah, Tuhan semesta alam. Tidak ada sekutu bagi-Nya dan dengan itulah aku diperintahkan dan aku adalah termasuk golongan orang-orang muslim.',
      ),
      SholatStep(
        title: 'Membaca Al-Fatihah',
        arabic: 'بِسْمِ اللَّهِ الرَّحْمَنِ الرَّحِيمِ (١) الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ (٢) الرَّحْمَنِ الرَّحِيمِ (٣) مَالِكِ يَوْمِ الدِّينِ (٤) إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ (٥) اهْدِنَا الصِّرَاطَ الْمُسْتَقِيمَ (٦) صِرَاطَ الَّذِينَ أَنْعَمْتَ عَلَيْهِمْ غَيْرِ الْمَغْضُوبِ عَلَيْهِمْ وَلَا الضَّالِّينَ (٧)',
        latin: "Bismillaahir rahmaanir rahiim. Alhamdulillaahi rabbil 'aalamiin. Ar-rahmaanir rahiim. Maaliki yaumid diin. Iyyaaka na'budu wa iyyaaka nasta'iin. Ihdinash shiraathal mustaqiim. Shiraathal ladziina an'amta 'alaihim ghairil maghdhuubi 'alaihim waladh dhaalliin.",
        translation: 'Dengan menyebut nama Allah Yang Maha Pengasih lagi Maha Penyayang. Segala puji bagi Allah, Tuhan semesta alam. Yang Maha Pengasih lagi Maha Penyayang. Pemilik hari pembalasan. Hanya kepada-Mu kami menyembah dan hanya kepada-Mu kami memohon pertolongan. Tunjukkanlah kami jalan yang lurus. (Yaitu) jalan orang-orang yang telah Engkau beri nikmat kepadanya; bukan (jalan) mereka yang dimurkai dan bukan (pula jalan) mereka yang sesat.',
      ),
      SholatStep(
        title: 'Ruku\'',
        arabic: 'سُبْحَانَ رَبِّىَ الْعَظِيمِ وَبِحَمْدِهِ',
        latin: "Subhaana rabbiyal 'azhiimi wa bihamdih (3x)",
        translation: 'Maha Suci Tuhanku Yang Maha Agung dan dengan memuji-Nya.',
      ),
      SholatStep(
        title: 'I\'tidal',
        arabic: 'سَمِعَ اللهُ لِمَنْ حَمِدَهُ . رَبَّنَا لَكَ الْحَمْدُ',
        latin: "Sami'allaahu liman hamidah. Rabbanaa lakal hamdu.",
        translation: 'Allah mendengar orang yang memuji-Nya. Wahai Tuhan kami, bagi-Mu segala puji.',
      ),
      SholatStep(
        title: 'Sujud',
        arabic: 'سُبْحَانَ رَبِّىَ الأَعْلَى وَبِحَمْدِهِ',
        latin: "Subhaana rabbiyal a'laa wa bihamdih (3x)",
        translation: 'Maha Suci Tuhanku Yang Maha Tinggi dan dengan memuji-Nya.',
      ),
      SholatStep(
        title: 'Duduk di Antara Dua Sujud',
        arabic: 'رَبِّ اغْفِرْ لِي وَارْحَمْنِي وَاجْبُرْنِي وَارْفَعْنِي وَارْزُقْنِي وَاهْدِنِي وَعَافِنِي وَاعْفُ عَنِّي',
        latin: "Rabbighfir lii warhamnii wajburnii warfa'nii warzuqnii wahdinii wa 'aafinii wa'fu 'annii.",
        translation: 'Ya Allah, ampunilah aku, kasihanilah aku, cukupkanlah kekuranganku, angkatlah derajatku, berilah rezeki kepadaku, berilah petunjuk kepadaku, berilah kesehatan kepadaku, dan maafkanlah aku.',
      ),
      SholatStep(
        title: 'Doa Qunut',
        arabic: 'اللَّهُمَّ اهْدِنِي فِيمَنْ هَدَيْتَ ، وَعَافِنِي فِيمَنْ عَافَيْتَ ، وَتَوَلَّنِي فِيمَنْ تَوَلَّيْتَ ، وَبَارِكْ لِي فِيمَا أَعْطَيْتَ ، وَقِنِي شَرَّ مَا قَضَيْتَ ، فَإِنَّكَ تَقْضِي وَلَا يُقْضَى عَلَيْكَ ، وَإِنَّهُ لَا يَذِلُّ مَنْ وَالَيْتَ ، وَلَا يَعِزُّ مَنْ عَادَيْتَ ، تَبَارَكْتَ رَبَّنَا وَتَعَالَيْتَ ، فَلَكَ الْحَمْدُ عَلَى مَا قَضَيْتَ ، وَأَسْتَغْفِرُكَ وَأَتُوبُ إِلَيْكَ ، وَصَلَّى اللهُ عَلَى سَيِّدِنَا مُحَمَّدٍ النَّبِيِّ اْلأُمِّيِّ وَعَلَى آلِهِ وَصَحْبِهِ وَسَلَّمَ',
        latin: "Allaahummahdinii fiiman hadait, wa 'aafinii fiiman 'aafait, wa tawallanii fiiman tawallait, wa baariklii fiimaa a'thait, wa qinii syarra maa qadhait, fa innaka taqdhii wa laa yuqdhaa 'alaik, wa innahu laa yadzillu maw waalait, wa laa ya'izzu man 'aadait, tabaarakta rabbanaa wa ta'aalait, fa lakal hamdu 'alaa maa qadhait, wa astaghfiruka wa atuubu ilaik, wa shallallaahu 'alaa sayyidinaa muhammadin nabiyyil ummiyyi wa 'alaa aalihii wa shahbihii wa sallam.",
        translation: 'Ya Allah, berilah aku petunjuk di antara orang-orang yang Engkau beri petunjuk, dan berilah aku keselamatan di antara orang-orang yang Engkau beri keselamatan, dan tolonglah aku di antara orang-orang yang Engkau tolong, dan berkahilah untukku apa yang telah Engkau berikan, dan peliharalah aku dari kejahatan apa yang telah Engkau tetapkan. Sesungguhnya Engkaulah yang menetapkan dan tidak ada yang menetapkan atas-Mu. Sesungguhnya tidak akan hina orang yang Engkau tolong, dan tidak akan mulia orang yang Engkau musuhi. Maha Suci Engkau wahai Tuhan kami dan Maha Tinggi. Bagi-Mu segala puji atas apa yang telah Engkau tetapkan. Aku memohon ampun dan bertaubat kepada-Mu. Semoga Allah melimpahkan rahmat dan salam kepada junjungan kami Nabi Muhammad yang ummi dan kepada keluarga serta para sahabatnya.',
      ),
      SholatStep(
        title: 'Tahiyat Akhir',
        arabic: 'التَّحِيَّاتُ الْمُبَارَكَاتُ الصَّلَوَاتُ الطَّيِّبَاتُ لِلَّهِ، السَّلَامُ عَلَيْكَ أَيُّهَا النَّبِيُّ وَرَحْمَةُ اللهِ وَبَرَكَاتُهُ، السَّلَامُ عَلَيْنَا وَعَلَى عِبَادِ اللهِ الصَّالِحِينَ، أَشْهَدُ أَنْ لَا إِلَهَ إِلَّا اللهُ وَأَشْهَدُ أَنَّ مُحَمَّدًا رَسُولُ اللهِ. اللَّهُمَّ صَلِّ عَلَى سَيِّدِنَا مُحَمَّدٍ وَعَلَى آلِ سَيِّدِنَا مُحَمَّدٍ...',
        latin: "At-tahiyyaatul mubaarakatus shalawaatut thayyibaatu lillaah. Assalaamu 'alaika ayyuhan nabiyyu wa rahmatullaahi wa barakaatuh. Assalaamu 'alainaa wa 'alaa 'ibaadillaahish shaalihiin. Asyhadu allaailaaha illallaah wa asyhadu anna muhammadar rasuulullaah. Allaahumma shalli 'alaa sayyidinaa muhammad wa 'alaa aali sayyidinaa muhammad...",
        translation: 'Segala penghormatan, keberkahan, shalawat dan kebaikan adalah milik Allah. Semoga keselamatan, rahmat Allah dan keberkahan-Nya tercurah kepadamu wahai Nabi. Semoga keselamatan tercurah kepada kami dan kepada hamba-hamba Allah yang shalih. Aku bersaksi bahwa tidak ada Tuhan selain Allah dan aku bersaksi bahwa Muhammad adalah utusan Allah. Ya Allah, limpahkanlah rahmat kepada junjungan kami Nabi Muhammad dan kepada keluarga junjungan kami Nabi Muhammad...',
      ),
      SholatStep(
        title: 'Salam',
        arabic: 'السَّلاَمُ عَلَيْكُمْ وَرَحْمَةُ اللهِ',
        latin: "Assalaamu 'alaikum wa rahmatullaah",
        translation: 'Semoga keselamatan dan rahmat Allah bersamamu.',
      ),
    ],
  ),
  TuntunanSholat(
    id: 'dzuhur',
    name: 'Sholat Dzuhur',
    description: 'Panduan sholat Dzuhur (4 Rakaat).',
    steps: [
      SholatStep(
        title: 'Niat',
        arabic: 'أُصَلِّى فَرْضَ الظُّهْرِ أَرْبَعَ رَكَعَاتٍ مُسْتَقْبِلَ الْقِبْلَةِ أَدَاءً لِلَّهِ تَعَالَى',
        latin: "Ushalli fardhazh zhuhri arba'a raka'aatinn mustaqbilal qiblati adaa-an lillaahi ta'aalaa.",
        translation: 'Aku niat shalat fardhu Dzuhur empat rakaat menghadap kiblat karena Allah Ta\'ala.',
      ),
      SholatStep(
        title: 'Takbiratul Ihram',
        arabic: 'اللهُ أَكْبَرُ',
        latin: 'Allahu Akbar',
        translation: 'Allah Maha Besar',
      ),
      SholatStep(
        title: 'Doa Iftitah',
        arabic: 'اللَّهُ أَكْبَرُ كَبِيرًا ...',
        latin: 'Allaahu akbar kabiiraa...',
        translation: 'Allah Maha Besar...',
      ),
      SholatStep(
        title: 'Membaca Al-Fatihah',
        arabic: 'بِسْمِ اللَّهِ الرَّحْمَنِ الرَّحِيمِ ...',
        latin: 'Bismillaahir rahmaanir rahiim...',
        translation: 'Dengan menyebut nama Allah...',
      ),
      SholatStep(
        title: 'Ruku\'',
        arabic: 'سُبْحَانَ رَبِّىَ الْعَظِيمِ ...',
        latin: "Subhaana rabbiyal 'azhiimi...",
        translation: 'Maha Suci Tuhanku Yang Maha Agung.',
      ),
      SholatStep(
        title: 'I\'tidal',
        arabic: 'سَمِعَ اللهُ لِمَنْ حَمِدَهُ ...',
        latin: "Sami'allaahu liman hamidah...",
        translation: 'Allah mendengar orang yang memuji-Nya.',
      ),
      SholatStep(
        title: 'Sujud',
        arabic: 'سُبْحَانَ رَبِّىَ الأَعْلَى ...',
        latin: "Subhaana rabbiyal a'laa...",
        translation: 'Maha Suci Tuhanku Yang Maha Tinggi.',
      ),
      SholatStep(
        title: 'Duduk di Antara Dua Sujud',
        arabic: 'رَبِّ اغْفِرْ لِي ...',
        latin: 'Rabbighfir lii...',
        translation: 'Ya Allah, ampunilah aku.',
      ),
      SholatStep(
        title: 'Tahiyat Awal (Rakaat Kedua)',
        arabic: 'التَّحِيَّاتُ الْمُبَارَكَاتُ ... أَشْهَدُ أَنْ لا إِلَهَ إِلا اللَّهُ ...',
        latin: 'At-tahiyyaatul mubaarakatus ... Asyhadu allaailaaha illallaah...',
        translation: 'Membaca Tahiyat Awal pada rakaat kedua.',
      ),
      SholatStep(
        title: 'Tahiyat Akhir (Rakaat Keempat)',
        arabic: 'التَّحِيَّاتُ الْمُبَارَكَاتُ ... اللَّهُمَّ صَلِّ عَلَى سَيِّدِنَا مُحَمَّدٍ ...',
        latin: 'At-tahiyyaatul mubaarakatus ... Allaahumma shalli \'alaa sayyidinaa muhammad...',
        translation: 'Membaca Tahiyat Akhir pada rakaat keempat.',
      ),
      SholatStep(
        title: 'Salam',
        arabic: 'السَّلاَمُ عَلَيْكُمْ وَرَحْمَةُ اللهِ',
        latin: "Assalaamu 'alaikum wa rahmatullaah",
        translation: 'Menutup sholat dengan salam.',
      ),
    ],
  ),
  TuntunanSholat(
    id: 'ashar',
    name: 'Sholat Ashar',
    description: 'Panduan sholat Ashar (4 Rakaat).',
    steps: [
      SholatStep(
        title: 'Niat',
        arabic: 'أُصَلِّى فَرْضَ الْعَصْرِ أَرْبَعَ رَكَعَاتٍ مُسْتَقْبِلَ الْقِبْلَةِ أَدَاءً لِلَّهِ تَعَالَى',
        latin: "Ushalli fardhal 'ashri arba'a raka'aatinn mustaqbilal qiblati adaa-an lillaahi ta'aalaa.",
        translation: 'Aku niat shalat fardhu Ashar empat rakaat menghadap kiblat karena Allah Ta\'ala.',
      ),
      SholatStep(
        title: 'Gerakan Rakaat 1-4',
        arabic: '...',
        latin: 'Sama seperti Sholat Dzuhur',
        translation: 'Lakukan gerakan Takbir, Iftitah, Al-Fatihah, Ruku, Sujud, Tahiyat Awal (Rakaat 2), dan Tahiyat Akhir (Rakaat 4).',
      ),
      SholatStep(
        title: 'Salam',
        arabic: 'السَّلاَمُ عَلَيْكُمْ وَرَحْمَةُ اللهِ',
        latin: "Assalaamu 'alaikum wa rahmatullaah",
        translation: 'Menutup sholat dengan salam.',
      ),
    ],
  ),
  TuntunanSholat(
    id: 'maghrib',
    name: 'Sholat Maghrib',
    description: 'Panduan sholat Maghrib (3 Rakaat).',
    steps: [
      SholatStep(
        title: 'Niat',
        arabic: 'أُصَلِّى فَرْضَ الْمَغْرِبِ ثَلاَثَ رَكَعَاتٍ مُسْتَقْبِلَ الْقِبْلَةِ أَدَاءً لِلَّهِ تَعَالَى',
        latin: "Ushalli fardhal maghribi tsalaatsa raka'aatinn mustaqbilal qiblati adaa-an lillaahi ta'aalaa.",
        translation: 'Aku niat shalat fardhu Maghrib tiga rakaat menghadap kiblat karena Allah Ta\'ala.',
      ),
      SholatStep(
        title: 'Rakaat 1 & 2',
        arabic: '...',
        latin: 'Lakukan gerakan sholat standar',
        translation: 'Termasuk Takbir, Iftitah (hanya rakaat 1), Al-Fatihah, Ruku, Sujud.',
      ),
      SholatStep(
        title: 'Tahiyat Awal (Rakaat Kedua)',
        arabic: 'التَّحِيَّاتُ الْمُبَارَكَاتُ ...',
        latin: 'At-tahiyyaatul mubaarakatus...',
        translation: 'Membaca Tahiyat Awal setelah sujud kedua pada rakaat kedua.',
      ),
      SholatStep(
        title: 'Rakaat 3',
        arabic: '...',
        latin: 'Hanya membaca Al-Fatihah',
        translation: 'Pada rakaat ketiga, setelah berdiri dari Tahiyat Awal, hanya membaca Al-Fatihah kemudian Ruku dan Sujud.',
      ),
      SholatStep(
        title: 'Tahiyat Akhir (Rakaat Ketiga)',
        arabic: 'التَّحِيَّاتُ الْمُبَارَكَاتُ ...',
        latin: 'At-tahiyyaatul mubaarakatus...',
        translation: 'Membaca Tahiyat Akhir pada rakaat ketiga.',
      ),
      SholatStep(
        title: 'Salam',
        arabic: 'السَّلاَمُ عَلَيْكُمْ وَرَحْمَةُ اللهِ',
        latin: "Assalaamu 'alaikum wa rahmatullaah",
        translation: 'Menutup sholat dengan salam.',
      ),
    ],
  ),
  TuntunanSholat(
    id: 'isya',
    name: 'Sholat Isya',
    description: 'Panduan sholat Isya (4 Rakaat).',
    steps: [
      SholatStep(
        title: 'Niat',
        arabic: 'أُصَلِّى فَرْضَ الْعِشَاءِ أَرْبَعَ رَكَعَاتٍ مُسْتَقْبِلَ الْقِبْلَةِ أَدَاءً لِلَّهِ تَعَالَى',
        latin: "Ushalli fardhal 'isyaa-i arba'a raka'aatinn mustaqbilal qiblati adaa-an lillaahi ta'aalaa.",
        translation: 'Aku niat shalat fardhu Isya empat rakaat menghadap kiblat karena Allah Ta\'ala.',
      ),
      SholatStep(
        title: 'Gerakan Rakaat 1-4',
        arabic: '...',
        latin: 'Sama seperti Sholat Dzuhur & Ashar',
        translation: 'Lakukan gerakan standar dengan Tahiyat Awal di rakaat 2 dan Tahiyat Akhir di rakaat 4.',
      ),
      SholatStep(
        title: 'Salam',
        arabic: 'السَّلاَمُ عَلَيْكُمْ وَرَحْمَةُ اللهِ',
        latin: "Assalaamu 'alaikum wa rahmatullaah",
        translation: 'Menutup sholat dengan salam.',
      ),
    ],
  ),
];
