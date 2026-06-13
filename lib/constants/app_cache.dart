// import 'package:shared_preferences/shared_preferences.dart';
//
// class AppCache {
//   static final AppCache _appCache = AppCache._internal();
//   static const isLogin = "isLogin";
//   static const name = "name";
//   static const email = "email";
//   static const mobile = "mobile";
//   static const id = "id";
//   static const userType = "userType";
//   var isInit = false;
//   static const userFormNo = 'userFormNo';
//   static const userPass = 'userPass';
//   static const kFCMToken = 'FCMToken';
//   SharedPreferences? _prefs;
//
//   factory AppCache() {
//     return _appCache;
//   }
//
//   Future<bool> checkInit() async {
//     if (isInit) {
//       return true;
//     } else {
//       _prefs = await SharedPreferences.getInstance();
//       isInit = true;
//
//       return true;
//     }
//   }
//
//   AppCache._internal() {
//     SharedPreferences.getInstance().then((prefs) {
//       _prefs = prefs;
//       isInit = true;
//     });
//   }
//
//   isUserLoggedIn() {
//     return _prefs?.getBool(isLogin) ?? false;
//   }
//
//   clearCache() async {
//     await _prefs?.setBool(isLogin, false);
//     await _prefs?.clear();
//   }
//
//   setLoggedIn() async {
//     await _prefs!.setBool(isLogin, true);
//   }
//
//   setUserType(user) async {
//     await _prefs!.setString(userType, user);
//   }
//
//   getUserType() async {
//     return await _prefs!.getString(userType);
//   }
//
//   setUserName(user) async {
//     await _prefs!.setString(name, user);
//   }
//
//   getUserName() async {
//     var username =await _prefs!.getString(name);
//     return username;
//   }
//
//   setUserEmail(user) async {
//     await _prefs!.setString(email, user);
//   }
//
//   getUserEmail() async {
//     return await _prefs!.getString(email);
//   }
//
//   setUserId(user) async {
//     await _prefs!.setString(id, user);
//   }
//
//   getUserId() async {
//     return await _prefs!.getString(id);
//   }
//
//   setUserMobile(user) async {
//     await _prefs!.setString(mobile, user);
//   }
//
//   getUserMobile() async {
//     return await _prefs!.getString(mobile);
//   }
//
//   Future<bool> logout() async {
//     try {
//       await clearCache();
//       bool result = await _prefs?.setBool(isLogin, false) ?? false;
//       return result; // Return true if logout is successful
//     } catch (e) {
//       return false; // Return false in case of an error
//     }
//   }
//
//
//   saveUserPass(String pass) async {
//     await _prefs?.setString(userPass, pass);
//   }
//
//   getUserPass() async {
//     return await _prefs?.getString(userPass);
//   }
//
//   saveUserFormNo(String formNo) async {
//     await _prefs?.setString(userFormNo, formNo);
//   }
//
//   Future<String> getUserFormNo() async {
//     await checkInit();
//     var token = _prefs?.getString(userFormNo);
//     return token ?? '';
//   }
//
//   Future<void> saveFCMToken(String token) async {
//     await _prefs?.setString(kFCMToken, token);
//   }
//
//   Future<String> getFCMToken() async {
//     var token = _prefs?.getString(kFCMToken) ?? '';
//     return token;
//   }
//
// }



import 'package:shared_preferences/shared_preferences.dart';

class AppCache {
  static final AppCache _appCache = AppCache._internal();
  static const isLogin = "isLogin";
  static const name = "name";
  static const email = "email";
  static const mobile = "mobile";
  static const id = "id";
  static const userType = "userType";
  var isInit = false;
  static const userFormNo = 'userFormNo';
  static const userPass = 'userPass';
  static const kFCMToken = 'FCMToken';
  static const acceptPolicy = "acceptPolicy";
  SharedPreferences? _prefs;

  factory AppCache() {
    return _appCache;
  }

  Future<bool> checkInit() async {
    if (isInit) {
      return true;
    } else {
      _prefs = await SharedPreferences.getInstance();
      isInit = true;

      return true;
    }
  }

  AppCache._internal() {
    SharedPreferences.getInstance().then((prefs) {
      _prefs = prefs;
      isInit = true;
    });
  }
  setAcceptPolicy(String policy) async {
    await _prefs?.setString(acceptPolicy, policy);
  }

  Future<String> getAcceptPolicy() async {
    return _prefs?.getString(acceptPolicy) ?? "N";
  }

  isUserLoggedIn() {
    return _prefs?.getBool(isLogin) ?? false;
  }

  clearCache() async {
    await _prefs?.setBool(isLogin, false);
    await _prefs?.clear();
  }

  setLoggedIn() async {
    await _prefs!.setBool(isLogin, true);
  }

  setUserType(user) async {
    await _prefs!.setString(userType, user);
  }

  getUserType() async {
    return await _prefs!.getString(userType);
  }

  setUserName(user) async {
    await _prefs!.setString(name, user);
  }

  getUserName() async {
    var username =await _prefs!.getString(name);
    return username;
  }

  setUserEmail(user) async {
    await _prefs!.setString(email, user);
  }

  getUserEmail() async {
    return await _prefs!.getString(email);
  }

  setUserId(user) async {
    await _prefs!.setString(id, user);
  }

  getUserId() async {
    return await _prefs!.getString(id);
  }

  setUserMobile(user) async {
    await _prefs!.setString(mobile, user);
  }

  getUserMobile() async {
    return await _prefs!.getString(mobile);
  }

  // Future<bool> logout() async {
  //   try {
  //     await clearCache();
  //     bool result = await _prefs?.setBool(isLogin, false) ?? false;
  //     return result; // Return true if logout is successful
  //   } catch (e) {
  //     return false; // Return false in case of an error
  //   }
  // }


  Future<bool> logout() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // Clear all saved data
      await prefs.clear();

      // Optionally set logout flag AFTER clearing, if needed by your flow
      await prefs.setBool('wasLoggedOut', true);

      return true;
    } catch (e) {
      return false;
    }
  }



  saveUserPass(String pass) async {
    await _prefs?.setString(userPass, pass);
  }

  getUserPass() async {
    return await _prefs?.getString(userPass);
  }

  saveUserFormNo(String formNo) async {
    await _prefs?.setString(userFormNo, formNo);
  }

  Future<String> getUserFormNo() async {
    await checkInit();
    var token = _prefs?.getString(userFormNo);
    return token ?? '';
  }

  Future<void> saveFCMToken(String token) async {
    await _prefs?.setString(kFCMToken, token);
  }

  Future<String> getFCMToken() async {
    var token = _prefs?.getString(kFCMToken) ?? '';
    return token;
  }

}