# Firestore Index Fix

## Problem
Your app was getting `FAILED_PRECONDITION` errors because Firestore queries require composite indexes when:
1. Using inequality filters (`!=`, `>`, `<`) combined with other filters
2. Using `array-contains` with `orderBy`
3. Using multiple `orderBy` clauses

## Solution Applied

### 1. Created firestore.indexes.json
Added composite indexes for:
- **Plans query**: `isActive` + `creatorId` + `createdAt` (for swipe feed)
- **Matches query**: `users` (array-contains) + `lastMessageTime` (for chat list)
- **Search query**: `category` + `isActive` + `createdAt` (for search)

### 2. Updated firebase.json
Added Firestore configuration to enable index deployment.

### 3. Deployed Indexes
Successfully deployed indexes to Firebase project `planning-on-hai`.

## Index Building Time
- Firestore indexes can take **5-15 minutes** to build
- During this time, queries may still fail
- You can monitor progress in [Firebase Console](https://console.firebase.google.com/project/planning-on-hai/firestore/indexes)

## Quick Fix Options

### Option 1: Use Direct Links (Fastest)
Click these auto-generated links to create indexes immediately:

**Plans Index:**
```
https://console.firebase.google.com/v1/r/project/planning-on-hai/firestore/indexes?create_composite=Ck1wcm9qZWN0cy9wbGFubmluZy1vbi1oYWkvZGF0YWJhc2VzLyhkZWZhdWx0KS9jb2xsZWN0aW9uR3JvdXBzL3BsYW5zL2luZGV4ZXMvXxABGgwKCGlzQWN0aXZlEAEaDQoJY3JlYXRlZEF0EAIaDQoJY3JlYXRvcklkEAIaDAoIX19uYW1lX18QAg
```

**Matches Index:**
```
https://console.firebase.google.com/v1/r/project/planning-on-hai/firestore/indexes?create_composite=Ck9wcm9qZWN0cy9wbGFubmluZy1vbi1oYWkvZGF0YWJhc2VzLyhkZWZhdWx0KS9jb2xsZWN0aW9uR3JvdXBzL21hdGNoZXMvaW5kZXhlcy9fEAEaCQoFdXNlcnMYARoTCg9sYXN0TWVzc2FnZVRpbWUQAhoMCghfX25hbWVfXxAC
```

### Option 2: Manual Creation
1. Go to [Firebase Console > Firestore > Indexes](https://console.firebase.google.com/project/planning-on-hai/firestore/indexes)
2. Click "Create Index"
3. Add the required fields as shown in `firestore.indexes.json`

## Verification
Once indexes are built, your app should:
- ✅ Load plans in swipe feed
- ✅ Show matches in chat list
- ✅ Enable search functionality
- ✅ No more `FAILED_PRECONDITION` errors

## Future Prevention
- Always test queries in development with realistic data
- Use Firebase Local Emulator for development
- Monitor Firestore usage and query performance