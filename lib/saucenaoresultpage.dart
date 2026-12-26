import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SaucenaoResultPage extends StatefulWidget {
  final Map<String, dynamic> data;
  final String thumbURL;
  final String similarity;

  SaucenaoResultPage(Map<String, dynamic> json, {Key key})
      : data = json["results"][0]["data"] as Map<String, dynamic>,
        thumbURL = json["results"][0]["header"]["thumbnail"] as String,
        similarity = json["results"][0]["header"]["similarity"] as String,
        super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _SaucenaoResultPage();
  }
}

class _SaucenaoResultPage extends State<SaucenaoResultPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff393e46),
      appBar: AppBar(
          backgroundColor: Color(0xff222831),
          centerTitle: true,
          title: Text("Anime Sauce")),
      body: Container(
        color: Color(0xff393e46),
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
                minHeight: MediaQuery.of(context).size.height - 120),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: getMainList(),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> getMainList() {
    final data = widget.data;
    final thumbURL = widget.thumbURL;
    final similarity = widget.similarity;

    List<Widget> widgetList = [];
    widgetList.add(
      Center(
        child: Text("We also found this :",
            style: TextStyle(
                color: Color(0xffeeeeee),
                fontSize: 26,
                fontWeight: FontWeight.bold)),
      ),
    );
    widgetList.add(
      Center(
        child: Image(
          image: ResizeImage(NetworkImage(thumbURL), height: 400),
        ),
      ),
    );
    widgetList.add(
      Center(
        child: Text("similarity : " + similarity,
            style: TextStyle(color: Color(0xffeeeeee))),
      ),
    );
    for (var key in data.keys) {
      if (key != null && data[key] != null) {
        if (key == "ext_urls") {
          for (String url in data[key]) {
            widgetList.add(
              Center(
                child: TextButton(
                  onPressed: () {
                    return launchUrl(url);
                  },
                  style: TextButton.styleFrom(
                    backgroundColor: Color(0xff222831),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18.0),
                        side: BorderSide(color: Color(0xff222831))),
                    minimumSize: Size(0, 40),
                  ),
                  child: Text(url, style: TextStyle(color: Color(0xffeeeeee))),
                ),
              ),
            );
          }
        } else {
          widgetList.add(
            Center(
              child: Text(key + " : " + data[key].toString(),
                  style: TextStyle(color: Color(0xffeeeeee))),
            ),
          );
        }
      }
    }
    return widgetList;
  }

  Future<void> launchUrl(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw "Could not launch $url";
    }
  }
}
