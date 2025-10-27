# Firebase Setup Guide for Planning On Hai

## 1. Enable Authentication

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Select your "planning-on-hai" project
3. Navigate to **Authentication** > **Sign-in method**
4. Enable the following sign-in providers:
   - **Email/Password**: Click and enable
   - **Google**: Click, enable, and add your support email

## 2. Set up Firestore Database

1. Go to **Firestore Database**
2. Click **Create database**
3. Choose **Start in test mode** (we'll update rules later)
4. Select a location (choose closest to your users)

## 3. Enable Firebase Storage

1. Go to **Storage**
2. Click **Get started**
3. Choose **Start in test mode**
4. Select the same location as Firestore

## 4. Deploy Firestore Security Rules

Copy the contents of `firestore.rules` file and paste them in:
1. Go to **Firestore Database** > **Rules**
2. Replace the default rules with our custom rules
3. Click **Publish**

## 5. Configure Google Sign-In (Optional but Recommended)

For Google Sign-In to work properly:

1. In Firebase Console, go to **Authentication** > **Sign-in method** > **Google**
2. Download the `google-services.json` file
3. Place it in `android/app/` directory
4. Add your SHA-1 fingerprint:
   ```bash
   cd android
   ./gradlew signingReport
   ```
   Copy the SHA-1 from the debug keystore and add it in Firebase Console under Project Settings > Your apps > Android app

## 6. Test the Setup

Run the app:
```bash
flutter run
```

The app should now connect to your Firebase project successfully!

## Troubleshooting

- If you get authentication errors, make sure Email/Password is enabled in Firebase Console
- If Firestore operations fail, check that the database is created and rules are deployed
- For Google Sign-In issues, ensure the SHA-1 fingerprint is added and google-services.json is in the right location