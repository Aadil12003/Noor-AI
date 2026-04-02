import 'dart:convert';
import 'package:http/http.dart' as http;

class SurahInfo {
  final int id;
  final String nameEn;
  final String nameAr;
  final int verses;
  final String revelationType;
  SurahInfo({required this.id, required this.nameEn, required this.nameAr, required this.verses, this.revelationType = ''});
}

class AyahInfo {
  final int numberInSurah;
  final String arabic;
  final String transliteration;
  final String translationEn;
  final String translationUr;
  final String translationHin;
  final String audioUrl;
  final bool isBismillah;
  AyahInfo({
    required this.numberInSurah,
    required this.arabic,
    this.transliteration = '',
    this.translationEn = '',
    this.translationUr = '',
    this.translationHin = '',
    this.audioUrl = '',
    this.isBismillah = false,
  });
}

class QuranApi {
  static const _baseUrl = 'https://api.alquran.cloud/v1';
  static const _audioBaseUrl = 'https://everyayah.com/data';

  // Editions
  static const _arabicEdition = 'quran-uthmani';
  static const _englishEdition = 'en.sahih';
  static const _urduEdition = 'ur.jalandhry';
  static const _transliterationEdition = 'en.transliteration';
  static const _reciterEdition = 'ar.alafasy';              // per ayah
  static const _urduReciterEdition = 'ar.abdulbasitmurattal'; // per ayah

  /// Fetch all 114 surahs metadata
  static Future<List<SurahInfo>> getAllSurahs() async {
    final resp = await http.get(Uri.parse('$_baseUrl/surah'));
    if (resp.statusCode != 200) return _fallbackSurahs();
    final data = jsonDecode(resp.body);
    if (data['code'] != 200) return _fallbackSurahs();
    final surahs = (data['data'] as List)
        .map((s) => SurahInfo(
              id: s['number'] as int,
              nameEn: s['englishName'] as String,
              nameAr: s['name'] as String,
              verses: s['numberOfAyahs'] as int,
              revelationType: s['revelationType'] ?? '',
            ))
        .toList();
    return surahs;
  }

  /// Fetch all ayahs for a given surah with all translations
  static Future<List<AyahInfo>> getSurahAyahs(int surahNumber) async {
    final urls = [
      '$_baseUrl/surah/$surahNumber/$_arabicEdition',
      '$_baseUrl/surah/$surahNumber/$_englishEdition',
      '$_baseUrl/surah/$surahNumber/$_urduEdition',
      '$_baseUrl/surah/$surahNumber/$_transliterationEdition',
      '$_baseUrl/surah/$surahNumber/$_reciterEdition',
      '$_baseUrl/surah/$surahNumber/$_urduReciterEdition',
    ];

    // Fetch in parallel (batched to avoid overwhelming)
    final batch1 = await Future.wait(urls.take(4).map((u) => http.get(Uri.parse(u))));
    final batch2 = await Future.wait(urls.skip(4).map((u) => http.get(Uri.parse(u))));
    final results = [...batch1, ...batch2];

    if (results[0].statusCode != 200) return _fallbackAyahs(surahNumber);

    final arData = jsonDecode(results[0].body);
    if (arData['code'] != 200) return _fallbackAyahs(surahNumber);

    final arabicAyahs = arData['data']['ayahs'] as List;
    final enAyahs = results[1].statusCode == 200 && _isOk(results[1].body)
        ? (jsonDecode(results[1].body)['data']['ayahs'] as List)
        : <dynamic>[];
    final urAyahs = results[2].statusCode == 200 && _isOk(results[2].body)
        ? (jsonDecode(results[2].body)['data']['ayahs'] as List)
        : <dynamic>[];
    final trAyahs = results[3].statusCode == 200 && _isOk(results[3].body)
        ? (jsonDecode(results[3].body)['data']['ayahs'] as List)
        : <dynamic>[];
    final audioAyahs = results[4].statusCode == 200 && _isOk(results[4].body)
        ? (jsonDecode(results[4].body)['data']['ayahs'] as List)
        : <dynamic>[];
    final urAudioAyahs = results[5].statusCode == 200 && _isOk(results[5].body)
        ? (jsonDecode(results[5].body)['data']['ayahs'] as List)
        : <dynamic>[];

    return List.generate(arabicAyahs.length, (i) {
      final surahNum = int.tryParse(arabicAyahs[i]['surah']?.toString() ?? surahNumber.toString()) ?? surahNumber;
      final numInSurah = arabicAyahs[i]['numberInSurah'] as int;

      final audioLink = audioAyahs.isNotEmpty ? audioAyahs[i]['audio'] as String : '';

      return AyahInfo(
        numberInSurah: numInSurah,
        arabic: arabicAyahs[i]['text'] as String,
        transliteration: trAyahs.isNotEmpty ? (trAyahs[i]['text'] as String).replaceAll('\n', ' ') : '',
        translationEn: enAyahs.isNotEmpty ? enAyahs[i]['text'] as String : '',
        translationUr: urAyahs.isNotEmpty ? urAyahs[i]['text'] as String : '',
        translationHin: getHinglish(surahNum, numInSurah) ?? '',
        audioUrl: audioLink,
        isBismillah: numInSurah == 1 && _isBismillah(arabicAyahs[i]['text'] as String),
      );
    });
  }

