# School Management System - Standalone Version

## Overview
This is a standalone version of the School Management System that runs entirely on your local machine without requiring any external API or database. All data is stored in your browser's local storage.

## Features
- Student Management
- Teacher Management
- Course Management
- Enrollment Management
- Attendance Tracking

## How to Run the Application

### Simple Method (Recommended)
1. Double-click `run_project.bat`
2. If Node.js/npm are missing, it will show:
   - `ERROR: Node not found - run install.bat first.`
3. Double-click `install.bat`
4. When installation is complete, it will show:
   - `DONE! - proceed with run_project.bat next.`
5. Run `run_project.bat` again to start the app

### Manual Method
1. Install Node.js
2. Open a command prompt in the `client` directory
3. Run `npm install` to install dependencies
4. Run `npm start` to start the application

## Login Credentials
- **Email:** admin@example.com
- **Password:** password123
- **Dummy Tester Email:** tester@sms.local
- **Dummy Tester Password:** test1234

You can also find these credentials in `dummy_test_credentials.txt`.

## Data Persistence
All data is stored in your browser's local storage. This means:
- Data will persist between sessions as long as you use the same browser
- Clearing your browser cache will reset the application data
- The application works completely offline

## Sharing the Application
To share this application with someone else:
1. Copy the entire folder
2. Share it with the recipient
3. Instruct them to run `run_project.bat`
4. If Node.js is missing, tell them to run `install.bat`, then `run_project.bat` again

## Requirements
- Internet connection for first-time setup (only needed by `install.bat`)
- A modern web browser (Chrome, Firefox, Edge, etc.)
- Windows operating system (for the batch file)

## Troubleshooting
- If `run_project.bat` says Node is missing, run `install.bat` first
- If install fails due network issues, re-run `install.bat` with a stable internet connection
- If the application doesn't load, check the console for errors
