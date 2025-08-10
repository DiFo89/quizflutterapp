import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:quizgameflutterapp/core/domain/models/db_helpers/db_manager.dart';

import 'core/config/data/getit_composition_root.dart';
import 'core/config/data/project_locales.dart';
import 'core/config/data/router.dart';
import 'core/config/styles/themes.dart';
import 'core/config/utils/utils.dart';
import 'core/domain/models/global_object_key_manager.dart';
import 'core/domain/models/language_model.dart';
import 'core/overrides/scroll_override.dart';
import 'core/presentation/riverpod/language_state.dart';

Future<void> main() async {
  debugPaintSizeEnabled = false;
  WidgetsFlutterBinding.ensureInitialized();
  ThemeData theme = MyThemes.lightTheme;
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      systemNavigationBarIconBrightness: Brightness.dark,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor:
          theme.extension<ThemeColors>()?.systemBottomBar ?? Colors.black,
      statusBarColor:
          theme.extension<ThemeColors>()?.statusBarBackground ?? Colors.red,
    ),
  );

  DbManager dbManager = DbManager();
  await dbManager.init();
  await dbManager.dbHelper.init();
  //await dbManager.dbHelper.dropAll();
  final container = ProviderContainer();
  await GetitCompositionRoot(
    container: container,
    dbHelper: dbManager.dbHelper,
  ).init();
  dbManager.createTables();
  dbManager.checkEmptyTables();

  final languageData = container.read(
    LanguageState.languageStateProvider.notifier,
  );
  await languageData.getPreferences();
  final LanguageModel? language = container.read(
    LanguageState.languageStateProvider,
  );
  if (language == null) {
    final Locale? temp = Utils.getDeviceLocale();
    if (temp != null) {
      int index = ProjectLocales.languages.indexWhere((element) {
        return element.locale.countryCode == temp.countryCode &&
            element.locale.languageCode == temp.languageCode;
      });
      if (index != -1) {
        languageData.changeLanguage(ProjectLocales.languages[index]);
      } else {
        languageData.changeLanguage(ProjectLocales.defaultLanguage);
      }
    } else {
      languageData.changeLanguage(ProjectLocales.defaultLanguage);
    }
  }

  /*final categoriesProvider = container.read(
    MenuCategoryStateNorifier.categoryListProvider.notifier,
  );
  await categoriesProvider.loadCategories();*/
  AppLifecycleListener(
    onDetach: () async {
      await dbManager.dbHelper.closeConnection();
    },
    onExitRequested: () async {
      await dbManager.dbHelper.closeConnection();
      return AppExitResponse.exit;
    },
  );
  WidgetsBinding.instance.addObserver(GlobalObjectKeyManager());
  runApp(UncontrolledProviderScope(container: container, child: const MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final GoRouter router = AppRouter(ref).router;

    return Consumer(
      builder: (context, ref2, wdgt) {
        final LanguageModel? languageState = ref2.watch(
          LanguageState.languageStateProvider,
        );
        return MaterialApp.router(
          scrollBehavior: CustomScrollBehavior(),
          localizationsDelegates: ProjectLocales.localizationDelegates,
          supportedLocales: ProjectLocales.supportedLocales,
          locale: languageState!.locale,
          title: 'QuizGameApp',
          routerConfig: router,
          theme: MyThemes.lightTheme,
          builder:
              (context, child) => MediaQuery(
                data: MediaQuery.of(
                  context,
                ).copyWith(alwaysUse24HourFormat: true),
                child: child as Widget,
              ),
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }
}
