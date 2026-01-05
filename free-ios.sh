#!/bin/bash

set -e

# ------------------------------
# 1 Clean project
# ------------------------------
rm -rf ios/Pods
rm -rf ios/Podfile.lock
rm -rf ios/build
rm -rf ~/Documents/DerivedData
watchman watch-del-all 
xcrun simctl delete unavailable
flutter clean

flutter pub get
cd ios
pod cache clean --all    
pod install
cd ..

flutter devices
flutter run -d 00008120-000C6C3C3E32601E      