class CourseVideoModel {
  CourseVideoModel({
    required this.id,
    required this.title,
    required this.desc,
    required this.videoUrl,
  });
  final String id;

  final String title;
  final String desc;
  final String videoUrl;

  factory CourseVideoModel.fromJson(Map<String, dynamic> json) {
    return CourseVideoModel(
      id: json["id"],
      title: json['title'],
      desc: json['desc'],
      videoUrl: json['video_path'],
    );
  }
}
