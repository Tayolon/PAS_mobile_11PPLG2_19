import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_19/customitem/model_tvshow.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class TvController extends GetxController {
  RxList<Tvshow> shows = <Tvshow>[].obs;

  Future<void> fetchTvShows() async {
    final response = await http.get(Uri.parse("https://api.tvmaze.com/shows"));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      // ---------- THIS IS WHERE YOU PUT IT ----------
      shows.value = data
          .map<Tvshow>((e) => Tvshow.fromJson(e as Map<String, dynamic>))
          .toList();
    } else {
      print("Error fetching shows");
    }
  }
}