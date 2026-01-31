import 'dart:ui';

import 'package:flutter/material.dart';

class FirstApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading:IconButton(onPressed:(){}, icon: Icon(Icons.arrow_back_ios_new_rounded)),
        actions: [Icon(Icons.share)]
      ),
      body:
    
      Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          
          children:[
            //aitem
            Center(
              child: Row(children: [
                Image.network('https://hilltopfruit.com.au/cdn/shop/products/RedDeliciousApple_Hilltop_Fruit_2048x.jpg?v=1629972117',
                width: 450,height: 170 ,)
              ]
              ),
            ),
            SizedBox(width: 20),
            //name
            Row(
              children: [
                Text('Naturel Red Apple',style: TextStyle(fontSize: 25,fontWeight: FontWeight.w700)),
                
                Expanded(
                  child: Row(mainAxisAlignment: MainAxisAlignment.end,
                    children:[Icon(Icons.favorite_border_outlined,size: 25)]),
                ),
                SizedBox(width: 10,)
              ],
            ),
            Row(
              children: [
                Text('1Kg,price',style: TextStyle(color: Colors.blueGrey ,fontSize: 20),)
              ],
        
            ),
        
            //price
          Row(
            children: [
              IconButton(onPressed: (){}, icon: Icon(Icons.remove),style: IconButton.styleFrom(focusColor:  Colors.grey),iconSize: 25,),
              SizedBox(width: 20,),
              Container( 
                child: Text('1',style: TextStyle(fontSize: 30,fontWeight: FontWeight.w300),),
              ),
              SizedBox(width: 20,),
              IconButton(onPressed: (){}, icon: Icon(Icons.add),style: IconButton.styleFrom(focusColor: Colors.green),iconSize: 25,),
              SizedBox(width: 250,),
              Text('4.99',style: TextStyle(fontSize: 30,fontWeight: FontWeight.w800),)
            ],
          ),
            //difenation
         
              SizedBox(height: 5,),
          Row(
            children: [
              Text('Product Detail',
              style: TextStyle(fontSize:20 ,fontWeight: FontWeight.w800),)
            ],
          ),
          SizedBox(height: 10,),
          Row(
            children: [
              Column(
                children: [
                  Text('Apples are nutritious. Apples may be good for weight',
              style: TextStyle(color: Colors.blueGrey ,fontSize:19 ),),
                  Text('loss. Apples may be good for your heart. As part Of A',
              style: TextStyle(color: Colors.blueGrey ,fontSize:19 ),),
                  Text('healthy and varied diet.',
              style: TextStyle(color: Colors.blueGrey ,fontSize:19 ),)

                ],
              )
              
            ],
          ),
            //nutritions
          Row(
            children: [
              Text('Nutritions',
              style: TextStyle(fontSize: 20,fontWeight: FontWeight.w800) ,),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    IconButton(onPressed: (){}, icon: Icon(Icons.arrow_forward_ios))
                  ],
                ),
              )
            ],
          ),
          SizedBox(height: 20,),
            //review
          Row(
            children: [
              Text('Review',
              style: TextStyle(fontSize: 20,fontWeight: FontWeight.w800) ,),
              
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    icon_star(),
                    icon_star(),
                    icon_star(),
                    icon_star(),
                    icon_star(),
                    
                    IconButton(onPressed: (){}, icon: Icon(Icons.arrow_forward_ios))
                  ],
                ),
              )
            ],
          )
            //Add basket
            ,
           
               Expanded(
                 child: InkWell(
                  onTap: () {},
                   child: Container(
                    decoration:  BoxDecoration( color: const Color.fromARGB(255, 66, 147, 109),borderRadius: BorderRadius.circular(20)),
                    child:Row( mainAxisAlignment: MainAxisAlignment.center, 
                      children: [ Text('Add Basket',style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.w500),)
                    ])
                    ),
                 ),
               ),
            
             
               
          ]
        ),
      ) ,
    );
  
  }
}

class icon_star extends StatelessWidget {
  const icon_star({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(onPressed: (){}, icon: Icon(Icons.star),color: Colors.deepOrangeAccent);
  }
}
