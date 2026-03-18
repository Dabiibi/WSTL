import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/app_localizations.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pop Mart Toys',
      locale: const Locale('tl', ''), // Default language (Tagalog)
      supportedLocales: const [
        Locale('tl', ''), // tagalog
        Locale('en', ''), // english
        Locale('es', ''), //spanish
        Locale('ko', ''), //korean
        Locale('zh', ''), //chinese
        Locale('sv', ''), //swedish
        Locale('ms', ''), //malay
        Locale('tr', ''), //turkish
        Locale('fr', ''), //france
        Locale('sr', ''), //serbian
      ],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.translate('home_title')),
      ),
      body: Center(
        child: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const ToyDetailsScreen(),
              ),
            );
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.network(
                'https://down-ph.img.susercontent.com/file/sg-11134201-7qvg3-livj282fa91l50',
                width: 200,
                errorBuilder: (context, error, stackTrace) {
                  return Column(
                    children: const [
                      Icon(Icons.image_not_supported,
                          size: 100, color: Colors.grey),
                      Text(
                        'Image failed to load',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 10),
              Text(
                loc.translate('toy_title'),
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Text(
                loc.translate('tap_message'),
                style: const TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ToyDetailsScreen extends StatelessWidget {
  const ToyDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.translate('details_title')),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.network(
                'https://prod-eurasian-res.popmart.com/default/pucky_01_lF6nJY4D9x_1200x1801.jpg?x-oss-process=image/format,webp',
                width: 250,
                errorBuilder: (context, error, stackTrace) {
                  return Column(
                    children: const [
                      Icon(Icons.image_not_supported,
                          size: 100, color: Colors.grey),
                      Text(
                        'Image failed to load',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 10),
              Text(
                loc.translate('toy_title'),
                style:
                    const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  loc.translate('toy_description'),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text(loc.translate('back_button')),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
