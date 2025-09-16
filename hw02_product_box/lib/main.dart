import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Food Listing',
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: const Text(
            'Food Listing',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          elevation: 5,
        ),
        body: Padding(
          padding: EdgeInsets.only(top: 3),
          child: ListView(
            children: const <Widget>[
              ProductBox(
                name: "pizza",
                description: "Pizza is a savory dish of Italian origin",
                price: 500,
                image: "Untitled.jpg",
              ),
              ProductBox(
                name: "soshi",
                description: "Soshi is a Japanese dish with vinegared rice",
                price: 800,
                image: "Untitled1.jpg",
              ),
              ProductBox(
                name: "sandwich",
                description: "Sandwich is a food typically consisting of vegetables",
                price: 200,
                image: "Untitled3.jpg",
              ),
              ProductBox(
                name: "makrani",
                description:
                    "Makrani is a traditional dish from the Makran region",
                price: 100,
                image: "Untitled4.jpg",
              ),
              ProductBox(
                name: "spaghetti",
                description: "Spaghetti is a long, thin, cylindrical pasta",
                price: 100,
                image: "Untitled5.jpg",
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProductBox extends StatelessWidget {
  final String name;
  final String description;
  final int price;
  final String image;

  const ProductBox({
    super.key,
    required this.name,
    required this.description,
    required this.price,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 125,
      margin: const EdgeInsets.symmetric(vertical: 3, horizontal: 6),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(0),
        ),
        child: Row(
          children: <Widget>[
            Container(
              width: 140,
              height: double.infinity,
              child: Image.asset(
                "assets/images/$image",
                fit: BoxFit.cover,
              ),
            ),
            Expanded(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[
                    Center(
                      child: Text(
                        name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        description,
                        style: const TextStyle(fontSize: 14),
                      ),
                    ),
                    Center(
                      child: Text(
                        "Price: \$${price.toString()}",
                        style: const TextStyle(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
