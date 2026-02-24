import 'package:flutter/material.dart';

void main() {
  runApp(const WanderBeanApp());
}

class WanderBeanApp extends StatelessWidget {
  const WanderBeanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'WanderBean',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        primaryColor: Colors.brown[800],
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0.5,
          iconTheme: IconThemeData(color: Colors.black),
        ),
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.brown),
        useMaterial3: true,
      ),
      home: MainScreen(),
    );
  }
}

class MainScreen extends StatelessWidget {
  MainScreen({super.key});

  final List<Map<String, String>> storyData = const [
    {
      'name': 'BrewMaster',
      'image': 'https://blogstudio.s3.theshoppad.net/coffeeheroau/817c675f2e258903296f2a5b1f1406b3.jpg'
    },
    {
      'name': 'Traveler',
      'image': 'https://images.unsplash.com/photo-1511920170033-f8396924c348'
    },
    {
      'name': 'NatureLover',
      'image': 'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b'
    },
    {
      'name': 'KyotoCafe',
      'image': 'https://images.unsplash.com/photo-1507133750040-4a8f57021571'
    },
    {
      'name': 'Barista',
      'image': 'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085'
    },
    {
      'name': 'Siargao',
      'image': 'https://images.unsplash.com/photo-1565340076637-825894a74ca6?q=80&w=1064&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D'
    },
    {
      'name': 'CoffeeBean',
      'image': 'https://images.unsplash.com/photo-1447933601403-0c6688de566e'
    },
    {
      'name': 'IslandVibe',
      'image': 'https://images.unsplash.com/photo-1707294977332-ab381bdc3b85?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: RichText(
          text: TextSpan(
            style: const TextStyle(fontSize: 26, color: Colors.black, fontFamily: 'Georgia'),
            children: [
              TextSpan(
                text: 'Wander',
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  color: Colors.brown[800],
                  letterSpacing: -1,
                ),
              ),
              const TextSpan(
                text: 'Bean',
                style: TextStyle(
                  fontWeight: FontWeight.w300,
                  fontStyle: FontStyle.italic,
                  color: Colors.brown,
                ),
              ),
            ],
          ),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.favorite_border)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.send_outlined)),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 115,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                itemCount: storyData.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(6.0),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(3),
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [Colors.orange, Colors.brown, Colors.yellow],
                              begin: Alignment.topRight,
                              end: Alignment.bottomLeft,
                            ),
                          ),
                          child: CircleAvatar(
                            radius: 32,
                            backgroundColor: Colors.white,
                            backgroundImage: NetworkImage(storyData[index]['image']!),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          storyData[index]['name']!,
                          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const Divider(color: Color(0xFFEFEFEF), height: 1),

            // --- MAIN FEED UPDATED FOR MULTIPLE IMAGES ---
            const PostWidget(
              userName: 'TravelerJuan',
              location: 'El Nido, Palawan',
              avatarUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRsLjt7iMDiG81ZI8c0IOA7RWlRDdcnRiM3PQ&s',
              // Listahan ng 5 images para sa carousel
              imageUrls: [
                'https://dynamic-media-cdn.tripadvisor.com/media/photo-o/0d/e7/b0/ea/photo0jpg.jpg?w=1400&h=1400&s=1',
                'https://images.unsplash.com/photo-1506484334402-40ff22e05a6d',
                'https://images.unsplash.com/photo-1511920170033-f8396924c348',
                'https://images.unsplash.com/photo-1509042239860-f550ce710b93',
                'https://images.unsplash.com/photo-1525498122346-81c87951e761',
              ],
              caption: 'Island hits different. 5 spots you must visit in El Nido! 🏝️ #Palawan',
              likes: '2,154',
              comments: '98',
            ),

            const PostWidget(
              userName: 'KapeKween',
              location: 'Baguo, Baguio City',
              avatarUrl: 'https://thumbs.dreamstime.com/b/coffee-girl-21860359.jpg',
              imageUrls: [
                'https://images.unsplash.com/photo-1534040385115-33dcb3acba5b?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085',
              ],
              caption: 'Found this minimalist cafe. Their pour-over is a work of art. ',
              likes: '3,480',
              comments: '150',
            ),

            const PostWidget(
              userName: 'MountainMan',
              location: 'Sagada, Mountain Province',
              avatarUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTpU_FLBO5sm1DcSiclP8JKBj9kdVX3q6RtOQ&s',
              imageUrls: [
                'https://www.awanderfulsole.com/wp-content/uploads/2018/08/img_4829.jpg',
              ],
              caption: 'Mornings like these. Nothing but mountains ⛰️',
              likes: '1,899',
              comments: '76',
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey[600],
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.add_box_outlined), label: 'Add'),
          BottomNavigationBarItem(icon: Icon(Icons.explore_outlined), label: 'Discover'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}

class PostWidget extends StatelessWidget {
  final String userName, location, avatarUrl, caption, likes, comments;
  final List<String> imageUrls;

  const PostWidget({
    super.key,
    required this.userName,
    required this.location,
    required this.avatarUrl,
    required this.imageUrls,
    required this.caption,
    required this.likes,
    required this.comments,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: CircleAvatar(radius: 18, backgroundImage: NetworkImage(avatarUrl)),
            title: Text(userName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            subtitle: Text(location, style: const TextStyle(fontSize: 12, color: Colors.black54)),
            trailing: const Icon(Icons.more_horiz),
          ),

          // --- IMAGE CAROUSEL (PageView) ---
          SizedBox(
            height: 400,
            child: Stack(
              children: [
                PageView.builder(
                  itemCount: imageUrls.length,
                  itemBuilder: (context, index) {
                    return Image.network(
                      imageUrls[index],
                      fit: BoxFit.cover,
                      width: double.infinity,
                    );
                  },
                ),
                // Indicator (Halimbawa: 1/5) na lumilitaw lang kung higit sa isa ang image
                if (imageUrls.length > 1)
                  Positioned(
                    top: 15,
                    right: 15,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Text(
                        '1/${imageUrls.length}', // Maaari itong gawing dynamic gamit ang StatefulWidget, pero sa ngayon UI lang ito
                        style: const TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),
                  ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 4),
            child: Row(
              children: [
                IconButton(onPressed: () {}, icon: const Icon(Icons.favorite_border, size: 28)),
                IconButton(onPressed: () {}, icon: const Icon(Icons.chat_bubble_outline, size: 26)),
                IconButton(onPressed: () {}, icon: const Icon(Icons.send_outlined, size: 26)),
                const Spacer(),
                IconButton(onPressed: () {}, icon: const Icon(Icons.bookmark_border, size: 28)),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('$likes likes', style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                RichText(
                  text: TextSpan(
                    style: const TextStyle(color: Colors.black, fontSize: 14),
                    children: [
                      TextSpan(text: '$userName ', style: const TextStyle(fontWeight: FontWeight.bold)),
                      TextSpan(text: caption),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                Text('View all $comments comments', style: const TextStyle(color: Colors.black54, fontSize: 13)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}