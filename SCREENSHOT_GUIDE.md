# 📸 Screenshot Guide for Task Manager App

This guide will help you capture and add screenshots to your README.

---

## Step 1: Create Screenshots Folder

Create a folder named `screenshots` in your project root:

```
task_manager/
├── screenshots/        ← Create this folder
├── lib/
├── README.md
└── ...
```

---

## Step 2: Run Your App

Run the app in Chrome for easy screenshot capture:

```bash
flutter run -d chrome
```

---

## Step 3: Capture Screenshots

You need to capture **6 screenshots** in order:

### Screenshot 1: Splash Screen (`splash.png`)
- **When**: Immediately when app launches
- **What to capture**: The loading screen with logo
- **Save as**: `screenshots/splash.png`

### Screenshot 2: Login Screen (`login.png`)
- **When**: After splash screen
- **What to capture**: Login form with email and password fields
- **Save as**: `screenshots/login.png`

### Screenshot 3: Signup Screen (`signup.png`)
- **When**: Click "Create Account" or "Sign Up" button
- **What to capture**: Registration form
- **Save as**: `screenshots/signup.png`

### Screenshot 4: Home Screen (`home.png`)
- **When**: After logging in
- **What to capture**: Task list dashboard with your tasks
- **Tip**: Add 3-4 sample tasks first for better presentation
- **Save as**: `screenshots/home.png`

### Screenshot 5: Task Details (`task_details.png`)
- **When**: Click on any task from the list
- **What to capture**: Detailed view of a single task
- **Save as**: `screenshots/task_details.png`

### Screenshot 6: Add/Edit Task (`add_task.png`)
- **When**: Click the "+" floating action button
- **What to capture**: Task creation/editing form
- **Save as**: `screenshots/add_task.png`

---

## Step 4: How to Take Screenshots

### Option A: Using Browser (Recommended for Web)

1. Run: `flutter run -d chrome`
2. Press `F12` to open DevTools
3. Click the device toolbar icon (or press `Ctrl+Shift+M`)
4. Select a mobile device (e.g., iPhone 12 Pro or Pixel 5)
5. Take screenshots:
   - **Windows**: Press `Win + Shift + S` (Snipping Tool)
   - **Mac**: Press `Cmd + Shift + 4`

### Option B: Using Snipping Tool (Windows)

1. Press `Win + Shift + S`
2. Select area to capture
3. Screenshot is copied to clipboard
4. Open Paint or any image editor
5. Paste (`Ctrl + V`) and save

### Option C: Using Android Emulator

1. Run: `flutter run`
2. Use emulator's screenshot button (camera icon)
3. Or press `Ctrl + S` in the emulator

---

## Step 5: Optimize Screenshots

1. **Resize** images to reasonable dimensions:
   - Recommended: 400-600 pixels width
   - Maintain aspect ratio

2. **Compress** images to reduce file size:
   - Use [TinyPNG](https://tinypng.com/)
   - Or use [Squoosh](https://squoosh.app/)

3. **Save** all screenshots in PNG format

---

## Step 6: Verify File Structure

Your folder should look like this:

```
task_manager/
├── screenshots/
│   ├── splash.png
│   ├── login.png
│   ├── signup.png
│   ├── home.png
│   ├── task_details.png
│   └── add_task.png
├── lib/
├── README.md
└── ...
```

---

## Step 7: Commit to GitHub

```bash
git add screenshots/
git add README.md
git commit -m "Add application screenshots"
git push origin main
```

---

## Step 8: Verify on GitHub

1. Go to your GitHub repository
2. Open README.md
3. All screenshots should display correctly

---

## 💡 Pro Tips

1. **Use Sample Data**: Create meaningful tasks like "Complete Flutter Assignment" instead of "Test 1"
2. **Consistent Size**: Make all screenshots the same width
3. **Good Quality**: Use high-resolution screenshots
4. **Clean UI**: Close unnecessary browser tabs/toolbars before capturing
5. **Mobile View**: Always use mobile device view in browser DevTools

---

## ✅ Quick Checklist

- [ ] Create `screenshots/` folder
- [ ] Run app: `flutter run -d chrome`
- [ ] Capture Splash Screen → `splash.png`
- [ ] Capture Login Screen → `login.png`
- [ ] Capture Signup Screen → `signup.png`
- [ ] Login and capture Home Screen → `home.png`
- [ ] Click task and capture Details → `task_details.png`
- [ ] Click + and capture Add Task → `add_task.png`
- [ ] Optimize/compress all images
- [ ] Verify all files are in `screenshots/` folder
- [ ] Commit and push to GitHub
- [ ] Check README on GitHub

---

**That's it! Your README will now have professional screenshots.** 🚀

