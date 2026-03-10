part of 'videos_cubit.dart';

@immutable
sealed class VideosState {}

final class VideosInitial extends VideosState {}

final class VideosLoading extends VideosState {}

final class VideosLoaded extends VideosState {
  VideosLoaded({required this.courseVideos});
  List<CourseVideoModel> courseVideos;
}

final class VideosError extends VideosState {
  VideosError({required this.message});
  final String message;
}
