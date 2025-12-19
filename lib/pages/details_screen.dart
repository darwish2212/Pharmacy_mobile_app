import 'package:flutter/material.dart';
import 'package:pharmacy_project/model/item.dart';

class Details extends StatefulWidget {
  Item product;
  Details({required this.product});
  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
  bool isShowMore = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 76, 141, 95),
        title: Text(
          "Details screen",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
  
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Center(
              child: Image.asset(widget.product.imgpath),
            ),
            SizedBox(height: 11),
            Text("\$ ${widget.product.price}", style: TextStyle(fontSize: 20)),
            SizedBox(height: 16),
            
            SizedBox(
              width: double.infinity,
              child: Text(
                "Details :",
                style: TextStyle(fontSize: 26),
                textAlign: TextAlign.start,
              ),
            ),
            Text(
              widget.product.description, 
              style: TextStyle(fontSize: 18),
              maxLines: isShowMore ? 3 : null,
              overflow: TextOverflow.fade,
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  isShowMore = !isShowMore;
                });
              },
              child: Text(
                isShowMore ? "show more" : "show less",
                style: TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
