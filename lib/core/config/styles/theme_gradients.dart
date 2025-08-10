part of './themes.dart';

class ThemeGradients extends ThemeExtension<ThemeGradients> {
  final Gradient homeMenuTypeCardDark;
  final Gradient stories;

  ThemeGradients({
    required this.homeMenuTypeCardDark,
    required this.stories,
  });

  @override
  ThemeExtension<ThemeGradients> copyWith({
    Gradient? newEnabledInteractionCard,
    Gradient? newDisabledInteractionCard,
    Gradient? newEnabledRewardIconBackground,
    Gradient? newDisabledRewardIconBackground,
    Gradient? newStories,
  }) {
    return ThemeGradients(
      homeMenuTypeCardDark: newEnabledInteractionCard ?? homeMenuTypeCardDark,
      stories: newStories ?? stories,
    );
  }

  @override
  ThemeExtension<ThemeGradients> lerp(
      covariant ThemeExtension<ThemeGradients>? other, double t) {
    if (other is! ThemeGradients) {
      return this;
    }
    return ThemeGradients(
      homeMenuTypeCardDark:
          Gradient.lerp(homeMenuTypeCardDark, other.homeMenuTypeCardDark, t)!,
      stories: Gradient.lerp(stories, other.stories, t)!,
    );
  }

  static ThemeGradients get standartGradients => ThemeGradients(
        homeMenuTypeCardDark: const LinearGradient(
          colors: [
            Color.fromRGBO(0, 0, 0, 0.7),
            Colors.transparent,
          ],
          begin: Alignment.topCenter,
          end: Alignment.center,
        ),
        stories: const LinearGradient(
          colors: [
            Color.fromRGBO(0, 0, 0, 0.7),
            Colors.transparent,
          ],
          begin: Alignment.topCenter,
          end: Alignment.center,
        ),
      );
}
