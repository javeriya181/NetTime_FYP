@echo off
cd nettime_admin
call npm install
start cmd /k "npm run dev"
cd ..
cd nettime_app
call flutter clean
call flutter pub get
start cmd /k "flutter run -d chrome"
pause