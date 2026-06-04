import 'package:flutter/material.dart';

enum Product {
  dart(title: 'Dart', description:'the best object language'  , imagePath: 'assets/assets/ex3/dart.png'),
  flutter(title: "Flutter" , description:'the best mobile widet library' ,imagePath: 'assets/assets/ex3/flutter.png'),
  firebase(title:'Firebase',  description: 'the best cloud database',  imagePath: 'assets/assets/ex3/firebase.png');

  const Product({
    required this.imagePath,
    required this.title,
    required this.description,
  });
  final String title;
  final String description;
  final String imagePath;
  
}

class ProductCard extends StatelessWidget {
  final Product product;
  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(50),
      
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), color: Colors.white,
      ),
      margin: EdgeInsets.all(15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SizedBox(width: 20,),
              Image.asset(product.imagePath, height: 150, width: 150,),
            ],
          ),
          Text(
             product.title,
            style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 40,),
          Text(
            product.description,
            style: TextStyle(fontSize: 24,),
          ),
            ],
          
      ),
    );
  }
}

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        body: Center(
          child: Container(
            color: Colors.white,
            width: 900,
            child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
               Container(  
                margin: EdgeInsets.only(left: 25),
                child: Text(
                "Product",
                style: TextStyle(color: Colors.black, fontSize: 50)
              ),
              ),
              
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(10),
                  color: const Color.fromARGB(255, 24, 120, 255),
                  child: SingleChildScrollView(
                    child: Column(
                        children: [
                          SizedBox(height: 13),
                          ProductCard(product: Product.dart),
                          ProductCard(product: Product.flutter),
                          ProductCard(product: Product.firebase),
                        ],
                      ),
                  ),
                  
                ), 
              ),
          
            ],
          ),
          )
        ),
      ),
    ),
  );
}
