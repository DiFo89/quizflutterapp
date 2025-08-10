import 'package:flutter/material.dart';

import '../../generated/app_localizations.dart';
import '../config/styles/themes.dart';

extension BuildContextExt on BuildContext {
  AppLocalizations get localization => AppLocalizations.of(this);

  ThemeTextStyles get textStyles =>
      Theme.of(this).extension<ThemeTextStyles>()!;

  ThemeColors get colors => Theme.of(this).extension<ThemeColors>()!;
  ThemeGradients get gradients => Theme.of(this).extension<ThemeGradients>()!;
}
