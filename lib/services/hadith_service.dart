class Hadith {
  final String number;
  final String arabic;
  final String text;
  final String source;
  Hadith({required this.number, required this.arabic, required this.text, this.source = ''});
}

class HadithService {
  static final List<Hadith> _nawawi40 = [
    Hadith(number: '1', arabic: 'إِنَّمَا الأَعْمَالُ بِالنِّيَّاتِ، وَإِنَّمَا لِكُلِّ امْرِئٍ مَا نَوَى',
        text: 'Actions are judged by intentions, and everyone will get what they intended.',
        source: 'Sahih al-Bukhari 1, Sahih Muslim 1907'),
    Hadith(number: '2', arabic: 'بُنِيَ الإِسْلاَمُ عَلَى خَمْسٍ',
        text: 'Islam is built on five pillars...',
        source: 'Sahih al-Bukhari 8, Sahih Muslim 16'),
    Hadith(number: '3', arabic: 'مَنْ أَحْدَثَ فِي أَمْرِنَا هَذَا مَا لَيْسَ فِيهِ فَهُوَ رَدٌّ',
        text: 'Whoever introduces into this matter of ours that which is not of it, it is rejected.',
        source: 'Sahih al-Bukhari 2697, Sahih Muslim 1718'),
    Hadith(number: '5', arabic: 'الدِّينُ النَّصِيحَةُ',
        text: 'Religion is sincere advice.',
        source: 'Sahih Muslim 55'),
    Hadith(number: '8', arabic: 'لاَ يُؤْمِنُ أَحَدُكُمْ حَتَّى يُحِبَّ لأَخِيهِ مَا يُحِبُّ لِنَفْسِهِ',
        text: 'None of you truly believes until he loves for his brother what he loves for himself.',
        source: 'Sahih al-Bukhari 13, Sahih Muslim 45'),
    Hadith(number: '9', arabic: 'مِنْ حُسْنِ إِسْلاَمِ الْمَرْءِ تَرْكُهُ مَا لاَ يَعْنِيهِ',
        text: 'From the excellence of a person\'s Islam is leaving what does not concern him.',
        source: 'Sunan Ibn Majah 3976'),
    Hadith(number: '10', arabic: 'لاَ تَغْضَبْ',
        text: 'Do not become angry.',
        source: 'Sahih al-Bukhari 6116'),
    Hadith(number: '11', arabic: 'قُلْ آمَنْتُ بِاللَّهِ ثُمَّ اسْتَقِمْ',
        text: 'Say, "I believe in Allah," and then remain steadfast.',
        source: 'Sahih Muslim 38'),
    Hadith(number: '13', arabic: 'وَالْكَلِمَةُ الطَّيِّبَةُ صَدَقَةٌ',
        text: 'A good word is charity.',
        source: 'Sahih al-Bukhari 2989, Sahih Muslim 1009'),
    Hadith(number: '14', arabic: 'الطُّهُورُ شَطْرُ الإِيمَانِ',
        text: 'Purity is half of faith.',
        source: 'Sahih Muslim 223'),
    Hadith(number: '15', arabic: 'مَنْ كَانَ يُؤْمِنُ بِاللَّهِ وَالْيَوْمِ الآخِرِ فَلْيَقُلْ خَيْرًا أَوْ لِيَصْمُتْ',
        text: 'Whoever believes in Allah and the Last Day should speak good or remain silent.',
        source: 'Sahih al-Bukhari 6018, Sahih Muslim 47'),
    Hadith(number: '16', arabic: 'مَن لاَ يَرْحَمُ لاَ يُرْحَمُ',
        text: 'Whoever is not merciful to people, Allah will not be merciful to him.',
        source: 'Sahih al-Bukhari 6013, Sahih Muslim 2318'),
    Hadith(number: '18', arabic: 'لَيْسَ الشَّدِيدُ بِالصُّرْعَةِ، إِنَّمَا الشَّدِيدُ الَّذِي يَمْلِكُ نَفْسَهُ عِنْدَ الْغَضَبِ',
        text: 'The strong person is not the good wrestler. The strong person is the one who controls himself when angry.',
        source: 'Sahih al-Bukhari 6114, Sahih Muslim 2609'),
    Hadith(number: '20', arabic: 'الْمُسْلِمُ مَنْ سَلِمَ الْمُسْلِمُونَ مِنْ لِسَانِهِ وَيَدِهِ',
        text: 'A Muslim is the one from whose tongue and hand other Muslims are safe.',
        source: 'Sahih al-Bukhari 10, Sahih Muslim 40'),
    Hadith(number: '22', arabic: 'إِنَّ اللَّهَ لاَ يَنْظُرُ إِلَى صُوَرِكُمْ وَأَمْوَالِكُمْ، وَلَكِنْ يَنْظُرُ إِلَى قُلُوبِكُمْ وَأَعْمَالِكُمْ',
        text: 'Allah does not look at your forms or your wealth, but He looks at your hearts and your deeds.',
        source: 'Sahih Muslim 2564'),
    Hadith(number: '23', arabic: 'مَنْ لَمْ يَشْكُرِ النَّاسَ لَمْ يَشْكُرِ اللَّهَ',
        text: 'Whoever does not thank people has not thanked Allah.',
        source: 'Sunan Abi Dawud 4811'),
    Hadith(number: '24', arabic: 'يَسِّرُوا وَلاَ تُعَسِّرُوا',
        text: 'Make things easy and do not make them difficult.',
        source: 'Sahih al-Bukhari 69, Sahih Muslim 1732'),
    Hadith(number: '32', arabic: 'مَنْ سَلَكَ طَرِيقًا يَلْتَمِسُ فِيهِ عِلْمًا سَهَّلَ اللَّهُ لَهُ بِهِ طَرِيقًا إِلَى الْجَنَّةِ',
        text: 'Whoever treads a path seeking knowledge, Allah makes easy for him a path to Paradise.',
        source: 'Sahih Muslim 2699'),
    Hadith(number: '33', arabic: 'خَيْرُكُمْ مَنْ تَعَلَّمَ الْقُرْآنَ وَعَلَّمَهُ',
        text: 'The best among you are those who learn the Qur\'an and teach it.',
        source: 'Sahih al-Bukhari 5027'),
    Hadith(number: '34', arabic: 'أَحَبُّ الأَعْمَالِ إِلَى اللَّهِ تَعَالَى أَدْوَمُهَا وَإِنْ قَلَّ',
        text: 'The most beloved of deeds to Allah are those that are most consistent, even if it is small.',
        source: 'Sahih al-Bukhari 6464, Sahih Muslim 783'),
    Hadith(number: '35', arabic: 'اتَّقِ اللَّهَ حَيْثُمَا كُنْتَ',
        text: 'Fear Allah wherever you are.',
        source: 'Jami\' at-Tirmidhi 1987'),
    Hadith(number: '36', arabic: 'احْفَظِ اللَّهَ يَحْفَظْكَ',
        text: 'Be mindful of Allah and He will protect you.',
        source: 'Jami\' at-Tirmidhi 2516'),
    Hadith(number: '37', arabic: 'إِذَا سَأَلْتَ فَاسْأَلِ اللَّهَ',
        text: 'If you ask, ask of Allah; if you seek help, seek help from Allah.',
        source: 'Jami\' at-Tirmidhi 2516'),
    Hadith(number: '38', arabic: 'الْبِرُّ حُسْنُ الْخُلُقِ',
        text: 'Righteousness is good character.',
        source: 'Sahih Muslim 2553'),
    Hadith(number: '39', arabic: 'الصَّلاَةُ نُورٌ، وَالصَّدَقَةُ بُرْهَانٌ، وَالصَّبْرُ ضِيَاءٌ',
        text: 'Prayer is light, charity is a proof, and patience is illumination.',
        source: 'Sahih Muslim 223'),
    Hadith(number: '40', arabic: 'مَنْ حَسُنَ إِسْلاَمُهُ تَرَكَ مَا لاَ يَعْنِيهِ',
        text: 'Part of the perfection of a person\'s Islam is his leaving that which is of no concern to him.',
        source: 'Jami\' at-Tirmidhi 2317'),
  ];

  static List<Hadith> searchHadiths(String query) {
    final q = query.toLowerCase();
    return _nawawi40.where((h) =>
        h.text.toLowerCase().contains(q) || h.number.contains(q)).toList();
  }

  static Hadith? getHadithByName(String title) {
    if (title.contains('intention')) return _nawawi40[0];
    if (title.contains('pilar')) return _nawawi40[1];
    if (title.contains('anger')) return _nawawi40[9];
    if (title.contains('purity')) return _nawawi40[11];
    if (title.contains('silent') || title.contains('speak good')) return _nawawi40[12];
    if (title.contains('strong')) return _nawawi40[15];
    if (title.contains('mercy') || title.contains('merciful')) return _nawawi40[13];
    if (title.contains('character') || title.contains('righteousness')) return _nawawi40[25];
    if (title.contains('good word')) return _nawawi40[10];
    if (title.contains('thank')) return _nawawi40[21];
    if (title.contains('knowledge')) return _nawawi40[23];
    if (title.contains('quran')) return _nawawi40[24];
    if (title.contains('consistent') || title.contains('steadfast')) return _nawawi40[26];
    return null;
  }
}
