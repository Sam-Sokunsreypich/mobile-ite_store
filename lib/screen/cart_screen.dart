import 'package:flutter/material.dart';
import 'package:ite_store/api/model/cart.dart';
import 'package:ite_store/api/model/product.dart';

class CartScreen extends StatefulWidget {
  const CartScreen(this.cart, this.products, {super.key});

  final Cart cart;
  final List<Product> products;

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {

  Product _findProduct(String id) => widget.products.firstWhere((p) => p.id.toString() == id);


  double get _totalPrice {
    double total = 0;
    widget.cart.computerItems.forEach((id,qty){
      total += _findProduct(id).price * qty;
    });
    return total;
  }

  void _increase(String id) => setState(() {
    widget.cart.add(id);
  });

  void _decrease(String id){
    setState(() {
      widget.cart.decrease(id);
    });
  }

  void _remove(String id){
    setState(() {
      widget.cart.remove(id);
    });
  }

  void _checkout() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title:  Text('Product Ordered'),
        content: Text('Your order Success.'),
        actions: [
          TextButton(
            onPressed: () {
              widget.cart.clear();
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: Text('OK'),
          ),
        ],
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    final items = widget.cart.computerItems;
    return Scaffold(
      appBar: _appBar,
      body: _body,
    );


  }
  PreferredSizeWidget get _appBar=> AppBar(title:Text('Product Cart') ,) ;
  Widget get _body {
    final productItems = widget.cart.computerItems;
    if(productItems.isEmpty){
      return const Center(child: Text('Cart is Empty'),);
    }
    return Column(
      children: [
        Expanded(child:
        ListView.builder(
          itemCount: productItems.length,
          itemBuilder: _buildItem,
        )

        ),
        Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total: \$${_totalPrice.toStringAsFixed(2)}',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ElevatedButton(
                onPressed: _checkout,
                child: const Text('Checkout'),
              ),
            ],
          ),
        )

      ],

    );
  }

  Widget _buildItem(BuildContext context, int index) {
    final entry = widget.cart.computerItems.entries.elementAt(index);
    final product = _findProduct(entry.key);

    return ListTile(
      leading: Image.network(product.thumbnail, width: 56, fit: BoxFit.cover),
      title: Text(product.name),
      subtitle: Text('\$${product.price}'),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(icon: const Icon(Icons.remove), onPressed: () => _decrease(entry.key)),
          Text('${entry.value}'),
          IconButton(icon: const Icon(Icons.add), onPressed: () => _increase(entry.key)),
          IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: () => _remove(entry.key)),
        ],
      ),
    );
  }





}
