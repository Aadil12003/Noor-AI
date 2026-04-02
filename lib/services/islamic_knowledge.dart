class IslamicKnowledge {
  static List<String> getKnowledgeCategories() => [
    'tawheed', 'prayer', 'fasting', 'zakat', 'hajj',
    'quran', 'hadith', 'marriage', 'divorce', 'inheritance',
    'food', 'charity', 'repentance', 'patience', 'gratitude',
  ];

  static IslamicResponse? getResponse(String query) {
    final q = query.toLowerCase();

    if (q.contains('fatiha') || q.contains('al-fatiha') || q.contains('surah al-fatihah')) {
      return IslamicResponse(
        title: 'Surah Al-Fatiha (The Opening)',
        summary: 'Surah Al-Fatiha is the opening chapter of the Quran, consisting of 7 verses. It is known by many names including "Umm al-Kitab" (Mother of the Book), "As-Sab\' al-Mathani" (The Seven Oft-Repeated), and "Ash-Shifa" (The Cure).',
        quranRefs: [
          QuranRef(surah: 15, ayah: 87, text: 'We have certainly given you seven of the often-repeated verses and the great Quran.'),
          QuranRef(surah: 1, ayah: 1, text: 'In the name of Allah, the Most Gracious, the Most Merciful.'),
          QuranRef(surah: 39, ayah: 23, text: 'Allah has sent down the best statement: a consistent Book wherein the two are intertwined (repetition of meaning for different purposes).'),
        ],
        hadithRefs: [
          HadithRef(source: 'Sahih al-Bukhari 4474', text: 'The Prophet (peace be upon him) said: "By Him in Whose Hand my soul is, nothing like it has been revealed in the Torah, the Gospel, the Psalms, or even the Quran itself. It is the Seven Oft-Repeated verses."'),
          HadithRef(source: 'Sahih Muslim 395', text: 'The Prophet (peace be upon him) said: "The prayer of one who does not recite the Opening of the Book (Al-Fatiha) is invalid."'),
          HadithRef(source: 'Sunan At-Tirmidhi 2874', text: 'The Messenger of Allah said that Allah the Exalted said: "I have divided the prayer between Myself and My servant into two halves. When the servant says: Alhamdulillahi Rabbil-Alamin, Allah says: My servant has praised Me."'),
        ],
        scholarlyNotes: 'All four madhhabs (Hanafi, Maliki, Shafi\'i, Hanbali) agree on the obligation of reciting Al-Fatiha in every rak\'ah of prayer. The Hanafis consider it obligatory (wajib) based on the Quranic verse "When the Quran is recited, listen to it and be silent." The Shafi\'is and Hanbalis consider it a pillar (rukn) without which prayer is invalid. The Malikis distinguish between the imam and follower in audible prayers.',
      );
    }

    if (q.contains('tawheed') || q.contains('tawhid') || q.contains('oneness of god') || q.contains('oneness of allah')) {
      return IslamicResponse(
        title: 'Tawheed - The Oneness of Allah',
        summary: 'Tawheed is the fundamental pillar of Islamic faith, affirming the absolute Oneness of Allah. It is the central message of all prophets and the reason for human creation.',
        quranRefs: [
          QuranRef(surah: 112, ayah: 1, text: 'Say, He is Allah, the One. Allah, the Eternal Refuge. He neither begets nor was He begotten. Nor is there to Him any equivalent.'),
          QuranRef(surah: 2, ayah: 163, text: 'And your god is one God. There is no deity except Him, the Most Gracious, the Most Merciful.'),
          QuranRef(surah: 51, ayah: 56, text: 'And I did not create the jinn and mankind except to worship Me.'),
          QuranRef(surah: 3, ayah: 18, text: 'Allah witnesses that there is no deity except Him, and so do the angels and those of knowledge, (Who is) maintaining creation in justice.'),
        ],
        hadithRefs: [
          HadithRef(source: 'Sahih al-Bukhari 7372', text: 'The Prophet (peace be upon him) said to Mu\'adh ibn Jabal: "Let the first thing to which you call them be the worship of Allah alone (Tawheed). If they acknowledge that, then inform them that Allah has obligated five prayers upon them."'),
          HadithRef(source: 'Sahih al-Bukhari 2856', text: 'The Prophet (peace be upon him) said: "Whoever meets Allah without associating anything with Him will enter Paradise, and whoever meets Him associating anything with Him will enter the Fire."'),
        ],
        scholarlyNotes: 'Scholars universally categorize Tawheed into three aspects: (1) Tawheed al-Rububiyyah (Oneness of Lordship) - affirming Allah alone is the Creator, Provider, and Sustainer; (2) Tawheed al-Uluhiyyah (Oneness of Worship) - directing all acts of worship to Allah alone; (3) Tawheed al-Asma wa-Sifat (Oneness of Names & Attributes) - affirming what Allah affirmed for Himself. All four madhhabs agree on all three, though they differ in methodology for understanding divine attributes. The Athari/Hanbali school (Ibn Taymiyyah, Ibn al-Qayyim) takes the most literal approach. The Ash\'ari and Maturidi schools (followed by most Hanafis and Shafi\'is) employ metaphorical interpretation (ta\'wil) for some attributes. The Mu\'tazili school rejected all anthropomorphic attributes entirely. The Salafi movement follows the early Hanbali understanding.',
      );
    }

    if (q.contains('pillar') || q.contains('arkān') || q.contains('arkan') || q.contains('pillars of islam')) {
      return IslamicResponse(
        title: 'The Five Pillars of Islam',
        summary: 'The Five Pillars are the foundational acts of worship that form the framework of a Muslim\'s life. These were established through the Quran and the Sunnah of the Prophet Muhammad (peace be upon him).',
        quranRefs: [
          QuranRef(surah: 2, ayah: 183, text: 'O you who believe! Fasting has been prescribed upon you as it was prescribed upon those before you, that you may attain taqwa (God-consciousness).'),
          QuranRef(surah: 2, ayah: 43, text: 'And establish prayer and give zakah, and bow with those who bow.'),
          QuranRef(surah: 3, ayah: 97, text: 'In it (the Ka\'bah) are clear signs, the station of Abraham. Whoever enters it (Makkah) shall be secure. And Hajj to the House is a duty owed to Allah by all who are able to.'),
        ],
        hadithRefs: [
          HadithRef(source: 'Sahih al-Bukhari 8', text: 'The Prophet (peace be upon him) said: "Islam is built upon five: the testimony that there is no god but Allah and that Muhammad is the Messenger of Allah; establishing the prayer; paying zakah; pilgrimage to the House; and fasting Ramadan."'),
          HadithRef(source: 'Sahih Muslim 16', text: 'The Prophet (peace be upon him) was asked: "Which deed is most beloved to Allah?" He said: "Prayer at its proper time." He was asked: "Then what?" He said: "Kindness to parents." He was asked: "Then what?" He said: "Jihad in the way of Allah."'),
        ],
        scholarlyNotes: 'All four madhhabs agree on the five pillars, but differ on details:\n\n• **Shahada**: All agree it is a prerequisite for entering Islam, not a pillar per se.\n\n• **Salah**: Hanafis consider the obligation to be performing it in general (wajib), while Malikis, Shafi\'is, and Hanbalis consider specific prayer timings obligatory based on Quranic evidence. All agree on the five daily prayers.\n\n• **Zakat**: Hanafis set the minimum at 2.5% on gold/silver. Malikis have unique rules about zakat on trade goods. Shafi\'is require intention (niyyah) as a pillar of zakat. Hanbalis are most strict about immediate payment.\n\n• **Fasting**: Differences exist in what invalidates fasting. Hanafis only require qada (make-up) for most violations. Shafi\'is and Hanbalis require kaffarah (expiation) for intentional eating during Ramadan.\n\n• **Hajj**: Scholars differ on whether it is obligatory once or every year. The consensus is once in a lifetime for those who are able.',
      );
    }

    if (q.contains('wudu') || q.contains('ablution') || q.contains('wudhu')) {
      return IslamicResponse(
        title: 'Wudu - The Islamic Ablution',
        summary: 'Wudu is the ritual washing of certain body parts before prayer and other acts of worship. It is a physical and spiritual purification that prepares a Muslim to stand before Allah in prayer.',
        quranRefs: [
          QuranRef(surah: 5, ayah: 6, text: 'O you who believe! When you rise for prayer, wash your faces and your forearms to the elbows, and wipe your heads, and wash your feet to the ankles. And if you are in a state of major impurity (janabah), then purify yourselves fully.'),
          QuranRef(surah: 5, ayah: 6, text: 'Allah does not intend to make difficulty for you, but He intends to purify you and complete His favor upon you that you may be grateful.'),
        ],
        hadithRefs: [
          HadithRef(source: 'Sahih al-Bukhari 135', text: 'The Prophet (peace be upon him) said: "The prayer of one who breaks his wudu will not be accepted until he performs wudu again."'),
          HadithRef(source: 'Sahih Muslim 233', text: 'The Prophet (peace be upon him) said: "When a Muslim or a believer washes his face during wudu, every sin he looked at with his eyes will leave with the water (or the last drop of water). When he washes his hands, every sin he committed with his hands will leave with the water. When he washes his feet, every sin he walked towards will leave with the water, until he emerges cleansed of sin."'),
          HadithRef(source: 'Sunan Ibn Majah 423', text: 'The Prophet (peace be upon him) said: "Whoever performs wudu and does it well, his sins will emerge from his body, even from under his nails."'),
        ],
        scholarlyNotes: 'The four madhhabs differ on several aspects of wudu:\n\n• **Intention (Niyyah)**: Shafi\'is, Hanbalis, and Malikis consider intention for wudu to be obligatory (fard/wajib). Hanafis consider it recommended (sunnah) but not obligatory.\n\n• **Washing feet**: The Quranic wording "wash" (غسل) vs "wipe" (مسح) for feet has led to discussion. All four madhhabs agree feet must be washed, but differ on whether wiping suffices for those wearing khuffs (leather socks).\n\n• **Order (Tartib)**: Hambalis and Shafi\'is consider the sequential order of washing body parts to be obligatory. Hanafis and Malikis consider it recommended.\n\n• **Continuity (Muwalat)**: Hanbalis require continuity (not allowing parts to dry between washings). Malikis and Shafi\'is consider it sunnah. Hanafis do not emphasize it.\n\n• **Touching opposite gender**: Shafi\'is consider wudu broken by skin-to-skin contact with opposite gender. The other three madhhabs do not consider this to break wudu unless it leads to desire.',
      );
    }

    if (q.contains('fasting') || q.contains('ramadan') || q.contains('ramazan') || q.contains('sawm')) {
      return IslamicResponse(
        title: 'Fasting (Sawm) in Islam',
        summary: 'Fasting during the month of Ramadan is the fourth pillar of Islam. It involves abstaining from food, drink, and intimate relations from dawn to sunset with the intention of worshiping Allah.',
        quranRefs: [
          QuranRef(surah: 2, ayah: 183, text: 'O you who believe! Fasting has been prescribed upon you as it was prescribed upon those before you, that you may attain taqwa.'),
          QuranRef(surah: 2, ayah: 185, text: 'The month of Ramadan in which was revealed the Quran as guidance for mankind and clear proofs of guidance and criterion.'),
          QuranRef(surah: 2, ayah: 187, text: 'And eat and drink until the white thread of dawn becomes distinct to you from the black thread. Then complete the fast until the night.'),
          QuranRef(surah: 97, ayah: 1, text: 'Indeed, We sent the Quran down during the Night of Decree (Laylat al-Qadr).'),
        ],
        hadithRefs: [
          HadithRef(source: 'Sahih al-Bukhari 1901', text: 'The Prophet (peace be upon him) said: "Whoever fasts Ramadan out of faith and seeking reward, his previous sins will be forgiven."'),
          HadithRef(source: 'Sahih al-Bukhari 1904', text: 'The Prophet (peace be upon him) said: "Whoever does not give up falsehood in speech and action, Allah is not in need of his leaving food and drink."'),
          HadithRef(source: 'Sahih Muslim 1151', text: 'The Prophet (peace be upon him) said: "When Ramadan begins, the gates of Paradise are opened, the gates of Hell are closed, and the devils are chained."'),
          HadithRef(source: 'Sunan Abu Dawud 2382', text: 'The Prophet (peace be upon him) said: "Whoever eats or drinks forgetfully while fasting, let him complete his fast, for it is Allah who fed him and gave him drink."'),
        ],
        scholarlyNotes: 'The four madhhabs have notable differences on fasting:\n\n• **Pre-dawn meal cutoff**: Shafi\'is and Hanbalis say eating must stop at the *adhān* of dawn (second Fajr). Hanafis advise stopping slightly before as a precaution. Malikis follow the appearance of dawn.\n\n• **Unintentional eating**: Hanafis, Malikis, and Shafi\'is agree intentional eating breaks the fast and requires make-up. Only Shafi\'is and Hanbalis require kaffarah (expiation) if eating was intentional; Hanafis only require qada (make-up).\n\n• **Medical injections**: Hanafis consider injections to break fasting. Shafi\'is do not. The contemporary scholarly opinion varies further based on the type of injection (nutritional vs medication).\n\n• **Bleeding**: Hanafis consider cupping (hijama) to break fasting. Shafi\'is and Malikis do not.\n\n• **Swimming/bathing**: Hanafis discourage full body immersion. Shafi\'is and Hanbalis permit it unless water is swallowed intentionally.\n\n• **Women\'s fasting**: All agree menstruating women must not fast but must make up the days. The difference is whether they must also pay fidyah (compensation) - only some Hanbalis require this in certain cases.',
      );
    }

    if (q.contains('zakat') || q.contains('charity') || q.contains('sadaqah') || q.contains('obligatory charity')) {
      return IslamicResponse(
        title: 'Zakat - Obligatory Charity',
        summary: 'Zakat is the third pillar of Islam, requiring Muslims who meet the wealth threshold (nisab) to give a fixed portion (usually 2.5%) of their surplus wealth to designated categories of recipients.',
        quranRefs: [
          QuranRef(surah: 9, ayah: 60, text: 'Zakat is for the poor, the needy, those employed to administer it, those whose hearts are to be reconciled, to free captives and debtors, in the way of Allah, and for the wayfarer - an obligation from Allah. And Allah is Knowing, Wise.'),
          QuranRef(surah: 2, ayah: 277, text: 'Indeed, those who believe, do righteous deeds, establish prayer, and give zakah will have their reward with their Lord. And there will be no fear concerning them, nor will they grieve.'),
          QuranRef(surah: 5, ayah: 103, text: 'Take from their wealth a charity by which you purify them and cause them increase.'),
        ],
        hadithRefs: [
          HadithRef(source: 'Sahih al-Bukhari 1495', text: 'The Prophet (peace be upon him) said: "There is no zakat on wealth until a year has passed over it."'),
          HadithRef(source: 'Sahih Muslim 979', text: 'The Prophet (peace be upon him) said to his companion: "Inform them that Allah has made zakat obligatory upon them. It is collected from the rich and given to the poor."'),
          HadithRef(source: 'Sunan Abu Dawud 1556', text: 'The Prophet (peace be upon him) said: "Whoever is made wealthy by Allah and does not pay zakat on his wealth, on the Day of Resurrection his wealth will be like a bald-headed poisonous snake with two black spots over its eyes."'),
        ],
        scholarlyNotes: 'The schools differ on several zakat matters:\n\n• **Rate on gold & silver**: All four agree on 2.5% on gold and silver that meets the nisab. The nisab for gold is 85 grams; for silver, 595 grams.\n\n• **Trade goods**: Malikis have unique rules about zakat on trade goods (valued at market price). Shafi\'is and Hanbalis are more inclusive of trade goods. Hanafis consider trade goods at 2.5% of market value.\n\n• **Zakat on salary**: Most classical scholars did not address zakat on monthly salary. Contemporary scholars following Shafi\'i and Hanafi methodology generally apply the nisab and one-year condition. The Hanafi school is more lenient about calculating on net income after expenses.\n\n• **Agricultural produce**: Malikis, Shafi\'is, and Hanbalis follow the Quranic rate of 10% on naturally-irrigated crops and 5% on irrigated crops.\n\n• **Livestock**: All four madhhabs have detailed tables for zakat on camels, cattle, sheep, and goats with specific nisab thresholds.',
      );
    }

    if (q.contains('hadith') || (q.contains('what') && q.contains('prophet say'))) {
      return IslamicResponse(
        title: 'Understanding Hadith Sciences',
        summary: 'Hadith are the sayings, actions, and tacit approvals of the Prophet Muhammad (peace be upon him). They are the second source of Islamic legislation after the Quran.',
        quranRefs: [
          QuranRef(surah: 4, ayah: 59, text: 'O you who believe! Obey Allah and obey the Messenger and those in authority among you. And if you disagree over anything, refer it to Allah and the Messenger.'),
          QuranRef(surah: 33, ayah: 21, text: 'There has certainly been for you in the Messenger of Allah an excellent pattern for anyone whose hope is in Allah and the Last Day and who remembers Allah often.'),
          QuranRef(surah: 59, ayah: 7, text: 'And whatever the Messenger has given you - take it; and what he has forbidden you - refrain from it.'),
        ],
        hadithRefs: [
          HadithRef(source: 'Sahih al-Bukhari 2697', text: 'The Prophet (peace be upon him) said: "I have left among you two matters. You will never go astray as long as you hold to them: the Book of Allah and my Sunnah."'),
          HadithRef(source: 'Jami\' At-Tirmidhi 2676', text: 'The Prophet (peace be upon him) said: "Be on your guard against lying about me, for whoever lies about me deliberately, let him take his place in Hellfire."'),
        ],
        scholarlyNotes: 'The classification of hadith and their authority is a major area of scholarly activity:\n\n• **Sahih (Authentic)**: Continuous chain of reliable narrators, no hidden defects. All four madhhabs accept sahih hadith as definitive proof.\n\n• **Hasan (Good)**: Slightly less rigorous chain than sahih but acceptable. All schools accept hasan hadith.\n\n• **Da\'eef (Weak)**: Deficiencies in the chain. Hanafis are most liberal about using weak hadith for virtuous deeds (fada\'il). Malikis accept weak hadith if supported by Madinan practice. Shafi\'is and Hanbalis are most strict.\n\n**The Six Major Hadith Collections**: Sahih al-Bukhari, Sahih Muslim, Sunan Abu Dawud, Jami\' at-Tirmidhi, Sunan an-Nasa\'i, and Sunan Ibn Majah. The first two (Bukhari and Muslim) are considered the most authentic.\n\n**School differences in hadith acceptance**: Malikis give highest priority to the practice of the people of Madinah. Hanafis apply stringent criteria on ahad (single-chain) hadith when they contradict established principles. Shafi\'is apply the most universally accepted methodology. Hanbalis are most accepting of diverse hadith, even weak ones, particularly for virtuous deeds.',
      );
    }

    if (q.contains('marriage') || q.contains('nikah') || q.contains('nikkah')) {
      return IslamicResponse(
        title: 'Marriage (Nikah) in Islam',
        summary: 'Marriage in Islam is a sacred contract (aqd) between a man and a woman. It is considered half of the faith and is the foundation of family life.',
        quranRefs: [
          QuranRef(surah: 30, ayah: 21, text: 'And among His signs is that He created for you from yourselves mates that you may find tranquility in them; and He placed between you affection and mercy. Indeed in that are signs for a people who give thought.'),
          QuranRef(surah: 4, ayah: 3, text: 'And if you fear that you will not deal justly with the orphan girls, then marry those that please you of women - two, three, or four. But if you fear that you will not be just, then marry only one.'),
          QuranRef(surah: 4, ayah: 21, text: 'And how could you take it while you have gone in unto each other and they have taken from you a solemn covenant?'),
          QuranRef(surah: 25, ayah: 74, text: 'And those who say, "Our Lord, grant us from among our wives and offspring comfort to our eyes and make us an example for the righteous."'),
        ],
        hadithRefs: [
          HadithRef(source: 'Sahih al-Bukhari 5066', text: 'The Prophet (peace be upon him) said: "Women are married for four things: wealth, family status, beauty, and religion. So marry the one who is religious, may your hands be rubbed with dust (may you prosper)."')
        ],
        scholarlyNotes: 'The four madhhabs have detailed differences on marriage:\n\n• **Wali (Guardian)**: Shafi\'is and Hanbalis consider a guardian essential for the validity of marriage. Hanafis allow a mature woman to contract her own marriage without a guardian. Malikis require a guardian for virgins but allow married women (previously) more autonomy.\n\n• **Mehr (Dowry)**: All agree it is obligatory. Shafi\'is require it as a condition for validity. Hanafis require it but allow a marriage to proceed without specifying it. Malikis and Hanbalis consider it a right regardless of whether mentioned.\n\n• **Consent**: All schools require the bride\'s consent. Hanafis allow her to give consent directly. Other schools typically require the wali\'s participation.\n\n• **Witnesses**: Hanafis require two male witnesses or one male and two females. Shafi\'is require two male witnesses. Malikis require two male witnesses plus the wali. Hanbalis require two male witnesses.\n\n• **Polygyny**: All schools permit up to four wives with the condition of justice between them, based on Quran 4:3.',
      );
    }

    if ((q.contains('patience') || q.contains('sabr') || q.contains('sabr in islam') || q.contains('islamic patience'))) {
      return IslamicResponse(
        title: 'Sabr (Patience) in Islam',
        summary: 'Sabr is one of the most emphasized virtues in the Quran and Sunnah. It is often mentioned alongside taqwa (God-consciousness) and is considered half of the faith. Sabr is not passive endurance but active perseverance while maintaining trust in Allah.',
        quranRefs: [
          QuranRef(surah: 2, ayah: 155, text: 'And We will surely test you with something of fear and hunger and a loss of wealth and lives and fruits, but give good tidings to the patient.'),
          QuranRef(surah: 39, ayah: 10, text: 'Indeed, the patient will be given their reward without account.'),
          QuranRef(surah: 3, ayah: 200, text: 'O you who believe! Persevere and endure and remain stationed and fear Allah that you may be successful.'),
          QuranRef(surah: 2, ayah: 153, text: 'O you who believe! Seek help through patience and prayer. Indeed, Allah is with the patient.'),
          QuranRef(surah: 8, ayah: 46, text: 'And be patient. Indeed, Allah is with the patient.'),
          QuranRef(surah: 11, ayah: 11, text: 'Except for those who are patient and do righteous deeds; those will have forgiveness and great reward.'),
        ],
        hadithRefs: [
          HadithRef(source: 'Sahih Muslim 223', text: 'The Prophet (peace be upon him) said: "And no one is given a gift better and more comprehensive than patience."'),
          HadithRef(source: 'Sahih al-Bukhari 1241', text: 'The Prophet (peace be upon him) said: "How wonderful is the affair of the believer, for his affairs are all good. If something good happens to him, he is grateful and that is good for him. If something bad happens to him, he bears it with patience and that is good for him."'),
          HadithRef(source: 'Sahih al-Bukhari 5645', text: 'The Prophet (peace be upon him) said: "The greatest reward comes with the greatest trial. When Allah loves a servant, He tests them. Whoever is satisfied with that earns Allah\'s pleasure, and whoever is displeased earns Allah\'s displeasure."'),
        ],
        scholarlyNotes: 'Scholars categorize patience into three types based on their purpose:\n\n1. **Sabr fi al-Ta\'ah (Patience in obedience)**: Maintaining worship despite difficulty. This is the highest level according to Ibn al-Qayyim.\n\n2. **Sabr an al-Ma\'siyah (Patience from disobedience)**: Restraining oneself from sins and desires.\n\n3. **Sabr an al-Musibah (Patience in calamity)**: Enduring hardship without complaint to Allah.\n\n**Madhhab perspectives**: All schools agree that patience is obligatory. However, they differ on what constitutes "complaint" - Hanafis consider discussing one\'s hardship with others to seek help as permissible (not contradictory to sabr). Shafi\'is allow complaining to Allah alone as a form of du\'a, but not to people as a display of discontent. Imam al-Ghazali (Shafi\'i) emphasized that the inner state of the heart matters more than outward expressions of pain.',
      );
    }

    if (q.contains('pray') && q.contains('time') || q.contains('salah') || q.contains('namaaz') || q.contains('namaz')) {
      return IslamicResponse(
        title: 'Prayer (Salah) in Islam',
        summary: 'Prayer is the second pillar of Islam and the most important act of worship after the declaration of faith. It was prescribed directly to the Prophet Muhammad (peace be upon him) during the Night Journey (Isra and Mi\'raj).',
        quranRefs: [
          QuranRef(surah: 2, ayah: 43, text: 'And establish prayer and give zakah and bow with those who bow.'),
          QuranRef(surah: 17, ayah: 78, text: 'Establish prayer at the decline of the sun until the darkness of the night and the Quran of dawn. Indeed, the recitation of dawn is ever witnessed.'),
          QuranRef(surah: 4, ayah: 103, text: 'Indeed, prayer has been decreed upon the believers at specified times.'),
          QuranRef(surah: 2, ayah: 238, text: 'Maintain with care the prayers and the middle prayer and stand before Allah, devoutly obedient.'),
          QuranRef(surah: 29, ayah: 45, text: 'Indeed, prayer prohibits immorality and wrongdoing, and the remembrance of Allah is greater.'),
          QuranRef(surah: 1, ayah: 5, text: 'It is You we worship and You we ask for help.'),
        ],
        hadithRefs: [
          HadithRef(source: 'Sahih al-Bukhari 506', text: 'The Prophet (peace be upon him) asked: "If there was a river at the door of anyone of you and he took a bath in it five times a day, would he notice any dirt on him?" They said, "Not a trace of dirt would be left." The Prophet said, "That is the example of the five prayers with which Allah blots out evil deeds."'),
          HadithRef(source: 'Sahih Muslim 82', text: 'The Prophet (peace be upon him) said: "The covenant between us and them is prayer; whoever abandons it has committed disbelief (kufr)."'),
          HadithRef(source: 'Sunan Abu Dawud 425', text: 'The Prophet (peace be upon him) said: "The first matter that the servant will be brought to account for on the Day of Resurrection is the prayer. If it is sound, then the rest of his deeds will be sound."'),
        ],
        scholarlyNotes: 'The four madhhabs have detailed differences on prayer:\n\n• **Number of rak\'ahs**: All agree on 2 for Fajr, 4 for Dhuhr, 4 for Asr, 3 for Maghrib, and 4 for Isha. The difference is in Taraweeh (8 vs 20) - Hanafis and Hanbalis prefer 20, Shafi\'is and Malikis generally 20.\n\n• **Raising hands (Raf\' al-yadayn)**: Shafi\'is and Hanbalis raise hands at every bowing and standing. Hanafis only raise at the beginning. Malikis do not consider it obligatory.\n\n• **Recitation behind Imam**: Shafi\'is recite Al-Fatiha behind the imam in every prayer. Hanafis do not recite behind the imam in audible prayers. Malikis do not recite behind the imam in any prayer. Hanbalis do not recite in audible prayers.\n\n• **Hands position**: Shafi\'is and Hanbalis place right hand over left below the chest or above the navel. Hanafis place below the navel. Malikis leave hands at sides (sadl - not folding).\n\n• **Qunut in Fajr**: Shafi\'is recite qunut in Fajr every day. Hanafis only in Witr prayer. Malikis do not regularly recite qunut in Fajr. Hanbalis only during calamities.',
      );
    }

    if (q.contains('qibla') || q.contains('direction of prayer') || q.contains('kaaba direction')) {
      return IslamicResponse(
        title: 'The Qibla - Direction of Prayer',
        summary: 'The Qibla is the direction of the Ka\'bah in Makkah toward which Muslims face during prayer. It was changed from Jerusalem to Makkah in the second year after the Hijra.',
        quranRefs: [
          QuranRef(surah: 2, ayah: 144, text: 'We have certainly seen the turning of your face toward heaven, and We will surely turn you to a Qibla with which you will be pleased. So turn your face toward al-Masjid al-Haram.'),
          QuranRef(surah: 2, ayah: 149, text: 'So from wherever you go out, turn your face toward al-Masjid al-Haram. And indeed, it is the truth from your Lord.'),
          QuranRef(surah: 2, ayah: 115, text: 'And to Allah belongs the east and the west. So wherever you turn, there is the Face of Allah. Indeed, Allah is all-Encompassing, Knowing.'),
        ],
        hadithRefs: [
          HadithRef(source: 'Sahih al-Bukhari 399', text: 'The Prophet (peace be upon him) said: "Between the east and the west lies the direction of the Qibla."'),
        ],
        scholarlyNotes: 'Determining the Qibla direction:\n\n• **Classical methods**: Muslims used the sun\'s position (it passes directly over the Ka\'bah twice a year), compasses (with declination correction), and astronomical calculations.\n\n• **Modern approaches**: GPS-based apps, compass apps with Qibla calculation using your latitude/longitude and Makkah\'s coordinates.\n\n• **Madhhab differences**: All four schools agree on the obligation. Hanafis say one should face the general direction as precisely as possible. Shafi\'is require precise facing when possible, general facing when not. Malikis are more lenient for those unsure. Hanbalis are most strict about precision.\n\n• **The two days when the sun passes directly over the Ka\'bah**: Once around May 27-28 and once around July 15-16 at approximately 12:18 PM Makkah time. On these days, shadows worldwide point away from the Qibla direction.',
      );
    }

    if (q.contains('repent') || q.contains('taubah') || q.contains('tawbah') || q.contains('seek forgiveness') || q.contains('istighfar')) {
      return IslamicResponse(
        title: 'Repentance (Tawbah) in Islam',
        summary: 'Tawbah (repentance) is one of the most beloved acts of worship to Allah. Islam teaches that every human sins, and the best of sinners are those who repent most frequently.\n\nAllah\'s mercy encompasses all sins except shirk (associating partners with Him) if one dies without repenting from it.',
        quranRefs: [
          QuranRef(surah: 39, ayah: 53, text: 'Say, O My servants who have transgressed against themselves: do not despair of the mercy of Allah. Indeed, Allah forgives all sins. Indeed, it is He who is the Forgiving, the Merciful.'),
          QuranRef(surah: 4, ayah: 110, text: 'And whoever does evil or wrongs himself but then seeks forgiveness of Allah will find Allah Forgiving, Merciful.'),
          QuranRef(surah: 3, ayah: 135, text: 'And those who, when they commit an immorality or wrong themselves, remember Allah and seek forgiveness for their sins - and who can forgive sins except Allah? And they do not persist in what they have done while they know.'),
          QuranRef(surah: 66, ayah: 8, text: 'O you who believe! Repent to Allah with sincere repentance. Perhaps your Lord will remove from you your misdeeds and admit you into Gardens beneath which rivers flow.'),
          QuranRef(surah: 11, ayah: 90, text: 'And seek forgiveness of your Lord and repent to Him. Indeed, my Lord is Merciful and Affectionate.'),
          QuranRef(surah: 67, ayah: 12, text: 'Indeed, Allah loves those who are constantly repentant and loves those who purify themselves.'),
        ],
        hadithRefs: [
          HadithRef(source: 'Sahih al-Bukhari 7507', text: 'The Prophet (peace be upon him) said: "Every son of Adam commits sin, and the best of sinners are those who repent."'),
          HadithRef(source: 'Sahih Muslim 2758', text: 'The Prophet (peace be upon him) said: "Allah, the Exalted, stretches out His hand (in mercy) during the night so that those who committed evil during the day may repent, and He stretches out His hand during the day so that those who committed evil during the night may repent, until the sun rises from the west."'),
          HadithRef(source: 'Sahih al-Bukhari 7509', text: 'The Prophet (peace be upon him) said: "By Him in Whose Hand my soul is, if you did not sin, Allah would replace you with people who would sin and they would seek forgiveness from Allah and He would forgive them."'),
        ],
        scholarlyNotes: 'The conditions of repentance agreed upon by all four madhhabs:\n\n1. **Immediately cease the sin**\n2. **Feel genuine remorse** (regret)\n3. **Firm resolve not to return** to the sin\n4. **If the sin violated another\'s rights**: restore those rights or seek their forgiveness\n\nScholars have also discussed whether additional acts like fasting, charity, and increased prayer are required as expiation. The Hanafi school considers it recommended but not obligatory. The Shafi\'i school sees them as signs of sincerity. Imam al-Ghazali emphasized that true repentance requires understanding the gravity of the sin and developing a positive aversion to it. Ibn al-Qayyim described repentance as "a ladder" that the servant climbs back up to Allah\'s mercy.',
      );
    }

    if (q.contains('gratitude') || q.contains('shukr') || q.contains('thank')) {
      return IslamicResponse(
        title: 'Gratitude (Shukr) in Islam',
        summary: 'Gratitude (Shukr) is one of the foundational attitudes of a believer toward Allah. The Quran connects gratitude directly to Allah\'s promise of increase in blessings.',
        quranRefs: [
          QuranRef(surah: 14, ayah: 7, text: 'If you are grateful, I will surely increase you in favor; but if you deny, indeed, My punishment is severe.'),
          QuranRef(surah: 14, ayah: 34, text: 'And He gave you from all you asked of Him. And if you should count the favors of Allah, you could not enumerate them.'),
          QuranRef(surah: 55, ayah: 13, text: 'So which of the favors of your Lord would you deny?'),
        ],
        hadithRefs: [
          HadithRef(source: 'Sunan Abi Dawud 1523', text: 'The Prophet (peace be upon him) said: "Whoever does not thank people has not thanked Allah."'),
          HadithRef(source: 'Sunan at-Tirmidhi 2306', text: 'The Prophet (peace be upon him) said: "Look at those who are below you, not at those who are above you, for that is more likely that you will not belittle the favors of Allah upon you."'),
        ],
        scholarlyNotes: 'Ibn Al-Qayyim described gratitude as having three levels: (1) gratitude of the heart (recognizing the blessing as from Allah), (2) gratitude of the tongue (expressing thanks through dhikr), and (3) gratitude of the limbs (using the blessing in obedience to the One who gave it). All four madhhabs agree that gratitude is obligatory and that it increases blessings. The Maliki school particularly emphasizes gratitude as a form of worship connected to the heart\'s state (hāl).',
      );
    }

    if (q.contains('divorce') || q.contains('talaq')) {
      return IslamicResponse(
        title: 'Divorce (Talaq) in Islam',
        summary: 'Divorce is described by the Prophet (peace be upon him) as "the most hated of lawful things." It is permissible but strongly discouraged. Islam provides a structured process aimed at reconciliation.',
        quranRefs: [
          QuranRef(surah: 2, ayah: 226, text: 'For those who swear from their wives, there is a waiting period of four months. But if they return, then indeed, Allah is Forgiving and Merciful.'),
          QuranRef(surah: 65, ayah: 2, text: 'And when they have fulfilled their term, then retain them according to acceptable terms or separate them with good terms.'),
          QuranRef(surah: 4, ayah: 35, text: 'And if you fear dissension between the two, send an arbitrator from his people and an arbitrator from her people.'),
        ],
        hadithRefs: [
          HadithRef(source: 'Sunan Abu Dawud 2178', text: 'The Prophet (peace be upon him) said: "The most hated of lawful things with Allah is divorce."'),
        ],
        scholarlyNotes: 'The four schools differ on:\n\n• **Triple talaq in one sitting**: Hanafis consider it three divorces. Shafi\'is count it as one. This is the most controversial issue.\n\n• **Revocable divorce**: All agree on two revocable divorces during \'iddah. The third is irrevocable.\n\n• **Women\'s right to initiate (Khul\')**: Hanafis give women significant autonomy. Shafi\'is require the husband\'s consent. Malikis allow judicial intervention for women facing severe harm.',
      );
    }

    if (q.contains('inheritance') || q.contains('mirath') || q.contains('wirasah')) {
      return IslamicResponse(
        title: 'Inheritance (Mirath) in Islam',
        summary: 'Islamic inheritance law is one of the most elaborate and mathematically precise areas of Islamic jurisprudence. Allah distributed inheritance shares in detail in the Quran.',
        quranRefs: [
          QuranRef(surah: 4, ayah: 11, text: 'Allah instructs you concerning your children: for the male, the equivalent of the portion of two females.'),
          QuranRef(surah: 4, ayah: 7, text: 'For men is a share of what the parents and close relatives leave, and for women is a share of what they leave, whether it be little or much - a prescribed share.'),
        ],
        hadithRefs: [
          HadithRef(source: 'Sahih al-Bukhari 6732', text: 'The Prophet (peace be upon him) said: "Give the prescribed shares to those who are entitled to them, and what remains should go to the nearest male heir."'),
        ],
        scholarlyNotes: 'The four madhhabs agree on the fundamental shares prescribed in the Quran. Differences arise in:\n\n• **Grandmother\'s share**: Malikis give the grandmother 1/6 if no mother. Shafi\'is and Hanbalis also give 1/6. Hanafis vary based on which side.\n\n• **Grandfather\'s share**: This is the most complex area of difference, especially with siblings present.\n\n• **Uterine siblings**: Differences when maternal siblings compete with full siblings.',
      );
    }

    return null;
  }

  /// Get tafsir for a specific ayah by surah number and ayah number
  static AyahTafsir? getAyahTafsir(int surah, int ayah) {
    return _ayahTafsirData.where((t) => t.surah == surah && t.ayah == ayah).firstOrNull;
  }

  /// Get all available tafsir for a surah
  static List<AyahTafsir> getSurahTafsir(int surah) {
    return _ayahTafsirData.where((t) => t.surah == surah).toList();
  }
}

