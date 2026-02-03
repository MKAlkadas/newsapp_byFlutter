class News {
  int id;
  String title;
  String content;
  String image;
  String createdAt;
  String sectionName;
  String imageUrl;
  News({
    required this.id,
    required this.title,
    required this.content,
    required this.image,
    required this.createdAt,
    required this.sectionName,
    required this.imageUrl,
  });
  factory News.fromJson(Map<String, dynamic> json) {
    return News(
      id: json['id'],
      title: json['title'],
      content: json['content'],
      image: json['image'],
      createdAt: json['created_at'],
      sectionName: json['section_name'],
      imageUrl: json['image_url'],
    );
  }
}
