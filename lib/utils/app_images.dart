class AppImages {
  // Local images (your uploaded images)
  static const String localImageA = 'assets/images/a.jpg';
  static const String localImageC = 'assets/images/c.jpeg';
  static const String localImageMe = 'assets/images/me.png';
  static const String localImageSk = 'assets/images/sk.jpg'; // App icon image
  
  // Student lifestyle images from Unsplash (free to use)
  static const String studentsStudying = 'https://images.unsplash.com/photo-1522202176988-66273c2fd55f?w=400&h=300&fit=crop';
  static const String studentsHanging = 'https://images.unsplash.com/photo-1529390079861-591de354faf5?w=400&h=300&fit=crop';
  static const String studentsCafe = 'https://images.unsplash.com/photo-1541339907198-e08756dedf3f?w=400&h=300&fit=crop';
  static const String studentsFood = 'https://images.unsplash.com/photo-1567521464027-f127ff144326?w=400&h=300&fit=crop';
  static const String studentsLibrary = 'https://images.unsplash.com/photo-1481627834876-b7833e8f5570?w=400&h=300&fit=crop';
  static const String studentsCampus = 'https://images.unsplash.com/photo-1562774053-701939374585?w=400&h=300&fit=crop';
  
  // Pakistani food images
  static const String biryani = 'https://images.unsplash.com/photo-1563379091339-03246963d51a?w=400&h=300&fit=crop';
  static const String pakistaniFood = 'https://images.unsplash.com/photo-1585937421612-70a008356fbe?w=400&h=300&fit=crop';
  static const String chai = 'https://images.unsplash.com/photo-1571934811356-5cc061b6821f?w=400&h=300&fit=crop';
  
  // University/Campus images
  static const String university1 = 'https://images.unsplash.com/photo-1562774053-701939374585?w=400&h=300&fit=crop';
  static const String university2 = 'https://images.unsplash.com/photo-1523050854058-8df90110c9f1?w=400&h=300&fit=crop';
  static const String campus = 'https://images.unsplash.com/photo-1541339907198-e08756dedf3f?w=400&h=300&fit=crop';
  
  // Social/Planning images
  static const String planning = 'https://images.unsplash.com/photo-1552664730-d307ca884978?w=400&h=300&fit=crop';
  static const String friends = 'https://images.unsplash.com/photo-1529390079861-591de354faf5?w=400&h=300&fit=crop';
  static const String celebration = 'https://images.unsplash.com/photo-1492684223066-81342ee5ff30?w=400&h=300&fit=crop';
  
  // Category-specific images
  static const String foodCategory = 'https://images.unsplash.com/photo-1567521464027-f127ff144326?w=200&h=200&fit=crop';
  static const String studyCategory = 'https://images.unsplash.com/photo-1481627834876-b7833e8f5570?w=200&h=200&fit=crop';
  static const String hangoutCategory = 'https://images.unsplash.com/photo-1529390079861-591de354faf5?w=200&h=200&fit=crop';
  static const String chillCategory = 'https://images.unsplash.com/photo-1541339907198-e08756dedf3f?w=200&h=200&fit=crop';
  static const String sportsCategory = 'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=200&h=200&fit=crop';
  static const String movieCategory = 'https://images.unsplash.com/photo-1489599904472-af35ff2c7c3f?w=200&h=200&fit=crop';
  static const String shoppingCategory = 'https://images.unsplash.com/photo-1441986300917-64674bd600d8?w=200&h=200&fit=crop';
  static const String adventureCategory = 'https://images.unsplash.com/photo-1551632811-561732d1e306?w=200&h=200&fit=crop';
  
  // Profile placeholder images
  static const String maleStudent = 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150&h=150&fit=crop&crop=face';
  static const String femaleStudent = 'https://images.unsplash.com/photo-1494790108755-2616b612b786?w=150&h=150&fit=crop&crop=face';
  
  // Get category image based on category name
  static String getCategoryImage(String category) {
    switch (category.toLowerCase()) {
      case 'food':
        return foodCategory;
      case 'study':
        return studyCategory;
      case 'hangout':
        return hangoutCategory;
      case 'chill':
        return chillCategory;
      case 'sports':
        return sportsCategory;
      case 'movie':
        return movieCategory;
      case 'shopping':
        return shoppingCategory;
      case 'adventure':
        return adventureCategory;
      default:
        return hangoutCategory;
    }
  }
  
  // Get random student image
  static String getRandomStudentImage() {
    final images = [studentsStudying, studentsHanging, studentsCafe, studentsFood];
    return images[(DateTime.now().millisecondsSinceEpoch % images.length)];
  }
}