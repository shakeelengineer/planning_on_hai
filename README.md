# Planning On Hai 🎉

A social Flutter app for university students to create and join casual plans together. Think Tinder for student activities - swipe right to join plans like "Let's eat biryani," "Let's go to Savour," or "Let's chill after lecture."

## Features ✨

### Core Features
- **Tinder-style Swipe Interface**: Swipe right to join plans, left to skip
- **Plan Creation**: Create plans with categories, locations, and descriptions
- **Real-time Matching**: When multiple students are interested in the same plan, it creates a match
- **Group Chat**: Chat with matched students to coordinate plans
- **Plan Discovery**: Browse and search plans by category or keywords
- **User Profiles**: Customizable profiles with mood indicators

### Authentication
- Email/Password signup and login
- Google Sign-In integration
- User profile setup with university and department

### Plan Categories
- 🍽️ Food
- 🎉 Hangout
- 📖 Study
- ☕ Chill
- ⚽ Sports
- 🎬 Movie
- 🌟 Adventure
- 🎯 Other

### Mood System
Students can set their current mood:
- Hungry 🍔
- Chill 😎
- Study 📚
- Party 🎉
- Coffee ☕
- Sports ⚽
- Movie 🎬
- Adventure 🌟

## Tech Stack 🛠️

- **Frontend**: Flutter with Material 3 design
- **Backend**: Firebase (Firestore, Auth, Storage, Cloud Functions)
- **State Management**: Provider
- **UI Components**: Custom widgets with animations
- **Image Handling**: Cached Network Image, Image Picker
- **Card Swiping**: Flutter Card Swiper

## Project Structure 📁

```
lib/
├── models/           # Data models (User, Plan, Match, Message)
├── services/         # Firebase services (Auth, Plan, Chat)
├── screens/          # UI screens
│   ├── auth/         # Login, Signup
│   ├── home/         # Main, Swipe, Explore, Matches, Profile
│   ├── chat/         # Chat screen
│   └── plan/         # Create plan
├── widgets/          # Reusable UI components
├── utils/            # Theme, constants, helpers
└── main.dart         # App entry point
```

## Setup Instructions 🚀

### Prerequisites
- Flutter SDK (3.8.1 or higher)
- Firebase project
- Android Studio / VS Code
- Git

### 1. Clone the Repository
```bash
git clone <repository-url>
cd planning_on_hai
```

### 2. Install Dependencies
```bash
flutter pub get
```

### 3. Firebase Setup

#### Create Firebase Project
1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Create a new project named "planning-on-hai"
3. Enable Authentication, Firestore, and Storage

#### Configure Firebase for Flutter
```bash
# Install FlutterFire CLI
dart pub global activate flutterfire_cli

# Configure Firebase
flutterfire configure --project=planning-on-hai
```

This will generate the `firebase_options.dart` file with your project configuration.

#### Enable Authentication Methods
1. In Firebase Console, go to Authentication > Sign-in method
2. Enable Email/Password and Google sign-in
3. For Google sign-in, add your app's SHA-1 fingerprint

#### Set up Firestore Rules
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users can read/write their own data
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Plans are readable by all authenticated users
    match /plans/{planId} {
      allow read: if request.auth != null;
      allow write: if request.auth != null && request.auth.uid == resource.data.creatorId;
    }
    
    // Matches are readable by participants
    match /matches/{matchId} {
      allow read, write: if request.auth != null && 
        request.auth.uid in resource.data.users;
    }
    
    // Chat messages are readable by match participants
    match /chats/{chatId} {
      allow read, write: if request.auth != null;
      
      match /messages/{messageId} {
        allow read, write: if request.auth != null;
      }
    }
  }
}
```

### 4. Run the App
```bash
# For Android
flutter run

# For iOS (requires Xcode)
flutter run -d ios

# For Web
flutter run -d chrome
```

## Firebase Collections Structure 🗄️

### Users Collection
```javascript
users/{userId} {
  id: string,
  name: string,
  email: string,
  university: string,
  department: string,
  bio: string,
  photoUrl: string,
  currentMood: string,
  likedPlans: string[],
  joinedPlans: string[],
  createdAt: timestamp
}
```

### Plans Collection
```javascript
plans/{planId} {
  id: string,
  title: string,
  category: string,
  creatorId: string,
  creatorName: string,
  creatorPhotoUrl: string,
  location: string,
  description: string,
  interestedUsers: string[],
  createdAt: timestamp,
  isActive: boolean
}
```

### Matches Collection
```javascript
matches/{matchId} {
  id: string,
  planId: string,
  planTitle: string,
  users: string[],
  userNames: string[],
  createdAt: timestamp,
  lastMessage: string,
  lastMessageTime: timestamp
}
```

### Chat Messages
```javascript
chats/{chatId}/messages/{messageId} {
  id: string,
  chatId: string,
  senderId: string,
  senderName: string,
  text: string,
  timestamp: timestamp,
  type: 'text' | 'system'
}
```

## Key Features Implementation 🔧

### Swipe Mechanism
- Uses `flutter_card_swiper` package
- Swipe right = like plan (adds to interested users)
- Automatic match detection when multiple users like the same plan

### Real-time Updates
- Firestore streams for live data updates
- Real-time chat messaging
- Live match notifications

### User Experience
- Material 3 design with custom theme
- Smooth animations and transitions
- Responsive design for different screen sizes
- Loading states and error handling

## Customization 🎨

### Theme Colors
Edit `lib/utils/app_theme.dart` to customize:
- Primary colors (pink/orange gradient)
- Category colors
- Typography
- Component styles

### Universities & Departments
Update `lib/utils/constants.dart` to add:
- More universities
- Additional departments
- New plan categories
- Custom mood options

## Future Enhancements 🚀

- [ ] Push notifications for matches and messages
- [ ] Location-based plan discovery
- [ ] Plan scheduling with calendar integration
- [ ] User verification system
- [ ] Plan rating and feedback
- [ ] Advanced filters (distance, time, etc.)
- [ ] Social features (friends, followers)
- [ ] Plan templates and suggestions

## Contributing 🤝

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License 📄

This project is licensed under the MIT License - see the LICENSE file for details.

## Support 💬

For support and questions:
- Create an issue on GitHub
- Contact the development team

---

**Made with ❤️ for university students who love to plan together!**

*"Kya Planning On Hai Today?" - Let's make every day an adventure!* 🎉