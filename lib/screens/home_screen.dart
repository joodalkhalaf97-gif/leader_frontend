import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';
import '../services/cart_service.dart';
import '../widgets/restaurant_card.dart';

class FullMapScreen extends StatelessWidget {
  final LatLng deliveryLocation;
  final LatLng customerLocation;
  final Color color;

  const FullMapScreen({
    super.key,
    required this.deliveryLocation,
    required this.customerLocation,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('تتبع الطلب')),
      body: FlutterMap(
        options: MapOptions(
          center: deliveryLocation,
          zoom: 14.0,
          interactiveFlags: InteractiveFlag.all,
        ),
        children: [
          TileLayer(urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png"),
          MarkerLayer(
            markers: [
              Marker(
                width: 80,
                height: 80,
                point: deliveryLocation,
                child: const Icon(Icons.delivery_dining, color: Colors.green, size: 40),
              ),
              Marker(
                width: 80,
                height: 80,
                point: customerLocation,
                child: const Icon(Icons.person_pin_circle, color: Colors.blue, size: 40),
              ),
            ],
          ),
          PolylineLayer(
            polylines: [
              Polyline(
                points: [customerLocation, deliveryLocation],
                strokeWidth: 6,
                color: color,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  final CartService cartService;
  final bool isLoggedIn; // لتحديد حالة تسجيل الدخول
  const HomeScreen({super.key, required this.cartService, this.isLoggedIn = false});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 2;

  final List<String> allRestaurants = [
    'مطعم البيك',
    'مطعم كنتاكي',
    'مطعم بيتزا هت',
    'مطعم سلطان',
    'مطعم شاورما',
  ];

  List<String> displayedRestaurants = [];
  String searchQuery = '';

  // مواقع
  final LatLng customerLocation = LatLng(24.7136, 46.6753);
  LatLng deliveryLocation = LatLng(24.7150, 46.6780);

  // معلومات المندوب
  final String deliveryName = "أحمد محمد";
  final String deliveryVehicle = "دراجة نارية";
  final String deliveryNumber = "12345";
  final String deliveryPhone = "+966501234567";

  // مراحل الطلب
  Map<String, bool> deliveryStatus = {
    'pickedByDelivery': false,
    'arrivedAtRestaurant': false,
    'orderPreparing': false,
    'onTheWay': false,
  };

  // الوقت المقدر لكل مرحلة بالدقائق
  final int estimatedToRestaurant = 10;
  final int estimatedCooking = 15;
  final int estimatedToCustomer = 20;

  Color getPolylineColor() => Colors.green;

  void showContactOptions() {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.message),
                title: const Text("محادثة داخل التطبيق"),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('فتح المحادثة')),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.call),
                title: Text("الاتصال برقم $deliveryPhone"),
                onTap: () async {
                  Navigator.pop(context);
                  final Uri launchUri = Uri(scheme: 'tel', path: deliveryPhone);
                  if (await canLaunchUrl(launchUri)) await launchUrl(launchUri);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget buildMiniMap() {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => FullMapScreen(
              deliveryLocation: deliveryLocation,
              customerLocation: customerLocation,
              color: getPolylineColor(),
            ),
          ),
        );
      },
      child: Card(
        margin: const EdgeInsets.all(12),
        elevation: 4,
        child: SizedBox(
          height: 220,
          child: FlutterMap(
            options: MapOptions(
              center: deliveryLocation,
              zoom: 14.0,
              interactiveFlags: InteractiveFlag.pinchZoom | InteractiveFlag.drag,
            ),
            children: [
              TileLayer(urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png"),
              MarkerLayer(
                markers: [
                  Marker(
                    width: 80,
                    height: 80,
                    point: deliveryLocation,
                    child: const Icon(Icons.delivery_dining, color: Colors.green, size: 40),
                  ),
                  Marker(
                    width: 80,
                    height: 80,
                    point: customerLocation,
                    child: const Icon(Icons.person_pin_circle, color: Colors.blue, size: 40),
                  ),
                ],
              ),
              PolylineLayer(
                polylines: [
                  Polyline(
                    points: [customerLocation, deliveryLocation],
                    strokeWidth: 6,
                    color: getPolylineColor(),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildEstimatedTimes() {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('الوقت المتوقع لوصول المندوب للمطعم:'),
                Text('$estimatedToRestaurant دقيقة'),
              ],
            ),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('الوقت المتوقع لتجهيز الوجبة:'),
                Text('$estimatedCooking دقيقة'),
              ],
            ),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('الوقت المتوقع لوصول المندوب إليك:'),
                Text('$estimatedToCustomer دقيقة'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget buildDeliveryInfo() {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('اسم المندوب: $deliveryName',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text('نوع المركبة: $deliveryVehicle', style: const TextStyle(fontSize: 14)),
                    const SizedBox(height: 2),
                    Text('رقم المركبة: $deliveryNumber', style: const TextStyle(fontSize: 14)),
                  ],
                ),
                const Icon(Icons.delivery_dining, color: Colors.green, size: 40),
              ],
            ),
            const SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: showContactOptions,
              icon: const Icon(Icons.chat),
              label: const Text('تواصل مع المندوب'),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildDeliveryStages() {
    return Card(
      margin: const EdgeInsets.all(12),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('استلم المندوب طلبك'),
                Checkbox(
                  value: deliveryStatus['pickedByDelivery'],
                  onChanged: (val) => setState(() {
                    deliveryStatus['pickedByDelivery'] = val!;
                  }),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('وصل المندوب للمطعم'),
                Checkbox(
                  value: deliveryStatus['arrivedAtRestaurant'],
                  onChanged: deliveryStatus['pickedByDelivery']!
                      ? (val) => setState(() {
                            deliveryStatus['arrivedAtRestaurant'] = val!;
                          })
                      : null,
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('طلبك قيد التحضير'),
                Checkbox(
                  value: deliveryStatus['orderPreparing'],
                  onChanged: deliveryStatus['arrivedAtRestaurant']!
                      ? (val) => setState(() {
                            deliveryStatus['orderPreparing'] = val!;
                          })
                      : null,
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('طلبك جاهز والمندوب في الطريق إليك'),
                Checkbox(
                  value: deliveryStatus['onTheWay'],
                  onChanged: deliveryStatus['orderPreparing']!
                      ? (val) => setState(() {
                            deliveryStatus['onTheWay'] = val!;
                          })
                      : null,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget buildOrdersTab() {
    return RefreshIndicator(
      onRefresh: () async {
        setState(() {});
      },
      child: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('طلباتي'),
            bottom: const TabBar(
              labelColor: Colors.blue,
              unselectedLabelColor: Colors.grey,
              tabs: [
                Tab(text: 'طلباتي السابقة'),
                Tab(text: 'تتبع طلبي'),
              ],
            ),
          ),
          body: TabBarView(
            children: [
              ListView.builder(
                itemCount: 10,
                itemBuilder: (context, index) {
                  String orderName = 'طلب سابق ${index + 1}';
                  return ListTile(
                    title: Text(orderName),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: Text(orderName),
                            content: const Text('تفاصيل الطلب السابق: مثال توضيحي.'),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.of(context).pop(),
                                child: const Text('إغلاق'),
                              )
                            ],
                          );
                        },
                      );
                    },
                  );
                },
              ),
              SingleChildScrollView(
                child: Column(
                  children: [
                    buildDeliveryStages(),
                    buildMiniMap(),
                    buildEstimatedTimes(),
                    buildDeliveryInfo(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget getSettingsScreen() {
    return Scaffold(
      appBar: AppBar(title: const Text('الإعدادات')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          widget.isLoggedIn
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('مرحباً بك في حسابك', style: TextStyle(fontSize: 18)),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: () {
                        setState(() {
                          // تسجيل الخروج
                          Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
                        });
                      },
                      icon: const Icon(Icons.logout),
                      label: const Text('تسجيل الخروج'),
                    ),
                  ],
                )
              : ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pushNamed(context, '/login');
                  },
                  icon: const Icon(Icons.login),
                  label: const Text('تسجيل الدخول'),
                ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => const AlertDialog(
                  title: Text('خدمة العملاء'),
                  content: Text('يمكنك التواصل معنا على البريد أو الرقم 123456789'),
                ),
              );
            },
            icon: const Icon(Icons.support_agent),
            label: const Text('إبلاغ / خدمة العملاء'),
          ),
        ],
      ),
    );
  }

  Widget getCurrentScreen() {
    switch (currentIndex) {
      case 0:
        return getSettingsScreen();
      case 1:
        return buildOrdersTab();
      case 2:
        return RefreshIndicator(
          onRefresh: () async {
            setState(() {});
          },
          child: Scaffold(
            appBar: AppBar(
              title: const Text('الرئيسية'),
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(60),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    onChanged: (query) {
                      setState(() {
                        searchQuery = query;
                        displayedRestaurants = allRestaurants
                            .where((r) => r.toLowerCase().contains(query.toLowerCase()))
                            .toList();
                      });
                    },
                    decoration: InputDecoration(
                      hintText: 'ابحث عن مطعم...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            body: displayedRestaurants.isEmpty
                ? const Center(child: Text('لا يوجد نتائج'))
                : ListView.builder(
                    itemCount: displayedRestaurants.length,
                    itemBuilder: (context, index) {
                      return RestaurantCard(
                        restaurant: displayedRestaurants[index],
                        cartService: widget.cartService,
                      );
                    },
                  ),
          ),
        );
      default:
        return const SizedBox();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: getCurrentScreen(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        onTap: (index) => setState(() => currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'الإعدادات'),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'طلباتي'),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'الرئيسية'),
        ],
      ),
    );
  }
}
