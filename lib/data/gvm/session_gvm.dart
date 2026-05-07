// 1. 창고데이터
import 'package:flutter_blog/_core/utils/my_device.dart';
import 'package:flutter_blog/_core/utils/my_http.dart';
import 'package:flutter_blog/data/repository/user_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SessionUser {
  int? id;
  String? username;
  String? imgUrl;
  String? accessToken;
  bool isLogin;

  SessionUser({this.id, this.username, this.imgUrl, this.accessToken, this.isLogin=false});
  //이름있는 생성자
  SessionUser.fromMap(dynamic m) :
    id=m["id"],
    username = m["username"],
    imgUrl = m["imgUrl"],
    accessToken = m["accessToken"],
    isLogin = true;
}

// 2. 창고
class SessionGVM extends Notifier<SessionUser>{

  UserRepository userRepository = UserRepository.instance;  //싱글톤, 의존성 주입

  //notifier이기에 build메서드 필수
  @override
  SessionUser build() {
    return SessionUser();
  }

  Future<void> login(String username, String password) async {
    final map = await userRepository.login(username, password);
    state = SessionUser.fromMap(map["response"]);

    //액세스토큰
    await secureStorage.write(key: "accessToken", value: state.accessToken);

    //
    dio.options.headers["Authorization"] = state.accessToken;
  }

  Future<void> logout() async {
    state = SessionUser();
    await secureStorage.delete(key: "accessToken");

    dio.options.headers["Authorization"] = "";
  }

}

// 3. 창고관리자
final sessionProvider = NotifierProvider<SessionGVM, SessionUser>(() => SessionGVM());