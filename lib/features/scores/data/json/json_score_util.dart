import 'package:quizgameflutterapp/core/data/json/service/json_user_service.dart';
import 'package:quizgameflutterapp/core/data/mapper/user_mapper.dart';
import 'package:quizgameflutterapp/core/domain/models/response_model.dart';
import 'package:quizgameflutterapp/core/domain/models/user_model.dart';

class JsonScoreUtil {
  final JsonUserService _service;
  JsonScoreUtil(this._service);

  Future<ResponseModel<List<UserModel>>> getAllUsers() async {
    final response = await _service.getAllUsers();
    return response.clone(
      data: response.data?.map((el) => UserMapper.fromJsonToLogic(el)).toList(),
    );
  }
}
