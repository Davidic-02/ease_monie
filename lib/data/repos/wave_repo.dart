import 'package:dio/dio.dart';
import 'package:ease_monie/data/models/bank_model.dart';
import 'package:ease_monie/data/models/resolve_account_request.dart';
import 'package:ease_monie/data/models/resolve_account_response.dart';
import 'package:ease_monie/data/retrofit/wave_retrofit.dart';

class FlutterwaveRepository{
  final WaveRepoApi api;
  FlutterwaveRepository(String secretKey):
      api = WaveRepoApi(Dio(
        BaseOptions(
          baseUrl: "https://api.flutterwave.com/v3/",
          headers: {
            "Authorization": "Bearer $secretKey",
            "Content-Type": "application/json",
          },
        )
      ));
  Future<BankResponse> getBanks() {
    return api.getBanks();
  }
  Future<ResolveAccountResponse> resolveAccount(ResolveAccountRequest req)
  {
    return api.resolveAccount(req);
  }
}




