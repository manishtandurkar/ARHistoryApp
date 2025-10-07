import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ARModelPage extends StatelessWidget {
  final List<Map<String, String>> arModels = [
    {
      'title': 'Qutub Minar',
      'url': 'https://sketchfab.com/models/8f3c5cfc942c4e338cc5caef6193f5f9/embed',
    },
    {
      'title': 'Taj Mahal',
      'url': 'https://sketchfab.com/models/33149233cefd492b9abdd50fe5a8c921/embed',
    },
    {
      'title': 'India Gate',
      'url': 'https://sketchfab.com/models/59fe55328271479d82acb65310178d99/embed',
    },
    {
      'title': 'Red Fort',
      'url': 'https://sketchfab.com/models/bfde286898e94fd6bd44570df4669a8c/embed',
    },
    {
      'title': 'Hampi Stone Chariot',
      'url': 'https://sketchfab.com/models/dfaf413f0ce845a3b798b0bb4079962a/embed',
    },
  ];

  ARModelPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AR Visualizations'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: arModels.length,
        itemBuilder: (context, index) {
          final monument = arModels[index];
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: ElevatedButton(
              onPressed: () => launchUrl(Uri.parse(monument['url']!)),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                monument['title']!,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          );
        },
      ),
    );
  }
}
