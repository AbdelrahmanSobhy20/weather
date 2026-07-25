# Weather App 🌤️

A Flutter application that fetches and displays real-time weather information for any city, built with Cubit (BLoC) state management.

## Features

- 🔍 Search weather by city name
- 🌡️ Displays temperature, condition, and weather icon
- ⚡ Cubit-based state management (Loading / Loaded / Error states)
- 📴 Offline support — caches previously searched cities and shows cached data when there's no internet connection
- 📱 Responsive design — adapts layout for mobile and larger/tablet screens
- 🎨 Dynamic animated background that shifts color based on current weather condition
- ⚠️ Error handling for invalid city names and network failures

## Architecture

The project follows a layered structure separating concerns: