import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopping_app/cardProvider.dart';
import 'package:shopping_app/cart_page.dart';


class InfoPage extends StatefulWidget {
  final Map<String, Object> product;
  const InfoPage({
    super.key, required this.product,
  });

  @override
  State<InfoPage> createState() => _InfoPageState();
}

class _InfoPageState extends State<InfoPage> {
  int selectedSize = 0;

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Details'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Text(widget.product['title'] as String, style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),),
          Spacer(),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Image.asset(widget.product['imgURL'] as String, height: 200),
          ),
          Spacer(flex: 2),
          Container(
            height: 250,
            decoration: BoxDecoration(
              color: Colors.orange.shade50
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('\$${widget.product['price'].toString()}', style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),),
                SizedBox(height: 10,),
                SizedBox(
                  height: 50,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: (widget.product['sizes'] as List<int>).length,
                    itemBuilder: (context, index) {
                      final size = (widget.product['sizes'] as List<int>)[index];
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedSize = size;
                            });
                          },
                          child: Chip (
                            label: Text(size.toString()),
                            backgroundColor: selectedSize == size ? Colors.orangeAccent : null,
                          ),
                        ),
                      );
                    }
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: ElevatedButton(
                    onPressed: () {
                      if(selectedSize == 0) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Select Size')),);
                            return;
                      }
                      context.read<CartProvider>().addProduct
                        ({
                        'id': widget.product['id'],
                        'title': widget.product['title'],
                        'price': widget.product['price'],
                        'size': selectedSize,
                        'company': widget.product['company'],
                        'imgURL': widget.product['imgURL'],
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Product added')));
                      Navigator.push(context, MaterialPageRoute(builder: (_) => CartPage()));
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.orange.shade300, minimumSize: Size(double.infinity,50)),
                    child: Text('Add to Cart', style: TextStyle(color: Colors.black),),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),

    );
  }
}
