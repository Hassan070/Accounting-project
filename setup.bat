@echo off
REM Install server dependencies
cd server
call npm install
copy .env.example .env

echo ===================================
echo Server setup completed!
echo Please update .env with your credentials
echo Then run: npm run dev
echo ===================================

REM Install client dependencies
cd ..\client
call npm install

echo ===================================
echo Client setup completed!
echo Then run: npm start
echo ===================================

cd ..
echo All done! 
pause
