import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_it/get_it.dart';
import 'package:quizgameflutterapp/core/domain/models/response_model.dart';
import 'package:quizgameflutterapp/features/category/domain/models/category_model.dart';
import 'package:quizgameflutterapp/features/category/domain/repository/category_repository.dart';

class CategoriesStateNotifier extends StateNotifier<List<CategoryModel>> {
  final CategoryRepository categoryRepository;
  CategoriesStateNotifier({required this.categoryRepository}) : super([]);
  Future<ResponseModel<List<CategoryModel>>> loadCategories() async {
    final response = await categoryRepository.getAll();

    state = response.data ?? [];

    return response;
  }

  static final categoryItemsProvider =
      StateNotifierProvider<CategoriesStateNotifier, List<CategoryModel>>((
        ref,
      ) {
        return CategoriesStateNotifier(
          categoryRepository: GetIt.I<CategoryRepository>(),
        );
      });

  static final categoriesFutureProvider = FutureProvider<void>((ref) async {
    await ref.read(categoryItemsProvider.notifier).loadCategories();
  });
}
