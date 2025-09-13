import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:islami/presentation/main_layout/tabs/time/data/data_source/local/prey_time_local_data_source.dart';
import 'package:islami/presentation/main_layout/tabs/time/data/model/prey_time_response.dart';
import 'package:shared_preferences/shared_preferences.dart';

@Injectable(as: PreyTimeLocalDataSource)
class PreyTimeSharedPreferencesDataSource implements PreyTimeLocalDataSource {
  @override
  Future<PreyTimeResponse> getPreyTime() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    final cachedData = preferences.getString('cached_prey_time');
    if (cachedData != null) {
      return PreyTimeResponse.fromJson(jsonDecode(cachedData));
    }
    throw Exception("No cached prey time data found.");

  }

  @override
  Future<void> savePreyTime(PreyTimeResponse? data) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    preferences.setString('cached_prey_time', jsonEncode(data?.toJson()));
  }
}
