/// Juz metadata: start surah number, start ayah number, name
class JuzInfo {
  final int juzNumber;
  final int startSurah;
  final int startAyah;
  final String name;

  const JuzInfo({
    required this.juzNumber,
    required this.startSurah,
    required this.startAyah,
    required this.name,
  });
}

/// Standard Quran Juz boundaries (30 Juz)
const List<JuzInfo> quranJuzList = [
  JuzInfo(juzNumber: 1,  startSurah: 1,   startAyah: 1,   name: 'Alif Lam Mim'),
  JuzInfo(juzNumber: 2,  startSurah: 2,   startAyah: 142, name: 'Sayaqul'),
  JuzInfo(juzNumber: 3,  startSurah: 2,   startAyah: 253, name: 'Tilkal Rusul'),
  JuzInfo(juzNumber: 4,  startSurah: 3,   startAyah: 93,  name: 'Lan Tanalul'),
  JuzInfo(juzNumber: 5,  startSurah: 4,   startAyah: 24,  name: 'Wal Muhsanat'),
  JuzInfo(juzNumber: 6,  startSurah: 4,   startAyah: 148, name: 'La Yuhibbullah'),
  JuzInfo(juzNumber: 7,  startSurah: 5,   startAyah: 82,  name: 'Wa Idza Sami\'u'),
  JuzInfo(juzNumber: 8,  startSurah: 6,   startAyah: 111, name: 'Wa Lau Annana'),
  JuzInfo(juzNumber: 9,  startSurah: 7,   startAyah: 88,  name: 'Qalal Mala\'u'),
  JuzInfo(juzNumber: 10, startSurah: 8,   startAyah: 41,  name: 'Wa\'lamu'),
  JuzInfo(juzNumber: 11, startSurah: 9,   startAyah: 93,  name: 'Ya\'tadzirun'),
  JuzInfo(juzNumber: 12, startSurah: 11,  startAyah: 6,   name: 'Wa Ma Min Dabbah'),
  JuzInfo(juzNumber: 13, startSurah: 12,  startAyah: 53,  name: 'Wa Ma Ubarri\'u'),
  JuzInfo(juzNumber: 14, startSurah: 15,  startAyah: 1,   name: 'Rubama'),
  JuzInfo(juzNumber: 15, startSurah: 17,  startAyah: 1,   name: 'Subhanallazi'),
  JuzInfo(juzNumber: 16, startSurah: 18,  startAyah: 75,  name: 'Qal Alam'),
  JuzInfo(juzNumber: 17, startSurah: 21,  startAyah: 1,   name: 'Iqtaraba'),
  JuzInfo(juzNumber: 18, startSurah: 23,  startAyah: 1,   name: 'Qad Aflaha'),
  JuzInfo(juzNumber: 19, startSurah: 25,  startAyah: 21,  name: 'Wa Qalalladzina'),
  JuzInfo(juzNumber: 20, startSurah: 27,  startAyah: 56,  name: 'A\'man Khalaqa'),
  JuzInfo(juzNumber: 21, startSurah: 29,  startAyah: 46,  name: 'Utlu Ma Uhiya'),
  JuzInfo(juzNumber: 22, startSurah: 33,  startAyah: 31,  name: 'Wa Man Yaqnut'),
  JuzInfo(juzNumber: 23, startSurah: 36,  startAyah: 28,  name: 'Wa Mali'),
  JuzInfo(juzNumber: 24, startSurah: 39,  startAyah: 32,  name: 'Faman Azlamu'),
  JuzInfo(juzNumber: 25, startSurah: 41,  startAyah: 47,  name: 'Ilaihi Yuraddu'),
  JuzInfo(juzNumber: 26, startSurah: 46,  startAyah: 1,   name: 'Ha Mim'),
  JuzInfo(juzNumber: 27, startSurah: 51,  startAyah: 31,  name: 'Qala Fama Khatbukum'),
  JuzInfo(juzNumber: 28, startSurah: 58,  startAyah: 1,   name: 'Qad Sami\'a'),
  JuzInfo(juzNumber: 29, startSurah: 67,  startAyah: 1,   name: 'Tabarakallazi'),
  JuzInfo(juzNumber: 30, startSurah: 78,  startAyah: 1,   name: 'Amma Yatasa\'alun'),
];

