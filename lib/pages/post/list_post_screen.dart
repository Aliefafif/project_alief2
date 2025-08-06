import 'package:flutter/material.dart';
import 'package:project_alief2/models/post_model.dart';
import 'package:project_alief2/services/post_service.dart';

class ListPostScreen extends StatelessWidget {
  const ListPostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        width: double.infinity,
        height: double.infinity,
        color: Colors.amber,
        child: FutureBuilder<List<PostModel>>(
          future: PostService.listPost(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            }

            final dataposts = snapshot.data ?? [];
            return ListView.builder(
              scrollDirection: Axis.vertical,
              itemCount: dataposts.length,
              itemBuilder: (context, items) {
                final data = dataposts[items];
                return GestureDetector(
                  child: ListTile(
                    leading: Text(data.id.toString()),
                    title: Text(data.title),
                    subtitle: Text('User ID : ${data.userid}'),
                  ),
                );
              },
            );
          },
        ));
  }
}
