import 'package:flutter/material.dart';

import '../widgets/imagepick.dart';

class NewIdea extends StatefulWidget {
  const NewIdea({super.key});

  @override
  State<NewIdea> createState() => _NewIdeaState();
}

class _NewIdeaState extends State<NewIdea> {
  var ideaController = TextEditingController();
  var tagController = TextEditingController();
  List<String> tags = [];
  void addTags(){
    setState(() {
      if(tagController.text.isNotEmpty&&!tags.contains(tagController.text)){
        tags.add(tagController.text);
        tagController.clear();
      }
    });
  }
  var descriptionController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,

        elevation: 1,
        centerTitle: true,
        title: Text(' Tell your  New Idea'),
      ),
      body: SingleChildScrollView(
        child: Container(
          margin: EdgeInsets.all(8),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Imagepick(),
                SizedBox(height: 20),
                TextField(
                  controller: ideaController,
        
                  decoration: InputDecoration(
                    labelText: 'Enter your idea',
                    border: OutlineInputBorder(
        
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                SizedBox(height: 20,),
                TextField(
                  controller: ideaController,
                  maxLines: 6,
        
                  decoration: InputDecoration(
                    labelText: 'Enter your description',
                    border: OutlineInputBorder(
        
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                SizedBox(height: 20,),
                Row(children: [
                  Expanded(
                    child: TextField(
                      controller: tagController,

                      decoration: InputDecoration(
                        labelText: 'Add tags',
                        border: OutlineInputBorder(

                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                  IconButton(onPressed: addTags, icon: Icon(Icons.add,color: Colors.blue,size: 30,)),

                ],),


                SizedBox(height: 20,),
                Wrap(
                  spacing: 10,
                  runSpacing: 8,


                  children: tags.map((e) => Chip(label: Text(e)),).toList(),

                ),
                SizedBox(height: 10,),
                SizedBox(child: ElevatedButton(onPressed: (){
                  Navigator.pop(context);
                },
               style:      ElevatedButton.styleFrom(
                 backgroundColor: Colors.green,
                 foregroundColor: Colors.white
               ),
                    child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 80,vertical: 15),
                  child: Text('Submit'),
                )))

              ],
            ),
          ),
        ),
      ),
    );
  }
}
