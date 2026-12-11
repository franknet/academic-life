import 'package:academic_life/core/networking/http_client.dart';
import 'package:academic_life/features/disciplines/data/datasources/disciplines_request.dart';

class DisciplinesApi {
  final HttpClient client;

  DisciplinesApi({required this.client});

  Future<void> importDisciplines(dynamic payload) async {
    final response = await client.request(DisciplinesRequest());
    if (response.isSuccessful) {
      return;
    } else {
      throw Exception('Failed to import disciplines');
    }
  }
}
