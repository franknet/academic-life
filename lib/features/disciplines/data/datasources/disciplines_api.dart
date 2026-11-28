import 'package:academic_life/core/networking/http_client.dart';
import 'package:academic_life/features/disciplines/data/datasources/disciplines_request.dart';
import 'package:academic_life/features/disciplines/data/models/discipline_model.dart';

class DisciplinesApi {
  final HttpClient client;

  DisciplinesApi({required this.client});

  Future<List<DisciplineModel>> getDisciplines() async {
    final response = await client.request(DisciplinesRequest());
    if (response.isSuccessful) {
      return List<DisciplineModel>.from(
        response.data.map((x) => DisciplineModel.fromJson(x)),
      );
    } else {
      throw Exception('Failed to load disciplines');
    }
  }
}
