// App 3 - Shopy (Shop): ListView.builder, counters with setState, Stack badge, totals
import 'package:flutter/material.dart';

const _primary = Color(0xFFD6336C);
const _text = Color(0xFF2B1220);
const _secondary = Color(0xFF8A6F7B);
const _bg = Color(0xFFFFF4F8);
const _chip = Color(0xFFFFE3EE);
const _badge = Color(0xFFFF8A00);

class Product {
  final String name, details, image;
  final int price;
  final String category;
  int qty;
  Product(this.name, this.details, this.image, this.price, this.category,
      {this.qty = 0});
}

class ShopyShop extends StatefulWidget {
  const ShopyShop({super.key});
  @override
  State<ShopyShop> createState() => _ShopyShopState();
}

class _ShopyShopState extends State<ShopyShop> {
  final products = [
    Product('Headphones', 'Black · Bluetooth 5.3', 'assets/images/headphones.jpg', 1250, 'Audio', qty: 1),
    Product('Smart Watch', 'Silver · 44mm', 'assets/images/smart_watch.jpg', 2400, 'Wearables', qty: 2),
    Product('Running Shoes', 'White · Size 43', 'assets/images/running_shoes.jpg', 1800, 'Wearables', qty: 1),
    Product('Backpack', 'Navy · 25L', 'assets/images/backpack.jpg', 650, 'Bags'),
  ];
  final cats = const ['All', 'Audio', 'Wearables', 'Bags'];
  String selected = 'All';

  int get cartCount => products.fold(0, (s, p) => s + p.qty);

  @override
  Widget build(BuildContext context) {
    final list = selected == 'All'
        ? products
        : products.where((p) => p.category == selected).toList();
    return Scaffold(
      backgroundColor: _bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('Discover',
                          style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              color: _text)),
                      Text('Best picks for you',
                          style: TextStyle(fontSize: 12, color: _secondary)),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () async {
                    await Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => ShopyCart(products: products)));
                    setState(() {});
                  },
                  child: Stack(clipBehavior: Clip.none, children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14)),
                      child: const Icon(Icons.shopping_cart_outlined,
                          color: _text),
                    ),
                    Positioned(
                      top: -4,
                      right: -4,
                      child: Container(
                        width: 18,
                        height: 18,
                        alignment: Alignment.center,
                        decoration: const BoxDecoration(
                            color: _badge, shape: BoxShape.circle),
                        child: Text('$cartCount',
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ]),
                ),
              ]),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                height: 78,
                padding: const EdgeInsets.symmetric(horizontal: 18),
                decoration: BoxDecoration(
                    color: _primary, borderRadius: BorderRadius.circular(16)),
                child: Row(children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Winter Sale',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold)),
                        Text('Up to 40% off on accessories',
                            style:
                                TextStyle(color: Colors.white70, fontSize: 11)),
                      ],
                    ),
                  ),
                  const Icon(Icons.card_giftcard, size: 36, color: Colors.white),
                ]),
              ),
              const SizedBox(height: 14),
              SizedBox(
                height: 32,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: cats.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (_, i) {
                    final on = cats[i] == selected;
                    return GestureDetector(
                      onTap: () => setState(() => selected = cats[i]),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: on ? _text : _chip,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(cats[i],
                            style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: on ? Colors.white : _secondary)),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 14),
              Expanded(
                child: ListView.separated(
                  itemCount: list.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (_, i) => ProductTile(
                    product: list[i],
                    onChanged: () => setState(() {}),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProductTile extends StatelessWidget {
  final Product product;
  final VoidCallback onChanged;
  const ProductTile({super.key, required this.product, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final p = product;
    return Container(
      height: 100,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: Row(children: [
        Container(
          width: 76,
          height: 76,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
              color: _chip, borderRadius: BorderRadius.circular(14)),
          child: Image.asset(p.image, fit: BoxFit.cover),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(p.name,
                  style: const TextStyle(
                      fontSize: 15, fontWeight: FontWeight.bold, color: _text)),
              Text(p.details,
                  style: const TextStyle(fontSize: 11, color: _secondary)),
              const SizedBox(height: 4),
              Text('EGP ${_fmt(p.price)}',
                  style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: _primary)),
            ],
          ),
        ),
        QuantityCounter(
          qty: p.qty,
          onMinus: () {
            if (p.qty > 0) {
              p.qty--;
              onChanged();
            }
          },
          onPlus: () {
            p.qty++;
            onChanged();
          },
        ),
      ]),
    );
  }
}

class QuantityCounter extends StatelessWidget {
  final int qty;
  final VoidCallback onMinus, onPlus;
  const QuantityCounter(
      {super.key, required this.qty, required this.onMinus, required this.onPlus});

  @override
  Widget build(BuildContext context) {
    Widget btn(String s, VoidCallback f, bool filled) => GestureDetector(
          onTap: f,
          child: Container(
            width: 24,
            height: 24,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: filled ? _primary : _chip,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(s,
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: filled ? Colors.white : _primary)),
          ),
        );
    return Row(mainAxisSize: MainAxisSize.min, children: [
      btn('−', onMinus, false),
      SizedBox(
        width: 26,
        child: Text('$qty',
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.bold, color: _text)),
      ),
      btn('+', onPlus, true),
    ]);
  }
}

