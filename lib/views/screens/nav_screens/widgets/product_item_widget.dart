import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myproject/views/screens/authentication_screens/inner_screen/product_detail_screen.dart';

class ProductItemWidget extends StatelessWidget {

  final  dynamic productData;

  const ProductItemWidget({super.key, this.productData});


  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        Navigator.push(context,MaterialPageRoute(builder: (context){
return ProductDetailScreen(productData:productData ,);
        }));
      },
      child: Container(
        height: 245,
        width: 146,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned( left: 0,
                top:0,
                child:Container(
                  height: 245,
                  width: 146,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(4),
                    boxShadow: [BoxShadow(color:Color(0x0f040828),
                    spreadRadius: 0,
                    offset: Offset(0, 18),
                    blurRadius: 30)]
                  ),
                ) ),
            Positioned(
              left:7,
                top:115,
                child: Text(productData['productName'],
                style: GoogleFonts.lato(color: Color(0xFF1E3354),
                fontSize: 14,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.3),)),



            Positioned(left: 7,
                top:135,
                child: Text(productData['category'],style:GoogleFonts.lato(color:Color(0xFF7F8E9D),
                fontSize: 12,
                letterSpacing: 0.2))),
            Positioned(
              left:5,
                top:170,
                child: Text("\$${productData['discount']}",style:
                  GoogleFonts.lato(color: Color(0xFF1E3354),
                  fontSize:18,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.4),)),
            Positioned( left: 51,
                top:172
                ,child: Text("\$${productData['productPrice']}",style:
                TextStyle(color: Colors.grey,
                    fontSize:16,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.3,
                decoration: TextDecoration.lineThrough),)),

            Positioned( left: 9,
                top: 9,
                child: Container(width: 128,
                height: 108,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(3,),
                ),
                child: Stack(clipBehavior: Clip.none,
                children: [
                  Positioned(left:-1,
                      top:-1,
                      child: Container(
                        width: 130,
                          height: 110,
                        decoration: BoxDecoration(
                          color:Color(0xFFFF5C3),
                          border: Border.all(width: 0.8,
                          color: Colors.white),
                          borderRadius: BorderRadius.circular(4,),
                        ),
                      )),

                  Positioned( left:10,
                      top:4,
                      child: Opacity(opacity: 0.5,child: Container(
                        width: 110,
                          height: 100,
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          color: Color(0xFFFFF44F),
                          borderRadius: BorderRadius.circular(50,),
                        ),
                      ),)),
                  Positioned(left:30,
                      top:20,
                      child: CachedNetworkImage(imageUrl: productData['productImage'],
                        width: 70,
                        height: 70,))



                ],),)),

            Positioned(
              left: 80,
                top:155,
                child: Text("500> sold",style: GoogleFonts.lato(
                  color: Color(0xFF7F8E9D),
                  fontSize: 12,

                ),)),
            Positioned( left: 23,
                top:155,child: Text("4..5",style: GoogleFonts.lato(fontSize: 12),)),

            Positioned( left: 104,
                top:15,child: Container(width:30,
                height: 30,
                decoration: BoxDecoration(
                  color: Color(0xFFFA634D),
                  borderRadius: BorderRadius.circular(14,),
                  boxShadow: [BoxShadow(color: Color(0x33FF2000),
                  spreadRadius: 0,
                  offset: Offset(0, 7),
                  blurRadius: 15)]
                ),)),

            Positioned(
            top: 5,
                right: 268,
                child: IconButton(onPressed: (){}, icon: Icon(Icons.favorite_border,color: Colors.white,)))
          ],
        ),
      ),
    );
  }
}
