#!/bin/bash

# Install server dependencies
cd server
npm install
cp .env.example .env

echo "==================================="
echo "Server setup completed!"
echo "Please update .env with your credentials"
echo "Then run: npm run dev"
echo "==================================="

# Install client dependencies
cd ../client
npm install

echo "==================================="
echo "Client setup completed!"
echo "Then run: npm start"
echo "==================================="

cd ..
echo "All done! 🎉"
