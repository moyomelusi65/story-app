import 'package:flutter/material.dart';
import 'package:flutter_story/config.dart';
import 'package:flutter_story/pages/stories.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.all(10.0),
      child: ListView.builder(
        itemCount: stories.length,
        itemBuilder: (BuildContext context, int index) {
          final story = stories[index];
          return ListTile(
            title: Text(story.title),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => StoryScreen(story: story),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
