import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const _teal = Color(0xFF144B50);
const _bg = Color(0xFFF5F5F8);
const _dark = Color(0xFF1E293B);
const _muted = Color(0xFF94A3B8);
const _border = Color(0xFFDDE3EA);

class Doa {
  final String title;
  final String arabic;
  final String latin;
  final String translation;

  const Doa({
    required this.title,
    required this.arabic,
    required this.latin,
    required this.translation,
  });
}

const List<Doa> _doaList = [
  Doa(
    title: 'Doa Sebelum Makan',
    arabic: 'اللَّهُمَّ بَارِكْ لَناَ فِيْمَا رَزَقْتَنا وَقِنَا عَذَابَ النَّارِ',
    latin: 'Allahumma baarik lanaa fiimaa rozaqtanaa wa qinaa \'adzaa bannaar',
    translation: 'Ya Allah, berkahilah kami dalam rezeki yang telah Engkau berikan kepada kami dan peliharalah kami dari siksa api neraka.',
  ),
  Doa(
    title: 'Doa Sesudah Makan',
    arabic: 'الْحَمْدُ لِلَّهِ الَّذِي أَطْعَمَنَا وَسَقَانَا وَجَعَلَنَا مِنَ الْمُسْلِمِينَ',
    latin: 'Alhamdulillahilladzi ath-amanaa wa saqoonaa wa ja\'alanaa minal muslimiin',
    translation: 'Segala puji bagi Allah yang telah memberi kami makan dan minum serta menjadikan kami termasuk golongan orang muslim.',
  ),
  Doa(
    title: 'Doa Sebelum Tidur',
    arabic: 'بِاسْمِكَ اللَّهُمَّ أَحْيَا وَبِاسْمِكَ أَمُوتُ',
    latin: 'Bismika Allahumma ahyaa wa bismika amuut',
    translation: 'Dengan menyebut nama-Mu Ya Allah, aku hidup dan dengan menyebut nama-Mu aku mati.',
  ),
  Doa(
    title: 'Doa Bangun Tidur',
    arabic: 'الْحَمْدُ لِلَّهِ الَّذِي أَحْيَانَا بَعْدَ مَا أَمَاتَنَا وَإِلَيْهِ النُّشُورُ',
    latin: 'Alhamdulillahilladzii ahyaanaa ba\'da maa amaatanaa wa ilaihin nusyuur',
    translation: 'Segala puji bagi Allah yang menghidupkan kami setelah mematikan kami dan kepada-Nya kami kembali.',
  ),
  Doa(
    title: 'Doa Masuk Kamar Mandi',
    arabic: 'اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنَ الْخُبُثِ وَالْخَبَائِثِ',
    latin: 'Allahumma innii a\'uudzubika minal khubutsi wal khabaaith',
    translation: 'Ya Allah, sesungguhnya aku berlindung kepada-Mu dari godaan setan laki-laki dan setan perempuan.',
  ),
  Doa(
    title: 'Doa Keluar Kamar Mandi',
    arabic: 'غُفْرَانَكَ الْحَمْدُ لِلَّهِ الَّذِي أَذْهَبَ عَنِّي الْأَذَى وَعَافَانِي',
    latin: 'Ghuufraanaka. Alhamdulillahilladzii adzhaba \'annil adzaa wa\'aafaanii',
    translation: 'Aku memohon ampunan-Mu. Segala puji bagi Allah yang telah menghilangkan kotoran dari diriku dan memberiku kesehatan.',
  ),
  Doa(
    title: 'Doa Keluar Rumah',
    arabic: 'بِسْمِ اللَّهِ تَوَكَّلْتُ عَلَى اللَّهِ لَا حَوْلَ وَلَا قُوَّةَ إِلَّا بِاللَّهِ',
    latin: 'Bismillahi tawakkaltu \'alallahi laa hawla wa laa quwwata illaa billaah',
    translation: 'Dengan menyebut nama Allah, aku bertawakkal kepada Allah. Tiada daya dan kekuatan kecuali dengan (pertolongan) Allah.',
  ),
  Doa(
    title: 'Doa Setelah Shalat Fardhu',
    arabic: 'أَسْتَغْفِرُ اللَّهَ الْعَظِيمَ الَّذِي لَا إِلَهَ إِلَّا هُوَ الْحَيَّ الْقَيُّومَ وَأَتُوبُ إِلَيْهِ',
    latin: 'Astaghfirullahal \'adzim alladzi laa ilaha illa huwal hayyul qayyumu wa atubu ilaih (3x). Allahumma antas salaam wa minkas salaam tabaarakta yaa dzal jalaali wal ikraam.',
    translation: 'Aku memohon ampun kepada Allah Yang Maha Agung, yang tiada Tuhan selain Dia Yang Maha Hidup lagi Maha Berdiri Sendiri, dan aku bertaubat kepada-Nya. Ya Allah, Engkau adalah Dzat yang memberi keselamatan, dan dari-Mu lah segala keselamatan. Maha Suci Engkau, wahai Dzat Yang Maha Agung dan Maha Mulia.',
  ),
];

class DoaScreen extends StatelessWidget {
  const DoaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: _bg,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: _dark, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Doa Sehari-hari', style: GoogleFonts.plusJakartaSans(fontSize: 20, fontWeight: FontWeight.w800, color: _dark)),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: _doaList.length,
        separatorBuilder: (_, __) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          final doa = _doaList[index];
          return Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: _border),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.03),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                )
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: _teal.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.menu_book_rounded, color: _teal, size: 18),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        doa.title,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: _dark,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  doa.arabic,
                  textAlign: TextAlign.right,
                  style: GoogleFonts.amiriQuran(
                    fontSize: 24,
                    color: _dark,
                    height: 2.0,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  doa.latin,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14,
                    fontStyle: FontStyle.italic,
                    color: _teal,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  doa.translation,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 13,
                    color: _muted,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
