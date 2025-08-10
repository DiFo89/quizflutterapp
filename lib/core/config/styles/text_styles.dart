import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../extensions/color_extension.dart';

Color _primaryColor = HexColor.fromHex('#1E1E1E');
Color _secondaryColor = HexColor.fromHex('#FFFFFF');
Color _paleColor = HexColor.fromHex('#BFBFBF');
Color _primeColor = const Color.fromARGB(255, 189, 161, 7);

Color _linkColor = const Color.fromARGB(255, 0, 80, 219);

TextStyle appbarTextStyle = GoogleFonts.inter(
  fontSize: 20,
  fontWeight: FontWeight.w600,
  color: _secondaryColor,
  height: 1.3,
);
TextStyle errorScreenLinkTextStyle = GoogleFonts.inter(
  fontWeight: FontWeight.w500,
  color: _linkColor,
  fontSize: 16,
  height: 1.5,
);
TextStyle errorScreenTextStyle = GoogleFonts.inter(
  fontWeight: FontWeight.w500,
  color: _primaryColor,
  fontSize: 16,
  height: 1.5,
);
TextStyle baseErrorTextStyle = GoogleFonts.inter(
  fontSize: 14,
  fontWeight: FontWeight.w400,
  color: _secondaryColor,
  height: 1.3,
);

TextStyle appBarTitleTextStyle = GoogleFonts.inter(
  fontSize: 20,
  fontWeight: FontWeight.w600,
  color: _secondaryColor,
  height: 1.3,
);
TextStyle dialogTitleTextStyle = GoogleFonts.inter(
  fontSize: 26,
  fontWeight: FontWeight.w700,
  color: _primaryColor,
  height: 1.3,
);
TextStyle dialogDescriptionTextStyle = GoogleFonts.inter(
  fontSize: 14,
  fontWeight: FontWeight.w400,
  color: _paleColor,
  height: 1.3,
);
TextStyle textFieldTextStyle = GoogleFonts.inter(
  fontSize: 16,
  fontWeight: FontWeight.w500,
  color: _primaryColor,
  height: 1.3,
);
TextStyle textFieldHintTextStyle = GoogleFonts.inter(
  fontSize: 16,
  fontWeight: FontWeight.w500,
  color: _paleColor,
  height: 1.3,
);
TextStyle questionTitleTextStyle = GoogleFonts.inter(
  fontSize: 16,
  fontWeight: FontWeight.w500,
  color: _secondaryColor,
  height: 1.3,
);
TextStyle questionAnswerTitleTextStyle = GoogleFonts.inter(
  fontSize: 16,
  fontWeight: FontWeight.w500,
  color: _secondaryColor,
  height: 1.3,
);
TextStyle scoreTitleTextStyle = GoogleFonts.inter(
  fontSize: 26,
  fontWeight: FontWeight.w600,
  color: _primaryColor,
  height: 1.3,
);
TextStyle scoreValueTextStyle = GoogleFonts.inter(
  fontSize: 26,
  fontWeight: FontWeight.w600,
  color: _primaryColor,
  height: 1.3,
);
TextStyle userCardTitleTextStyle = GoogleFonts.inter(
  fontSize: 16,
  fontWeight: FontWeight.w600,
  color: _secondaryColor,
  height: 1.3,
);
TextStyle userAddButtonTitleTextStyle = GoogleFonts.inter(
  fontSize: 12,
  fontWeight: FontWeight.w500,
  color: _secondaryColor,
  height: 1.3,
);

TextStyle primaryButtonTextStyle = GoogleFonts.inter(
  fontSize: 16,
  fontWeight: FontWeight.w700,
  color: _secondaryColor,
  height: 1.3,
);
TextStyle paleButtonTextStyle = GoogleFonts.inter(
  fontSize: 18,
  fontWeight: FontWeight.w700,
  color: _secondaryColor,
  height: 1.3,
);

TextStyle loginSelectTitleTextStyle = GoogleFonts.inter(
  fontSize: 20,
  fontWeight: FontWeight.w600,
  color: _secondaryColor,
  height: 1.3,
);

TextStyle lvlTitleTextStyle = GoogleFonts.inter(
  fontSize: 16,
  fontWeight: FontWeight.w400,
  color: _secondaryColor,
  height: 1.1,
);

TextStyle scoreCardNameTextStyle = GoogleFonts.inter(
  fontSize: 16,
  fontWeight: FontWeight.w400,
  color: _secondaryColor,
  height: 1.1,
);

TextStyle scoreCardNumTextStyle = GoogleFonts.inter(
  fontSize: 14,
  fontWeight: FontWeight.w600,
  color: _primeColor,
  height: 1.1,
);
TextStyle scoreCardDateTextStyle = GoogleFonts.inter(
  fontSize: 16,
  fontWeight: FontWeight.w400,
  color: _secondaryColor,
  height: 1.1,
);

TextStyle quizCategoryTitleTextStyle = GoogleFonts.inter(
  fontSize: 12,
  fontWeight: FontWeight.w400,
  color: _secondaryColor,
  height: 1.1,
);

TextStyle quizDifficultyTitleTextStyle = GoogleFonts.inter(
  fontSize: 12,
  fontWeight: FontWeight.w500,
  color: _secondaryColor,
  height: 1.1,
);

TextStyle quizMissCountTitleTextStyle = GoogleFonts.inter(
  fontSize: 18,
  fontWeight: FontWeight.w600,
  color: _secondaryColor,
  height: 1.1,
);
