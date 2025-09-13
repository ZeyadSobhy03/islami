class MorningAzkarAfterSleepDm {
   int count;
  final String category;
  final String description;
  final String reference;
  final String content;

   MorningAzkarAfterSleepDm({
    required this.count,
    required this.category,
    required this.description,
    required this.reference,
    required this.content,
  });
}

class MorningAzkarAfterSleepData {
  static final List<MorningAzkarAfterSleepDm> morningAzkarListAfterSleep = [
    MorningAzkarAfterSleepDm(
      count: 1,
      category: "أذكار الاستيقاظ",
      description: "",
      reference: "",
      content: "الحَمْـدُ لِلّهِ الّذي أَحْـيانا بَعْـدَ ما أَماتَـنا وَإليه النُّـشور.",
    ),
    MorningAzkarAfterSleepDm(
      count: 1,
      category: "أذكار الاستيقاظ",
      description: "",
      reference: "",
      content: "الحمدُ للهِ الذي عافاني في جَسَدي وَرَدّ عَليّ روحي وَأَذِنَ لي بِذِكْرِه.",
    ),
    MorningAzkarAfterSleepDm(
      count: 1,
      category: "أذكار الاستيقاظ",
      description: "",
      reference: "",
      content: "لا إلهَ إلاّ اللّهُ وَحْـدَهُ لا شَـريكَ له، لهُ المُلـكُ ولهُ الحَمـد، وهوَ على كلّ شيءٍ قدير، سُـبْحانَ اللهِ، والحمْـدُ لله ، ولا إلهَ إلاّ اللهُ واللهُ أكبَر، وَلا حَولَ وَلا قوّة إلاّ باللّهِ العليّ العظيم. رَبِّ اغْفرْ لي.",
    ),
  ];
}