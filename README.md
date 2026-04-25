# 📱 ThreadSpace (with AI Toxicity Detection)

A fully functional, cross-platform community discussion app built with modern mobile development frameworks. This application successfully mimics the core features of Reddit, allowing users to authenticate, create and join communities, share multimedia posts, and engage in threaded discussions. 

**✨ Standout Feature:** This app integrates **Google Gemini AI** to act as a real-time, automated community moderator!

## 🛠️ Technology Stack
* **Frontend Framework:** Flutter (Dart 3.x)
* **State Management:** Riverpod
* **Backend Database:** Firebase Cloud Firestore (NoSQL)
* **Authentication:** Firebase Auth (Google Sign-In)
* **Routing:** Routemaster (URL-based navigation for Web & Mobile)
* **Artificial Intelligence:** Google Gemini API (`google_generative_ai` SDK)

---

## ✨ Key Features

### 1. Authentication & User Profiles
* Seamless Google Sign-In integration for both Web and Desktop/Mobile platforms.
* Dynamic user profiles featuring customizable avatars and banner images.
* **Karma System:** Users automatically gain or lose "Karma" points based on their activity (posting, commenting, receiving awards).

### 2. Community (Subreddit) Management
* Users can create their own custom communities (`r/communityName`).
* Moderation tools allow community creators to assign other members as moderators.
* Real-time tracking of community member counts and joined statuses.

### 3. Post & Comment Ecosystem
* Support for multiple post formats: Text, Link (with automatic link previews), and Image posts.
* Upvote and Downvote functionality that dynamically calculates a post's total score.
* **Smart Mentions:** Replying to a comment automatically tags the original author.
* **Award System:** Users can grant special awards to high-quality posts.

### 4. 🤖 AI Toxicity Moderation
Integrated Google's state-of-the-art **Gemini Flash** AI to act as an automated moderation bot. 
* Before any post or comment is saved to the database, the text is quietly sent to Gemini for analysis.
* If Gemini detects severe insults, hate speech, or toxicity, the post is instantly blocked from the platform and the user is warned via a Snackbar notification.

---

## 🚀 How to Run Locally

1. **Clone the repository:**
   ```bash
   git clone https://github.com/YOUR_USERNAME/flutter-reddit-clone.git
   ```
2. **Install dependencies:**
   ```bash
   flutter pub get
   ```
3. **Add your Gemini API Key:**
   * Create a file at `lib/core/constants/api_keys.dart`
   * Add the following code:
     ```dart
     class ApiKeys {
       static const String geminiApiKey = 'YOUR_API_KEY_HERE';
     }
     ```
4. **Run the app:**
   ```bash
   flutter run
   ```
