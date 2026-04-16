class News {
  final int id;
  final String title;
  final String body;
  final String imageUrl;

  News({required this.id, required this.title, required this.body, required this.imageUrl});

  factory News.fromJson(Map<String, dynamic> json) {
    return News(
      id: json['id'],
      title: json['title'],
      body: json['body'],
      // Giả lập ảnh từ nguồn placeholder
      imageUrl: 'https://picsum.photos/seed/${json['id']}/400/200',
    );
  }
}