# 🩸 Blood Care

**Blood Care** is a Flutter mobile application designed to connect blood donors with people who need blood. It provides a platform where users can discover donors, create blood donation requests, and communicate with others to make the donation process easier and more organized.

## 🎯 Problem Statement

Finding compatible blood donors quickly can be challenging, especially in emergency situations. Blood Care aims to make donor discovery and blood request management more accessible through one platform.

## ✨ Features

- **User Authentication:** Sign up and log in using Firebase Authentication.
- **User Profiles:** Create and manage personal information and blood group details.
- **Donor Discovery:** Browse blood donors and search for donors by blood group.
- **Blood Requests:** Create and browse blood donation requests.
- **Donation Posts:** Share blood donation information.
- **Real-time Chat:** Communicate with other users through in-app messaging.
- **Notifications:** View updates related to blood requests.
- **Additional Services:** Access ambulance information, blood donation organizations, and other resources.

## 🛠️ Technologies Used

- **Flutter & Dart:** Cross-platform mobile application development.
- **Firebase Authentication:** User registration and login.
- **Cloud Firestore:** Cloud database for storing and retrieving application data.
- **Shared Preferences:** Local data storage.
- **Image Picker:** Selecting images from the device.
- **URL Launcher:** Opening external links and phone-related actions.

## 🏗️ Project Structure

```text
lib/
├── blood_donar/
├── blood_request_screen/
├── chat/
├── create_donate_screen/
├── create_request_screen/
├── home/
├── inbox/
├── login_screen/
├── signup_screen/
├── notification/
├── profile_details_screen/
├── profile_setup/
├── search_screen/
├── search_widget/
├── onboarding/
├── splash/
├── more/
└── widgets/
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio or VS Code
- Firebase project

### Installation

1. Clone the repository:

```bash
git clone https://github.com/dinaahamdy/Blood-Care-.git
```

2. Navigate to the project directory:

```bash
cd Blood-Care-
```

3. Install dependencies:

```bash
flutter pub get
```

4. Configure Firebase for your application using your Firebase project configuration.

5. Run the application:

```bash
flutter run
```

## 👩‍💻 Developed With

Flutter & Firebase

