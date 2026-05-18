import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:translator/translator.dart';
import 'package:flutter_animate/flutter_animate.dart';

class Tnslt extends StatefulWidget {
  const Tnslt({super.key});
  @override
  State<Tnslt> createState() => _TnsltState();
}

class _TnsltState extends State<Tnslt> {
  final TextEditingController txt = TextEditingController();
  final GoogleTranslator googleTranslator = GoogleTranslator();
  final FlutterTts flutterTts = FlutterTts();

  String Translatedtext = "";
  String Fromlanguage = "en";
  String Tolanguage = "hi";
  bool isLoading = false;
  double _swapRotation = 0.0;

  final Map<String, String> languages = {
    "Arabic": "ar",
    "Chinese": "zh",
    "English": "en",
    "German": "de",
    "Hindi": "hi",
    "Korean": "ko",
    "Malayalam": "ml",
    "Portuguese": "pt",
    "Spanish": "es",
    "Tamil": "ta",
    "Russian": "ru",
  };

  @override
  void initState() {
    super.initState();
    txt.addListener(() {
      setState(() {}); // Rebuild to update character count and clear button
    });
  }

  @override
  void dispose() {
    txt.dispose();
    super.dispose();
  }

  Future<void> translate() async {
    if (txt.text.trim().isEmpty) return;
    setState(() {
      isLoading = true;
    });
    try {
      var translation = await googleTranslator.translate(
        txt.text,
        from: Fromlanguage,
        to: Tolanguage,
      );
      setState(() {
        Translatedtext = translation.text;
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Translation failed: $e"),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
        ),
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> voice() async {
    if (Translatedtext.isNotEmpty) {
      await flutterTts.setLanguage(Tolanguage);
      await flutterTts.speak(Translatedtext);
    }
  }

  void swapLanguages() {
    setState(() {
      String temp = Fromlanguage;
      Fromlanguage = Tolanguage;
      Tolanguage = temp;
      _swapRotation += 0.5; // Half turn (180 degrees)
    });
    if (txt.text.trim().isNotEmpty) {
      translate();
    }
  }

  void copyToClipboard() {
    if (Translatedtext.isNotEmpty) {
      Clipboard.setData(ClipboardData(text: Translatedtext));
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Copied to clipboard"),
          behavior: SnackBarBehavior.floating,
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0F0C20), // Dark space blue
              Color(0xFF15102A), // Deep indigo
              Color(0xFF06040A), // Near black
            ],
            stops: [0.1, 0.6, 1.0],
          ),
        ),
        child: Stack(
          children: [
            // Ambient glowing orbs
            Positioned(
              top: -80,
              left: -80,
              child: Container(
                width: 250,
                height: 250,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF6366F1).withOpacity(0.12),
                      blurRadius: 90,
                      spreadRadius: 45,
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              bottom: 100,
              right: -80,
              child: Container(
                width: 280,
                height: 280,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFD946EF).withOpacity(0.08),
                      blurRadius: 100,
                      spreadRadius: 50,
                    ),
                  ],
                ),
              ),
            ),
            
            // Main content
            SafeArea(
              child: CustomScrollView(
                slivers: [
                  // Elegant Transparent AppBar
                  SliverAppBar(
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                    pinned: true,
                    centerTitle: true,
                    title: ShaderMask(
                      shaderCallback: (bounds) => const LinearGradient(
                        colors: [Color(0xFFE2E8F0), Colors.white],
                      ).createShader(bounds),
                      child: const Text(
                        "LingoFlow",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 2.0,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  // Content Body
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        const SizedBox(height: 10),

                        // Input Card Container
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.04),
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.08),
                              width: 1,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 15,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                TextField(
                                  controller: txt,
                                  maxLines: 5,
                                  minLines: 3,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    color: Colors.white,
                                    height: 1.4,
                                  ),
                                  decoration: InputDecoration(
                                    hintText: "Enter text to translate...",
                                    hintStyle: TextStyle(
                                      color: Colors.white.withOpacity(0.35),
                                      fontSize: 18,
                                    ),
                                    border: InputBorder.none,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "${txt.text.length} characters",
                                      style: TextStyle(
                                        color: Colors.white.withOpacity(0.3),
                                        fontSize: 12,
                                      ),
                                    ),
                                    if (txt.text.isNotEmpty)
                                      IconButton(
                                        onPressed: () {
                                          txt.clear();
                                          setState(() {
                                            Translatedtext = "";
                                          });
                                        },
                                        icon: Icon(
                                          Icons.clear_rounded,
                                          color: Colors.white.withOpacity(0.5),
                                          size: 20,
                                        ),
                                        tooltip: "Clear input",
                                      ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        )
                            .animate()
                            .fade(duration: 500.ms)
                            .slideY(begin: 0.1, end: 0, curve: Curves.easeOutQuad),

                        const SizedBox(height: 20),

                        // Language Selector Row
                        Row(
                          children: [
                            // Source Language Dropdown
                            Expanded(
                              child: Container(
                                height: 56,
                                padding: const EdgeInsets.symmetric(horizontal: 16),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.04),
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: Colors.white.withOpacity(0.08),
                                    width: 1,
                                  ),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    value: Fromlanguage,
                                    dropdownColor: const Color(0xFF1E1B4B),
                                    icon: Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      color: Colors.white.withOpacity(0.6),
                                    ),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    items: languages.entries.map((e) {
                                      return DropdownMenuItem<String>(
                                        value: e.value,
                                        child: Text(e.key),
                                      );
                                    }).toList(),
                                    onChanged: (value) {
                                      if (value != null) {
                                        setState(() {
                                          Fromlanguage = value;
                                        });
                                      }
                                    },
                                  ),
                                ),
                              ),
                            ),

                            // Swap Button
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                              child: InkWell(
                                onTap: swapLanguages,
                                borderRadius: BorderRadius.circular(50),
                                child: AnimatedRotation(
                                  turns: _swapRotation,
                                  duration: const Duration(milliseconds: 300),
                                  child: Container(
                                    width: 48,
                                    height: 48,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      gradient: const LinearGradient(
                                        colors: [
                                          Color(0xFF6366F1),
                                          Color(0xFFD946EF),
                                        ],
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: const Color(0xFF6366F1).withOpacity(0.3),
                                          blurRadius: 10,
                                          offset: const Offset(0, 4),
                                        ),
                                      ],
                                    ),
                                    child: const Icon(
                                      Icons.swap_horiz_rounded,
                                      color: Colors.white,
                                      size: 26,
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            // Target Language Dropdown
                            Expanded(
                              child: Container(
                                height: 56,
                                padding: const EdgeInsets.symmetric(horizontal: 16),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.04),
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: Colors.white.withOpacity(0.08),
                                    width: 1,
                                  ),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    value: Tolanguage,
                                    dropdownColor: const Color(0xFF1E1B4B),
                                    icon: Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      color: Colors.white.withOpacity(0.6),
                                    ),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    items: languages.entries.map((e) {
                                      return DropdownMenuItem<String>(
                                        value: e.value,
                                        child: Text(e.key),
                                      );
                                    }).toList(),
                                    onChanged: (value) {
                                      if (value != null) {
                                        setState(() {
                                          Tolanguage = value;
                                        });
                                      }
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ],
                        )
                            .animate()
                            .fade(duration: 500.ms, delay: 100.ms)
                            .slideY(begin: 0.1, end: 0, curve: Curves.easeOutQuad),

                        const SizedBox(height: 24),

                        // Action Button
                        InkWell(
                          onTap: isLoading ? null : translate,
                          borderRadius: BorderRadius.circular(16),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            height: 56,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFF6366F1),
                                  Color(0xFFD946EF),
                                ],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFF6366F1).withOpacity(0.4),
                                  blurRadius: 15,
                                  offset: const Offset(0, 6),
                                ),
                              ],
                            ),
                            alignment: Alignment.center,
                            child: isLoading
                                ? const SizedBox(
                                    width: 24,
                                    height: 24,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2.5,
                                    ),
                                  )
                                : const Text(
                                    "Translate",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 1.2,
                                    ),
                                  ),
                          ),
                        )
                            .animate()
                            .fade(duration: 500.ms, delay: 200.ms)
                            .slideY(begin: 0.1, end: 0, curve: Curves.easeOutQuad),

                        const SizedBox(height: 24),

                        // Output Card (shows when not empty or translates)
                        if (Translatedtext.isNotEmpty || isLoading)
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.04),
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(
                                color: Colors.white.withOpacity(0.08),
                                width: 1,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2),
                                  blurRadius: 15,
                                  offset: const Offset(0, 8),
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "TRANSLATION",
                                        style: TextStyle(
                                          color: const Color(0xFF6366F1),
                                          fontSize: 12,
                                          fontWeight: FontWeight.w900,
                                          letterSpacing: 1.5,
                                        ),
                                      ),
                                      Row(
                                        children: [
                                          IconButton(
                                            onPressed: copyToClipboard,
                                            icon: Icon(
                                              Icons.copy_rounded,
                                              color: Colors.white.withOpacity(0.6),
                                              size: 20,
                                            ),
                                            tooltip: "Copy text",
                                          ),
                                          IconButton(
                                            onPressed: voice,
                                            icon: Icon(
                                              Icons.volume_up_rounded,
                                              color: Colors.white.withOpacity(0.6),
                                              size: 20,
                                            ),
                                            tooltip: "Speak translation",
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  const Divider(color: Colors.white10),
                                  const SizedBox(height: 8),
                                  isLoading
                                      ? Center(
                                          child: Padding(
                                            padding: const EdgeInsets.all(20),
                                            child: SizedBox(
                                              width: 30,
                                              height: 30,
                                              child: CircularProgressIndicator(
                                                strokeWidth: 2,
                                                color: Colors.white.withOpacity(0.4),
                                              ),
                                            ),
                                          ),
                                        )
                                      : SelectableText(
                                          Translatedtext,
                                          style: const TextStyle(
                                            fontSize: 20,
                                            color: Colors.white,
                                            height: 1.4,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                ],
                              ),
                            ),
                          )
                              .animate()
                              .fade(duration: 400.ms)
                              .slideY(begin: 0.1, end: 0, curve: Curves.easeOutQuad),
                      ]),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
