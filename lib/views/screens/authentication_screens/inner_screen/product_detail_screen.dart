import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myproject/provider/cart_provider.dart';

class ProductDetailScreen extends ConsumerStatefulWidget {

  final dynamic productData;
  const ProductDetailScreen({super.key, required  this.productData});

  @override
  _ProductDetailScreenState createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends ConsumerState<ProductDetailScreen> {
  @override
  Widget build(BuildContext context) {
    final _cartProvider = ref.read(cartProvider.notifier);
    return Scaffold(
      appBar: AppBar( centerTitle: true,
        title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("productDetails",
            textAlign: TextAlign.center,
            style: GoogleFonts.lato(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFF363330,),
            ),
          ),
          IconButton(onPressed: (){

          }, icon:Icon(Icons.favorite,),color: Colors.red,)
        ],
      ),
      iconTheme: IconThemeData(color: Colors.pink),),
      body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          Center(
            child: Container(
              width: 260,
              height: 274,
              clipBehavior: Clip.hardEdge,
              decoration: BoxDecoration(),
              child: Stack(clipBehavior: Clip.none,

              children: [
                Positioned(left: 0,
                    top:0,
                    child: Container(
                      width: 260,
                      height:260 ,
                      clipBehavior: Clip.hardEdge,
                      decoration: BoxDecoration(
                        color: Color(0xFFD8DDFF),
                        borderRadius: BorderRadius.circular(130,),
                      ),
                    )),
                Positioned(left: 22,
                    top:0,
                    child: Container(
                      width: 216,
                      height:274 ,
                      clipBehavior: Clip.hardEdge,
                      decoration: BoxDecoration(
                        color: Color(0xFF9CA8FF),
                        borderRadius: BorderRadius.circular(14,),
                      ),
                      child: SizedBox(
                        height: 300,
                        child: PageView.builder( itemCount: widget.productData['productImage'].length,itemBuilder: (context,index){
                       return Image.network(widget.productData['productImage'],
                       width: 198,
                       height: 225,
                       fit: BoxFit.cover,);
                        }),
                      ),
                    ),
                )
              ],),
            ),
          ),

          Row(
            mainAxisAlignment:MainAxisAlignment.spaceBetween ,
            children: [
              Text(widget.productData['productName'],style:
              GoogleFonts.lato(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
                color:Color(0xFF3c55EF)
              ),),
            Text("\$${widget.productData['productPrice'].toStringAsFixed(2)}",
              style:
              GoogleFonts.roboto(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                  color:Color(0xFF3c55EF)
              ),),
            ],
          ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(widget.productData['category'],style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold
              ),),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Size",style: GoogleFonts.lato(
                    fontSize: 16,
                    letterSpacing: 1.6,
                    color: Color(0xFF343434)

                  ),),
                  SizedBox(
                    height: 50,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      shrinkWrap: true,
                      itemCount: widget.productData['productSize'].length,
                        itemBuilder: (context,index){
                         return Padding(
                           padding: const EdgeInsets.all(8.0),
                           child: InkWell(
                             onTap: (){

                             }, child: Container(
                             decoration: BoxDecoration(
                               color: Color(0xFF000080),
                               borderRadius: BorderRadius.circular(5,),
                             ),
                             child: Padding(padding: EdgeInsets.all(8),
                             child: Text(widget.productData['productSize'][index],
                             style: GoogleFonts.lato(
                               color:Colors.white
                             ),),),
                           ),
                           ),
                         );
                    }),
                  )
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Text("About",style:
                GoogleFonts.lato(
                  fontSize: 16,
                  letterSpacing: 1,
                  color: Color(0xFF363330)
                ),),

                Text(widget.productData['description'])
            ],)
        ],),

      bottomSheet: Padding(padding: EdgeInsets.all(8),
      child: InkWell(onTap: (){
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            margin: EdgeInsets.all(15,),
            behavior: SnackBarBehavior.floating,
            content: Text(widget.productData['productName'])));

        _cartProvider.addProductToCart(productName: widget.productData['productName'],
            productPrice: widget.productData['productPrice'],
            categoryName: widget.productData['category'],
            imageUrl: widget.productData['productImage'],
            quantity: 1,
            productId: widget.productData['productId'],
            productSize: '',
            discount: widget.productData['discount'],
            description: widget.productData['description'],
            inStock: widget.productData['quantity']);


      },
          child: Container(
            width: 386,
            height: 48,
            clipBehavior: Clip.hardEdge,
            decoration: BoxDecoration(
              color:Color(0xFF3B54EE),
              borderRadius: BorderRadius.circular(24,),
            ),
            child: Center(child:
              Text("ADD TO CART",style: GoogleFonts.lato(
                color:Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold
              ),),),
          ),),),

    );
  }
}
