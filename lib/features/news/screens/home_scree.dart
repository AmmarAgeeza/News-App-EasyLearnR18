import 'package:flutter/material.dart';

import 'news_list.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text('HomeScree'),
          bottom: TabBar(
            tabs: [
              //tabl 1 => sports
              Tab(text: "sports", icon: Icon(Icons.sports)),
              //tabl 2 => science
              Tab(text: "science", icon: Icon(Icons.science)),
              //tabl 3 => business
              Tab(text: "business", icon: Icon(Icons.business)),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            //sports
            NewsList(category: "sports",),
            //science
            NewsList(category: "science",),
            //business
            NewsList(category: "business",),
          ],
        ),
      ),
    );
  }
}
