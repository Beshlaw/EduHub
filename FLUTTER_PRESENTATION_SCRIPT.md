# EduHub Graduation Project - Flutter Presentation Script

> **Note:**  
> This file is prepared as ready-to-use speaking content for the graduation presentation (Flutter application part).

---

## Slide 1 - Introduction

Good day everyone,  
I will present the Flutter mobile application part of our **EduHub** graduation project.

The app is built with **Flutter** and targets students directly,  
providing core university services plus AI-powered educational tools.

---

## Slide 2 - Problem and Goal

The main problem we addressed is that students usually access university services through disconnected channels,  
which costs time and effort.

Our goal was to unify these services in one simple mobile app,  
and support students with AI-based study assistance.

---

## Slide 3 - Main Features

The application includes:

- Login, sign-up, and password recovery.
- Home dashboard with centralized student services.
- Profile management and account settings.
- Academic results and academic achievements.
- Fees and payment flow.
- AI tools: AI Assistant, Smart Quizzes, and Smart Summaries.

---

## Slide 4 - Technical Stack

Main technologies used:

- **Flutter + Dart** for cross-platform mobile development.
- **flutter_bloc (Cubit)** for state management.
- **Dio** for API communication.
- **SharedPreferences** for lightweight local storage.
- **intl + flutter_localizations** for bilingual support.
- **flutter_screenutil** for responsive UI scaling.

---

## Slide 5 - Architecture

We used a **Feature-Based MVVM + Cubit architecture**:

- `core/` for shared modules such as routing, services, constants, and reusable widgets.
- `features/` for isolated domains like auth, home, quizzes, fees, and profile.

This structure improves maintainability and makes each feature easier to extend independently.

---

## Slide 6 - App Flow

The high-level user flow is:

1. Splash Screen  
2. Onboarding  
3. Authentication  
4. Home Dashboard  
5. Navigation to feature modules based on student needs

This gives users a clear and guided journey from app launch.

---

## Slide 7 - State Management (Cubit)

Cubit is used in all important workflows:

- Login / Signup / Forgot Password
- Profile page switching and logout navigation
- Quiz state and timer state
- Fees payment steps
- Smart summaries selection state

This made state transitions explicit, predictable, and easier to test.

---

## Slide 8 - AI-Related Screens in Flutter

On the Flutter side, we implemented complete UI flows for:

- **AI Assistant**
- **Smart Summaries**
- **Quizzes** and **Quiz Results**

The app already provides an integrated AI user experience, and supports full end-to-end behavior when backend integration is connected.

---

## Slide 9 - Localization and UX

The app supports both **Arabic and English**,  
and users can switch language at runtime.

We also focused on:

- responsive layout
- reusable UI components
- consistent visual theme

This improved usability and consistency across screens.

---

## Slide 10 - Challenges and Solutions

Key challenges and how we solved them:

1. Managing growing screen count and complexity  
   → Solved with feature-based architecture.

2. Handling multi-step and multi-state flows  
   → Solved with dedicated Cubit per use case.

3. Keeping the app scalable and maintainable  
   → Solved by clear layer separation and reusable components.

---

## Slide 11 - Future Work

Planned next steps:

- Complete backend integration for all modules using live data.
- Add stronger analytics and runtime monitoring.
- Expand automated testing coverage (unit, widget, integration).
- Improve AI personalization based on student behavior and progress.

---

## Slide 12 - Closing

In summary, EduHub delivers:

- a unified student services platform,
- a clean and scalable Flutter architecture,
- and practical AI-enabled learning features inside one mobile experience.

Thank you.

