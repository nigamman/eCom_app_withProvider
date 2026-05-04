import 'package:flutter/material.dart';
import 'package:shopping_app/pro_info.dart';
import 'package:shopping_app/product_data.dart';
import 'package:shopping_app/product_page.dart';

class ProductList extends StatefulWidget {
   ProductList({super.key});

  @override
  State<ProductList> createState() => _ProductListState();
}

class _ProductListState extends State<ProductList> {

  final List<String> filters = ['All', 'Adidas', 'Nike', 'Bata'];
  late String selectedFilter;

  @override
  void initState() {
    selectedFilter = filters[0];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Text('Shoe\nCollection', style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),),
              ),
              Expanded(child: TextField(
                decoration:
                InputDecoration(hintText: 'Search', prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.horizontal(left: Radius.circular(30)),
                  ),
                ),
              )),
            ],
          ),
          SizedBox(
            height: 120,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: filters.length,
              itemBuilder: (context, index) {
                final filter = filters[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedFilter = filter;
                      });
                    },
                    child: Chip(
                      backgroundColor: selectedFilter == filter ? Color.fromRGBO(254, 206, 1, 1) : Color.fromRGBO(245, 247, 249, 1),
                      label: Text(filter),
                      labelStyle: Theme.of(context).textTheme.bodySmall,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    ),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final product = products[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                          MaterialPageRoute(
                              builder: (context) {
                                return InfoPage(product: product);
                              }
                          ));
                    },
                    child: ProductPage(
                      title: product['title'] as String,
                      price: product['price'] as double,
                      image: product['imgURL'] as String,
                      bgcolor: index.isOdd ? Colors.orange.shade50 : Colors.orange.shade100 ,
                    ),
                  );
                }
            ),
          )
        ],
      ),
    );
  }
}
