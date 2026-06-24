import 'package:flutter/material.dart';
import 'products_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<String> categories = [
    'الکترونیک',
    'جواهرات',
    'لباس مردانه',
    'لباس زنانه',
  ];

  String userName = "ali";
  String userEmail = "ali@gmail.com";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('🛍️ فروشگاه آنلاین'),
        centerTitle: true,
        backgroundColor: Colors.blue.shade800,
        elevation: 5,
      ),
      drawer: _buildMyDrawer(),
      body: _buildHomeContent(),
    );
  }

  Widget _buildMyDrawer() {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
            accountName: Text(
              userName,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            accountEmail: Text(userEmail),
            currentAccountPicture: CircleAvatar(
              backgroundColor: Colors.orange,
              child: Text(
                userName[0].toUpperCase(),
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
            ),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue.shade900, Colors.purple.shade800],
              ),
            ),
          ),

          _drawerItem(Icons.home, 'خانه', () {
            Navigator.pop(context);
          }),

          _drawerItem(Icons.category, 'دسته‌بندی‌ها', () {
            Navigator.pop(context);
            _showCategories(context);
          }),

          _drawerItem(Icons.shopping_cart, 'سبد خرید', () {
            Navigator.pop(context);
            Navigator.pushNamed(context, '/cart');
          }),

          _drawerItem(Icons.receipt, 'سفارشات من', () {
            Navigator.pop(context);
            Navigator.pushNamed(context, '/orders');
          }),

          _drawerItem(Icons.settings, 'تنظیمات', () {
            Navigator.pop(context);
            Navigator.pushNamed(context, '/settings');
          }),

          Divider(thickness: 1, color: Colors.grey.shade300),

          _drawerItem(Icons.exit_to_app, 'خروج', () {
            Navigator.pop(context);
            _logout(context);
          }),
        ],
      ),
    );
  }

  Widget _drawerItem(IconData icon, String title, Function onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.blue.shade700),
      title: Text(title, style: TextStyle(fontSize: 16)),
      onTap: () => onTap(),
    );
  }

  Widget _buildFeaturedSlider() {
    PageController _pageController = PageController();
    List<Map<String, dynamic>> featuredProducts = [
      {"name": "Rain Jacket woman", "color": Colors.blue, "price": "\$36.99"},
      {
        "name": "MBJ Woman Solid Short",
        "color": Colors.green,
        "price": "\$9.85",
      },
      {"name": "Solid Gold petite", "color": Colors.orange, "price": "\$168"},
      {"name": "White Gold plated", "color": Colors.purple, "price": "\$9.99"},
    ];
    return Container(
      height: 180,
      margin: EdgeInsets.symmetric(vertical: 10),
      child: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: featuredProducts.length,
            itemBuilder: (context, index) {
              var product = featuredProducts[index];
              return Container(
                margin: EdgeInsets.symmetric(horizontal: 40),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      product["color"],
                      product["color"].withOpacity(0.7),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.3),
                      spreadRadius: 2,
                      blurRadius: 5,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        product["name"],
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        product["price"],
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),

          Positioned(
            left: 5,
            top: 0,
            bottom: 0,
            child: Center(
              child: GestureDetector(
                onTap: () {
                  _pageController.previousPage(
                    duration: Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
                child: Container(
                  width: 35,
                  height: 35,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        spreadRadius: 1,
                        blurRadius: 3,
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.chevron_left,
                    size: 25,
                    color: Colors.blue.shade800,
                  ),
                ),
              ),
            ),
          ),

          Positioned(
            right: 5,
            top: 0,
            bottom: 0,
            child: Center(
              child: GestureDetector(
                onTap: () {
                  _pageController.nextPage(
                    duration: Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
                child: Container(
                  width: 35,
                  height: 35,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        spreadRadius: 1,
                        blurRadius: 3,
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.chevron_right,
                    size: 25,
                    color: Colors.blue.shade800,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHomeContent() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '👋 به فروشگاه ما خوش آمدید!',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.blue.shade900,
            ),
          ),
          SizedBox(height: 10),
          Text(
            'محصولات مورد علاقه خود را از دسته‌بندی‌های زیر انتخاب کنید:',
            style: TextStyle(fontSize: 16, color: Colors.grey.shade700),
          ),
          SizedBox(height: 20),

          _buildFeaturedSlider(),

          SizedBox(height: 20),

          Expanded(
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 1.2,
              ),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                return _buildCategoryCard(categories[index], index);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryCard(String category, int index) {
    List<IconData> icons = [
      Icons.phone_iphone,
      Icons.diamond_outlined,
      Icons.man,
      Icons.woman,
    ];

    List<Color> colors = [
      Colors.blue.shade100,
      Colors.purple.shade100,
      Colors.green.shade100,
      Colors.pink.shade100,
    ];

    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: InkWell(
        onTap: () {
          _openCategoryProducts(context, category);
        },
        borderRadius: BorderRadius.circular(15),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: colors[index],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icons[index], size: 50, color: Colors.blue.shade800),
              SizedBox(height: 15),
              Text(
                category,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue.shade900,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _convertToEnglish(String persianCategory) {
    switch (persianCategory) {
      case 'الکترونیک':
        return 'electronics';
      case 'جواهرات':
        return 'jewelery';
      case 'لباس مردانه':
        return "men's clothing";
      case 'لباس زنانه':
        return "women's clothing";
      default:
        return persianCategory.toLowerCase();
    }
  }

  void _openCategoryProducts(BuildContext context, String category) {
    String englishCategory = _convertToEnglish(category);
    print('📦 فارسی: $category');
    print('🌐 انگلیسی: $englishCategory');

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductsPage(categoryName: englishCategory),
      ),
    );
  }

  void _showCategories(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 5,
                margin: EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  color: Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              Text(
                'تمام دسته‌بندی‌ها',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue.shade900,
                ),
              ),
              SizedBox(height: 20),
              ...categories.map((category) {
                return ListTile(
                  leading: Icon(
                    _getCategoryIcon(category),
                    color: Colors.blue.shade700,
                  ),
                  title: Text(category),
                  onTap: () {
                    Navigator.pop(context);
                    _openCategoryProducts(context, category);
                  },
                );
              }).toList(),
            ],
          ),
        );
      },
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'الکترونیک':
        return Icons.phone_iphone;
      case 'جواهرات':
        return Icons.diamond_outlined;
      case 'لباس مردانه':
        return Icons.man;
      case 'لباس زنانه':
        return Icons.woman;
      default:
        return Icons.category;
    }
  }

  void _logout(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('خروج از حساب'),
        content: Text('آیا مطمئن هستید می‌خواهید خارج شوید؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('لغو'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/');
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: Text('خروج'),
          ),
        ],
      ),
    );
  }
}
