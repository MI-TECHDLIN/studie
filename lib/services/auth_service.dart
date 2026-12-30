import 'dart:convert';
import 'dart:math';

import 'package:http/http.dart' as htp;

class AuthService {
  final String baseUrl = 'http://10.0.2.2:8000';

  Future<htp.Response> signup({
    required String fullname,
    required String emailaddress,
    required String password,
  }) async {
    '''

since we are gooing to communicate with the caller of this method the  auth screens we need to rethrow the error so we can always get it
''';
    final url = Uri.parse('$baseUrl/auth/signup');

    try {
      final result = await htp.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'fullname': fullname,
          'email': emailaddress,
          'password': password,
        }),
      );
      if (result.statusCode != 200 && result.statusCode != 201) {
        final servererrror = jsonDecode(result.body);
        throw Exception(servererrror['details']);
      }

      return result;
    } on htp.ClientException catch (e) {
      print('Unexpected error $e');
      rethrow;
    } catch (e) {
      print('an error $e');
      rethrow;
    }
  }

  Future<htp.Response> login({String? email, String? password}) async {
    final url = Uri.parse('$baseUrl/auth/login');

    try {
      final reuslt = await htp.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'password': password}),
      );

      if (reuslt.statusCode != 200 && reuslt.statusCode != 201) {
        final servererror = jsonDecode(reuslt.body);

        throw Exception(servererror['details']);
      }
      return reuslt;
    } on htp.ClientException catch (e) {
      rethrow;
    } catch (e) {
      rethrow;
    }
  }
}
