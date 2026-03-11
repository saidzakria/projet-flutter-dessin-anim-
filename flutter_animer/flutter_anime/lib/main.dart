import 'package:flutter/material.dart';

void main() {
  runApp(const MangaApp());
}

class MangaApp extends StatelessWidget {
  const MangaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ma Bibliothèque Manga',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
      ),
      home: const MangaHomePage(),
    );
  }
}

class MangaHomePage extends StatelessWidget {
  const MangaHomePage({super.key});

  final List<Map<String, String>> mangas = const [
    {
      'titre': 'Naruto',
      'image': 'https://images.alphacoders.com/134/1341051.png',
      'histoire':
          'Naruto Uzumaki est un jeune ninja du village de Konoha. Porteur du démon renard à neuf queues, il est rejeté par les villageois. Son rêve est de devenir Hokage.',
    },
    {
      'titre': 'One Piece',
      'image': 'https://images.alphacoders.com/133/1330369.png',
      'histoire':
          'Monkey D. Luffy rêve de devenir le Roi des Pirates. Avec son équipage du Chapeau de Paille, il parcourt Grand Line à la recherche du One Piece.',
    },
    {
      'titre': 'Dragon Ball Super',
      'image': 'https://images.alphacoders.com/104/1048597.jpg',
      'histoire':
          'Son Goku continue ses aventures après la défaite de Majin Buu et affronte de nouveaux ennemis venant d’autres univers.',
    },
    {
      'titre': 'L\'Attaque des Titans',
      'image': 'https://images.alphacoders.com/132/1323385.jpeg',
      'histoire':
          'L’humanité vit derrière d’immenses murs pour se protéger des Titans mangeurs d’hommes. Eren Jäger jure de les exterminer.',
    },
    {
      'titre': 'Demon Slayer',
      'image': 'https://images.alphacoders.com/102/1023773.jpg',
      'histoire':
          'Tanjiro Kamado voit sa famille massacrée par un démon. Sa sœur Nezuko survit mais devient démon. Tanjiro rejoint les pourfendeurs de démons.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ma Bibliothèque Manga'),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: mangas.length,
        itemBuilder: (context, index) {
          final manga = mangas[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            elevation: 5,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(15),
                  ),
                  child: Image.network(
                    manga['image']!,
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 200,
                        color: Colors.grey,
                        child: const Icon(Icons.broken_image, size: 50),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        manga['titre']!,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.redAccent,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        manga['histoire']!,
                        style: const TextStyle(fontSize: 16, height: 1.5),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
