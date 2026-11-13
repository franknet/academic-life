import 'package:academic_life/core/networking/http_client.dart';
import 'package:academic_life/features/disciplines/data/models/discipline_model.dart';

class DisciplinesApi {
  final HttpClient client;

  DisciplinesApi({required this.client});

  Future<List<DisciplineModel>> getDisciplines() async {
    //TODO: call to data source
    return [];
  }
}
