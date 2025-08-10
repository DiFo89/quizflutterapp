import 'package:quizgameflutterapp/core/data/json/model/user_json_model.dart';
import 'package:quizgameflutterapp/core/data/sqlite/models/user_data_model.dart';
import 'package:quizgameflutterapp/core/data/sqlite/request/new_user_model.dart';

import '../../domain/models/user_model.dart';

class UserMapper {
  static UserModel? toLogicModel(UserDataModel? userDataModel) {
    if (userDataModel == null) {
      return null;
    }
    return UserModel(
      id: userDataModel.id,
      name: userDataModel.name,
      password: userDataModel.password,
      experience: userDataModel.experience,
    );
  }

  static UserDataModel toDataModel(UserModel userModel) {
    return UserDataModel(
      id: userModel.id,
      name: userModel.name,
      password: userModel.password,
      experience: userModel.experience,
    );
  }

  static UserModel fromJsonToLogic(UserJsonModel user) {
    return UserModel(
      id: user.id,
      name: user.name,
      password: user.password,
      experience: user.experience,
    );
  }

  static NewUserModel logicToNewModel(UserModel userModel) {
    return NewUserModel(
      name: userModel.name,
      password: userModel.password,
      experience: userModel.experience,
      id: userModel.id,
    );
  }

  static List<NewUserModel> logicListToNewModels(List<UserModel> users) {
    return users.map((el) => logicToNewModel(el)).toList();
  }
}
