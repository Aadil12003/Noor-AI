class Dua {
  final String title;
  final String arabic;
  final String transliteration;
  final String meaning;
  final String reference;
  Dua({required this.title, required this.arabic, required this.transliteration, required this.meaning, this.reference = ''});
}

class DuaService {
  static Map<String, List<Dua>> get _db => {
    'Quranic Rabbana Duas': [
      Dua(
        title: 'For Good in This World and the Hereafter',
        arabic: 'رَبَّنَا آتِنَا فِي الدُّنْيَا حَسَنَةً وَفِي الْآخِرَةِ حَسَنَةً وَقِنَا عَذَابَ النَّارِ',
        transliteration: 'Rabbana atina fid-dunya hasanatan wa fil \'akhirati hasanatan waqina \'adhaban-nar',
        meaning: 'Our Lord, give us in this world [that which is] good and in the Hereafter [that which is] good and protect us from the punishment of the Fire.',
        reference: 'Quran 2:201',
      ),
      Dua(
        title: 'For Patience and Victory',
        arabic: 'رَبَّنَا أَفْرِغْ عَلَيْنَا صَبْرًا وَثَبِّتْ أَقْدَامَنَا وَانصُرْنَا عَلَى الْقَوْمِ الْكَافِرِينَ',
        transliteration: 'Rabbana afrigh \'alayna sabran wa thabbit aqdamana wansurna \'alal-qawmil-kafirin',
        meaning: 'Our Lord, pour upon us patience and plant firmly our feet and give us victory over the disbelieving people.',
        reference: 'Quran 2:250',
      ),
      Dua(
        title: 'For Forgiveness of Sins',
        arabic: 'رَبَّنَا إِنَّنَا آمَنَّا فَاغْفِرْ لَنَا ذُنُوبَنَا وَقِنَا عَذَابَ النَّارِ',
        transliteration: 'Rabbana innana amanna faghfir lana dhunubana waqina \'adhaban-nar',
        meaning: 'Our Lord, indeed we have believed, so forgive us our sins and protect us from the punishment of the Fire.',
        reference: 'Quran 3:16',
      ),
      Dua(
        title: 'For Guidance of the Heart',
        arabic: 'رَبَّنَا لَا تُزِغْ قُلُوبَنَا بَعْدَ إِذْ هَدَيْتَنَا وَهَبْ لَنَا مِن لَّدُنكَ رَحْمَةً ۚ إِنَّكَ أَنتَ الْوَهَّابُ',
        transliteration: 'Rabbana la tuzigh quloobana ba\'da idh hadaytana wa hab lana min ladunka rahmatan innaka antal-Wahhab',
        meaning: 'Our Lord, let not our hearts deviate after You have guided us and grant us from Yourself mercy. Indeed, You are the Bestower.',
        reference: 'Quran 3:8',
      ),
      Dua(
        title: 'To Be Among the Witnesses of Truth',
        arabic: 'رَبَّنَا آمَنَّا بِمَا أَنزَلْتَ وَاتَّبَعْنَا الرَّسُولَ فَاكْتُبْنَا مَعَ الشَّاهِدِينَ',
        transliteration: 'Rabbana amanna bima anzalta wattaba\'nar-rasula faktubna ma\'ash-shahidin',
        meaning: 'Our Lord, we have believed in what You revealed and have followed the messenger, so register us among the witnesses.',
        reference: 'Quran 3:53',
      ),
      Dua(
        title: 'Dua of Adam and Hawa (Repentance)',
        arabic: 'رَبَّنَا ظَلَمْنَا أَنفُسَنَا وَإِن لَّمْ تَغْفِرْ لَنَا وَتَرْحَمْنَا لَنَكُونَنَّ مِنَ الْخَاسِرِينَ',
        transliteration: 'Rabbana zalamna anfusana wa in lam taghfir lana wa tarhamna lanakunanna minal-khasirin',
        meaning: 'Our Lord, we have wronged ourselves, and if You do not forgive us and have mercy upon us, we will surely be among the losers.',
        reference: 'Quran 7:23',
      ),
      Dua(
        title: 'For Righteous Spouses and Offspring',
        arabic: 'رَبَّنَا هَبْ لَنَا مِنْ أَزْوَاجِنَا وَذُرِّيَّاتِنَا قُرَّةَ أَعْيُنٍ وَاجْعَلْنَا لِلْمُتَّقِينَ إِمَامًا',
        transliteration: 'Rabbana hab lana min azwajina wa dhurriyyatina qurrata a\'yunin waj\'alna lil-muttaqina imama',
        meaning: 'Our Lord, grant us from among our wives and offspring comfort to our eyes and make us an example for the righteous.',
        reference: 'Quran 25:74',
      ),
      Dua(
        title: 'For Perfecting Our Light',
        arabic: 'رَبَّنَا أَتْمِمْ لَنَا نُورَنَا وَاغْفِرْ لَنَا ۖ إِنَّكَ عَلَىٰ كُلِّ شَيْءٍ قَدِيرٌ',
        transliteration: 'Rabbana atmim lana nurana waghfir lana innaka \'ala kulli shay\'in qadir',
        meaning: 'Our Lord, perfect for us our light and forgive us. Indeed, You are over all things competent.',
        reference: 'Quran 66:8',
      ),
    ],
    'Morning Adhkar': [
      Dua(
        title: 'Morning Remembrance',
        arabic: 'أَصْبَحْنَا وَأَصْبَحَ الْمُلْكُ لِلَّهِ، وَالْحَمْدُ لِلَّهِ، لَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ',
        transliteration: 'Asbahna wa asbaha al-mulku lillah, wal-hamdu lillah, la ilaha illa Allah wahdahu la sharika lah',
        meaning: 'We have entered the morning and the kingdom belongs to Allah. All praise is for Allah; none has the right to be worshipped except Him alone, without partner.',
        reference: 'Abu Dawood 4/317',
      ),
      Dua(
        title: 'Sayyidul Istighfar (Master of Forgiveness)',
        arabic: 'اللَّهُمَّ أَنْتَ رَبِّي لَا إِلَهَ إِلَّا أَنْتَ، خَلَقْتَنِي وَأَنَا عَبْدُكَ',
        transliteration: 'Allahumma anta rabbi la ilaha illa anta, khalaqtani wa ana abduk',
        meaning: 'O Allah, You are my Lord; none has the right to be worshipped except You. You created me and I am Your servant.',
        reference: 'Bukhari 6306',
      ),
    ],
    'Before Sleep': [
      Dua(
        title: 'Before Sleeping',
        arabic: 'بِاسْمِكَ اللَّهُمَّ أَمُوتُ وَأَحْيَا',
        transliteration: 'Bismika Allahumma amootu wa ahya',
        meaning: 'In Your name, O Allah, I die and I live.',
        reference: 'Bukhari 6324',
      ),
      Dua(
        title: 'Ayatul Kursi',
        arabic: 'اللَّهُ لَا إِلَٰهَ إِلَّا هُوَ الْحَيُّ الْقَيُّومُ',
        transliteration: 'Allahu la ilaha illa huwa al-hayyul-qayyum',
        meaning: 'Allah! None has the right to be worshipped but He, the Ever Living, the Sustainer of all.',
        reference: 'Quran 2:255',
      ),
    ],
    'Forgiveness': [
      Dua(
        title: 'Seeking Forgiveness',
        arabic: 'رَبِّ اغْفِرْ لِي وَتُبْ عَلَيَّ إِنَّكَ أَنْتَ التَّوَّابُ الرَّحِيمُ',
        transliteration: 'Rabbighfir li wa tub alayya innaka anta at-Tawwabur-Rahim',
        meaning: 'My Lord, forgive me and accept my repentance. Truly, You are the Accepter of repentance, the Most Merciful.',
        reference: 'Abu Dawood',
      ),
    ],
    'Anxiety and Distress': [
      Dua(
        title: 'Dua for Anxiety',
        arabic: 'اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنَ الْهَمِّ وَالْحَزَنِ',
        transliteration: 'Allahumma inni a\'udhu bika minal hammi wal hazan',
        meaning: 'O Allah, I seek refuge in You from anxiety and grief.',
        reference: 'Bukhari 6363',
      ),
    ],
  };

