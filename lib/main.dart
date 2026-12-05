
import 'package:flutter/material.dart';

void main() {
  runApp(const SerkCoffeeApp());
}

class SerkCoffeeApp extends StatelessWidget {
  const SerkCoffeeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SERK COFFEE',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF17120F),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFD9A568),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const CoffeeHome(),
    );
  }
}

class Product {
  final String name;
  final String amharic;
  final String category;
  final int price;
  final String emoji;

  const Product(
    this.name,
    this.amharic,
    this.category,
    this.price,
    this.emoji,
  );
}

class CoffeeHome extends StatefulWidget {
  const CoffeeHome({super.key});

  @override
  State<CoffeeHome> createState() => _CoffeeHomeState();
}

class _CoffeeHomeState extends State<CoffeeHome> {
  int page = 0;
  bool isAmharic = false;
  String category = 'All';
  String search = '';

  final Map<String, int> cart = {};

  final Color gold = const Color(0xFFD9A568);
  final Color card = const Color(0xFF29211C);

  final List<Product> products = const [
    Product('Espresso', 'ኤስፕሬሶ', 'Coffee', 130, '☕'),
    Product('Americano', 'አሜሪካኖ', 'Coffee', 130, '☕'),
    Product('Cappuccino', 'ካፑቺኖ', 'Coffee', 200, '☕'),
    Product('Cafe Latte', 'ካፌ ላቴ', 'Coffee', 180, '☕'),
    Product('Mocha Latte', 'ሞካ ላቴ', 'Coffee', 250, '☕'),
    Product('Black Tea', 'ጥቁር ሻይ', 'Tea', 100, '🍵'),
    Product('Green Tea', 'አረንጓዴ ሻይ', 'Tea', 120, '🍵'),
    Product('Orange Juice', 'ብርቱካን ጁስ', 'Juice', 500, '🍊'),
    Product('Mango Juice', 'ማንጎ ጁስ', 'Juice', 400, '🥭'),
    Product('Club Sandwich', 'ክለብ ሳንድዊች', 'Food', 800, '🥪'),
    Product('Beef Burger', 'ቢፍ በርገር', 'Food', 900, '🍔'),
    Product('Classic Waffle', 'ክላሲክ ዋፍል', 'Food', 350, '🧇'),
  ];

  List<String> get categories =>
      ['All', 'Coffee', 'Tea', 'Juice', 'Food'];

  int get cartCount =>
      cart.values.fold(0, (a, b) => a + b);

  int get total {
    int sum = 0;
    for (var p in products) {
      sum += p.price * (cart[p.name] ?? 0);
    }
    return sum;
  }

  String tr(String en, String am) =>
      isAmharic ? am : en;

  void add(Product p) {
    setState(() {
      cart[p.name] = (cart[p.name] ?? 0) + 1;
    });
  }

  void subtract(Product p) {
    setState(() {
      int count = cart[p.name] ?? 0;
      if (count <= 1) {
        cart.remove(p.name);
      } else {
        cart[p.name] = count - 1;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF302016),
        title: Text(
          'SERK COFFEE',
          style: TextStyle(
            color: gold,
            fontWeight: FontWeight.w900,
            letterSpacing: 3,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.language),
            onPressed: () {
              setState(() => isAmharic = !isAmharic);
            },
          ),
        ],
      ),
      body: IndexedStack(
        index: page,
        children: [
          homePage(),
          menuPage(),
          cartPage(),
          ordersPage(),
          profilePage(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: page,
        backgroundColor: const Color(0xFF29211C),
        indicatorColor: gold,
        onDestinationSelected: (i) {
          setState(() => page = i);
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            label: tr('Home', 'ቤት'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.restaurant_menu),
            label: tr('Menu', 'ምናሌ'),
          ),
          NavigationDestination(
            icon: Badge(
              label: Text('$cartCount'),
              isLabelVisible: cartCount > 0,
              child: const Icon(Icons.shopping_cart_outlined),
            ),
            label: tr('Cart', 'ቅርጫት'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.receipt_long),
            label: tr('Orders', 'ትዕዛዞች'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline),
            label: tr('Profile', 'መለያ'),
          ),
        ],
      ),
    );
  }

