import 'package:app_idea/screen/new_idea.dart';
import 'package:app_idea/widgets/drawer.dart';
import 'package:flutter/material.dart';

import '../widgets/app_idea.dart';

class AppIdeaScreen extends StatefulWidget {
  const AppIdeaScreen({super.key});

  @override
  State<AppIdeaScreen> createState() => _AppIdeaScreenState();
}

class _AppIdeaScreenState extends State<AppIdeaScreen> {
  int like = 2;
  int dislike = 0;  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white70,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(4.0),
              child: Text('App idea', style: TextStyle(fontSize: 24)),
            ),
            Text('what idea in your mind', style: TextStyle(fontSize: 16)),
            SizedBox(height: 20,),
          ],
        ),
      ),

      drawer: Drawer(
        // 👈 Drawer यहाँ देना है
        child: drawer(context),
      ),
      floatingActionButton: FloatingActionButton(onPressed: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => NewIdea(),));

      },child: Icon(Icons.add),),


      body: Container(
        child: ListView.builder(
          itemCount: 2,
          itemBuilder: (context, index) {
           ;

            return AppIdea(
              dislike: dislike,
              like: like,
              onLike: (){
                setState(() {
                 like= like+1;
                });


              },
              onDisLike: (){
                setState(() {
                  dislike++;
                });
              },

              image: 'https://images.pexels.com/photos/3758105/pexels-photo-3758105.jpeg', title: 'title Great Idea Here', description: 'With the help of 7 Venture capitalists and their decades-long investing experience, we have compiled a list of 10 blunders founders make in their startup journey.',
            time: '15 min ago ',author: 'John Doe',);
          },
        ),
      ),
    );
  }
}
