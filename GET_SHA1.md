# 🔑 Fix Google Sign-In - Get SHA-1 Fingerprint

## The Issue
Google Sign-In is failing because Firebase needs your app's SHA-1 fingerprint for security.

## Quick Fix (5 minutes)

### Step 1: Get SHA-1 Fingerprint
Run this command in your project directory:

```bash
cd android
./gradlew signingReport
```

**On Windows:**
```cmd
cd android
gradlew signingReport
```

### Step 2: Find Your SHA-1
Look for output like this:
```
Variant: debug
Config: debug
Store: C:\Users\YourName\.android\debug.keystore
Alias: AndroidDebugKey
MD5: XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX
SHA1: XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX
SHA-256: XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX
```

**Copy the SHA1 value** (the long string with colons)

### Step 3: Add to Firebase
1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Select your `planning-on-hai` project
3. Go to **Project Settings** (gear icon)
4. Scroll down to **Your apps** section
5. Click on your Android app
6. Click **Add fingerprint**
7. Paste your SHA-1 fingerprint
8. Click **Save**

### Step 4: Test Google Sign-In
- Restart your app
- Try Google Sign-In again
- It should work now! ✅

## Alternative: Quick SHA-1 Command
If the above doesn't work, try:

```bash
keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android -keypass android
```

## Why This Happens
- Google Sign-In requires SHA-1 for security
- Each development machine has a unique debug keystore
- Firebase needs to know your specific SHA-1 to allow sign-in

**After adding SHA-1, Google Sign-In will work perfectly! 🚀**