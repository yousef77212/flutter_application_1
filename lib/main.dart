import 'package:flutter/material.dart';

void main() {
  runApp(const RestaurantApp());
}

class RestaurantApp extends StatelessWidget {
  const RestaurantApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'مطعم الذوق الرفيع',
      theme: ThemeData(primarySwatch: Colors.deepOrange, fontFamily: 'Arial'),
      home: const LoginScreen(),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  void _login() {
    if (_formKey.currentState!.validate()) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => MenuScreen(userName: _nameController.text),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('🍽️', style: TextStyle(fontSize: 80)),
                    SizedBox(height: 20),
                    Text(
                      'مطعم الذوق الرفيع',
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        shadows: [
                          Shadow(blurRadius: 10, color: Colors.black26),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'أهلاً بك في عالم النكهات',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                    SizedBox(height: 50),
                    Container(
                      padding: EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 20,
                            offset: Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          TextFormField(
                            controller: _nameController,
                            decoration: InputDecoration(
                              labelText: 'الاسم',
                              prefixIcon: Icon(
                                Icons.person,
                                color: Color(0xFF2575FC),
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: BorderSide(
                                  color: Color(0xFF2575FC),
                                  width: 2,
                                ),
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'من فضلك ادخل الاسم';
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 20),
                          TextFormField(
                            controller: _phoneController,
                            keyboardType: TextInputType.phone,
                            decoration: InputDecoration(
                              labelText: 'رقم التليفون',
                              prefixIcon: Icon(
                                Icons.phone,
                                color: Color(0xFF2575FC),
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: BorderSide(
                                  color: Color(0xFFFF6B6B),
                                  width: 2,
                                ),
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'من فضلك ادخل رقم التليفون';
                              }
                              if (value.length < 11) {
                                return 'رقم التليفون غير صحيح';
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 30),
                          SizedBox(
                            width: double.infinity,
                            height: 55,
                            child: ElevatedButton(
                              onPressed: _login,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFF2575FC),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                elevation: 5,
                              ),
                              child: Text(
                                'دخول',
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class MenuScreen extends StatefulWidget {
  final String userName;
  const MenuScreen({super.key, required this.userName});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  final List<Map<String, dynamic>> menuItems = [
    {
      'name': 'بيتزا مارجريتا',
      'description':
          'بيتزا إيطالية كلاسيكية بالجبنة الموتزاريلا والطماطم الطازجة',
      'price': '275',
      'emoji': '🍕',
      'color': Color(0xFFFF6B6B),
      'category': 'وجبات رئيسية',
    },
    {
      'name': 'برجر لحم فاخر',
      'description': 'لحم بقري 200 جرام مشوي مع الخضار الطازجة والصوصات الخاصة',
      'price': '105',
      'emoji': '🍔',
      'color': Color(0xFFFFBE0B),
      'category': 'وجبات رئيسية',
    },
    {
      'name': 'باستا بالكريمة',
      'description': 'مكرونة فيتوتشيني بصوص الكريمة البيضاء والفطر',
      'price': '170',
      'emoji': '🍝',
      'color': Color(0xFF4ECDC4),
      'category': 'وجبات رئيسية',
    },
    {
      'name': 'دجاج مشوي',
      'description': 'صدور دجاج مشوية مع الأرز البسمتي والخضار المشكلة',
      'price': '190',
      'emoji': '🍗',
      'color': Color(0xFFFFA07A),
      'category': 'وجبات رئيسية',
    },
    {
      'name': 'سلطة سيزر',
      'description': 'خس روماني طازج مع الدجاج المشوي وصوص السيزر الشهي',
      'price': '90',
      'emoji': '🥗',
      'color': Color(0xFF95E1D3),
      'category': 'مقبلات',
    },
    {
      'name': 'شوربة الطماطم',
      'description': 'شوربة طماطم ساخنة بالكريمة والأعشاب الإيطالية',
      'price': '40',
      'emoji': '🍲',
      'color': Color(0xFFFF8B94),
      'category': 'مقبلات',
    },
    {
      'name': 'بطاطس محمرة',
      'description': 'بطاطس مقرمشة مع الكاتشب والمايونيز',
      'price': '30',
      'emoji': '🍟',
      'color': Color(0xFFFFD93D),
      'category': 'مقبلات',
    },
    {
      'name': 'حلى التشيز كيك',
      'description': 'تشيز كيك كريمي بالفراولة الطازجة',
      'price': '80',
      'emoji': '🍰',
      'color': Color(0xFFFFB6C1),
      'category': 'حلويات',
    },
    {
      'name': 'آيس كريم',
      'description': 'آيس كريم بنكهات مختلفة (شوكولاتة، فانيليا، فراولة)',
      'price': '30',
      'emoji': '🍦',
      'color': Color(0xFFE8C4FF),
      'category': 'حلويات',
    },
    {
      'name': 'عصير برتقال',
      'description': 'عصير برتقال طازج 100%',
      'price': '60',
      'emoji': '🍊',
      'color': Color(0xFFFFAA33),
      'category': 'مشروبات',
    },
    {
      'name': 'كوكتيل فواكه',
      'description': 'مزيج من الفواكه الطازجة الموسمية',
      'price': '90',
      'emoji': '🍹',
      'color': Color(0xFFFF69B4),
      'category': 'مشروبات',
    },
    {
      'name': 'قهوة تركية',
      'description': 'قهوة تركية أصلية محضرة بطريقة تقليدية',
      'price': '40',
      'emoji': '☕',
      'color': Color(0xFF8B4513),
      'category': 'مشروبات',
    },
  ];

  List<Map<String, dynamic>> cart = [];

  void _addToCart(Map<String, dynamic> item) {
    setState(() {
      cart.add(item);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('تم إضافة ${item['name']} إلى الطلب'),
        duration: Duration(seconds: 1),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _showCart() {
    if (cart.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('الطلب فارغ'), backgroundColor: Colors.orange),
      );
      return;
    }

    int total = cart.fold(0, (sum, item) => sum + int.parse(item['price']));

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
        ),
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'طلبك',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: cart.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: Text(
                      cart[index]['emoji'],
                      style: TextStyle(fontSize: 30),
                    ),
                    title: Text(cart[index]['name']),
                    trailing: Text('${cart[index]['price']} جنيه'),
                  );
                },
              ),
            ),
            Divider(thickness: 2),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'الإجمالي:',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '$total جنيه',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2575FC),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  setState(() {
                    cart.clear();
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('تم تأكيد الطلب! شكراً لك'),
                      backgroundColor: Colors.green,
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF2575FC),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: Text(
                  'تأكيد الطلب',
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8F9FA),
      appBar: AppBar(
        title: Text('مرحباً ${widget.userName}'),
        centerTitle: true,
        backgroundColor: Color(0xFF2575FC),
        elevation: 0,
        actions: [
          Stack(
            children: [
              IconButton(icon: Icon(Icons.shopping_cart), onPressed: _showCart),
              if (cart.isNotEmpty)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${cart.length}',
                      style: TextStyle(color: Colors.white, fontSize: 10),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: GridView.builder(
        padding: EdgeInsets.all(16),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.7,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: menuItems.length,
        itemBuilder: (context, index) {
          final item = menuItems[index];
          return Card(
            elevation: 8,
            shadowColor: item['color'].withOpacity(0.4),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Colors.white, item['color'].withOpacity(0.15)],
                ),
                border: Border.all(
                  color: item['color'].withOpacity(0.3),
                  width: 2,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.all(12),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: item['color'].withOpacity(0.15),
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              item['emoji'],
                              style: TextStyle(fontSize: 70),
                            ),
                          ),
                          SizedBox(height: 12),
                          Text(
                            item['name'],
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1A202C),
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 6),
                          Text(
                            item['description'],
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[700],
                              height: 1.3,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: item['color'].withOpacity(0.2),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(23),
                        bottomRight: Radius.circular(23),
                      ),
                    ),
                    child: Column(
                      children: [
                        Text(
                          '${item['price']} جنيه',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: item['color'],
                          ),
                        ),
                        SizedBox(height: 8),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () => _addToCart(item),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: item['color'],
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              padding: EdgeInsets.symmetric(vertical: 8),
                            ),
                            child: Text(
                              'اطلب الآن',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
