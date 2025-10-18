import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 1,
        title: Text('Game Galaxy'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 15),
            child: Icon(Icons.search),
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              decoration: BoxDecoration(
                color: Colors.deepPurple,
                borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(40),
                ),
              ),
              accountName: Text(
                'Hello, Gamer!',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              accountEmail: Text('player@example.com'),
              currentAccountPicture: CircleAvatar(
                backgroundImage: AssetImage('assets/icons/gamer.jpg'),
              ),
            ),

            ListTile(
              leading: Icon(Icons.home, color: Colors.deepPurple),
              title: Text('Home'),
            ),

            ListTile(
              leading: Icon(Icons.shopping_cart, color: Colors.deepPurple),
              title: Text('My Cart'),
            ),

            ListTile(
              leading: Icon(Icons.favorite, color: Colors.deepPurple),
              title: Text('Favorites'),
            ),

            ListTile(
              leading: Icon(Icons.person, color: Colors.deepPurple),
              title: Text('Profile'),
            ),
            Divider(height: 400, endIndent: 40, color: Colors.white),
            ListTile(
              leading: Icon(Icons.logout, color: Colors.red),
              title: Text('Logout', style: TextStyle(color: Colors.red)),
            ),
          ],
        ),
      ),

      body: Column(
        children: [
          // --- Header section ---
          Container(
            color: Colors.deepPurple[50],
            padding: EdgeInsets.all(15),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundImage: AssetImage('assets/icons/gamer.jpg'),
                  radius: 25,
                ),
                SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome to Game Galaxy!',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.deepPurple,
                      ),
                    ),
                    Text(
                      'Explore top-rated games and deals today!',
                      style: TextStyle(color: Colors.grey[700], fontSize: 13),
                    ),
                  ],
                ),
                Spacer(),
                Icon(Icons.notifications_none, color: Colors.deepPurple),
              ],
            ),
          ),

          SizedBox(height: 10),

          // --- Game categories ---
          Container(
            height: 60,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 10),
              itemCount: 8,
              itemBuilder: (context, index) {
                var categories = [
                  'Action',
                  'Adventure',
                  'Racing',
                  'Shooter',
                  'Puzzle',
                  'RPG',
                  'Sports',
                  'Strategy',
                ];

                return Container(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.deepPurple[100],
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Center(
                    child: Text(
                      categories[index],
                      style: TextStyle(
                        color: Colors.deepPurple[800],
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                );
              },
              separatorBuilder: (BuildContext context, int index) =>
                  SizedBox(width: 10),
            ),
          ),

          SizedBox(height: 10),

          // --- Game List Section ---
          Expanded(
            child: ListView.separated(
              scrollDirection: Axis.vertical,
              padding: EdgeInsets.all(10),
              itemCount: 5,
              separatorBuilder: (_, __) => SizedBox(height: 10),
              itemBuilder: (context, index) {
                final games = [
                  {
                    'title': 'Elden Ring',
                    'image': 'assets/games/elden_ring.jpg',
                    'desc': 'A vast open-world RPG filled with mystery, danger, and epic bosses.',
                    'price': 59.99,
                  },
                  {
                    'title': 'Call of Duty: Modern Warfare II',
                    'image': 'assets/games/mw2.jpg',
                    'desc': 'High-octane FPS with realistic graphics and intense missions.',
                    'price': 69.99,
                  },
                  {
                    'title': 'FIFA 24',
                    'image': 'assets/games/fifa24.jpg',
                    'desc': 'The most realistic football experience yet with improved physics.',
                    'price': 49.99,
                  },
                  {
                    'title': 'Horizon Forbidden West',
                    'image': 'assets/games/horizon.jpg',
                    'desc': 'Join Aloy on a breathtaking journey through vibrant post-apocalyptic lands.',
                    'price': 59.99,
                  },
                  {
                    'title': 'The Legend of Zelda: Tears of the Kingdom',
                    'image': 'assets/games/zelda.jpg',
                    'desc': 'An open-world adventure full of secrets, puzzles, and ancient magic.',
                    'price': 69.99,
                  },
                ];

                final game = games[index];

                return Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withValues(alpha: 0.2),
                        blurRadius: 8,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          Container(
                            height: 180,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(15),
                                topRight: Radius.circular(15),
                              ),
                              image: DecorationImage(
                                image: AssetImage(game['image'] as String),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Positioned(
                            top: 8,
                            right: 8,
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.amber[700],
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                '\$${game['price']}',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text(
                          game['title'] as String,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Colors.deepPurple[800],
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8.0),
                        child: Text(
                          game['desc'] as String,
                          style: TextStyle(color: Colors.grey[700], fontSize: 13),
                        ),
                      ),
                      SizedBox(height: 10),
                      Positioned(
                        child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 350,
                              vertical: 4,
                            ),

                            child:
                            Icon(Icons.favorite_border, color: Colors.deepPurple,)
                        ),
                      ),
                      // SizedBox(height: 10),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.amber[700],
        onPressed: () {},
        child: Icon(Icons.shopping_bag, color: Colors.white),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
