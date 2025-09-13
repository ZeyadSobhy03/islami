class ProphetsDuaDm {
   int count;
  final String category;
  final String description;
  final String reference;
  final String content;

  ProphetsDuaDm({
    required this.count,
    required this.category,
    required this.description,
    required this.reference,
    required this.content,
  });

  factory ProphetsDuaDm.clean({
    required int count,
    required String category,
    required String description,
    required String reference,
    required String content,
  }) {
    return ProphetsDuaDm(
      count: count,
      category: category,
      description: description,
      reference: _cleanReference(reference),
      content: _cleanContent(content),
    );
  }

  static String _cleanContent(String original) {
    return original
        .replaceAll("\\n', '", "")
        .replaceAll('\\n', '')
        .replaceAll('"', '')
        .replaceAll('[', '')
        .replaceAll(']', '')
        .trim();
  }

  static String _cleanReference(String original) {
    return original
        .replaceAll("\\n", "")
        .replaceAll('"', '')
        .replaceAll('.', '')
        .trim();
  }
}

class ProphetsDuaData {
  static final List<ProphetsDuaDm> duas = [
    // Adam (AS)
    ProphetsDuaDm.clean(
      count: 1,
      category: "أدعية الأنبياء",
      description: "آدم عليه السلام",
      reference: "الأعراف 23",
      content: "رَبَّنَا ظَلَمْنَا أَنفُسَنَا وَإِن لَّمْ تَغْفِرْ لَنَا وَتَرْحَمْنَا لَنَكُونَنَّ مِنَ الْخَاسِرِينَ",
    ),

    // Nuh (AS)
    ProphetsDuaDm.clean(
      count: 1,
      category: "أدعية الأنبياء",
      description: "نوح عليه السلام",
      reference: "نوح 28",
      content: "رَّبِّ اغْفِرْ لِي وَلِوَالِدَيَّ وَلِمَن دَخَلَ بَيْتِيَ مُؤْمِنًا وَلِلْمُؤْمِنِينَ وَالْمُؤْمِنَاتِ وَلَا تَزِدِ الظَّالِمِينَ إِلَّا تَبَارًا",
    ),
    ProphetsDuaDm.clean(
      count: 1,
      category: "أدعية الأنبياء",
      description: "نوح عليه السلام",
      reference: "هود 47",
      content: "رَبِّ إِنِّي أَعُوذُ بِكَ أَنْ أَسْأَلَكَ مَا لَيْسَ لِي بِهِ عِلْمٌ وَإِلَّا تَغْفِرْ لِي وَتَرْحَمْنِي أَكُن مِّنَ الْخَاسِرِينَ",
    ),
    ProphetsDuaDm.clean(
      count: 1,
      category: "أدعية الأنبياء",
      description: "نوح عليه السلام",
      reference: "المؤمنون 29",
      content: "رَّبِّ أَنزِلْنِي مُنزَلًا مُّبَارَكًا وَأَنتَ خَيْرُ الْمُنزِلِينَ",
    ),

    // Ibrahim (AS)
    ProphetsDuaDm.clean(
      count: 1,
      category: "أدعية الأنبياء",
      description: "إبراهيم عليه السلام",
      reference: "البقرة 127-128",
      content: "رَبَّنَا تَقَبَّلْ مِنَّا إِنَّكَ أَنْتَ السَّمِيعُ الْعَلِيمُ رَبَّنَا وَاجْعَلْنَا مُسْلِمَيْنِ لَكَ وَمِن ذُرِّيَّتِنَا أُمَّةً مُّسْلِمَةً لَّكَ وَأَرِنَا مَنَاسِكَنَا وَتُبْ عَلَيْنَا إِنَّكَ أَنْتَ التَّوَّابُ الرَّحِيمُ",
    ),
    ProphetsDuaDm.clean(
      count: 1,
      category: "أدعية الأنبياء",
      description: "إبراهيم عليه السلام",
      reference: "إبراهيم 40-41",
      content: "رَبِّ اجْعَلْنِي مُقِيمَ الصَّلَاةِ وَمِن ذُرِّيَّتِي رَبَّنَا وَتَقَبَّلْ دُعَاءِ رَبَّنَا اغْفِرْ لِي وَلِوَالِدَيَّ وَلِلْمُؤْمِنِينَ يَوْمَ يَقُومُ الْحِسَابُ",
    ),
    ProphetsDuaDm.clean(
      count: 1,
      category: "أدعية الأنبياء",
      description: "إبراهيم عليه السلام",
      reference: "الشعراء 83-85",
      content: "رَبِّ هَبْ لِي حُكْمًا وَأَلْحِقْنِي بِالصَّالِحِينَ وَاجْعَل لِّي لِسَانَ صِدْقٍ فِي الْآخِرِينَ وَاجْعَلْنِي مِن وَرَثَةِ جَنَّةِ النَّعِيمِ",
    ),
    ProphetsDuaDm.clean(
      count: 1,
      category: "أدعية الأنبياء",
      description: "إبراهيم عليه السلام",
      reference: "الممتحنة 4-5",
      content: "رَبَّنَا عَلَيْكَ تَوَكَّلْنَا وَإِلَيْكَ أَنَبْنَا وَإِلَيْكَ الْمَصِيرُ رَبَّنَا لَا تَجْعَلْنَا فِتْنَةً لِّلَّذِينَ كَفَرُوا وَاغْفِرْ لَنَا رَبَّنَا إِنَّكَ أَنتَ الْعَزِيزُ الْحَكِيمُ",
    ),
    ProphetsDuaDm.clean(
      count: 1,
      category: "أدعية الأنبياء",
      description: "إبراهيم عليه السلام",
      reference: "الصافات 100",
      content: "رَبِّ هَبْ لِي مِنَ الصَّالِحِينَ",
    ),

    // Hud (AS)
    ProphetsDuaDm.clean(
      count: 1,
      category: "أدعية الأنبياء",
      description: "هود عليه السلام",
      reference: "هود 56",
      content: "إِنِّي تَوَكَّلْتُ عَلَى اللَّهِ رَبِّي وَرَبِّكُم مَّا مِن دَابَّةٍ إِلَّا هُوَ آخِذٌ بِنَاصِيَتِهَا إِنَّ رَبِّي عَلَىٰ صِرَاطٍ مُّسْتَقِيمٍ",
    ),

    // Lut (AS)
    ProphetsDuaDm.clean(
      count: 1,
      category: "أدعية الأنبياء",
      description: "لوط عليه السلام",
      reference: "العنكبوت 30",
      content: "رَبِّ انصُرْنِي عَلَى الْقَوْمِ الْمُفْسِدِينَ",
    ),
    ProphetsDuaDm.clean(
      count: 1,
      category: "أدعية الأنبياء",
      description: "لوط عليه السلام",
      reference: "الشعراء 169",
      content: "رَبِّ نَجِّنِي وَأَهْلِي مِمَّا يَعْمَلُونَ",
    ),

    // Yusuf (AS)
    ProphetsDuaDm.clean(
      count: 1,
      category: "أدعية الأنبياء",
      description: "يوسف عليه السلام",
      reference: "يوسف 101",
      content: "فَاطِرَ السَّمَاوَاتِ وَالْأَرْضِ أَنتَ وَلِيِّي فِي الدُّنْيَا وَالْآخِرَةِ تَوَفَّنِي مُسْلِمًا وَأَلْحِقْنِي بِالصَّالِحِينَ",
    ),
    ProphetsDuaDm.clean(
      count: 1,
      category: "أدعية الأنبياء",
      description: "يوسف عليه السلام",
      reference: "يوسف 86",
      content: "إِنَّمَا أَشْكُو بَثِّي وَحُزْنِي إِلَى اللَّهِ",
    ),

    // Shu'aib (AS)
    ProphetsDuaDm.clean(
      count: 1,
      category: "أدعية الأنبياء",
      description: "شعيب عليه السلام",
      reference: "الأعراف 89",
      content: "وَسِعَ رَبُّنَا كُلَّ شَيْءٍ عِلْمًا عَلَى اللَّهِ تَوَكَّلْنَا رَبَّنَا افْتَحْ بَيْنَنَا وَبَيْنَ قَوْمِنَا بِالْحَقِّ وَأَنتَ خَيْرُ الْفَاتِحِينَ",
    ),

    // Musa (AS)
    ProphetsDuaDm.clean(
      count: 1,
      category: "أدعية الأنبياء",
      description: "موسى عليه السلام",
      reference: "القصص 16",
      content: "رَبِّ إِنِّي ظَلَمْتُ نَفْسِي فَاغْفِرْ لِي",
    ),
    ProphetsDuaDm.clean(
      count: 1,
      category: "أدعية الأنبياء",
      description: "موسى عليه السلام",
      reference: "القصص 17",
      content: "رَبِّ بِمَا أَنْعَمْتَ عَلَيَّ فَلَنْ أَكُونَ ظَهِيرًا لِّلْمُجْرِمِينَ",
    ),
    ProphetsDuaDm.clean(
      count: 1,
      category: "أدعية الأنبياء",
      description: "موسى عليه السلام",
      reference: "القصص 24",
      content: "رَبِّ إِنِّي لِمَا أَنزَلْتَ إِلَيَّ مِنْ خَيْرٍ فَقِيرٌ",
    ),
    ProphetsDuaDm.clean(
      count: 1,
      category: "أدعية الأنبياء",
      description: "موسى عليه السلام",
      reference: "طه 25-28",
      content: "رَبِّ اشْرَحْ لِي صَدْرِي وَيَسِّرْ لِي أَمْرِي وَاحْلُلْ عُقْدَةً مِّن لِّسَانِي يَفْقَهُوا قَوْلِي",
    ),

    // Ayyub (AS)
    ProphetsDuaDm.clean(
      count: 1,
      category: "أدعية الأنبياء",
      description: "أيوب عليه السلام",
      reference: "الأنبياء 83",
      content: "أَنِّي مَسَّنِيَ الضُّرُّ وَأَنتَ أَرْحَمُ الرَّاحِمِينَ",
    ),

    // Sulaiman (AS)
    ProphetsDuaDm.clean(
      count: 1,
      category: "أدعية الأنبياء",
      description: "سليمان عليه السلام",
      reference: "النمل 19",
      content: "رَبِّ أَوْزِعْنِي أَنْ أَشْكُرَ نِعْمَتَكَ الَّتِي أَنْعَمْتَ عَلَيَّ وَعَلَىٰ وَالِدَيَّ وَأَنْ أَعْمَلَ صَالِحًا تَرْضَاهُ وَأَدْخِلْنِي بِرَحْمَتِكَ فِي عِبَادِكَ الصَّالِحِينَ",
    ),

    // Yunus (AS)
    ProphetsDuaDm.clean(
      count: 1,
      category: "أدعية الأنبياء",
      description: "يونس عليه السلام",
      reference: "الأنبياء 87",
      content: "لَّا إِلَٰهَ إِلَّا أَنتَ سُبْحَانَكَ إِنِّي كُنتُ مِنَ الظَّالِمِينَ",
    ),

    // Zakariya (AS)
    ProphetsDuaDm.clean(
      count: 1,
      category: "أدعية الأنبياء",
      description: "زكريا عليه السلام",
      reference: "آل عمران 38",
      content: "رَبِّ هَبْ لِي مِن لَّدُنكَ ذُرِّيَّةً طَيِّبَةً إِنَّكَ سَمِيعُ الدُّعَاءِ",
    ),
    ProphetsDuaDm.clean(
      count: 1,
      category: "أدعية الأنبياء",
      description: "زكريا عليه السلام",
      reference: "الأنبياء 89",
      content: "رَبِّ لَا تَذَرْنِي فَرْدًا وَأَنتَ خَيْرُ الْوَارِثِينَ",
    ),

    // Ya'qub (AS)
    ProphetsDuaDm.clean(
      count: 1,
      category: "أدعية الأنبياء",
      description: "يعقوب عليه السلام",
      reference: "يوسف 86",
      content: "إِنَّمَا أَشْكُو بَثِّي وَحُزْنِي إِلَى اللَّهِ",
    ),
  ];
}