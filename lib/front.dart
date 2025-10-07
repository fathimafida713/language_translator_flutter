import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:translator/translator.dart';

class Translate extends StatefulWidget {
  const Translate({super.key});

  @override
  State<Translate> createState() => _TranslateState();
}

class _TranslateState extends State<Translate> {
  TextEditingController translatecontroller = TextEditingController();
  String translatortext = "";
  String fromlang = "en";
  String tolang = "ml";
  GoogleTranslator translator = GoogleTranslator();
  FlutterTts flutterTts = FlutterTts();
  Map<String, String> Languages = {
    "English": "en",
    "Hindi": "hi",
    "Malayalam": "ml",
    "Arabic": "ar",
    "French": "fr",
    "Spanish": "es",
    "Tamil": "ta",
  };
  Future<void> translate() async {
    if (translatecontroller.text.trim().isEmpty) return;
    var translation = await translator.translate(
      translatecontroller.text,
      from: fromlang,
      to: tolang,
    );setState(() {
      translatortext=translation.text;
    });
  }
Future<void>speak ()async{
  if(translatortext.isNotEmpty){await flutterTts.setLanguage(tolang);
  await flutterTts.speak(translatortext);}
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          SizedBox(
            height: 55,
            width: double.infinity,
            child: TextField(
              controller: translatecontroller,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.black),
                ),
              ),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: DropdownButton(
                  value: fromlang,
                  isExpanded: true,
                  items: Languages.entries
                      .map(
                        (entry) => DropdownMenuItem(
                          child: Text("${entry.key}"),
                          value: entry.value,
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      fromlang = value!;
                    });
                  },
                ),
              ),
              Expanded(
                child: DropdownButton(
                  value: tolang,
                  isExpanded: true,
                  items: Languages.entries
                      .map(
                        (entry) => DropdownMenuItem(
                          child: Text("${entry.key}"),
                          value: entry.value,
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      tolang = value!;
                    });
                  },
                ),
              ),
            ],
          ),
          ElevatedButton(onPressed: () {translate();}, child: Text("translate")),
          Text(translatortext),
          ElevatedButton(onPressed: () {speak();}, child: Icon(Icons.volume_up)),
        ],
      ),
    );
  }
}
