import 'package:academic_life/core/networking/http_client.dart';

class DisciplinesRequest extends HttpRequest {
  DisciplinesRequest() : super(url: "/disciplines", method: HttpMethod.get);
}
