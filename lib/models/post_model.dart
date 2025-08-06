class PostModel {
  final int userid;
  final int id;
  final String title;
  final String body;

  PostModel({
    required this.userid,
    required this.id,
    required this.title,
    required this.body,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      userid: int.tryParse(json['userId'].toString()) ?? 0,
      id: int.tryParse(json['id'].toString()) ?? 0,
      title: json['title'] ?? '',
      body: json['body'] ?? '',
    );
  }
}
