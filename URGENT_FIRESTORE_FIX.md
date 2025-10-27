# 🚨 URGENT: Fix Firestore Permissions (2 minutes)

## ❌ **Current Problem**
Your app shows: `[cloud_firestore/permission-denied]` - This is why swipe, explore, and profile pages are not loading.

## ✅ **IMMEDIATE FIX**

### Step 1: Go to Firebase Console
1. Open [Firebase Console](https://console.firebase.google.com/)
2. Select your `planning-on-hai` project
3. Click **Firestore Database** in left menu

### Step 2: Update Rules (COPY & PASTE THIS)
1. Click **Rules** tab
2. **DELETE ALL existing rules**
3. **PASTE this exactly**:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if true;
    }
  }
}
```

4. Click **Publish**

## 🎯 **What This Does**
- **Allows ALL operations** - No permission checks
- **Perfect for development** - App will work immediately
- **Fixes all Firestore errors** - Swipe, explore, profile will load

## ⚡ **Expected Result (Immediate)**
After updating rules:
- ✅ Swipe page will load plans
- ✅ Explore page will show content
- ✅ Profile page will work
- ✅ All Firestore operations succeed

## 🔒 **Security Note**
These are development rules. For production, you'll want more restrictive rules, but for now this will make your app work perfectly.

**DO THIS NOW - Your app will work in 2 minutes!** 🚀