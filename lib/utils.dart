import 'dart:convert';
import 'dart:io';

extension Base64Conversion on List<File>? {
  List<String> toBase64List() {
    if (this == null || this!.isEmpty) return [];
    return this!.map((file) {
      List<int> imageBytes = file.readAsBytesSync();
      return base64Encode(imageBytes);
    }).toList();
  }
}
