class Cart {
  final Map<String, int> _computerItems = {};

  void add(String productId){
    _computerItems[productId] = (_computerItems[productId]?? 0) +1;
  }

  void decrease(String productId){
    if((_computerItems[productId] ?? 0) <= 1){
      _computerItems.remove(productId);
    }else{
      _computerItems[productId] = _computerItems[productId]! - 1;
    }
  }

  void remove(String productId){
    _computerItems.remove(productId);
  }
  void clear() => _computerItems.clear();
  int get totalCount => _computerItems.values.fold(0, (sum, qty) => sum + qty);
  Map<String, int > get computerItems => _computerItems;


}