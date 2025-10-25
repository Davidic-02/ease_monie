import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:ease_monie/data/models/bank_model.dart';
import 'package:ease_monie/data/models/resolve_account_request.dart';
import 'package:ease_monie/data/models/resolve_account_response.dart';

part 'wave_retrofit.g.dart';

@RestApi(baseUrl: "https://api.flutterwave.com/v3/")
abstract class WaveRepoApi {
  factory WaveRepoApi(Dio dio, {String? baseUrl}) = _WaveRepoApi;

  @GET("banks/NG")
  Future<BankResponse> getBanks();

  @POST("accounts/resolve")
  Future<ResolveAccountResponse> resolveAccount(
      @Body() ResolveAccountRequest request,
      );
}