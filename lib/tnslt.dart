import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:translator/translator.dart';

class Tnslt extends StatefulWidget {
  const Tnslt({super.key});
  @override
  State<Tnslt> createState() => _TnsltState();
}

class _TnsltState extends State<Tnslt> {
  TextEditingController txt = TextEditingController();
  final GoogleTranslator googleTranslator = GoogleTranslator();
  final FlutterTts flutterTts = FlutterTts();

  String Translatedtext = "";

  String Fromlanguage = "en";

  String Tolanguage = "hi";

  Map<String, dynamic> languages = {
    "Arabic": "ar",
    "chinese": "zh",
    "English": "en",
    "German": "de",
    "Hindi": "hi",
    "korean": "ko",
    "Malyalam": "mlm",
    "Portuguese": "pt",
    "Spanish": "es",
    "Tamil": "ta",
    "Russian": "ru",
  };
  Future<void> translate() async {
    if (txt.text.isEmpty) return;
    var translation = await googleTranslator.translate(
      txt.text,
      from: Fromlanguage,
      to: Tolanguage,
    );
    setState(() {
      Translatedtext = translation.text;
    });
  }
Future<void> voice() async {
  if(txt.text .isNotEmpty){
    await flutterTts.setLanguage(Tolanguage);
    await flutterTts.speak(Translatedtext);
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 245, 163, 191),
      appBar: AppBar(
        title: const Text("TRANSLATOR"),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 224, 233, 241),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 20),
            TextField(
              controller: txt,
              decoration: const InputDecoration(hintText: "Enter text"),
            ),
            SizedBox(width: 20, height: 30),
            Row(
              children: [
                DropdownButton(
                  value: Fromlanguage,
                  items: languages.entries.map((e) {
                    return DropdownMenuItem(child: Text(e.key), value: e.value);
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      Fromlanguage = value.toString();
                    });
                  },
                ),

                SizedBox(width: 20),
                DropdownButton(
                  value: Tolanguage,
                  items: languages.entries.map((e) {
                    return DropdownMenuItem(child: Text(e.key), value: e.value);
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      Tolanguage = value.toString();
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                translate();
              },
              child: Text("Translate"),
            ),
            Text(Translatedtext),
            IconButton(onPressed: () {
              voice();
            }, icon:Icon(Icons.volume_up))
          ],
        ),
      ),
    );
  }
}