  /// Get full surah audio URL (continuous recitation)
  /// Uses mp3quran.net (Mishary Alafasy) which supports CORS for web
  static String getFullSurahAudioUrl(int surahNumber) {
    final padded = surahNumber.toString().padLeft(3, '0');
    return 'https://server8.mp3quran.net/afs/$padded.mp3';
  }

  static bool _isOk(String body) {
    try {
      return jsonDecode(body)['code'] == 200;
    } catch (_) {
      return false;
    }
  }

  static bool _isBismillah(String text) {
    final t = text.replaceAll('\ufdfd', '').trim();
    return t.contains('بِسْمِ ٱللَّهِ') || t == 'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ';
  }

  /// Hinglish translations for frequently recited short surahs
  static const _hinglishMap = {
    '1:1': 'Shuru ALLAH ke naam se, jo bada meherbaan aur nihayat rehem karne waala hai',
    '1:2': 'Sab tareefein ALLAH ke liye hain jo tamaam jahaanon ka paalne waala hai',
    '1:3': 'Bada meherbaan, nihayat rehem karne waala',
    '1:4': 'Roze jazaa ka baadshah hai',
    '1:5': 'Hum sirf Teri ibaadat karte hain aur sirf Tu hi se madad maangte hain',
    '1:6': 'Hamein seedhe raaste par chala',
    '1:7': 'Un logon ke raaste par jin par Tu ne inam kiya, na un ke jo nafrat ke qabil huye aur na gumraahon ke',

    // Al-Ikhlas (112)
    '112:1': 'Batao woh ALLAH ek hai',
    '112:2': 'ALLAH laa-waajib hai, sabki zaroorat usi par hai',
    '112:3': 'Na kisi ko usne paida kiya aur na woh kisi se paida hua',
    '112:4': 'Aur koi uska jod nahi',

    // Al-Falaq (113)
    '113:1': 'Batao, main subah ke ALLAH ki panaah maangta hoon',
    '113:2': 'Har cheez se jis ne andhere mein bana di',
    '113:3': 'Aur raat ke sharr se jab woh chha jaaye',
    '113:4': 'Aur phoonkne waali auraton ke sharr se jab woh gandh baandh ke phoonkti hain',
    '113:5': 'Aur hasad karne waale ke sharr se jab woh hasad kare',

    // An-Nas (114)
    '114:1': 'Batao, main logo ke ALLAH ki panaah maangta hoon',
    '114:2': 'Laa ilaaha illa ALLAH, logo ke baadshah ki',
    '114:3': 'Laa ilaaha illa ALLAH, logo ke maabood ki panaah',
    '114:4': 'Chupke se waswasa daalne waale shaytaan ke sharr se',
    '114:5': 'Jo logo ke dilon mein waswase daalta hai',
    '114:6': 'Jinno mein se aur insaano mein se',

    // Al-Kawthar (108)
    '108:1': 'Hum ne tum ko Kausar (jannat ki nadi) ata kiya',
    '108:2': 'Pas tu hi apne Rab ke liye namaaz padh aur qurbani de',
    '108:3': 'Beshak tumhara dushman hi be-niswaan (nir-santaan) hai',

    // Al-Asr (103)
    '103:1': 'Zamaane ki qasam,',
    '103:2': 'Insaan bada nuksaan mein hai',
    '103:3': 'Magar jo log imaan laaye, achhe kaam kiye, ek doosre ko sach ki taleem dete rahe aur sabr ki taleem dete rahe',

    // An-Nasr (110)
    '110:1': 'Jab ALLAH ki madad aa pahunchi aur fatah naseeb hua',
    '110:2': 'Aur logon ne gharon ki gharon ALLAH ke deen mein qubool karte dekha',
    '110:3': 'To aap apne Rab ki tasbeeh keejiye aur usi se maafi maangiye, woh to bada tauba qubool karne waala hai',

    // Al-Qadr (97)
    '97:1': 'Hum ne ise Shab-e-Qadr mein naazil kiya',
    '97:2': 'Aur tum ko kya khabar Shab-e-Qadr kya hai?',
    '97:3': 'Shab-e-Qadr hazaar maheeno se behtar hai',
    '97:4': 'Isme farmishte aur rooh-ul-amin har ek kaam ka hukum le ke utarte hain',
    '97:5': 'Subah dam tak salamati hai',

    // Ash-Sharh (94)
    '94:1': 'Kya hum ne aap ka seena kushada (chauda) nahi kar diya?',
    '94:2': 'Aur aap se aap ka bojh utaar diya',
    '94:3': 'Jo bojh aap ki kamar pe pada tha',
    '94:4': 'Aur aap ka zikr aali kar diya (mash-hoor kiya)',
    '94:5': 'Pas yaqinan mushkil ke saath aasaani hai',
    '94:6': 'Beshak mushkil ke saath aasaani hai',
    '94:7': 'Phir jab tumhara kaam khatam ho jaaye to koshish kiya karo',
    '94:8': 'Aur apne Rab ki taraf raaghb (muyiil) ho liya karo',

    // Ad-Duha (93)
    '93:1': 'Qasam hai chashni ke waqt ki',
    '93:2': 'Aur raat ki jab woh chhaa jaaye',
    '93:3': 'Aap ke Rab ne na aap ko chhoda hai aur na nafrat ki',
    '93:4': 'Aur aakhirat pehli duniya se behtar hai',
    '93:5': 'Aur tumhara Rab tum ko itna ata karega ki tum raazi ho jaoge',
    '93:6': 'Kya us ne tum ko yateem nahi paaya, phir panaah di?',
    '93:7': 'Aur gumraash paaya, phir hidayat di?',
    '93:8': 'Aur bhooka paaya, phir khilaaya?',
    '93:9': 'Pas yateem ko sakht takleef na dena',
    '93:10': 'Aur sawaal karne waale ko mat daantna',
    '93:11': 'Aur apne Rab ki nemt ka zikr kiya karo',

    // Quraysh (106)
    '106:1': 'Quraysh ke milaa-p ke liye',
    '106:2': 'Un ke sardiyon aur garmiyon ke safar ke milaa-p ke liye',
    '106:3': 'Chahiye ki is Ghar ke ALLAH ki ibaadat karein',
    '106:4': 'Jis ne un ko bhookh mein khilaaya aur dar se aman diya',

    // Al-Kafirun (109)
    '109:1': 'Batao, ae kaafiron!',
    '109:2': 'Main jin ki ibaadat karta hoon tum unhin ki ibaadat nahi karte',
    '109:3': 'Aur tum jin ki ibaadat karte ho main un ki ibaadat nahi karne waala',
    '109:4': 'Aur na main un ki ibaadat karne waala hoon jin ki tum ibaadat karte ho',
    '109:5': 'Aur na tum us ki ibaadat karne waale ho jiski main ibaadat karta hoon',
    '109:6': 'Tumhari apni deen, meri apni deen',

    // Al-Ikhlas, Al-Fatiha done. Adding Al-Fil (105)
    '105:1': 'Kya tum ne nahi dekha tumhara Rab ne Haathi waalon ke saath kya kiya',
    '105:2': 'Kya us ne unki chaal ko nakam nahi kar diya',
    '105:3': 'Aur un par ghoomti hui chidiyoon ke jhund nahi bheji',
    '105:4': 'Jo mitti ke patthar maarti theen',
    '105:5': 'To un ko chaabaal ki khaali hui baali ki tarah kar diya',
  };

