import 'package:asood/core/constants/endpoints.dart';
import 'package:asood/core/http_client/api_client.dart';
import 'package:asood/core/http_client/api_status.dart';
import 'package:asood/locator.dart';
import 'package:dio/dio.dart';
import 'package:talker/talker.dart';

class MarketApiService {
  final DioClient dioClient;
  final Talker talker = locator<Talker>();

  MarketApiService({required this.dioClient});
  // -----------------------------------------------------------
  // REPORT MARKET
  // -----------------------------------------------------------
}
