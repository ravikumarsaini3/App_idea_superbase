import 'package:flutter/material.dart';

class AppIdea extends StatefulWidget {
  final String image;
  final String title;
  final String description;
  final String time;
  final String author;
  final int like;
  final int dislike;
  final VoidCallback onLike;
  final VoidCallback onDisLike;

  AppIdea({
    super.key,
    required this.image,
    required this.title,
    required this.description,
    required this.time,
    required this.author,
    required this.like,
    required this.dislike,
    required this.onLike,
    required this.onDisLike,
  });

  @override
  _AppIdeaState createState() => _AppIdeaState();
}

class _AppIdeaState extends State<AppIdea> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(20),
            child: Image(
              image: NetworkImage(widget.image),
              fit: BoxFit.cover,
              height: 300,
              width: double.infinity,
            ),
          ),

          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [Text(widget.time), Spacer(), Text(widget.author)],
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Text(
              widget.title,
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.only(left: 15),
            child: Text(widget.description, overflow: TextOverflow.ellipsis, maxLines: 5, style: TextStyle(fontSize: 16)),
          ),
          SizedBox(height: 16),
          Row(
            children: [
              Row(
                children: [
                  InkWell(
                    onTap: () => widget.onLike(),

                      child: Icon(Icons.thumb_up, color: Colors.green)),
                  SizedBox(width: 8),

                  SizedBox(width: 8),
                  Text(widget.like.toString()),
                ],
              ),
              Spacer(),
              Row(
                children: [
                  InkWell(
                    onTap: widget.onDisLike,
                      child: Icon(Icons.thumb_down, color: Colors.red)),
                  SizedBox(width: 8),

                  SizedBox(width: 8),
                  Text(widget.dislike.toString()),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
