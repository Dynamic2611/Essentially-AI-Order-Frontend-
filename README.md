# 📱 Orders Page – Flutter (Mobile Responsive)

A **Flutter implementation** of the **Orders Page** from the web application, redesigned for **mobile responsiveness** with clean UI/UX.

---

## 🛠 Approach

- **UI Analysis**: Studied the web Orders page and identified key sections (Search/Filter, Market Data, Orders List, Pagination).  
- **Mobile-First Design**: Rebuilt layouts with responsive Flutter widgets (e.g., `Expanded`, `Flexible`, `GridView`) to fit small screens.  
- **Reusability**: Broke the UI into reusable widgets (`MarketDataItem`, `OrderCard`, `PaginationControls`) for maintainability.  
- **Clean UI/UX**: Used cards, spacing, and colors to highlight important data (Buy = Green, Sell = Red).  
- **Scalability**: Structured code in a modular way (`widgets/` folder) so API integration and state management can be added easily later.  

---

## ✨ Features

- Search & filter with chips + clear all option  
- Responsive market data grid with styled cards  
- Orders list in expandable/collapsible cards  
- Buy/Sell highlights (Green/Red)  
- Pagination with page indicator  
- Modern mobile-friendly design  

---

## 📂 Project Structure

lib/

├─ main.dart

├─ widgets/

│ ├─ custom_appbar.dart

│ ├─ searchAndFilterSection.dart

│ ├─ market_data_item.dart

│ ├─ market_data_grid.dart

│ ├─ order_list.dart

│ └─ pagination_controller.dart

├─ordersPage.dart

---
## 🚀 Getting Started

### 1️⃣ Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) installed  
- Android Studio / VS Code with Flutter/Dart plugins  
- Emulator or physical device for testing  

### 2️⃣ Run the App
```bash

git clone https://github.com/Dynamic2611/Essentially-AI-Order-Frontend-.git

flutter pub get
flutter run



