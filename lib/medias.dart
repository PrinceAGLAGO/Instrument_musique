import 'package:flutter/material.dart';
import 'accueil.dart';
import 'categories.dart';
import 'authentification.dart';
import 'main_navigation.dart';

class MediasPage extends StatefulWidget {
  final String? categoryFilter;
  
  const MediasPage({Key? key, this.categoryFilter}) : super(key: key);

  @override
  _MediasPageState createState() => _MediasPageState();
}

class _MediasPageState extends State<MediasPage> {
  String _selectedFilter = 'Tous';
  final List<String> _filterOptions = [
    'Tous',
    'Studio',
    'Équipement',
    'Service',
    'Location',
  ];
  
  // État des likes pour chaque média
  final List<bool> _isLiked = List.filled(6, false);
  
  final List<Map<String, dynamic>> medias = [
    {
      'title': 'Studio d\'enregistrement',
      'image': 'mixage.jpeg',
      'description': 'Studio professionnel équipé',
      'price': '50 000 FCFA/jour',
      'category': 'DJ',
    },
    {
      'title': 'Salle de répétition',
      'image': 'enceinte.jpeg',
      'description': 'Espace acoustique optimisé',
      'price': '25 000 FCFA/jour',
      'category': 'Enceintes',
    },
    {
      'title': 'Équipement DJ complet',
      'image': 'portatif.jpeg',
      'description': 'Tout pour vos événements',
      'price': '75 000 FCFA/jour',
      'category': 'DJ',
    },
    {
      'title': 'Kit de streaming',
      'image': 'micro.jpeg',
      'description': 'Diffusion en haute qualité',
      'price': '30 000 FCFA/jour',
      'category': 'Micros',
    },
    {
      'title': 'Système sonorisation',
      'image': 'basse.jpeg',
      'description': 'Pour concerts et événements',
      'price': '100 000 FCFA/jour',
      'category': 'Guitares',
    },
    {
      'title': 'Studio mixage',
      'image': 'maitre.jpeg',
      'description': 'Post-production audio',
      'price': '40 000 FCFA/jour',
      'category': 'Claviers',
    },
  ];

  List<Map<String, dynamic>> get filteredMedias {
    if (widget.categoryFilter == null) {
      return medias;
    } else {
      return medias.where((media) => media['category'] == widget.categoryFilter).toList();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF90CAF9), // Bleu pâle blanchâtre
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.black),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        ),
        title: const Text(
          'MediaStore',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.black),
            onPressed: () {
              // Action paramètres
            },
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                color: Color(0xFF90CAF9), // Bleu pâle blanchâtre
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CircleAvatar(
                    radius: 30,
                    backgroundImage: AssetImage('assets/images/mediastore.jpeg'),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'MediaStore',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    'Location d\'instruments de musique',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home, color: Color(0xFF90CAF9)),
              title: const Text('Accueil'),
              onTap: () {
                Navigator.pop(context);
                // Navigation vers l'onglet Accueil via MainNavigationPage
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (context) => const MainNavigationPage()),
                  (route) => false,
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.music_note, color: Color(0xFF90CAF9)),
              title: const Text('Instruments'),
              onTap: () {
                Navigator.pop(context);
                // Déjà sur la page Instruments (Medias)
              },
            ),
            ListTile(
              leading: const Icon(Icons.category, color: Color(0xFF90CAF9)),
              title: const Text('Catégories'),
              onTap: () {
                Navigator.pop(context);
                // Navigation vers l'onglet Catégories via MainNavigationPage
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (context) => const MainNavigationPage(initialIndex: 2)),
                  (route) => false,
                );
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text('Déconnexion'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const AuthentificationPage()),
                );
              },
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          // Barre de recherche
          Container(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Rechercher...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[200],
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 15,
                ),
              ),
            ),
          ),
          
          // Contenu principal
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.8,
                ),
                itemCount: filteredMedias.length,
                itemBuilder: (context, index) {
                  final media = filteredMedias[index];
                  return Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Image du média
                        Expanded(
                          flex: 3,
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(12),
                              ),
                              image: DecorationImage(
                                image: AssetImage(
                                  'assets/images/${media['image']}',
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        
                        // Container blanc avec prix
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(
                              color: Colors.grey[300]!,
                              width: 1,
                            ),
                            borderRadius: const BorderRadius.vertical(
                              bottom: Radius.circular(12),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Nom avec icône cœur et nombre
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(
                                    child: Text(
                                      media['title'],
                                      style: const TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  
                                  const SizedBox(width: 4),
                                  
                                  // Icône cœur cliquable avec nombre entre parenthèses
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _isLiked[index] = !_isLiked[index];
                                      });
                                    },
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.favorite_border,
                                          size: 12,
                                          color: _isLiked[index] ? Colors.red[400] : Colors.grey[400],
                                        ),
                                        const SizedBox(width: 2),
                                        Text(
                                          '(24)',
                                          style: TextStyle(
                                            fontSize: 9,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              
                              const SizedBox(height: 4),
                              
                              // Prix dans rectangle orange
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFB74D), // Orange clair
                                  border: Border.all(
                                    color: const Color(0xFFFF9800), // Bordure orange
                                    width: 1,
                                  ),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  media['price'],
                                  style: const TextStyle(
                                    fontSize: 8,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
      
      // Bouton flottant + Nouveau
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Ajouter un nouveau média')),
          );
        },
        backgroundColor: const Color(0xFF2196F3), // Bleu
        child: const Icon(
          Icons.add,
          color: Colors.white,
          size: 28,
        ),
      ),
    );
  }
}
