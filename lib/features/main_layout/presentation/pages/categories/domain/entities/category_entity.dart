import 'package:equatable/equatable.dart';
import 'package:news/core/assets_manager.dart';

class CategoryEntity extends Equatable {
  final String id;
  final String imagePath;

  const CategoryEntity({
    required this.id,
    required this.imagePath,
  });

  static const List<CategoryEntity> categories = [
    CategoryEntity(id: 'general', imagePath: ImageAssets.general),
    CategoryEntity(id: 'business', imagePath: ImageAssets.business),
    CategoryEntity(id: 'sports', imagePath: ImageAssets.sports),
    CategoryEntity(id: 'technology', imagePath: ImageAssets.technology),
    CategoryEntity(id: 'entertainment', imagePath: ImageAssets.entertainment),
    CategoryEntity(id: 'health', imagePath: ImageAssets.health),
    CategoryEntity(id: 'science', imagePath: ImageAssets.science),
  ];

  @override
  List<Object?> get props => [id, imagePath];
}
