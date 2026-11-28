# Student Study & Task Management App (Assignment 2)

**Course:** Mobile Application Development (CSE 464)  
**Institution:** Independent University, Bangladesh (IUB)  

---

## Student Information
- **Student Name:** Tanjina Akter Limo
- **Avatar Initials:** TAL
- **Student ID:** 2320353
- **Email:** 2320353@iub.edu.bd
- **Phone:** 01302874008
- **Department:** Computer Science and Engineering (CSE)
- **Semester:** 12th Semester

---

## Features & Implementation
This Flutter application replicates the provided Figma design with pixel-perfection across all 4 mandatory screens:

1. **Page 1: Home (`HomeScreen`)**
   - Personalized greeting: "Good morning, Tanjina Akter Limo"
   - User avatar displaying initials "TAL"
   - Notification button with indicator dot
   - Weekly horizontal calendar strip with selected active day (Fri 13)
   - "Today's Study Goal" card with 75% progress (2h 15m of 3h)
   - "Due soon" section featuring high and medium priority assignments
   - "Today's classes" section showing class timings, courses, and room allocations

2. **Page 2: Tasks (`TasksScreen`)**
   - Interactive search bar ("Search tasks, courses...")
   - "TODAY · FRI, 13 NOV" (3 tasks) with task checkboxes, priority badges (High, Medium, Low), and completed strikethrough state
   - "TOMORROW · SAT, 14 NOV" (2 tasks)
   - Interactive checkbox toggle capability
   - Floating Action Button (+) with elevation and rounded corner styling

3. **Page 3: Profile (`ProfileScreen`)**
   - Large centered avatar with initials "TAL"
   - Student full name: "Tanjina Akter Limo"
   - Student ID: "2320353"
   - Personal details card displaying Student ID, Email, Phone, Department, and Semester
   - Preferences card with toggles (Notifications, Study reminder, Dark mode)
   - Outlined red "Log out" button

4. **Page 4: Progress (`ProgressScreen`)**
   - Week range selector ("This week · 9 to 15 Nov")
   - 3 KPI metric cards: Studied (9h 21m), Tasks done (14), Streak (6 days)
   - Weekly progress card (78%, 9h 21m of 12h goal) with trend indicator badge (+18% vs last week)
   - Course breakdown cards (CSE 464, CSE 303, MAT 212) with respective progress indicators

---

## Navigation Architecture
As strictly required by the assignment guidelines:
- Navigation is handled through **`PageView`** coupled with a **`PageController`**.
- Integrated with a custom **`BottomNavigationBar`** featuring active pill indicators and icons for all 4 pages:
  - Tab 0: Home
  - Tab 1: Tasks
  - Tab 2: Profile
  - Tab 3: Progress
- Tapping bottom navigation items smoothly jumps to the selected page using `_pageController.jumpToPage(i)`.

---

## How to Run
```bash
flutter pub get
flutter run
```
Supports Android, iOS, Web, and Desktop.
