# 🚀 Flutter MVVM + Cubit Feature-Based Architecture

This project follows a clean and scalable architecture using **MVVM pattern with Cubit (Bloc)** and **Feature-Based structure**.

It is designed for production-level Flutter applications.

---

# 📁 Project Structure

```
lib/
├── core/
│   ├── widgets/        # Reusable UI components (buttons, inputs, loaders)
│   ├── services/       # API services (Dio, Firebase, etc.)
│   ├── utils/          # Helpers, extensions, validation
│   ├── constants/      # App constants (colors, strings, endpoints)
│   ├── theme/          # App theme (light/dark)
│   └── errors/         # Error handling (optional)
│
├── features/
│   ├── auth/
│   │   ├── view/
│   │   │   ├── pages/
│   │   │   │   └── login_page.dart
│   │   │   └── widgets/
│   │   │       ├── login_form.dart
│   │   │       ├── email_field.dart
│   │   │       └── password_field.dart
│   │   │
│   │   ├── viewmodel/
│   │   │   ├── login_cubit.dart
│   │   │   └── login_state.dart
│   │   │
│   │   ├── model/
│   │   │   └── user_model.dart
│   │   │
│   │   └── service/
│   │       └── auth_service.dart
│   │
│   ├── home/
│   └── profile/
│
└── main.dart
```

---

# 🧠 Architecture Overview

### 🔹 View
- UI layer (Pages + Widgets)
- No business logic

### 🔹 ViewModel (Cubit)
- Handles all business logic
- Manages state
- Communicates with services

### 🔹 Model
- Data structures
- JSON serialization

### 🔹 Service
- API calls and external data sources

---

# 🔄 Data Flow

```
UI (View)
   ↓
Cubit (ViewModel)
   ↓
Service (API Layer)
   ↓
Model
   ↑
Cubit
   ↑
UI
```

---

# 🧱 Core Folder

- widgets → Reusable UI components  
- services → API clients  
- utils → helpers  
- constants → app-wide values  
- theme → styling  

---

# ⚙️ Tech Stack

- Flutter  
- Cubit (Bloc)  
- MVVM Architecture  
- Feature-Based Structure  

---

# 🚀 Why this architecture?

✔ Clean separation of concerns  
✔ Scalable for large apps  
✔ Easy to maintain  
✔ Reusable components  

---

# 📌 Example Cubit Usage

```dart
context.read<LoginCubit>().login(email, password);
```

```dart
emit(LoginLoading());
emit(LoginSuccess(user));
emit(LoginError(message));
```