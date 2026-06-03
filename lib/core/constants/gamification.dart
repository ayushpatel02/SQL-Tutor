const int kMasteryMinQuestions = 8;
const double kMasteryMinAccuracy = 0.8;
const int kXpPerCorrect = 10;

int calculateXp(int difficulty) => kXpPerCorrect * difficulty;
