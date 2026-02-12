class BannerModel {
  final String image;
  final bool isAsset; // true if image is from assets

  BannerModel({required this.image, this.isAsset = false});
}
