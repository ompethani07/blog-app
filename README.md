# 📖 Blog App

A modern **Flutter-based Blog Application** built with clean architecture, Bloc state management, and Firebase integration.  
Developed by **Om Pethani**.



## 🚀 Features

- 🔐 **Authentication**
  - Sign up & Sign in with Firebase Authentication
  - Secure session management with Bloc

- 📝 **Blog Management**
  - Create, Read, Update, and Delete (CRUD) blogs
  - Rich text editor for writing blogs
  - Upload blog images (stored as bytes)

- 👤 **User Profiles**
  - Profile image upload
  - Display user blogs and details

- 🌐 **Connectivity**
  - Internet connection checker to handle offline states

- 💾 **Local Storage**
  - Hive database for storing user session and images
  - Efficient offline-first support

- 🎨 **UI/UX**
  - Responsive UI with Flutter
  - Clean architecture
  - Dark/Light mode support (if enabled in theme)



## 🛠️ Tech Stack

- **Frontend:** Flutter (Dart)
- **State Management:** Flutter Bloc
- **Backend & Auth:** Firebase
- **Local Storage:** Hive
- **Dependency Injection:** get_it
- **Other Tools:**
  - internet_connection_checker
  - isar (for advanced persistence)


lib/
│── core/ # Theme, utils, constants
│── features/
│ ├── auth/ # Authentication (Bloc, UI, Repository)
│ ├── blog/ # Blog CRUD (Bloc, UI, Repository)
│ ├── user/ # User profile & data
│── init_dependencies.dart
│── main.dart



- **Clean Architecture Layers**
  - **Presentation:** UI (Flutter + Bloc)
  - **Domain:** Entities & use cases
  - **Data:** Repository, Hive, Firebase

---

## ⚙️ Installation & Setup

1. **Clone the repository**
   ```bash
   git clone https://github.com/ompethani07/blog-app.git
   cd blog-app

Install dependencies

flutter pub get


Configure Firebase

Create a project in Firebase Console

Enable Authentication (Email/Password)

Add your Android & iOS apps

Download google-services.json (Android) & GoogleService-Info.plist (iOS)

Place them in:

android/app/google-services.json
ios/Runner/GoogleService-Info.plist


Generate Hive Adapters (if needed)

flutter packages pub run build_runner build


Run the app

flutter run

📸 Screenshots (Optional)

Add some app screenshots here for a better showcase.

👨‍💻 Author

Om Pethani
📧 ompethani482@gmail.com
🌐 [Your Portfolio/GitHub/LinkedIn]

⭐ Contribution & Support

Contributions are welcome!
If you like this project, give it a ⭐ star on GitHub.

📜 License

This project is licensed under the MIT License.


---

👉 Would you like me to also create **badges (build, license, flutter version, etc.)** at the top for a more professional GitHub look?


## 📂 Project Structure

