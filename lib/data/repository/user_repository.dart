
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

  //자동로그인
  //Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzUxMiJ9.eyJpbWdVcmwiOiIvaW1hZ2VzLzEucG5nIiwic3ViIjoibWV0YWNvZGluZyIsImlkIjoxLCJleHAiOjE3NzgzNzI2MTAsInVzZXJuYW1lIjoic3NhciJ9.qYS7Mp65e2B5YXR-yNA25HDKEEx6IgeL5d6uJRdfD5Ga5UGoBCYW6TF2W5mf_s_-XT8JQXLIPeS0lRK72PgmQw
  Future<Map<String, dynamic>> autoLogin(String accessToken) async {
    //dio 통신을 위한 map 변환하기
    final responseData = await dio.post("/auto/login", 
      options: Options(
        headers: {
          'Authorization': '${accessToken}',
        },
      ),
    );
    print(responseData.data);
    return Map<String, dynamic>.from(responseData.data);
  }
}