import 'package:flutter/material.dart';
import 'package:flutter_story/config.dart';

class StoryScreen extends StatelessWidget {
  const StoryScreen({super.key, required this.story});

  final Story story;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(story.title)),
      body: Padding(padding: EdgeInsets.all(16.0), child: Text(story.content)),
    );
  }
}
