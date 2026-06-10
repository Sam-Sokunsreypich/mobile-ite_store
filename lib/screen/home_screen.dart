import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:ite_store/api/model/product.dart';
import 'package:ite_store/api/model/cart.dart';
import 'package:ite_store/app/config.dart';
import 'package:ite_store/screen/cart_screen.dart';
import 'package:ite_store/widget/productCard.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  List<Product> _products = [];
  List<Product> _filtered = [];
  bool _isLoading = true;
  final Cart _cart = Cart();
  final TextEditingController _searchController = TextEditingController();
  @override
  void initState() {

    super.initState();
    loadProductList();
    _searchController.addListener(_onSearch);

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: _appBar ,
        body: Column(
          children: [
            _searchBar,
            Expanded(child: _body)
          ],
        )
    );
  }
  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  PreferredSizeWidget get _appBar {
    if(Config().env == 'DEMO'){
      return AppBar(title: Text("ITE Store"));
    }else{
    return AppBar(title: Text("ITE Store"),
      actions: [
        IconButton(
          icon: Badge(
            label: Text('${_cart.totalCount}'),
            isLabelVisible: _cart.totalCount > 0,
            child: Icon(Icons.shopping_cart),
          ),
          onPressed: _onCartClick,
        )
      ],);
  }
  }

  void _onCartClick(){
    final route = MaterialPageRoute(
        builder: (_) => CartScreen(_cart,_products));
    Navigator.push(context, route);
  }

  Widget get _body{
    if (_isLoading) {
      return Center(child: CircularProgressIndicator(),);
    }
    if(_filtered.isEmpty) { return Center(child: Text('No products Found'),);}


    final productItems = _filtered.map((product) {
      return ProductCard(
        product: product,
        onAddToCard: () => _addToCart(product),
        onTap: () {
        },
      );
    }).toList();
    return GridView.count(
      padding: EdgeInsets.symmetric(horizontal: 16),
      crossAxisCount: 2,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      childAspectRatio: 0.72,
      children: productItems, );
  }



  Widget get _searchBar => Padding(padding: const EdgeInsets.all(8.0),
    child: TextField(
      controller: _searchController,
      decoration: InputDecoration(
          hintText: 'search products',
          prefixIcon: Icon(Icons.search),
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12)
          )
      ),
    ),
  );




  Future<String> loadProductJson(String url) async{
    final response = await get(Uri.parse(url));
    if(response.statusCode != 200){
      return '';
    }
    return response.body;
  }


  void loadProductList() async {
    print('BASE URL = ${Config().apiBaseUrl}');
    final apiUrl = '${Config().apiBaseUrl}products.json';
    print('API URL = $apiUrl');
    final jsonString = await loadProductJson(apiUrl);

    print(jsonString);
    final productJsonMap = jsonDecode(jsonString);
    final products = (productJsonMap as List)
        .map((json)=> Product.fromJson(json))
        .toList();
    setState(() {
      _products = products;
      _filtered = products;
      _isLoading = false;
    });
  }

  void _addToCart(Product product){
    setState(() {
      _cart.add(product.id.toString());
    });
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${product.name} add To card'), duration: Duration(seconds: 1),)
    );
  }


  void _onSearch() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filtered = _products
          .where((p) => p.name.toLowerCase().contains(query))
          .toList();
    });
  }


}



