import 'package:flutter_blog/_core/utils/my_http.dart';
import 'package:flutter_blog/data/repository/post_repository.dart';

void main() async {
  PostRepository repo = PostRepository.instance;
  dio.options.headers["Authorization"] = 
    "Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzUxMiJ9.eyJpbWdVcmwiOiIvaW1hZ2VzLzEucG5nIiwic3ViIjoibWV0YWNvZGluZyIsImlkIjoxLCJleHAiOjE3Nzg2MzMzNDYsInVzZXJuYW1lIjoic3NhciJ9.y235p2gQ_xl9vCzIrPz5FCyVv8DF3kFuH-7QRk6OM2-KPlHHshzG9oJm63e68BA_98CfO00ImQ9OwE4E7LXuBA";
  await repo.getPosts(page: 0);
}