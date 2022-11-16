import 'package:app_sinbi_apartment/config/config_api.dart';
import 'package:app_sinbi_apartment/model/complain/complain_detail_common_result.dart';
import 'package:app_sinbi_apartment/model/complain/complain_list_result.dart';
import 'package:dio/dio.dart';

class RepoComplain {
  Future<ComplainListResult> getList() async {
    const String baseUrl = '$apiUri/complain/all';

    Dio dio = Dio();

    final response = await dio.get(
      baseUrl,
      options: Options(
        followRedirects: false,
        validateStatus: (status) => (status == 200)
      )
    );
    return ComplainListResult.fromJson(response.data);
  }

  Future<ComplainListResult> getReceived() async {
    const String baseUrl = '$apiUri/complain/received';

    Dio dio = Dio();

    final response = await dio.get(
        baseUrl,
        options: Options(
            followRedirects: false,
            validateStatus: (status) => (status == 200)
        )
    );
    return ComplainListResult.fromJson(response.data);
  }

  Future<ComplainListResult> getOngoing() async {
    const String baseUrl = '$apiUri/complain/ongoing';

    Dio dio = Dio();

    final response = await dio.get(
        baseUrl,
        options: Options(
            followRedirects: false,
            validateStatus: (status) => (status == 200)
        )
    );
    return ComplainListResult.fromJson(response.data);
  }

  Future<ComplainListResult> getComplete() async {
    const String baseUrl = '$apiUri/complain/complete';

    Dio dio = Dio();

    final response = await dio.get(
        baseUrl,
        options: Options(
            followRedirects: false,
            validateStatus: (status) => (status == 200)
        )
    );
    return ComplainListResult.fromJson(response.data);
  }

  Future<ComplainDetailCommonResult> getDetail(int complainId) async {
    const String baseUrl = '$apiUri/complain/detail/{complainId}';

    Dio dio = Dio();

    final response = await dio.get(
      baseUrl.replaceAll('{complainId}', complainId.toString()),
      options: Options(
        followRedirects: false,
        validateStatus: (status) => (status == 200)
      )
    );
    return ComplainDetailCommonResult.fromJson(response.data);
  }
}