  static List<Dua> getDuasByCategory(String category) {
    return _db[category] ?? [];
  }

  static List<String> getCategories() {
    return _db.keys.toList();
  }

  /// Get dua for a mood/emotion
  static List<Dua> getDuaForMood(String mood) {
    switch (mood.toLowerCase()) {
      case 'anxious':
      case 'stress':
        return _db['Anxiety and Distress']!;
      case 'sad':
      case 'depressed':
        return [_db['Anxiety and Distress']![0], _db['Forgiveness']![0]];
      case 'forgiveness':
      case 'regret':
        return _db['Forgiveness']!;
      case 'grateful':
        return _db['Quranic Rabbana Duas']!;
      default:
        return _db['Quranic Rabbana Duas']!.take(3).toList();
    }
  }

  static String? detectDuaCategory(String query) {
    final q = query.toLowerCase();
    if (q.contains('rabbana') || (q.contains('quran') && q.contains('dua'))) return 'Quranic Rabbana Duas';
    if (q.contains('sleep') || q.contains('before sleep')) return 'Before Sleep';
    if (q.contains('morning') || q.contains('subah') || q.contains('morning adhkar')) return 'Morning Adhkar';
    if (q.contains('forgiveness') || q.contains('astaghfirullah')) return 'Forgiveness';
    if (q.contains('anxiety') || q.contains('stress') || q.contains('sad') || q.contains('depressed')) return 'Anxiety and Distress';
    return null;
  }

  /// Find dua by keyword
  static List<Dua> searchDuas(String query) {
    final q = query.toLowerCase();
    final results = <Dua>[];
    for (final duas in _db.values) {
      for (final dua in duas) {
        if (dua.title.toLowerCase().contains(q) || dua.meaning.toLowerCase().contains(q)) {
          results.add(dua);
        }
      }
    }
    return results;
  }
}
