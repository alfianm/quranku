class DailyPrayer {
  final int tanggal;
  final String tanggalLengkap;
  final String hari;
  final String imsak;
  final String subuh;
  final String terbit;
  final String dhuha;
  final String dzuhur;
  final String ashar;
  final String maghrib;
  final String isya;

  DailyPrayer({
    required this.tanggal,
    required this.tanggalLengkap,
    required this.hari,
    required this.imsak,
    required this.subuh,
    required this.terbit,
    required this.dhuha,
    required this.dzuhur,
    required this.ashar,
    required this.maghrib,
    required this.isya,
  });

  factory DailyPrayer.fromJson(Map<String, dynamic> json) {
    return DailyPrayer(
      tanggal: json['tanggal'],
      tanggalLengkap: json['tanggal_lengkap'],
      hari: json['hari'],
      imsak: json['imsak'],
      subuh: json['subuh'],
      terbit: json['terbit'],
      dhuha: json['dhuha'],
      dzuhur: json['dzuhur'],
      ashar: json['ashar'],
      maghrib: json['maghrib'],
      isya: json['isya'],
    );
  }
}

class PrayerSchedule {
  final String provinsi;
  final String kabkota;
  final int bulan;
  final int tahun;
  final String bulanNama;
  final List<DailyPrayer> jadwal;

  PrayerSchedule({
    required this.provinsi,
    required this.kabkota,
    required this.bulan,
    required this.tahun,
    required this.bulanNama,
    required this.jadwal,
  });

  factory PrayerSchedule.fromJson(Map<String, dynamic> json) {
    return PrayerSchedule(
      provinsi: json['provinsi'],
      kabkota: json['kabkota'],
      bulan: json['bulan'],
      tahun: json['tahun'],
      bulanNama: json['bulan_nama'],
      jadwal: (json['jadwal'] as List).map((i) => DailyPrayer.fromJson(i)).toList(),
    );
  }
}
