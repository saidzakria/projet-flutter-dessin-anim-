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
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.red),
      home: const MangaLibrary(),
    );
  }
}

class MangaLibrary extends StatelessWidget {
  const MangaLibrary({super.key});

  // Liste des 5 mangas
  static final List<Map<String, String>> mangaData = [
    {
      'titre': 'Naruto',
      'image': 'https://images.alphacoders.com/134/1341051.png',
      'histoire':
          'Naruto Uzumaki est un jeune ninja du village de Konoha. Porteur du démon renard à neuf queues, il est rejeté par les villageois. Son rêve est de devenir Hokage, le chef du village, pour gagner le respect de tous.',
    },
    {
      'titre': 'One Piece',
      'image': 'https://images.alphacoders.com/133/1330369.png',
      'histoire':
          'Monkey D. Luffy rêve de devenir le Roi des Pirates. Avec son équipage du Chapeau de Paille, il parcourt Grand Line à la recherche du trésor légendaire, le One Piece, laissé par Gold Roger.',
    },
    {
      'titre': 'Dragon Ball Z',
      'image': 'https://images.alphacoders.com/605/605658.jpg',
      'histoire':
          'Cinq ans après son mariage, Son Goku mène une vie paisible avec sa femme et son fils Gohan. Mais la paix est brisée par l\'arrivée des Saiyans, des guerriers venus de l\'espace aux pouvoirs démesurés.',
    },
    {
      'titre': 'L\'Attaque des Titans',
      'image': 'https://images.alphacoders.com/132/1323385.jpeg',
      'histoire':
          'L\'humanité vit retranchée derrière d\'immenses murs pour se protéger de Titans mangeurs d\'hommes. Après la destruction de son village, Eren Jäger jure d\'exterminer tous les Titans jusqu\'au dernier.',
    },
    {
      'titre': 'Demon Slayer',
      'image': 'https://images.alphacoders.com/102/1023773.jpg',
      'histoire':
          'Le jeune Tanjiro voit sa famille massacrée par un démon, sauf sa sœur Nezuko qui est transformée en créature. Il devient pourfendeur de démons pour trouver un remède et rendre son humanité à sa sœur.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ma Bibliothèque Manga'),
        centerTitle: true,
        elevation: 2,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: mangaData.length,
        itemBuilder: (context, index) {
          final manga = mangaData[index];
          return Card(
            clipBehavior: Clip.antiAlias,
            margin: const EdgeInsets.only(bottom: 25),
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Image du manga
                Image.network(
                  manga['image']!,
                  height: 220,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stack) => Container(
                    height: 220,
                    color: Colors.grey[200],
                    child: const Icon(Icons.image_not_supported),
                  ),
                ),
                // Titre et histoire
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        manga['titre']!,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.redAccent,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        "L'histoire :",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        manga['histoire']!,
                        style: const TextStyle(fontSize: 15, height: 1.5),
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
