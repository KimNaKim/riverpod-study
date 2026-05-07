
import 'package:dio/dio.dart';
import 'package:flutter_blog/_core/utils/my_http.dart';

class UserRepository {

  //싱글톤 패턴을 이용하여 해당 객체의 중복 생성을 방지
  static final UserRepository instance = UserRepository._single();

  //싱글톤 패턴을 이용
  UserRepository._single();

  Future<Map<String, dynamic>> login(String username, String password) async {
    //json 객체(Map) 생성하기
    final requestData = {
      "username" : username,
      "password" : password
    };
    //dio 통신을 위한 map 변환하기
    final responseData = await dio.post("/login", data: requestData, 
      options: Options(
      contentType: Headers.jsonContentType, // application/json
      ),
    );

    print(responseData.data);
    return Map<String, dynamic>.from(responseData.data);
  }
}