

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HeaderScreen extends StatelessWidget {
  const HeaderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(width: MediaQuery.of(context).size.width,
     // height: MediaQuery.of(context).size.height * 0.17,
      child: Stack(children: [
        Image.asset('assets/icons/Header.png',width:MediaQuery.of(context).size.width,
        fit:BoxFit.cover),

        Positioned(left: 48,top:55,
            child: SizedBox(
              width: 250,height: 50,
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Enter text',hintStyle: TextStyle(color: Colors.grey,fontSize: 14),
                  contentPadding: EdgeInsets.symmetric(horizontal: 5,vertical: 15),
                  prefixIcon: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Image.asset('assets/icons/search.png',height:20,width: 20,),
                  ),
                  suffixIcon: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Image.asset('assets/icons/camera 1.png'),
                  ),
                  fillColor: Colors.grey.shade200,
                  filled: true,
                  focusColor: Colors.black

                ),
              ),
            )),
      Positioned(left:320,top:65, child: Material( type: MaterialType.transparency,child: InkWell(onTap: (){},
       child: Ink( width: 30,height: 30 ,decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage('assets/icons/Vector.png')))),),)),

        Positioned(left:365,top:65, child: Material( type: MaterialType.transparency,child: InkWell(onTap: (){},
          child: Ink( width: 30,height: 30 ,decoration: BoxDecoration(
              image: DecorationImage(
                  image: AssetImage('assets/icons/chat (2).png')))),),)),



      ]));



    
  }
}
