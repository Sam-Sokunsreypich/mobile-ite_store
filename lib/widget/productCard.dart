import 'package:flutter/material.dart';
import 'package:ite_store/api/model/product.dart';
import 'package:ite_store/app/config.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback? onTap;
  final VoidCallback? onAddToCard;

  const ProductCard({
    super.key,
    required this.product,
    this.onTap,
    this.onAddToCard,
  });

  @override
  Widget build(BuildContext context) {
    return card;
  }

  Widget get card {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 1,
        child: cardContent,
      ),
    );
  }

  Widget get cardContent {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        productThumbnail,
        productDetails,
      ],
    );
  }

  Widget get productThumbnail {
    return SizedBox(
      height: 120,
      width: double.infinity,
      child: Container(
        color: Colors.grey[100],
        child: Image.network(
          product.thumbnail,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => const Center(
            child: Icon(Icons.broken_image, size: 40, color: Colors.grey),
          ),
        ),
      ),
    );
  }

  Widget get productDetails {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          productTitle,
          const SizedBox(height: 4),
          productDescription,
          const SizedBox(height: 8),
          productActionRow,
        ],
      ),
    );
  }

  Widget get productTitle {
    return Text(
      product.name,
      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget get productDescription {
    return Text(
      product.description,
      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget get productActionRow {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        productPrice,
        cartButton,
      ],
    );
  }

  Widget get productPrice {
    return Text(
      '\$${product.price.toStringAsFixed(2)}',
      style: const TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 18,
        color: Colors.blueAccent,
      ),
    );
  }


  Widget get cartButton {
    if(Config().env != 'DEMO'){
  return IconButton(
  onPressed: onAddToCard,
  icon: const Icon(Icons.add_shopping_cart, size: 24, color: Colors.blueAccent),
  constraints: const BoxConstraints(),
  padding: EdgeInsets.zero,
  );

  }else{
  return Text("");
  }
}  }