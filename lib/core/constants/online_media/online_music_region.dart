enum OnlineMusicRegion {
  all('ZZ', 'الكل 🌍'),
  egypt('EG', 'مصر 🇪🇬'),
  ksa('SA', 'السعودية 🇸🇦'),
  uae('AE', 'الإمارات 🇦🇪'),
  levant('LB', 'الشام ولبنان 🇱🇧'),
  maghreb('MA', 'المغرب العربي 🇲🇦'),
  global('ZZ', 'عالمي 🌐');

  final String countryCode;
  final String label;

  const OnlineMusicRegion(this.countryCode, this.label);

  String get searchQuery {
    switch (this) {
      case OnlineMusicRegion.all:
        return 'Egyptian';
      case OnlineMusicRegion.egypt:
        return 'Egyptian';
      case OnlineMusicRegion.ksa:
        return 'Khaleeji';
      case OnlineMusicRegion.uae:
        return 'Emirati';
      case OnlineMusicRegion.levant:
        return 'Levantine';
      case OnlineMusicRegion.maghreb:
        return 'Maghrebi';
      case OnlineMusicRegion.global:
        return 'Pop';
    }
  }
}
