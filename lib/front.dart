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
  bool _translatePressed = false;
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
      appBar: AppBar(
        title: Row(
          children: [
            Hero(
              tag: 'appIconHero',
              child: Icon(
                Icons.translate,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(width: 8),
            const Text("Language Translator"),
          ],
        ),
        centerTitle: true,
      ),
      body: Container(height: double.infinity,width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFE8F5E9), // light green 50
              Color(0xFFC8E6C9), // light green 100
              Color(0xFFA5D6A7), // light green 200
            ],
          ),
        ),
        child: LayoutBuilder(
        builder: (context, constraints) {
            final double width = constraints.maxWidth;
            final bool isSmall = width < 600;
            final bool isMedium = width >= 600 && width < 1024;
            final bool isLarge = width >= 1024;
            final bool isTwoColumn = isLarge;
          final EdgeInsets pagePadding = EdgeInsets.symmetric(
              horizontal: isSmall ? 12 : isMedium ? 24 : 40,
            vertical: 16,
          );

            final double maxContentWidth = isLarge ? 1200 : 900;

          Widget languageSelectors = LayoutBuilder(
            builder: (context, c) {
              final bool compact = c.maxWidth < 480;
              final Widget from = DropdownButtonFormField<String>(
                value: fromlang,
                decoration: const InputDecoration(
                  labelText: "From",
                ),
                items: Languages.entries
                    .map(
                      (entry) => DropdownMenuItem<String>(
                        value: entry.value,
                        child: Text("${entry.key}"),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value == null) return;
                  setState(() {
                    fromlang = value;
                  });
                },
              );
              final Widget to = DropdownButtonFormField<String>(
                value: tolang,
                decoration: const InputDecoration(
                  labelText: "To",
                ),
                items: Languages.entries
                    .map(
                      (entry) => DropdownMenuItem<String>(
                        value: entry.value,
                        child: Text("${entry.key}"),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value == null) return;
                  setState(() {
                    tolang = value;
                  });
                },
              );

              if (compact) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    from,
                    const SizedBox(height: 12),
                    Align(
                      alignment: Alignment.center,
                      child: Icon(Icons.swap_vert,
                          color: Theme.of(context).colorScheme.primary),
                    ),
                    const SizedBox(height: 12),
                    to,
                  ],
                );
              }

              return Row(
                children: [
                  Expanded(child: from),
                  const SizedBox(width: 12),
                  Icon(Icons.swap_horiz,
                      color: Theme.of(context).colorScheme.primary),
                  const SizedBox(width: 12),
                  Expanded(child: to),
                ],
              );
            },
          );

          Widget inputArea = TextField(
            controller: translatecontroller,
            maxLines: 5,
            minLines: 3,
            decoration: const InputDecoration(
              labelText: "Enter text to translate",
              hintText: "Type something...",
            ),
          );

          Widget actions = LayoutBuilder(
            builder: (context, c) {
              final bool stackButtons = c.maxWidth < 420;
              final Widget translateBtn = Listener(
                onPointerDown: (_) => setState(() => _translatePressed = true),
                onPointerUp: (_) => setState(() => _translatePressed = false),
                child: AnimatedScale(
                  scale: _translatePressed ? 0.97 : 1.0,
                  duration: const Duration(milliseconds: 120),
                  curve: Curves.easeOut,
                  child: ElevatedButton.icon(
                    onPressed: () async {
                      await translate();
                      setState(() {});
                    },
                    icon: const Icon(Icons.translate),
                    label: const Text("Translate"),
                  ),
                ),
              );
              final Widget clearBtn = OutlinedButton.icon(
                onPressed: () {
                  translatecontroller.clear();
                  setState(() {
                    translatortext = "";
                  });
                },
                icon: const Icon(Icons.clear),
                label: const Text("Clear"),
              );

              if (stackButtons) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    translateBtn,
                    const SizedBox(height: 10),
                    clearBtn,
                  ],
                );
              }

              return Row(
                children: [
                  Expanded(child: translateBtn),
                  const SizedBox(width: 12),
                  clearBtn,
                ],
              );
            },
          );

          Widget resultCard = Card(
            elevation: 6,
            shadowColor: Colors.black12,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 250),
                      switchInCurve: Curves.easeOut,
                      switchOutCurve: Curves.easeIn,
                      transitionBuilder: (child, animation) => FadeTransition(
                        opacity: animation,
                        child: child,
                      ),
                      child: translatortext.isEmpty
                          ? Text(
                              "Your translation will appear here",
                              key: const ValueKey("placeholder"),
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(color: Colors.black54),
                            )
                          : Text(
                              translatortext,
                              key: const ValueKey("result"),
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Tooltip(
                    message: "Speak",
                    child: IconButton(
                      onPressed: translatortext.isEmpty ? null : speak,
                      icon: const Icon(Icons.volume_up),
                    ),
                  ),
                ],
              ),
            ),
          );

          Widget content = ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxContentWidth),
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.97, end: 1.0),
              duration: const Duration(milliseconds: 350),
              curve: Curves.easeOut,
              builder: (context, value, child) {
                return Transform.scale(
                  scale: value,
                  child: child,
                );
              },
              child: Card(
                elevation: 10,
                shadowColor: Colors.black12,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: isTwoColumn
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  languageSelectors,
                                  const SizedBox(height: 16),
                                  inputArea,
                                  const SizedBox(height: 16),
                                  actions,
                                ],
                              ),
                            ),
                            const SizedBox(width: 16),
                            SizedBox(
                              width: 1,
                              height: 280,
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  color: Colors.black.withOpacity(0.06),
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  resultCard,
                                ],
                              ),
                            ),
                          ],
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            languageSelectors,
                            const SizedBox(height: 16),
                            inputArea,
                            const SizedBox(height: 16),
                            actions,
                            const SizedBox(height: 16),
                            resultCard,
                          ],
                        ),
                ),
              ),
            ),
          );

          return SingleChildScrollView(
            padding: pagePadding,
            child: Align(
              alignment: Alignment.topCenter,
              child: content,
            ),
          );
        },
        ),
      ),
    );
  }
}