class IslamicResponse {
  final String title;
  final String summary;
  final List<QuranRef> quranRefs;
  final List<HadithRef> hadithRefs;
  final String scholarlyNotes;
  IslamicResponse({
    required this.title,
    required this.summary,
    required this.quranRefs,
    required this.hadithRefs,
    required this.scholarlyNotes,
  });

  String formatFullResponse() {
    final buffer = StringBuffer();
    buffer.writeln('📖 **$title**\n');
    buffer.writeln('$summary\n');

    if (quranRefs.isNotEmpty) {
      buffer.writeln('\n🕌 **Quran References:**\n');
      for (final ref in quranRefs) {
        buffer.writeln('• **${ref.surah}:${ref.ayah}**: "${ref.text}"');
      }
    }

    if (hadithRefs.isNotEmpty) {
      buffer.writeln('\n📋 **Hadith References:**\n');
      for (final ref in hadithRefs) {
        buffer.writeln('• **${ref.source}**: "${ref.text}"');
      }
    }

    buffer.writeln('\n📚 **Scholarly Discussion:**\n');
    buffer.writeln(scholarlyNotes);
    return buffer.toString();
  }
}

class AyahTafsir {
  final int surah;
  final int ayah;
  final String title;
  final String context;
  final String simpleExplanation;
  final String thematicNote;
  AyahTafsir({
    required this.surah,
    required this.ayah,
    required this.title,
    required this.context,
    required this.simpleExplanation,
    required this.thematicNote,
  });
}

