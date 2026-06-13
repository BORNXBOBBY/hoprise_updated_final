import 'package:payu_checkoutpro_flutter/PayUConstantKeys.dart';
//Remove this plugin when you implement the salt at your server..
import 'package:crypto/crypto.dart';
import 'dart:convert';

class HashService   {
//Find the test credentials from dev guide: https://devguide.payu.in/flutter-sdk-integration/getting-started-flutter-sdk/mobile-sdk-test-environment/
//Keep the hash in backend for Security reasons.
  static const merchantSalt = "MIIEvAIBADANBgkqhkiG9w0BAQEFAASCBKYwggSiAgEAAoIBAQDaQ0nm7TElHO9JAFy/3zQOehnNf+CdFNpnigqXOD6fml2swAtoZxe7dudGpYPicTru7WAi5WVkrZAnN6osqXq9cSvr27Sk5Dx7aQ4j6rz7pzHPfasbf46ANMaxOspKNuB+gV39+WBD81btcfcC/Fyn4CRLpJA5CC/vkGJ5k9c2lJlyETq7x3QrHajbFytIQYL4kmaUW/B1hMLb0DH28tvkX3uHoHnDXFuiig0TqUyXOa7jop5Fr8pN7rlBHeafTkq53ROzLujqN81LG4/bcruB6DSTjziUdbhpukHoYNijToHzk0Jwulji3xDRhQ18oZYASJC374dXht4Y5geXGxfFAgMBAAECggEAKyRFxUl4/1b6zTkvHBXoWjw0QXRXV3U5vmGAumc5qZ5/iZfkKVzHShy0ljg9G1M6TOPKrtsc8YuFBNtx3aYaRrvJ7LLewAEFG3emfd72P9/KbrLuUV8jMaA87ecq+QRj112G0J6sMoI02nY+Vu6++cfKJNGAWGWP5BBsBo/8aCMVutAmE8F68jeVzhVhlOn2yWIvYVnTlOb5bOBM7/JlMNdxQY1jzvhgdrZOf7Hxs9XEkk0aPnoWptM+/Pj13iQbTuj7FNr7wXF10GaywjJ/34eb1FRz+E9OatlhBvrTfJrAmlPS9DwBzXTpMk6snMP8l3b7j4v1+12ApeKPrlqYeQKBgQD0GD26E1bVmLbiEjlBR6INvh/7sGqm8kbGCRcjk9cbWgjkDej0gKFSqdXYz81UMDUcEd0X/i/A6iglL/xNIpgmwdPGX/lmGBBdN6fcCGgfxT7RAoxs3HCA3HEfcPL2Jp5C9nHDZ0YygzXjzY/S+MJfZE8IImaqRFKf7t+Qu/DtgwKBgQDk6IMNfEzBwTAdHNU5rY0p/JJq0g258gSrrq6V/Z9s17bzT4gQdW/UxxXifSk2igwJHWNp/PNOqHijyxhLca9GLU9Csjl9rJ8Ns8ro95OjZ3UIG6g9Qe+A8h3bl5DGjfS31VI+fggrFnKKROYw6/exESI5NWGLyVfQiQ7F4xBrFwKBgFsx91XexdF1hdY+or996NCjmMVq6t3GpKR2Xvu+z137rFivzboTmLIOm8OuF3N9s0nybpz5LZQwp6EFJYkYBKpuPhXeY4o+MVbyZTdyuJwuEEL8ZcSCM1Ihie4KP+uxD+3Kr0QnAHX8yZR7h2F16QDEtDZAzASPFCOGlmY3oVLLAoGACyReLKveOJgktWYP4uzVsDOBFP4AeQqUu56XFOnxdqTRXOqEHvj4Zo0CPbIF7Yeuqkrp6eDMHwoIRUC/f/yaoXnXH9H5Bmr+mvYjbE+QuiVxBuIBwGmTNN2UInowK9oBDWmuxSfxUdeX368W3U6/EblZxxsYEmvMgHQLagpxZCUCgYAxnunKpVlKWgJTg6HzK0w7Pg4BCGVpZbFarFmsk7EoHwI5JtNrKl1VUJe7Mg6lyNCSxi46Vd+5zreOmcljWUoUPqgLaecSNFqGaDwG0l2XgcQATSXYxc8gE+7aVZ7TJLKO7QR1T74BHzGPyF2VbhJdIAK/uuIAOsinQnW1xldfaQ==";// Add you Salt here.
  static const merchantSecretKey = "h9zbzR";// Add Merchant Secrete Key - Optional
//   static const merchantSalt = "6hnptp2rI9oKGV1cenHU3wojJPtQvQSJ";
//   static const merchantSecretKey = "oPZyyB";
  static Map generateHash(Map response) {


    var hashName = response[PayUHashConstantsKeys.hashName];
    var hashStringWithoutSalt = response[PayUHashConstantsKeys.hashString];
    var hashType = response[PayUHashConstantsKeys.hashType];
    var postSalt = response[PayUHashConstantsKeys.postSalt];

    var hash = "";

    if (hashType == PayUHashConstantsKeys.hashVersionV2) {
      hash = getHmacSHA256Hash(hashStringWithoutSalt, merchantSalt);
    } else if (hashName == PayUHashConstantsKeys.mcpLookup) {
      hash = getHmacSHA1Hash(hashStringWithoutSalt, merchantSecretKey);
    } else {
      var hashDataWithSalt = hashStringWithoutSalt + merchantSalt;
      if (postSalt != null) {
        hashDataWithSalt = hashDataWithSalt + postSalt;
      }
      hash = getSHA512Hash(hashDataWithSalt);
    }
    //Don't use this method, get the hash from your backend.
    var finalHash = {hashName: hash};
    return finalHash;
  }

  //Don't use this method get the hash from your backend.
  static String getSHA512Hash(String hashData) {
    var bytes = utf8.encode(hashData); // data being hashed
    var hash = sha512.convert(bytes);
    return hash.toString();
  }

  //Don't use this method get the hash from your backend.
  static String getHmacSHA256Hash(String hashData, String salt) {
    var key = utf8.encode(salt);
    var bytes = utf8.encode(hashData);
    final hmacSha256 = Hmac(sha256, key)
        .convert(bytes)
        .bytes;
    final hmacBase64 = base64Encode(hmacSha256);
    return hmacBase64;
  }

  static String getHmacSHA1Hash(String hashData, String salt) {
    var key = utf8.encode(salt);
    var bytes = utf8.encode(hashData);
    var hmacSha1 = Hmac(sha1, key); // HMAC-SHA1
    var hash = hmacSha1.convert(bytes);
    return hash.toString();
  }
}
