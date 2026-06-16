import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/async_module/product_mode.dart';
import 'package:flutter_application/async_module/url_util.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';



class ProductDetailScreen extends StatefulWidget {
  // const ProductDetailScreen({super.key});
  ProductModel item;
  ProductDetailScreen(this.item, {super.key});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  final _urlUtil = UrlUtil();
  @override
  Widget build(BuildContext context) {
    final item = this.widget.item;
    return Scaffold(
      appBar: AppBar(title: Text("Product Detail")),
      body: ListView(
        padding: EdgeInsets.all(8),
        children: [
          _buildSldeShow(),
          Row(
            children: [
              Expanded(
                child: Card(
                  child: ListTile(
                    leading: Icon(Icons.shopping_cart),
                    title: Text(item.title),
                  ),
                ),
              ),
              Card(
                color: Theme.of(context).colorScheme.primaryContainer,
                child: IconButton(
                  onPressed: () {
                    String number = "+88512345678";
                    _urlUtil.open("tel:$number");
                  },
                  icon: Icon(Icons.phone),
                ),
              ),
            ],
          ),

          Card(child: ListTile(title: Text(item.description))),
          Card(
            child: ListTile(
              leading: Icon(Icons.category),
              title: Text(item.category.name),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: Card(
                  child: ListTile(
                    leading: FaIcon(FontAwesomeIcons.dollarSign),
                    title: Text(item.price.toStringAsFixed(2)),
                  ),
                ),
              ),
              Card(
                color: Theme.of(context).colorScheme.primaryContainer,
                child: TextButton.icon(
                  onPressed: () {
                    final String map =
                        "https://www.google.com/maps/place/National+University+of+Management/@11.5747699,104.918627,17z/data=!3m1!4b1!4m6!3m5!1s0x310951431e152d17:0x9b79af8befbd4a18!8m2!3d11.5747699!4d104.918627!16s%2Fm%2F0279my9?entry=ttu&g_ep=EgoyMDI2MDUyMC4wIKXMDSoASAFQAw%3D%3D";
                    _urlUtil.open(map);
                  },
                  label: Text("View on Map"),
                  icon: Icon(Icons.map),
                ),
              ),
            ],
          ),
          FilledButton.icon(
            onPressed: () {},
            icon: Icon(Icons.shopping_cart),
            label: Text("Add to Cart"),
          ),
        ],
      ),
    );
  }

  Widget _buildSldeShow() {
    final images = this.widget.item.images;
    return CarouselSlider.builder(
      options: CarouselOptions(enlargeCenterPage: true, aspectRatio: 1 / 1),
      itemCount: images.length,
      itemBuilder: (context, index, viewIndex) {
        final pic = images[index];
        return ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: CachedNetworkImage(
            imageUrl: pic,
            placeholder: (_, _) => Container(color: Colors.grey.shade300),
            errorWidget: (_, _, __) => Container(color: Colors.grey.shade800),
            fit: BoxFit.cover,
            width: double.infinity,
          ),
        );
      },
    );
  }
}