  /// Get Hinglish translation for a given surah:ayah
  static String? getHinglish(int surah, int ayah) {
    return _hinglishMap['$surah:$ayah'];
  }

  /// Fallback static surah list if API fails
  static List<SurahInfo> _fallbackSurahs() {
    return [
      SurahInfo(id: 1, nameEn: 'Al-Fatiha', nameAr: '\u0627\u0644\u0641\u0627\u062a\u062d\u0629', verses: 7, revelationType: 'Meccan'),
      SurahInfo(id: 2, nameEn: 'Al-Baqarah', nameAr: '\u0627\u0644\u0628\u0642\u0631\u0629', verses: 286, revelationType: 'Medinan'),
      SurahInfo(id: 3, nameEn: 'Ali \'Imran', nameAr: '\u0622\u0644 \u0639\u0645\u0631\u0627\u0646', verses: 200, revelationType: 'Medinan'),
      SurahInfo(id: 4, nameEn: 'An-Nisa', nameAr: '\u0627\u0644\u0646\u0633\u0627\u0621', verses: 176, revelationType: 'Medinan'),
      SurahInfo(id: 5, nameEn: 'Al-Ma\'idah', nameAr: '\u0627\u0644\u0645\u0627\u0626\u062f\u0629', verses: 120, revelationType: 'Medinan'),
      SurahInfo(id: 6, nameEn: 'Al-An\'am', nameAr: '\u0627\u0644\u0623\u0646\u0639\u0627\u0645', verses: 165, revelationType: 'Meccan'),
      SurahInfo(id: 7, nameEn: 'Al-A\'raf', nameAr: '\u0627\u0644\u0623\u0639\u0631\u0627\u0641', verses: 206, revelationType: 'Meccan'),
      SurahInfo(id: 8, nameEn: 'Al-Anfal', nameAr: '\u0627\u0644\u0623\u0646\u0641\u0627\u0644', verses: 75, revelationType: 'Medinan'),
      SurahInfo(id: 9, nameEn: 'At-Tawbah', nameAr: '\u0627\u0644\u062a\u0648\u0628\u0629', verses: 129, revelationType: 'Medinan'),
      SurahInfo(id: 10, nameEn: 'Yunus', nameAr: '\u064a\u0648\u0646\u0633', verses: 109, revelationType: 'Meccan'),
      SurahInfo(id: 11, nameEn: 'Hud', nameAr: '\u0647\u0648\u062f', verses: 123, revelationType: 'Meccan'),
      SurahInfo(id: 12, nameEn: 'Yusuf', nameAr: '\u064a\u0648\u0633\u0641', verses: 111, revelationType: 'Meccan'),
      SurahInfo(id: 13, nameEn: 'Ar-Ra\'d', nameAr: '\u0627\u0644\u0631\u0639\u062f', verses: 43, revelationType: 'Medinan'),
      SurahInfo(id: 14, nameEn: 'Ibrahim', nameAr: '\u0625\u0628\u0631\u0627\u0647\u064a\u0645', verses: 52, revelationType: 'Meccan'),
      SurahInfo(id: 15, nameEn: 'Al-Hijr', nameAr: '\u0627\u0644\u062d\u062c\u0631', verses: 99, revelationType: 'Meccan'),
      SurahInfo(id: 16, nameEn: 'An-Nahl', nameAr: '\u0627\u0644\u0646\u062d\u0644', verses: 128, revelationType: 'Meccan'),
      SurahInfo(id: 17, nameEn: 'Al-Isra', nameAr: '\u0627\u0644\u0625\u0633\u0631\u0627\u0621', verses: 111, revelationType: 'Meccan'),
      SurahInfo(id: 18, nameEn: 'Al-Kahf', nameAr: '\u0627\u0644\u0643\u0647\u0641', verses: 110, revelationType: 'Meccan'),
      SurahInfo(id: 19, nameEn: 'Maryam', nameAr: '\u0645\u0631\u064a\u0645', verses: 98, revelationType: 'Meccan'),
      SurahInfo(id: 20, nameEn: 'Taha', nameAr: '\u0637\u0647', verses: 135, revelationType: 'Meccan'),
      SurahInfo(id: 21, nameEn: 'Al-Anbya', nameAr: '\u0627\u0644\u0623\u0646\u0628\u064a\u0627\u0621', verses: 112, revelationType: 'Meccan'),
      SurahInfo(id: 22, nameEn: 'Al-Hajj', nameAr: '\u0627\u0644\u062d\u062c', verses: 78, revelationType: 'Medinan'),
      SurahInfo(id: 23, nameEn: 'Al-Mu\'minun', nameAr: '\u0627\u0644\u0645\u0624\u0645\u0646\u0648\u0646', verses: 118, revelationType: 'Meccan'),
      SurahInfo(id: 24, nameEn: 'An-Nur', nameAr: '\u0627\u0644\u0646\u0648\u0631', verses: 64, revelationType: 'Medinan'),
      SurahInfo(id: 25, nameEn: 'Al-Furqan', nameAr: '\u0627\u0644\u0641\u0631\u0642\u0627\u0646', verses: 77, revelationType: 'Meccan'),
      SurahInfo(id: 26, nameEn: 'Ash-Shu\'ara', nameAr: '\u0627\u0644\u0634\u0639\u0631\u0627\u0621', verses: 227, revelationType: 'Meccan'),
      SurahInfo(id: 27, nameEn: 'An-Naml', nameAr: '\u0627\u0644\u0646\u0645\u0644', verses: 93, revelationType: 'Meccan'),
      SurahInfo(id: 28, nameEn: 'Al-Qasas', nameAr: '\u0627\u0644\u0642\u0635\u0635', verses: 88, revelationType: 'Meccan'),
      SurahInfo(id: 29, nameEn: 'Al-Ankabut', nameAr: '\u0627\u0644\u0639\u0646\u0643\u0628\u0648\u062a', verses: 69, revelationType: 'Meccan'),
      SurahInfo(id: 30, nameEn: 'Ar-Rum', nameAr: '\u0627\u0644\u0631\u0648\u0645', verses: 60, revelationType: 'Meccan'),
      SurahInfo(id: 31, nameEn: 'Luqman', nameAr: '\u0644\u0642\u0645\u0627\u0646', verses: 34, revelationType: 'Meccan'),
      SurahInfo(id: 32, nameEn: 'As-Sajdah', nameAr: '\u0627\u0644\u0633\u062c\u062f\u0629', verses: 30, revelationType: 'Meccan'),
      SurahInfo(id: 33, nameEn: 'Al-Ahzab', nameAr: '\u0627\u0644\u0623\u062d\u0632\u0627\u0628', verses: 73, revelationType: 'Medinan'),
      SurahInfo(id: 34, nameEn: 'Saba', nameAr: '\u0633\u0628\u0625', verses: 54, revelationType: 'Meccan'),
      SurahInfo(id: 35, nameEn: 'Fatir', nameAr: '\u0641\u0627\u0637\u0631', verses: 45, revelationType: 'Meccan'),
      SurahInfo(id: 36, nameEn: 'Ya-Sin', nameAr: '\u064a\u0633', verses: 83, revelationType: 'Meccan'),
      SurahInfo(id: 37, nameEn: 'As-Saffat', nameAr: '\u0627\u0644\u0635\u0627\u0641\u0627\u062a', verses: 182, revelationType: 'Meccan'),
      SurahInfo(id: 38, nameEn: 'Sad', nameAr: '\u0635', verses: 88, revelationType: 'Meccan'),
      SurahInfo(id: 39, nameEn: 'Az-Zumar', nameAr: '\u0627\u0644\u0632\u0645\u0631', verses: 75, revelationType: 'Meccan'),
      SurahInfo(id: 40, nameEn: 'Ghafir', nameAr: '\u063a\u0627\u0641\u0631', verses: 85, revelationType: 'Meccan'),
      SurahInfo(id: 41, nameEn: 'Fussilat', nameAr: '\u0641\u0635\u0644\u062a', verses: 54, revelationType: 'Meccan'),
      SurahInfo(id: 42, nameEn: 'Ash-Shuraa', nameAr: '\u0627\u0644\u0634\u0648\u0631\u0649', verses: 53, revelationType: 'Meccan'),
      SurahInfo(id: 43, nameEn: 'Az-Zukhruf', nameAr: '\u0627\u0644\u0632\u062e\u0631\u0641', verses: 89, revelationType: 'Meccan'),
      SurahInfo(id: 44, nameEn: 'Ad-Dukhan', nameAr: '\u0627\u0644\u062f\u062e\u0627\u0646', verses: 59, revelationType: 'Meccan'),
      SurahInfo(id: 45, nameEn: 'Al-Jathiyah', nameAr: '\u0627\u0644\u062c\u0627\u062b\u064a\u0629', verses: 37, revelationType: 'Meccan'),
      SurahInfo(id: 46, nameEn: 'Al-Ahqaf', nameAr: '\u0627\u0644\u0623\u062d\u0642\u0627\u0641', verses: 35, revelationType: 'Meccan'),
      SurahInfo(id: 47, nameEn: 'Muhammad', nameAr: '\u0645\u062d\u0645\u062f', verses: 38, revelationType: 'Medinan'),
      SurahInfo(id: 48, nameEn: 'Al-Fath', nameAr: '\u0627\u0644\u0641\u062a\u062d', verses: 29, revelationType: 'Medinan'),
      SurahInfo(id: 49, nameEn: 'Al-Hujurat', nameAr: '\u0627\u0644\u062d\u062c\u0631\u0627\u062a', verses: 18, revelationType: 'Medinan'),
      SurahInfo(id: 50, nameEn: 'Qaf', nameAr: '\u0642', verses: 45, revelationType: 'Meccan'),
      SurahInfo(id: 51, nameEn: 'Adh-Dhariyat', nameAr: '\u0627\u0644\u0630\u0627\u0631\u064a\u0627\u062a', verses: 60, revelationType: 'Meccan'),
      SurahInfo(id: 52, nameEn: 'At-Tur', nameAr: '\u0627\u0644\u0637\u0648\u0631', verses: 49, revelationType: 'Meccan'),
      SurahInfo(id: 53, nameEn: 'An-Najm', nameAr: '\u0627\u0644\u0646\u062c\u0645', verses: 62, revelationType: 'Meccan'),
      SurahInfo(id: 54, nameEn: 'Al-Qamar', nameAr: '\u0627\u0644\u0642\u0645\u0631', verses: 55, revelationType: 'Meccan'),
      SurahInfo(id: 55, nameEn: 'Ar-Rahman', nameAr: '\u0627\u0644\u0631\u062d\u0645\u0646', verses: 78, revelationType: 'Medinan'),
      SurahInfo(id: 56, nameEn: 'Al-Waqi\'ah', nameAr: '\u0627\u0644\u0648\u0627\u0642\u0639\u0629', verses: 96, revelationType: 'Meccan'),
      SurahInfo(id: 57, nameEn: 'Al-Hadid', nameAr: '\u0627\u0644\u062d\u062f\u064a\u062f', verses: 29, revelationType: 'Medinan'),
      SurahInfo(id: 58, nameEn: 'Al-Mujadilah', nameAr: '\u0627\u0644\u0645\u062c\u0627\u062f\u0644\u0629', verses: 22, revelationType: 'Medinan'),
      SurahInfo(id: 59, nameEn: 'Al-Hashr', nameAr: '\u0627\u0644\u062d\u0634\u0631', verses: 24, revelationType: 'Medinan'),
      SurahInfo(id: 60, nameEn: 'Al-Mumtahanah', nameAr: '\u0627\u0644\u0645\u0645\u062a\u062d\u0646\u0629', verses: 13, revelationType: 'Medinan'),
      SurahInfo(id: 61, nameEn: 'As-Saf', nameAr: '\u0627\u0644\u0635\u0641', verses: 14, revelationType: 'Medinan'),
      SurahInfo(id: 62, nameEn: 'Al-Jumu\'ah', nameAr: '\u0627\u0644\u062c\u0645\u0639\u0629', verses: 11, revelationType: 'Medinan'),
      SurahInfo(id: 63, nameEn: 'Al-Munafiqun', nameAr: '\u0627\u0644\u0645\u0646\u0627\u0641\u0642\u0648\u0646', verses: 11, revelationType: 'Medinan'),
      SurahInfo(id: 64, nameEn: 'At-Taghabun', nameAr: '\u0627\u0644\u062a\u063a\u0627\u0628\u0646', verses: 18, revelationType: 'Medinan'),
      SurahInfo(id: 65, nameEn: 'At-Talaq', nameAr: '\u0627\u0644\u0637\u0644\u0627\u0642', verses: 12, revelationType: 'Medinan'),
      SurahInfo(id: 66, nameEn: 'At-Tahrim', nameAr: '\u0627\u0644\u062a\u062d\u0631\u064a\u0645', verses: 12, revelationType: 'Medinan'),
      SurahInfo(id: 67, nameEn: 'Al-Mulk', nameAr: '\u0627\u0644\u0645\u0644\u0643', verses: 30, revelationType: 'Meccan'),
      SurahInfo(id: 68, nameEn: 'Al-Qalam', nameAr: '\u0627\u0644\u0642\u0644\u0645', verses: 52, revelationType: 'Meccan'),
      SurahInfo(id: 69, nameEn: 'Al-Haqqah', nameAr: '\u0627\u0644\u062d\u0627\u0642\u0629', verses: 52, revelationType: 'Meccan'),
      SurahInfo(id: 70, nameEn: 'Al-Ma\'arij', nameAr: '\u0627\u0644\u0645\u0639\u0627\u0631\u062c', verses: 44, revelationType: 'Meccan'),
      SurahInfo(id: 71, nameEn: 'Nuh', nameAr: '\u0646\u0648\u062d', verses: 28, revelationType: 'Meccan'),
      SurahInfo(id: 72, nameEn: 'Al-Jinn', nameAr: '\u0627\u0644\u062c\u0646', verses: 28, revelationType: 'Meccan'),
      SurahInfo(id: 73, nameEn: 'Al-Muzzammil', nameAr: '\u0627\u0644\u0645\u0632\u0645\u0644', verses: 20, revelationType: 'Meccan'),
      SurahInfo(id: 74, nameEn: 'Al-Muddaththir', nameAr: '\u0627\u0644\u0645\u062f\u062b\u0631', verses: 56, revelationType: 'Meccan'),
      SurahInfo(id: 75, nameEn: 'Al-Qiyamah', nameAr: '\u0627\u0644\u0642\u064a\u0627\u0645\u0629', verses: 40, revelationType: 'Meccan'),
      SurahInfo(id: 76, nameEn: 'Al-Insan', nameAr: '\u0627\u0644\u0627\u0646\u0633\u0627\u0646', verses: 31, revelationType: 'Medinan'),
      SurahInfo(id: 77, nameEn: 'Al-Mursalat', nameAr: '\u0627\u0644\u0645\u0631\u0633\u0644\u0627\u062a', verses: 50, revelationType: 'Meccan'),
      SurahInfo(id: 78, nameEn: 'An-Naba', nameAr: '\u0627\u0644\u0646\u0628\u0625', verses: 40, revelationType: 'Meccan'),
      SurahInfo(id: 79, nameEn: 'An-Nazi\'at', nameAr: '\u0627\u0644\u0646\u0627\u0632\u0639\u0627\u062a', verses: 46, revelationType: 'Meccan'),
      SurahInfo(id: 80, nameEn: 'Abasa', nameAr: '\u0639\u0628\u0633', verses: 42, revelationType: 'Meccan'),
      SurahInfo(id: 81, nameEn: 'At-Takwir', nameAr: '\u0627\u0644\u062a\u0643\u0648\u064a\u0631', verses: 29, revelationType: 'Meccan'),
      SurahInfo(id: 82, nameEn: 'Al-Infitar', nameAr: '\u0627\u0644\u0627\u0646\u0641\u0637\u0627\u0631', verses: 19, revelationType: 'Meccan'),
      SurahInfo(id: 83, nameEn: 'Al-Mutaffifin', nameAr: '\u0627\u0644\u0645\u0637\u0641\u0641\u064a\u0646', verses: 36, revelationType: 'Meccan'),
      SurahInfo(id: 84, nameEn: 'Al-Inshiqaq', nameAr: '\u0627\u0644\u0627\u0646\u0634\u0642\u0627\u0642', verses: 25, revelationType: 'Meccan'),
      SurahInfo(id: 85, nameEn: 'Al-Buruj', nameAr: '\u0627\u0644\u0628\u0631\u0648\u062c', verses: 22, revelationType: 'Meccan'),
      SurahInfo(id: 86, nameEn: 'At-Tariq', nameAr: '\u0627\u0644\u0637\u0627\u0631\u0642', verses: 17, revelationType: 'Meccan'),
      SurahInfo(id: 87, nameEn: 'Al-A\'la', nameAr: '\u0627\u0644\u0623\u0639\u0644\u0649', verses: 19, revelationType: 'Meccan'),
      SurahInfo(id: 88, nameEn: 'Al-Ghashiyah', nameAr: '\u0627\u0644\u063a\u0627\u0634\u064a\u0629', verses: 26, revelationType: 'Meccan'),
      SurahInfo(id: 89, nameEn: 'Al-Fajr', nameAr: '\u0627\u0644\u0641\u062c\u0631', verses: 30, revelationType: 'Meccan'),
      SurahInfo(id: 90, nameEn: 'Al-Balad', nameAr: '\u0627\u0644\u0628\u0644\u062f', verses: 20, revelationType: 'Meccan'),
      SurahInfo(id: 91, nameEn: 'Ash-Shams', nameAr: '\u0627\u0644\u0634\u0645\u0633', verses: 15, revelationType: 'Meccan'),
      SurahInfo(id: 92, nameEn: 'Al-Layl', nameAr: '\u0627\u0644\u0644\u064a\u0644', verses: 21, revelationType: 'Meccan'),
      SurahInfo(id: 93, nameEn: 'Ad-Duha', nameAr: '\u0627\u0644\u0636\u062d\u0649', verses: 11, revelationType: 'Meccan'),
      SurahInfo(id: 94, nameEn: 'Ash-Sharh', nameAr: '\u0627\u0644\u0634\u0631\u062d', verses: 8, revelationType: 'Meccan'),
      SurahInfo(id: 95, nameEn: 'At-Tin', nameAr: '\u0627\u0644\u062a\u064a\u0646', verses: 8, revelationType: 'Meccan'),
      SurahInfo(id: 96, nameEn: 'Al-Alaq', nameAr: '\u0627\u0644\u0639\u0644\u0642', verses: 19, revelationType: 'Meccan'),
      SurahInfo(id: 97, nameEn: 'Al-Qadr', nameAr: '\u0627\u0644\u0642\u062f\u0631', verses: 5, revelationType: 'Meccan'),
      SurahInfo(id: 98, nameEn: 'Al-Bayyinah', nameAr: '\u0627\u0644\u0628\u064a\u0646\u0629', verses: 8, revelationType: 'Medinan'),
      SurahInfo(id: 99, nameEn: 'Az-Zalzalah', nameAr: '\u0627\u0644\u0632\u0644\u0632\u0644\u0629', verses: 8, revelationType: 'Medinan'),
      SurahInfo(id: 100, nameEn: 'Al-Adiyat', nameAr: '\u0627\u0644\u0639\u0627\u062f\u064a\u0627\u062a', verses: 11, revelationType: 'Meccan'),
      SurahInfo(id: 101, nameEn: 'Al-Qari\'ah', nameAr: '\u0627\u0644\u0642\u0627\u0631\u0639\u0629', verses: 11, revelationType: 'Meccan'),
      SurahInfo(id: 102, nameEn: 'At-Takathur', nameAr: '\u0627\u0644\u062a\u0643\u0627\u062b\u0631', verses: 8, revelationType: 'Meccan'),
      SurahInfo(id: 103, nameEn: 'Al-Asr', nameAr: '\u0627\u0644\u0639\u0635\u0631', verses: 3, revelationType: 'Meccan'),
      SurahInfo(id: 104, nameEn: 'Al-Humazah', nameAr: '\u0627\u0644\u0647\u0645\u0632\u0629', verses: 9, revelationType: 'Meccan'),
      SurahInfo(id: 105, nameEn: 'Al-Fil', nameAr: '\u0627\u0644\u0641\u064a\u0644', verses: 5, revelationType: 'Meccan'),
      SurahInfo(id: 106, nameEn: 'Quraysh', nameAr: '\u0642\u0631\u064a\u0634', verses: 4, revelationType: 'Meccan'),
      SurahInfo(id: 107, nameEn: 'Al-Ma\'un', nameAr: '\u0627\u0644\u0645\u0627\u0639\u0648\u0646', verses: 7, revelationType: 'Meccan'),
      SurahInfo(id: 108, nameEn: 'Al-Kawthar', nameAr: '\u0627\u0644\u0643\u0648\u062b\u0631', verses: 3, revelationType: 'Meccan'),
      SurahInfo(id: 109, nameEn: 'Al-Kafirun', nameAr: '\u0627\u0644\u0643\u0627\u0641\u0631\u0648\u0646', verses: 6, revelationType: 'Meccan'),
      SurahInfo(id: 110, nameEn: 'An-Nasr', nameAr: '\u0627\u0644\u0646\u0635\u0631', verses: 3, revelationType: 'Medinan'),
      SurahInfo(id: 111, nameEn: 'Al-Masad', nameAr: '\u0627\u0644\u0645\u0633\u062f', verses: 5, revelationType: 'Meccan'),
      SurahInfo(id: 112, nameEn: 'Al-Ikhlas', nameAr: '\u0627\u0644\u0625\u062e\u0644\u0627\u0635', verses: 4, revelationType: 'Meccan'),
      SurahInfo(id: 113, nameEn: 'Al-Falaq', nameAr: '\u0627\u0644\u0641\u0644\u0642', verses: 5, revelationType: 'Meccan'),
      SurahInfo(id: 114, nameEn: 'An-Nas', nameAr: '\u0627\u0644\u0646\u0627\u0633', verses: 6, revelationType: 'Meccan'),
    ];
  }

  static List<AyahInfo> _fallbackAyahs(int surahNumber) {
    return [];
  }
}