/// Map of Juz number to list of Surah numbers in that Juz
const Map<int, List<int>> juzSurahMapping = {
  1:  [1, 2],
  2:  [2],
  3:  [2, 3],
  4:  [3, 4],
  5:  [4],
  6:  [4, 5],
  7:  [5, 6],
  8:  [6, 7],
  9:  [7, 8],
  10: [8, 9],
  11: [9, 10, 11],
  12: [11, 12],
  13: [12, 13, 14],
  14: [15, 16],
  15: [17, 18],
  16: [18, 19, 20],
  17: [21, 22],
  18: [23, 24, 25],
  19: [25, 26, 27],
  20: [27, 28, 29],
  21: [29, 30, 31, 32, 33],
  22: [33, 34, 35, 36],
  23: [36, 37, 38, 39],
  24: [39, 40, 41],
  25: [41, 42, 43, 44, 45],
  26: [46, 47, 48, 49, 50, 51],
  27: [51, 52, 53, 54, 55, 56, 57],
  28: [58, 59, 60, 61, 62, 63, 64, 65, 66],
  29: [67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77],
  30: [78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114],
};

/// Page Info (604 pages total)
/// Map of page number to the first surah/ayah that starts on that page
class PageInfo {
  final int pageNumber;
  final int startSurah;
  final int startAyah;

  const PageInfo({
    required this.pageNumber,
    required this.startSurah,
    required this.startAyah,
  });
}

/// Simplified page groups (every 20 pages) for the page browsing UI
List<Map<String, dynamic>> getPageGroups() {
  final groups = <Map<String, dynamic>>[];
  for (int i = 1; i <= 604; i += 20) {
    final endPage = (i + 19 > 604) ? 604 : i + 19;
    groups.add({
      'label': 'Halaman $i - $endPage',
      'startPage': i,
      'endPage': endPage,
    });
  }
  return groups;
}

/// Map from page number to the starting surah number on that page
/// (Simplified key pages)
const Map<int, int> pageToSurahMap = {
  1: 1, 2: 2, 50: 3, 77: 4, 106: 5, 128: 6, 151: 7, 177: 8,
  187: 9, 208: 10, 221: 11, 235: 12, 249: 13, 255: 14, 262: 15,
  267: 16, 282: 17, 293: 18, 305: 19, 312: 20, 322: 21, 332: 22,
  342: 23, 350: 24, 359: 25, 367: 26, 377: 27, 385: 28, 396: 29,
  404: 30, 411: 31, 415: 32, 418: 33, 428: 34, 434: 35, 440: 36,
  446: 37, 453: 38, 458: 39, 467: 40, 477: 41, 483: 42, 489: 43,
  496: 44, 499: 45, 502: 46, 507: 47, 511: 48, 515: 49, 518: 50,
  520: 51, 523: 52, 526: 53, 528: 54, 531: 55, 534: 56, 537: 57,
  542: 58, 545: 59, 549: 60, 551: 61, 553: 62, 554: 63, 556: 64,
  558: 65, 560: 66, 562: 67, 564: 68, 566: 69, 568: 70, 570: 71,
  572: 72, 574: 73, 575: 74, 577: 75, 578: 76, 580: 77, 582: 78,
  583: 79, 585: 80, 586: 81, 587: 82, 589: 84, 590: 85,
  591: 86, 592: 88, 593: 89, 594: 90, 595: 91,
  596: 93, 597: 95, 598: 97, 599: 99,
  600: 101, 601: 103,
  602: 106, 603: 108, 604: 110,
};
