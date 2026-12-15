import 'package:flutter/material.dart';
import 'add_event_screen.dart';
import 'event_details_screen.dart';
import 'main.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = 'home';

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedCategoryIndex = 0;
  int _currentBottomNavIndex = 0;

  final List<Map<String, dynamic>> _categoriesEn = [
    {'name': 'All', 'icon': Icons.grid_view_rounded},
    {'name': 'Sport', 'icon': Icons.directions_bike_rounded},
    {'name': 'Birthday', 'icon': Icons.cake_rounded},
    {'name': 'Meeting', 'icon': Icons.groups_rounded},
    {'name': 'Exhibition', 'icon': Icons.palette_rounded},
    {'name': 'Gaming', 'icon': Icons.sports_esports_rounded},
    {'name': 'Eating', 'icon': Icons.restaurant_rounded},
    {'name': 'Workshop', 'icon': Icons.build_rounded},
  ];

  final List<Map<String, dynamic>> _categoriesAr = [
    {'name': 'الكل', 'icon': Icons.grid_view_rounded},
    {'name': 'رياضة', 'icon': Icons.directions_bike_rounded},
    {'name': 'عيد ميلاد', 'icon': Icons.cake_rounded},
    {'name': 'اجتماع', 'icon': Icons.groups_rounded},
    {'name': 'معرض', 'icon': Icons.palette_rounded},
    {'name': 'ألعاب', 'icon': Icons.sports_esports_rounded},
    {'name': 'طعام', 'icon': Icons.restaurant_rounded},
    {'name': 'ورشة عمل', 'icon': Icons.build_rounded},
  ];

  final List<Map<String, dynamic>> _allEvents = [
    {
      'date': '21 Jan',
      'title': 'This is a Birthday Party',
      'category': 'Birthday',
      'image': 'assets/images/event_birthday.png',
      'isFavorite': true,
    },
    {
      'date': '22 Jan',
      'title': 'Meeting for Updating The Development Method',
      'category': 'Meeting',
      'image': 'assets/images/event_meeting.png',
      'isFavorite': false,
    },
    {
      'date': '23 Jan',
      'title': 'Discover unique exhibitions and talents',
      'category': 'Exhibition',
      'image': 'assets/images/event_exhibition.png',
      'isFavorite': true,
    },
  ];

  List<Map<String, dynamic>> get _filteredEvents {
    if (_selectedCategoryIndex == 0) return _allEvents;
    final selectedCategory = _categoriesEn[_selectedCategoryIndex]['name'];
    return _allEvents
        .where((event) => event['category'] == selectedCategory)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final myApp = MyApp.of(context);
    final isEnglish = myApp?.isEnglish ?? true;
    final isDarkMode = myApp?.isDarkMode ?? false;
    final categories = isEnglish ? _categoriesEn : _categoriesAr;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Top User Header Row
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Welcome Back & User Name
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isEnglish ? 'Welcome Back ✨' : 'مرحباً بعودتك ✨',
                        style: TextStyle(
                          fontSize: 14,
                          color: isDarkMode ? Colors.grey[400] : const Color(0xFF6C757D),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'John Safwat',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: isDarkMode ? Colors.white : const Color(0xFF1C1C1C),
                        ),
                      ),
                    ],
                  ),
                  // Theme & Language Toggles
                  Row(
                    children: [
                      IconButton(
                        icon: Icon(
                          isDarkMode ? Icons.nightlight_round : Icons.wb_sunny_rounded,
                          color: const Color(0xFF5669FF),
                        ),
                        onPressed: () {
                          myApp?.toggleTheme(!isDarkMode);
                        },
                      ),
                      const SizedBox(width: 4),
                      GestureDetector(
                        onTap: () {
                          myApp?.toggleLanguage(!isEnglish);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xFF5669FF),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            isEnglish ? 'EN' : 'AR',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Horizontal Categories Scroll Bar
            SizedBox(
              height: 48,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final isSelected = index == _selectedCategoryIndex;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: ChoiceChip(
                      selected: isSelected,
                      onSelected: (selected) {
                        setState(() {
                          _selectedCategoryIndex = index;
                        });
                      },
                      avatar: Icon(
                        categories[index]['icon'],
                        size: 18,
                        color: isSelected ? Colors.white : const Color(0xFF5669FF),
                      ),
                      label: Text(
                        categories[index]['name'],
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: isSelected ? Colors.white : const Color(0xFF5669FF),
                        ),
                      ),
                      selectedColor: const Color(0xFF5669FF),
                      backgroundColor:
                          isDarkMode ? const Color(0xFF1E293B) : Colors.transparent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: const BorderSide(
                          color: Color(0xFF5669FF),
                          width: 1.5,
                        ),
                      ),
                      padding:
                          const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      showCheckmark: false,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),

            // Events List View
            Expanded(
              child: _currentBottomNavIndex == 1
                  ? _buildFavoritesList(isDarkMode, isEnglish)
                  : _currentBottomNavIndex == 2
                      ? _buildProfileView(isDarkMode, isEnglish)
                      : _buildEventsList(isDarkMode, isEnglish),
            ),
          ],
        ),
      ),
      // Floating Action Button to Add Event
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, AddEventScreen.routeName);
        },
        backgroundColor: const Color(0xFF5669FF),
        elevation: 4,
        shape: const CircleBorder(),
        child: const Icon(
          Icons.add_rounded,
          color: Colors.white,
          size: 32,
        ),
      ),
      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentBottomNavIndex,
        onTap: (index) {
          setState(() {
            _currentBottomNavIndex = index;
          });
        },
        selectedItemColor: const Color(0xFF5669FF),
        unselectedItemColor: Colors.grey,
        backgroundColor:
            isDarkMode ? const Color(0xFF101828) : Colors.white,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home_outlined),
            activeIcon: const Icon(Icons.home_filled),
            label: isEnglish ? 'Home' : 'الرئيسية',
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.favorite_border),
            activeIcon: const Icon(Icons.favorite),
            label: isEnglish ? 'Favorite' : 'المفضلة',
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.person_outline),
            activeIcon: const Icon(Icons.person),
            label: isEnglish ? 'Profile' : 'الملف الشخصي',
          ),
        ],
      ),
    );
  }

  Widget _buildEventsList(bool isDarkMode, bool isEnglish) {
    final events = _filteredEvents;

    if (events.isEmpty) {
      return Center(
        child: Text(
          isEnglish ? 'No events found' : 'لا توجد فعاليات',
          style: const TextStyle(fontSize: 16, color: Colors.grey),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
      itemCount: events.length,
      itemBuilder: (context, index) {
        final event = events[index];
        return _buildEventCard(event, isDarkMode, isEnglish);
      },
    );
  }

  Widget _buildFavoritesList(bool isDarkMode, bool isEnglish) {
    final favEvents = _allEvents.where((e) => e['isFavorite'] == true).toList();

    if (favEvents.isEmpty) {
      return Center(
        child: Text(
          isEnglish ? 'No favorite events yet' : 'لا توجد فعاليات مفضلة بعد',
          style: const TextStyle(fontSize: 16, color: Colors.grey),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
      itemCount: favEvents.length,
      itemBuilder: (context, index) {
        final event = favEvents[index];
        return _buildEventCard(event, isDarkMode, isEnglish);
      },
    );
  }

  Widget _buildProfileView(bool isDarkMode, bool isEnglish) {
    return const ProfileScreen();
  }

  Widget _buildEventCard(
      Map<String, dynamic> event, bool isDarkMode, bool isEnglish) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(context, EventDetailsScreen.routeName);
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16.0),
        decoration: BoxDecoration(
          color: isDarkMode ? const Color(0xFF1E293B) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: const Color(0xFF5669FF).withOpacity(0.3),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Banner Image & Date Badge Overlay
            Stack(
              children: [
                ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(16)),
                  child: Image.asset(
                    event['image'],
                    width: double.infinity,
                    height: 160,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Image.asset(
                        'assets/images/Events.png',
                        width: double.infinity,
                        height: 160,
                        fit: BoxFit.cover,
                      );
                    },
                  ),
                ),
                // Date Badge
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: isDarkMode
                          ? const Color(0xFF101828).withOpacity(0.9)
                          : Colors.white.withOpacity(0.95),
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 4,
                        ),
                      ],
                    ),
                    child: Text(
                      event['date'],
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF5669FF),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            // Title Bar & Favorite Button
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      event['title'],
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color:
                            isDarkMode ? Colors.white : const Color(0xFF1C1C1C),
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      event['isFavorite']
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      color: const Color(0xFF5669FF),
                    ),
                    onPressed: () {
                      setState(() {
                        event['isFavorite'] = !event['isFavorite'];
                      });
                    },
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
