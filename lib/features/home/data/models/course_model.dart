class CourseModel {
  CourseModel({
    required this.id,
    required this.title,
    required this.image,
    required this.desc,
    required this.price,
  });
  final String id;

  final String title;
  final String image;
  final String desc;
  final num price;

  factory CourseModel.fromJson(Map<String, dynamic> json) {
    return CourseModel(
      id: json['id'],
      title: json['title'],
      image: json['image'],
      desc: json['desc'],
      price: json['price']?? 00.0,
    ); 
  }
}
