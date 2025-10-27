class AppConstants {
  static const String appName = 'Planning On Hai';
  static const String appTagline = 'Kya Planning On Hai Today?';
  
  // Firebase Collections
  static const String usersCollection = 'users';
  static const String plansCollection = 'plans';
  static const String matchesCollection = 'matches';
  static const String chatsCollection = 'chats';
  
  // Shared Preferences Keys
  static const String isFirstTimeKey = 'is_first_time';
  static const String userIdKey = 'user_id';
  
  // Plan Categories
  static const List<String> planCategories = [
    'Food',
    'Hangout',
    'Study',
    'Chill',
    'Sports',
    'Movie',
    'Shopping',
    'Adventure',
    'Other',
  ];
  
  // Mood Options
  static const List<String> moodOptions = [
    'Hungry 🍔',
    'Chill 😎',
    'Study 📚',
    'Party 🎉',
    'Chai Time ☕',
    'Sports ⚽',
    'Movie 🎬',
    'Shopping 🛍️',
    'Adventure 🌟',
    'Sleepy 😴',
  ];
  
  // Pakistani Universities
  static const List<String> universities = [
    'The University of Lahore (UOL)',
    'Lahore University of Management Sciences (LUMS)',
    'The University of Faisalabad (TUF)',
    'Aga Khan University',
    'Riphah International University',
    'Superior University',
    'University of Engineering & Technology',
    'Punjab University',
    'University of South Asia',
    'Green International University',
    'University of Education',
    'National University of Sciences and Technology (NUST)',
    'COMSATS University Islamabad',
    'University of the Punjab',
    'Government College University Lahore',
    'Forman Christian College',
    'Kinnaird College for Women',
    'University of Central Punjab',
    'Other',
  ];
  
  // Academic Departments
  static const List<String> departments = [
    'Computer Science',
    'Software Engineering',
    'Business Administration (BBA)',
    'Medicine (MBBS)',
    'Engineering',
    'Economics',
    'English Literature',
    'Psychology',
    'Mathematics',
    'Physics',
    'Chemistry',
    'Law',
    'Mass Communication',
    'Architecture',
    'Pharmacy',
    'Other',
  ];
  
  // Error Messages
  static const String networkError = 'Please check your internet connection';
  static const String genericError = 'Something went wrong. Please try again.';
  static const String authError = 'Authentication failed. Please try again.';
  
  // Success Messages
  static const String planCreatedSuccess = 'Plan created successfully! 🎉';
  static const String profileUpdatedSuccess = 'Profile updated successfully!';
  static const String matchFoundSuccess = 'It\'s a match! 🎉';
}