class ShopyCart extends StatefulWidget {
  final List<Product> products;
  const ShopyCart({super.key, required this.products});
  @override
  State<ShopyCart> createState() => _ShopyCartState();
}

class _ShopyCartState extends State<ShopyCart> {
  static const delivery = 50;

  List<Product> get items => widget.products.where((p) => p.qty > 0).toList();
  int get subtotal => items.fold(0, (s, p) => s + p.price * p.qty);
  int get count => items.fold(0, (s, p) => s + p.qty);

  @override
  Widget build(BuildContext context) {
    final list = items;
    return Scaffold(
      backgroundColor: _bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(children: [
            Row(children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12)),
                  child: const Icon(Icons.arrow_back, size: 18, color: _text),
                ),
              ),
              const SizedBox(width: 12),
              Text('My Cart ($count items)',
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold, color: _text)),
            ]),
            const SizedBox(height: 16),
            Expanded(
              child: list.isEmpty
                  ? const Center(
                      child: Text('Your cart is empty',
                          style: TextStyle(color: _secondary)))
                  : ListView.separated(
                      itemCount: list.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (_, i) => ProductTile(
                          product: list[i], onChanged: () => setState(() {})),
                    ),
            ),
            Container(
              height: 48,
              padding: const EdgeInsets.only(left: 14, right: 6),
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(14)),
              child: Row(children: [
                const Icon(Icons.local_offer_outlined, size: 16, color: _secondary),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text('Promo code',
                      style: TextStyle(color: _secondary, fontSize: 12)),
                ),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _text,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                  ),
                  child: const Text('Apply', style: TextStyle(fontSize: 12)),
                ),
              ]),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(16)),
              child: Column(children: [
                _row('Subtotal', 'EGP ${_fmt(subtotal)}'),
                const SizedBox(height: 6),
                _row('Delivery', list.isEmpty ? 'EGP 0' : 'EGP $delivery'),
                const Divider(height: 22),
                _row('Total',
                    'EGP ${_fmt(subtotal + (list.isEmpty ? 0 : delivery))}',
                    big: true),
              ]),
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: list.isEmpty ? null : () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: _primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
                child: const Text('Checkout',
                    style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _row(String l, String v, {bool big = false}) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(l,
              style: TextStyle(
                  fontSize: big ? 15 : 12,
                  fontWeight: big ? FontWeight.bold : FontWeight.normal,
                  color: big ? _text : _secondary)),
          Text(v,
              style: TextStyle(
                  fontSize: big ? 16 : 12,
                  fontWeight: FontWeight.bold,
                  color: big ? _primary : _text)),
        ],
      );
}

String _fmt(int n) => n.toString().replaceAllMapped(
    RegExp(r'(\d)(?=(\d{3})+$)'), (m) => '${m[1]},');
