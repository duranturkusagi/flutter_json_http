import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_json_http/araba_model.dart';

class LocalJson extends StatefulWidget {
  const LocalJson({super.key});

  @override
  State<LocalJson> createState() => _LocalJsonState();
}

class _LocalJsonState extends State<LocalJson> {
  String _title = "Local Json İşlemleri";

  late final Future<List<Araba>> _listeyiDoldur;

  @override
  void initState() {
    super.initState();
    _listeyiDoldur = arabalarJsonOku();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_title)),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            _title = "Buton Tıklandı";
          });
        },
      ),
      body: FutureBuilder<List<Araba>>(
        future: _listeyiDoldur,
        initialData: [
          Araba(
            arabaAdi: "aaa",
            ulke: "sad",
            kurulusYil: 1988,
            model: [Model(modelAdi: "a", fiyat: 52, benzinli: false)],
          ),
        ],
        builder: (BuildContext context, AsyncSnapshot snapshot) {
          if (snapshot.hasData) {
            List<Araba> arabaListesi = snapshot.data;
            return ListView.builder(
              itemCount: arabaListesi.length,
              itemBuilder: (BuildContext context, int index) {
                Araba oankiAraba = arabaListesi[index];
                return ListTile(
                  title: Text(oankiAraba.arabaAdi),
                  subtitle: Text(oankiAraba.ulke),
                  leading: CircleAvatar(
                    child: Text(oankiAraba.model[0].fiyat.toString()),
                  ),
                );
              },
            );
          } else if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          } else {
            return Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }

  Future<List<Araba>> arabalarJsonOku() async {
    try {
      String okunanString = await DefaultAssetBundle.of(
        context,
      ).loadString("assets/data/arabalar.json");

      var jsonObject = jsonDecode(okunanString);
      /*
    debugPrint(okunanString);
    debugPrint("********************");
    List arabaListesi = jsonObject;
    debugPrint(arabaListesi[0]["model"][1]["fiyat"].toString());
    */
      List<Araba> tumArabalar = (jsonObject as List)
          .map((e) => Araba.fromJson(e))
          .toList();
      debugPrint(tumArabalar[0].arabaAdi);

      return tumArabalar;
    } catch (e) {
      debugPrint(e.toString());
      return Future.error(e.toString());
    }
  }
}
