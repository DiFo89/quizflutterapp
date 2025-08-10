class DataStore {
  static String configsPath = 'assets/config';
  static String userDefaultsPath = '$configsPath/default_data.json';
  static String categoriesDefaultsPath = '$configsPath/default_data.json';
  static String difficultiesDefaultsPath = '$configsPath/default_data.json';
  static String answersDefaultsPath = '$configsPath/default_answers.json';
  static String questionsDefaultsPath = '$configsPath/default_questions.json';

  static int firstLevelExp = 100;
  static int maxMiss = 3;
  static int easeQuestionExp = 50;
}