  Widget homePage() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: const LinearGradient(
              colors: [
                Color(0xFF70452A),
                Color(0xFF302016),
              ],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                tr('WELCOME TO', 'እንኳን ወደ'),
                style: const TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 8),
              Text(
                'SERK COFFEE ☕',
                style: TextStyle(
                  color: gold,
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text(tr(
                'More than coffee. It is an experience!',
                'ከቡና በላይ፣ ልዩ ተሞክሮ!',
              )),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => setState(() => page = 1),
                style: ElevatedButton.styleFrom(
                  backgroundColor: gold,
                  foregroundColor: Colors.black,
                ),
                child: Text(tr('Explore Menu', 'ምናሌውን እይ')),
              ),
            ],
          ),
        ),
        const SizedBox(height: 25),
        sectionTitle(tr('Popular Items', 'ተወዳጅ ምርቶች')),
        ...products.take(4).map(productTile),
      ],
    );
  }

  Widget menuPage() {
    final filtered = products.where((p) {
      return (category == 'All' || p.category == category) &&
          (p.name.toLowerCase().contains(search.toLowerCase()) ||
           p.amharic.contains(search));
    }).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: TextField(
            onChanged: (v) => setState(() => search = v),
            decoration: InputDecoration(
              hintText: tr('Search menu...', 'ምናሌ ፈልግ...'),
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: card,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(25),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        SizedBox(
          height: 48,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: categories.map((c) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: ChoiceChip(
                  label: Text(c),
                  selected: category == c,
                  selectedColor: gold,
                  onSelected: (_) {
                    setState(() => category = c);
                  },
                ),
              );
            }).toList(),
          ),
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: filtered.length,
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: .72,
            ),
            itemBuilder: (context, i) =>
                productCard(filtered[i]),
          ),
        ),
      ],
    );
  }

  Widget productCard(Product p) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: card,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(p.emoji, style: const TextStyle(fontSize: 48)),
          Text(
            tr(p.name, p.amharic),
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          Text(
            '${p.price} ETB',
            style: TextStyle(color: gold, fontSize: 17),
          ),
          ElevatedButton(
            onPressed: () => add(p),
            style: ElevatedButton.styleFrom(
              backgroundColor: gold,
              foregroundColor: Colors.black,
            ),
            child: Text(tr('+ Add', '+ ጨምር')),
          ),
        ],
      ),
    );
  }

  Widget productTile(Product p) {
    return Card(
      color: card,
      child: ListTile(
        leading: Text(p.emoji, style: const TextStyle(fontSize: 30)),
        title: Text(tr(p.name, p.amharic)),
        subtitle: Text('${p.price} ETB'),
        trailing: IconButton(
          icon: Icon(Icons.add_circle, color: gold),
          onPressed: () => add(p),
        ),
      ),
    );
  }

  Widget cartPage() {
    final selected = products.where(
      (p) => (cart[p.name] ?? 0) > 0,
    ).toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        sectionTitle(tr('Shopping Cart', 'የግዢ ቅርጫት')),
        if (selected.isEmpty)
          Center(
            child: Padding(
              padding: const EdgeInsets.all(40),
              child: Text(tr(
                'Your cart is empty',
                'ቅርጫትህ ባዶ ነው',
              )),
            ),
          ),
        ...selected.map((p) => Card(
          color: card,
          child: ListTile(
            title: Text(tr(p.name, p.amharic)),
            subtitle: Text('${p.price} ETB'),
            leading: Text(p.emoji),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: () => subtract(p),
                  icon: const Icon(Icons.remove),
                ),
                Text('${cart[p.name]}'),
                IconButton(
                  onPressed: () => add(p),
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
          ),
        )),
        const SizedBox(height: 20),
        Text(
          'Total: $total ETB',
          style: TextStyle(
            color: gold,
            fontSize: 23,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 15),
        ElevatedButton(
          onPressed: selected.isEmpty ? null : () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Checkout will be connected next.'),
              ),
            );
          },
          child: Text(tr('Checkout', 'ትዕዛዝ አረጋግጥ')),
        ),
      ],
    );
  }

  Widget ordersPage() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.receipt_long, size: 65),
          const SizedBox(height: 15),
          Text(tr('My Orders', 'የእኔ ትዕዛዞች')),
          const SizedBox(height: 8),
          Text(tr(
            'Your order history will appear here.',
            'የትዕዛዝ ታሪክህ እዚህ ይታያል።',
          )),
        ],
      ),
    );
  }

  Widget profilePage() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const CircleAvatar(
          radius: 45,
          child: Icon(Icons.person, size: 50),
        ),
        const SizedBox(height: 20),
        Center(
          child: Text(
            tr('My Profile', 'የእኔ መለያ'),
            style: TextStyle(color: gold, fontSize: 24),
          ),
        ),
        const SizedBox(height: 20),
        ListTile(
          leading: const Icon(Icons.language),
          title: Text(tr('Language', 'ቋንቋ')),
          trailing: Text(isAmharic ? 'አማርኛ' : 'English'),
          onTap: () {
            setState(() => isAmharic = !isAmharic);
          },
        ),
        ListTile(
          leading: const Icon(Icons.favorite),
          title: Text(tr('Favorites', 'ተወዳጆች')),
        ),
        ListTile(
          leading: const Icon(Icons.info_outline),
          title: Text(tr('About SERK COFFEE', 'ስለ SERK COFFEE')),
        ),
      ],
    );
  }

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Text(
        title,
        style: TextStyle(
          color: gold,
          fontSize: 23,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
