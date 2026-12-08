import 'dart:convert';

import 'package:PiliPlus/http/constants.dart';
import 'package:PiliPlus/http/init.dart';
import 'package:PiliPlus/http/loading_state.dart';
import 'package:PiliPlus/models_new/sponsor_block/block_server.dart';
import 'package:dio/dio.dart';

abstract final class SponsorBlockServer {
  static Future<LoadingState<List<BlockServer>>> getServerList() async {
    try {
      final res = await Request().get(
        HttpString.sponsorBlockServerListUrl,
        options: Options(
          followRedirects: true,
        ),
      );
      final data = jsonDecode(res.data as String);
      final servers = [
        for (final e in data['servers'] as List) BlockServer.fromJson(e),
      ];
      return Success(servers);
    } on DioException catch (e) {
      return Error('获取服务器列表失败：${e.message}');
    } on FormatException {
      return const Error('服务器列表格式错误');
    } catch (e) {
      return Error('获取服务器列表失败：$e');
    }
  }
}
