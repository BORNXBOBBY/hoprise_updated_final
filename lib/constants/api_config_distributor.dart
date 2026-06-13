// import 'dart:convert';
//
// class ApiConfig {
//   static const String username = 'admin_api';
//   static const String password = 'adila#\$&api_Dayjoy987';
//
//   static String getBasicAuth() {
//     return 'Basic ' + base64Encode(utf8.encode('$username:$password'));
//   }
// }
//
///
import 'dart:convert';

class ApiConfig {
  static const String username = 'hoperise_apibhl';
  static const String password = 'hoperise\$forapibhl';

  static String getBasicAuth() {
    return 'Basic ' + base64Encode(utf8.encode('$username:$password'));
  }
}