class QuranRef {
  final int surah;
  final int ayah;
  final String text;
  QuranRef({required this.surah, required this.ayah, required this.text});
}

class HadithRef {
  final String source;
  final String text;
  HadithRef({required this.source, required this.text});
}

// --- Ayah-level Tafsir Data ---
// Covers frequently recited short surahs and key ayahs

final _ayahTafsirData = <AyahTafsir>[
  // Surah 1 - Al-Fatiha - All 7 ayahs
  AyahTafsir(surah: 1, ayah: 1,
    title: 'بِسْمِ ٱللَّهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ',
    context: 'This verse was revealed as the opening of every surah (except Surah At-Tawbah). It establishes that all actions should begin with Allah\'s name.',
    simpleExplanation: 'Begin by taking the name of Allah — the Most Gracious, the Most Merciful. This teaches us to start everything with goodness and compassion, remembering Allah\'s mercy.',
    thematicNote: 'The Basmala contains three divine names: Allah (the proper name of God), Ar-Rahman (the Merciful to all creation), and Ar-Rahim (the Especially Merciful to believers). Ibn Kathir notes this verse expresses seeking blessing from Allah before any action.',
  ),
  AyahTafsir(surah: 1, ayah: 2,
    title: 'ٱلْحَمْدُ لِلَّهِ رَبِّ ٱلْعَٰلَمِينَ',
    context: 'Immediately follows the Basmala, establishing praise for Allah as the Lord of all worlds.',
    simpleExplanation: 'All praise belongs to Allah alone — He is the Lord, Sustainer, and Caretaker of everything that exists in all the worlds.',
    thematicNote: 'The definite article "al" in "al-hamd" indicates ALL praise. Allah is Rabb — meaning Creator, Sustainer, Educator, and Cherisher — of all "aalameen" (worlds), which includes humans, jinn, angels, and all of creation.',
  ),
  AyahTafsir(surah: 1, ayah: 3,
    title: 'ٱلرَّحْمَٰنِ ٱلرَّحِيمِ',
    context: 'Repeats the two divine names of mercy from the Basmala, emphasizing mercy as the dominant attribute.',
    simpleExplanation: 'Allah is the Most Gracious (His mercy covers everyone) and the Most Merciful (He shows special mercy to those who believe).',
    thematicNote: 'The repetition is not redundancy — it reinforces that Allah\'s mercy encompasses all things. Even after calling Him "Rabb al-Aalameen" (which could inspire awe and fear), Allah reminds us He is also most merciful.',
  ),
  AyahTafsir(surah: 1, ayah: 4,
    title: 'مَٰلِكِ يَوْمِ ٱلدِّينِ',
    context: 'After establishing His mercy, Allah declares His absolute sovereignty over the Day of Judgement.',
    simpleExplanation: 'Allah alone is the Master of the Day of Judgement — the day when every soul will be called to account for its deeds.',
    thematicNote: 'Malik (Master/Owner) of Yawm ad-Deen (Day of Reckoning). The addition of "ad-Deen" (religion/reckoning) makes this day unique — it is the day when truth will be established and no power will stand against Allah\'s judgment.',
  ),
  AyahTafsir(surah: 1, ayah: 5,
    title: 'إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ',
    context: 'The pivotal verse of Al-Fatiha — the transition from praise and declaration of Allah\'s attributes to direct address.',
    simpleExplanation: 'You alone we worship, and You alone we ask for help. This is the essence of Tawheed — dedicating worship to Allah alone and seeking help from none but Him.',
    thematicNote: 'The word order is significant: "Iyyaka" (You alone) is placed before the verb for emphasis. This verse contains both a declaration of worship (surrendering to Allah) and a plea for strength (we cannot worship without His help). It is the middle verse of a 7-verse surah — a balanced center.',
  ),
  AyahTafsir(surah: 1, ayah: 6,
    title: 'ٱهْدِنَا ٱلصِّرَٰطَ ٱلْمُسْتَقِيمَ',
    context: 'The main supplication of Al-Fatiha — asking Allah for guidance to the straight path.',
    simpleExplanation: 'Guide us to the straight path — the path that leads to Allah\'s pleasure, Paradise, and true success. This is the prayer every Muslim recites at least 17 times a day in obligatory prayers.',
    thematicNote: 'Hidayah (guidance) here includes both guidance to Islam and persistence upon it. The straight path (sirat al-mustaqeem) is described by Ibn Abbas as "the path of truth" — Islam. The use of "na" (us) rather than "ni" (me) teaches communal consciousness.',
  ),
  AyahTafsir(surah: 1, ayah: 7,
    title: 'صِرَٰطَ ٱلَّذِينَ أَنْعَمْتَ عَلَيْهِمْ غَيْرِ ٱلْمَغْضُوبِ عَلَيْهِمْ وَلَا ٱلضَّآلِّينَ',
    context: 'Describes the straight path by identifying who walks it and who does not.',
    simpleExplanation: 'The path of those whom Allah has blessed — the prophets, the truthful, the martyrs, and the righteous — not the path of those who earned His anger, nor of those who went astray.',
    thematicNote: 'Those "blessed" are identified in Quran 4:69 as prophets, truthful, martyrs, and righteous. "Those who earned anger" (al-maghdoob) refers to those who knew the truth but rejected it. "Those who went astray" (ad-daalleen) refers to those who lost the way through ignorance.',
  ),

  // Surah 36 - Ya-Sin (Key ayahs)
  AyahTafsir(surah: 36, ayah: 1,
    title: 'يسٓ',
    context: 'Muqattaat (disconnected letters) — among the mysteries of the Quran. These letters appear at the beginning of several surahs.',
    simpleExplanation: 'These are mysterious letters that Allah knows best. Scholars have said they may be an abbreviation of "Ya Insan" (O Human), or simply divine oaths that emphasize the miraculous nature of the Quran.',
    thematicNote: 'The Muqattaat appear at the start of 29 surahs. The most authentic position is that they are among the matters whose knowledge Allah has reserved for Himself, as stated by Ibn Masud. They serve as a reminder of the Quran\'s divine origin.',
  ),
  AyahTafsir(surah: 36, ayah: 82,
    title: 'إِنَّمَآ أَمْرُهُۥٓ إِذَآ أَرَادَ شَيْـًٔا أَن يَقُولَ لَهُۥ كُن فَيَكُونُ',
    context: 'The final ayah of Surah Ya-Sin, demonstrating Allah\'s absolute power over all creation.',
    simpleExplanation: 'When Allah wants something, He simply says "Be" and it becomes. Nothing is too great or too small for His command. His will is absolute and immediate.',
    thematicNote: '"Kun" (Be) is the divine command that brings all things into existence. Ibn Kathir explains this demonstrates that Allah\'s knowledge, will, and power are perfect — when He intends something, there is no force that can prevent it. This ayah was revealed in response to the idolaters who asked when the Day of Judgement would come.',
  ),

  // Surah 55 - Ar-Rahman (Key ayahs)
  AyahTafsir(surah: 55, ayah: 1,
    title: 'ٱلرَّحْمَٰنُ',
    context: 'Allah swears by one of His most beautiful names — Ar-Rahman, the Most Merciful — to emphasize the blessings He is about to enumerate.',
    simpleExplanation: 'The Most Merciful (Allah) — The entire surah follows with a listing of countless blessings Allah has bestowed upon creation.',
    thematicNote: 'This surah is known as the "Bride of the Quran" because of its beauty. The repeated refrain "Which of the favors of your Lord will you deny?" (Fabiayyi alaa-i Rabbikuma tukadhdhiban) appears 31 times, reminding both humans and jinn of their ingratitude.',
  ),

  // Surah 67 - Al-Mulk
  AyahTafsir(surah: 67, ayah: 1,
    title: 'تَبَٰرَكَ ٱلَّذِى بِيَدِهِ ٱلْمُلْكُ وَهُوَ عَلَىٰ كُلِّ شَىْءٍ قَدِيرٌ',
    context: 'The opening of Surah Al-Mulk, a surah the Prophet (peace be upon him) recited every night before sleeping.',
    simpleExplanation: 'Blessed is He in Whose Hand is all dominion (sovereignty), and He is Able to do all things. Allah alone controls all power and authority in the universe.',
    thematicNote: 'Tabarak means "Blessed" or "Exalted in goodness." The Prophet (PBUH) called this surah "the preventer" (al-mani\'ah) because it protects from the punishment of the grave. Ibn Masud narrated that whoever recites it every night, Allah protects them from the punishment of the grave.',
  ),

  // Surah 112 - Al-Ikhlas
  AyahTafsir(surah: 112, ayah: 1,
    title: 'قُلْ هُوَ ٱللَّهُ أَحَدٌ',
    context: 'Revealed when the idolaters challenged the Prophet (PBUH) to describe his Lord. This surah is equal to one-third of the Quran in reward.',
    simpleExplanation: 'Say: He is Allah, the One. This is the purest declaration of Tawheed — Allah is uniquely One without any partner, equal, or child.',
    thematicNote: "Ahad means 'Unique One' — not just numerically one, but One in a way that nothing resembles Him. The Prophet (PBUH) said Surah Al-Ikhlas equals one-third of the Quran because the Quran addresses three topics: Tawheed, commandments, and stories — and this surah is entirely about Tawheed. (Sahih Muslim 811).",
  ),
  AyahTafsir(surah: 112, ayah: 2,
    title: 'ٱللَّهُ ٱلصَّمَدُ',
    context: 'Describes Allah as As-Samad — the Eternal Refuge upon Whom all depends.',
    simpleExplanation: 'Allah is the Self-Sufficient Master upon Whom all creation depends for their needs, but He depends on none.',
    thematicNote: "As-Samad means 'the Eternal Refuge' — the One to Whom all creation turns in need, the One Who is complete in Himself, needing nothing and no one. Ibn Abbas explained it as 'the Master whose sovereignty is perfect and whose mercy is perfect' — the One to Whom all turn in their needs.",
  ),
  AyahTafsir(surah: 112, ayah: 3,
    title: 'لَمْ يَلِدْ وَلَمْ يُولَدْ',
    context: 'Refutation of the claim that Allah has children or was born from anyone.',
    simpleExplanation: 'Allah neither gave birth to anyone (has no children) nor was He born (has no parents). He is eternal — He has always existed and always will.',
    thematicNote: 'This negates the Christian doctrine of a divine son and the pagan belief in divine offspring. It also negates any notion of Allah having a beginning. As-Sadi explains: "He has no son that anyone could inherit from Him, and He has no father from whom He inherited." This is the essence of divine transcendence.',
  ),
  AyahTafsir(surah: 112, ayah: 4,
    title: 'وَلَمْ يَكُن لَّهُۥ كُفُوًا أَحَدٌۢ',
    context: 'The concluding statement of Surah Al-Ikhlas — nothing is equal or comparable to Allah.',
    simpleExplanation: 'And there is no one comparable or equal to Allah in His essence, His attributes, or His actions.',
    thematicNote: 'Kufu means "equal" or "comparable." This ayah completes the definition of Tawheed by negating any likeness to Allah. As-Sadi explains it encompasses all of Allah\'s attributes — nothing resembles Him in His lordship, His names and attributes, or His actions. This is the foundation of Islamic monotheism.',
  ),

  // Surah 114 - An-Nas
  AyahTafsir(surah: 114, ayah: 1,
    title: 'قُلْ أَعُوذُ بِرَبِّ ٱلنَّاسِ',
    context: 'Revealed along with Surah Al-Falaq as protection against evil. The Prophet (PBUH) used to recite both when going to sleep.',
    simpleExplanation: 'Say: I seek refuge in the Lord of all people from the evil of the whisperer (Satan). Seek protection in Allah — the Lord and Sustainer of all humanity.',
    thematicNote: 'This surah teaches seeking refuge in Allah by three of His names: Rabb (Lord), Malik (King/Sovereign), and Ilah (God) — all related to "people" (an-nas). By invoking all three aspects of lordship, the believer seeks the most comprehensive protection.',
  ),

  // Surah 113 - Al-Falaq
  AyahTafsir(surah: 113, ayah: 1,
    title: 'قُلْ أَعُوذُ بِرَبِّ ٱلْفَلَقِ',
    context: 'Revealed as one of the two "Mu\'awwidhat" (Surahs of Seeking Refuge). The Prophet (PBUH) recited these regularly for protection.',
    simpleExplanation: 'Say: I seek refuge in the Lord of daybreak. Just as Allah splits the darkness and brings light, He can protect you from all darkness and evil.',
    thematicNote: 'Al-Falaq means "the daybreak" — the dawn that splits the darkness. The imagery is powerful: if Allah can split the darkness of night to bring the light of dawn, He can split every difficulty and protect from every evil. This surah seeks protection from five categories of harm.',
  ),

  // Surah 2 - Al-Baqarah (Key ayahs)
  AyahTafsir(surah: 2, ayah: 255,
    title: 'Ayat al-Kursi (The Throne Verse)',
    context: 'The greatest verse of the Quran according to the Prophet (PBUH). It describes Allah\'s sovereignty over all creation.',
    simpleExplanation: 'Allah — there is no deity except Him, the Ever-Living, the Sustainer of all existence. Neither drowsiness overtakes Him nor sleep. To Him belongs whatever is in the heavens and whatever is on the earth. His Kursi (Footstool) extends over the heavens and the earth, and their preservation tires Him not. He is the Most High, the Most Great.',
    thematicNote: 'The Prophet (PBUH) said the greatest ayah of the Quran is Ayat al-Kursi (Sahih Muslim 810). Abu Hurairah narrated that whoever recites it after every obligatory prayer, nothing prevents them from entering Paradise except death. The Kursi is described by Ibn Abbas as "the Footstool" — and the heavens and earth are like a ring thrown in a desert compared to the Kursi.',
  ),

  // Surah 103 - Al-Asr
  AyahTafsir(surah: 103, ayah: 1,
    title: 'وَٱلْعَصْرِ',
    context: 'Imam Ash-Shafi\'i said: "If people reflected upon this surah alone, it would suffice them." It summarizes the entire path to success.',
    simpleExplanation: 'By time (the passing ages)! Allah swears by the era — time itself — that humanity is in state of great loss, except for those who believe, do righteous deeds, enjoin truth toward one another, and enjoin patience.',
    thematicNote: "This short surah contains the entire recipe for success. As-Shafi'i noted it encapsulates all of Islam: faith (iman), righteous action (amal salih), spreading truth (tawasi bil-haqq), and practicing patience (tawasi bis-sabr). Ibn Kathir explains that 'time' swears by how quickly human life passes, and most of it is spent in loss unless filled with these four qualities.",
  ),
  AyahTafsir(surah: 103, ayah: 2,
    title: 'إِنَّ ٱلْإِنسَٰنَ لَفِى خُسْرٍ',
    context: 'The universal state of humanity — loss and decline.',
    simpleExplanation: 'Mankind is truly in loss and decline. Time marches forward and people lose their youth, health, and life unless they invest it wisely.',
    thematicNote: 'The word "khusra" (loss) implies loss of capital — here the capital is human life itself. Every breath is irretrievably lost. This is why early scholars of Tafsir emphasized that time is the most valuable commodity.',
  ),
  AyahTafsir(surah: 103, ayah: 3,
    title: 'إِلَّا ٱلَّذِينَ ءَامَنُوا۟ وَعَمِلُوا۟ ٱلصَّٰلِحَٰتِ وَتَوَاصَوْا۟ بِٱلْحَقِّ وَتَوَاصَوْا۟ بِٱلصَّبْرِ',
    context: 'The four conditions for salvation from the state of loss.',
    simpleExplanation: 'Except for those who have: 1) Faith (iman), 2) Righteous deeds, 3) Enjoined truth upon each other, and 4) Enjoined patience upon each other. These are the four pillars of success.',
    thematicNote: "These four qualities cover both individual and collective dimensions: faith (internal), righteous deeds (external), calling to truth (social), and patience (perseverance). Together they form what Imam Shafi'i said would be sufficient guidance for all of humanity if they only contemplated this one surah.",
  ),

  // Surah 110 - An-Nasr
  AyahTafsir(surah: 110, ayah: 1,
    title: 'إِذَا جَآءَ نَصْرُ ٱللَّهِ وَٱلْفَتْحُ',
    context: 'Revealed near the end of the Prophet\'s life after the conquest of Makkah. It was described as a sign of the approaching end of his life.',
    simpleExplanation: 'When Allah\'s victory comes and the conquest (of Makkah), and you see the people entering Allah\'s religion in multitudes — these are signs of a great blessing but also a reminder.',
    thematicNote: 'This surah was revealed after the conquest of Makkah. Ibn Abbas said when Umar asked about its meaning, Ibn Abbas replied: "It announces the approaching death of the Prophet (PBUH)."' ,
  ),

  // Surah 108 - Al-Kawthar
  AyahTafsir(surah: 108, ayah: 1,
    title: 'إِنَّآ أَعْطَيْنَٰكَ ٱلْكَوْثَرَ',
    context: 'Revealed when the idolaters of Makkah ridiculed the Prophet (PBUH) after his sons passed away, calling him "abtar" (cut off). Allah revealed this surah as comfort.',
    simpleExplanation: 'We have granted you Al-Kawthar — an abundance of goodness, including the river of Paradise. Despite the idolaters calling you "cut off," your legacy will outlive them all.',
    thematicNote: 'Al-Kawthar is interpreted as a river in Paradise, a fountain (hawd) from which believers will drink on the Day of Judgement, and metaphorically as the Prophet\'s vast legacy that includes his ummah, his Sunnah, and his eternal influence. The irony is complete — those who mocked him are forgotten while he is the most beloved to humanity.',
  ),

  // Surah 97 - Al-Qadr
  AyahTafsir(surah: 97, ayah: 1,
    title: 'إِنَّآ أَنزَلْنَٰهُ فِى لَيْلَةِ ٱلْقَدْرِ',
    context: 'Revealed about the Night of Decree (Laylat al-Qadr), the most blessed night when the Quran was first revealed. It falls in the last ten nights of Ramadan.',
    simpleExplanation: 'We revealed the Quran during the Night of Decree — a night greater than a thousand months of worship. This is the night when the entire Quran was brought down from the Preserved Tablet to the lowest heaven.',
    thematicNote: 'Laylat al-Qadr is described as "better than a thousand months" (over 83 years). The Prophet (PBUH) urged seeking it in the odd nights of the last ten days of Ramadan. Worship on this night equals worship of more than a lifetime.',
  ),

  // Surah 94 - Ash-Sharh
  AyahTafsir(surah: 94, ayah: 1,
    title: 'أَلَمْ نَشْرَحْ لَكَ صَدْرَكَ',
    context: 'Revealed to comfort the Prophet (PBUH) during a period of hardship and sadness.',
    simpleExplanation: 'Did We not expand your breast (make your heart spacious)? Allah reminds the Prophet (PBUH) that He has already expanded his heart to receive divine revelation and bear the burden of prophethood.',
    thematicNote: 'Allah opens with a question of comfort — asking the Prophet if he hasn\'t already experienced Allah\'s favor. The "expanding of the breast" refers to both the physical incident of angelic cleansing of the Prophet\'s heart and the metaphorical expansion to bear the weight of prophethood with patience.',
  ),
  AyahTafsir(surah: 94, ayah: 5,
    title: 'فَإِنَّ مَعَ ٱلْعُسْرِ يُسْرًا',
    context: 'One of the most comforting verses in the Quran. Revealed during times of difficulty for the Prophet (PBUH).',
    simpleExplanation: 'Indeed, with hardship comes ease. Difficulty and relief come together — ease follows difficulty, and relief is always near.',
    thematicNote: 'The definite article in "al-usri" (the hardship) is specific while "yusran" (ease) is indefinite. Classical Arabic rules dictate that the definite article refers to something specific and the indefinite to something general — so one hardship can bring many easies. The Prophet (PBUH) said: "Know that victory comes with patience, relief with affliction, and ease with hardship." (Ahmad)',
  ),

  // Surah 93 - Ad-Duha
  AyahTafsir(surah: 93, ayah: 1,
    title: 'وَٱلضُّحَىٰ / وَٱلَّيْلِ إِذَا سَجَىٰ',
    context: 'Revealed when revelation was temporarily paused, and the idolayers mocked the Prophet (PBUH).',
    simpleExplanation: 'By the morning brightness! And by the night when it covers with darkness! Your Lord has not taken leave of you nor has He detested you. Allah swears by the bright morning and the dark night as signs of His care.',
    thematicNote: 'This surah was revealed after a period when revelation was temporarily suspended, during which the idolaters claimed Allah had abandoned the Prophet. Allah responded by swearing by two powerful natural phenomena — the morning light and the dark night — to reassure the Prophet that his Lord had not abandoned him.',
  ),

  // Surah 109 - Al-Kafirun
  AyahTafsir(surah: 109, ayah: 1,
    title: 'قُلْ يَٰٓأَيُّهَا ٱلْكَٰفِرُونَ',
    context: 'Revealed when the idolaters offered the Prophet (PBUH) a deal: worship their gods for a year and they would worship his for a year.',
    simpleExplanation: 'Say: O disbelievers! I will not worship what you worship, and you will not worship what I worship. This is a clear declaration of religious independence from polytheism.',
    thematicNote: "This surah is known as the 'Declaration of Independence' in religion. It establishes the principle that true faith and false worship cannot be mixed. The Prophet (PBUH) commanded reciting it before sleeping, saying 'it is freedom from shirk (polytheism)' (Abu Dawud). This surah teaches that compromise on core beliefs is not acceptable in matters of Tawheed.",
  ),

  // Surah 106 - Quraysh
  AyahTafsir(surah: 106, ayah: 1,
    title: 'لِإِيلَٰفِ قُرَيْشٍ',
    context: 'Reminds the people of Quraysh (the Prophet\'s tribe) of Allah\'s blessings upon them — the safe trade routes that the Kaabah provided.',
    simpleExplanation: 'For the accustomed security of the Quraysh — their accustomed journeys in winter and summer — let them worship the Lord of this House (Kaabah).',
    thematicNote: 'This surah connects material blessings (safety, trade, prosperity) to spiritual obligation (worship). Allah had secured the Quraysh\'s trade caravans to Syria and Yemen despite all the chaos in Arabia. They should recognize this blessing and worship Allah alone.',
  ),

  // Surah 2 - Al-Baqarah Ayah 286
  AyahTafsir(surah: 2, ayah: 286,
    title: 'The Final Ayah of Al-Baqarah',
    context: 'The concluding ayah of the longest surah. It was given as a gift from above the seven heavens.',
    simpleExplanation: 'Allah does not burden a soul beyond that it can bear. It will have the consequences of what it earns and the consequences of what it commits. The believer asks for mercy, not burden.',
    thematicNote: 'The Prophet (PBUH) said when the last two ayahs of Surah Al-Baqarah were revealed to him in one night, they were enough for whoever recites them in one night. (Sahih Bukhari 5009). This ayah affirms that Allah\'s commands are always proportionate to human capacity — He never burdens a soul beyond its capabilities.',
  ),
];
