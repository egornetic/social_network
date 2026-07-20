

class PostModel {
  final int userId;
  final int id;
  final String title;
  final String body;

  PostModel({
    required this.userId,
    required this.body,
    required this.id,
    required this.title,
  });

  factory PostModel.fromJson(Map<String, dynamic> json){
    return PostModel(
      userId: json["userId"],
      body: json["body"], 
      id: json["id"], 
      title: json["title"]
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "userId": userId,
      "id": id,
      "title": title,
      "body": body,
    };
  }

}