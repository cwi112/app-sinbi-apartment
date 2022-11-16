import 'package:app_sinbi_apartment/config/config_api.dart';
import 'package:app_sinbi_apartment/model/complain/complain_comments_list_result.dart';
import 'package:dio/dio.dart';

class RepoComplainComments {
  Future<ComplainCommentsListResult> getComments(int complainId) async {
    const String baseUrl = '$apiUri/complain-comments/comments/{complainId}';

    Dio dio = Dio();

    final response = await dio.get(
      baseUrl.replaceAll('{complainId}', complainId.toString()),
      options: Options(
        followRedirects: false,
        validateStatus: (status) => (status == 200)
      )
    );
    return ComplainCommentsListResult.fromJson(response.data);
  }
}