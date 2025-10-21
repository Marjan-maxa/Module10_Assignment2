import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final courses = [
      {
        'title': 'Full Stack Web Development with JavaScript (MERN)',
        'image': 'asset/javascript.jpg',
        'batch':'ব্যাচ ১১',
        'seat':'৬ সিট বাকি'
      },
      {
        'title': 'Full Stack Web Development with Python, Django & React',
        'image': 'asset/python.jpg',
        'batch':'ব্যাচ ৬',
        'seat':'৮৬ সিট বাকি'

      },
      {
        'title': 'SQA: Manual & Automated Testing',
        'image': 'asset/SQL.jpg',
        'batch':'ব্যাচ ৭',
        'seat':'৭৫ সিট বাকি'
      },
      {
        'title': 'Full Stack Web Development with ASP.Net Core',
        'image': 'asset/webd.jpg',
        'batch':'ব্যাচ ১৩',
        'seat':'৬৫ সিট বাকি'
      },
    ];
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(onPressed: (){}, icon: Icon(Icons.search,color: Colors.black,))
        ],
        backgroundColor: Colors.blue,
        title: Text('CARD PAGE',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.white),),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(

          itemCount: 4,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: .55,crossAxisSpacing: 5,mainAxisSpacing: 10),
            itemBuilder: (context,index){
              final course = courses[index];
              return  Padding(
                padding: const EdgeInsets.all(.075),
                child: Container(

                  decoration: BoxDecoration(

                      border: BoxBorder.all(color: Colors.black54),
                      borderRadius: BorderRadius.circular(8),


                  ),
                  child: Column(
                    children: [
                      ClipRRect(
                        child: Image(image: AssetImage(course['image']!,),height: 120,width: double.infinity,fit: BoxFit.cover,),

                      ),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            SizedBox(
                              height: 40,
                                width: 75,
                                child: ElevatedButton(onPressed: (){}, child: Text(course['batch']!))),
                             SizedBox(width: 3,),
                             SizedBox(
                               height: 40,
                               width: 95,
                               child: ElevatedButton(
                                   onPressed: (){}, child: SingleChildScrollView(
                                 scrollDirection: Axis.horizontal,
                                     child: Row( children: [
                                       Text(course['seat']!,overflow: TextOverflow.ellipsis,),

                                                                  ],
                                                                ),
                                   ),
                               ),
                             ),
                            // ElevatedButton(onPressed: onPressed, child: child)
                          ],
                        ),
                      ),
                      SizedBox(height: 5,),

                      Text(course['title']!,style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),),
                      SizedBox(height: 15,),
                      SizedBox(
                        width: double.infinity,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.grey,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.vertical()
                              )
                            ),
                              onPressed: (){}, child: Row(
                                                        children: [
                              Text('বিস্তারিত দেখি',style: TextStyle(fontWeight: FontWeight.bold,color: Colors.black,fontSize: 12),),
                              Icon(Icons.arrow_forward,color: Colors.black,)
                                                        ],
                                                      ),
                          ),
                        ),

                      ),


                    ],
                  ),
                ),
              );
            },
        ),
      ),
    );
  }
}
