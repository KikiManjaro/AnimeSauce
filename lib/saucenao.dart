import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart';

class Saucenao {
  final String apiKey;
  final bool enableRename = false;
  final String minsim = '80!';

  final String url;

  Saucenao({this.apiKey = ""})
      : url = 'https://saucenao.com/search.php?output_type=2&numres=1&minsim='
            '80!&dbmask=999&api_key=' +
            apiKey;

  Future<Response> sendRequest(File img) async {
    var request = MultipartRequest('POST', Uri.parse(url));
    request.files.add(MultipartFile(
        'file', img.readAsBytes().asStream(), img.lengthSync(),
        filename: img.path.split("/").last));
    var streamedResponse = await request.send();
    return await Response.fromStream(streamedResponse);
  }

  Future<Map<String, dynamic>> search(File img) async {
    Response response = await sendRequest(img);
    if (response.statusCode < 400) {
      return jsonDecode(response.body) as Map<String, dynamic>;
    } else {
      return null;
    }
  }

  Future<String> imgToB64img(File img) async {
    List<int> imageBytes = img.readAsBytesSync();
    return base64Encode(imageBytes);
  }
}
