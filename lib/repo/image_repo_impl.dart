import 'package:cloudinary_public/cloudinary_public.dart';

import 'image_repo.dart';

class ImageRepoImpl implements ImageRepo {
  final cloudinary = CloudinaryPublic(
    "dvztiygb9", // replace with yours cloud name
    "projects", // replace with yours unsigned preset
    cache: false,
  );

  @override
  Future<String> uploadImage(String filePath) async {
    final response = await cloudinary.uploadFile(
      CloudinaryFile.fromFile(
        filePath,
        resourceType: CloudinaryResourceType.Image,
        folder: "products",
      ),
    );
    return response.secureUrl;
  }
}