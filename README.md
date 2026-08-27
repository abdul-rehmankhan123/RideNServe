# 🚗🍔 RideNServe — Ride-Hailing & Restaurant Delivery Platform

RideNServe is a full-stack platform inspired by modern ride-hailing applications such as InDrive. It combines **ride booking and restaurant delivery services** into a single application.

Users can book rides, negotiate pricing, track their rides or deliveries in real time, and use flexible payment options. Restaurants can also manage orders and deliveries through the platform.

---

## 📌 Overview

RideNServe is designed to bring multiple everyday services into one application.

The platform combines two main services:

- 🚗 **Ride-Hailing**
- 🍔 **Restaurant Delivery**

The project demonstrates full-stack mobile application development by connecting a Flutter frontend with a FastAPI backend and MySQL database.

---

## ✨ Features

### 🚗 Ride Booking

Users can:

- Book rides بسهولة
- Enter ride details
- Negotiate ride pricing
- View transparent pricing information
- Manage their ride requests

---

### 💬 Direct Price Negotiation

Inspired by InDrive-style ride booking, users can negotiate and agree on ride prices directly.

This provides greater flexibility and transparency during the booking process.

---

### 🍔 Restaurant Delivery

Restaurants can:

- Receive customer orders
- Manage incoming requests
- Process deliveries
- Deliver orders efficiently to customers

---

### 📍 Live Tracking

Users can track:

- Ride progress
- Delivery progress
- Real-time status updates

This provides greater visibility throughout the service process.

---

### 💳 Flexible Payment Options

The platform supports:

- Cash payments
- Digital wallet payments

Users can choose the payment method that best suits them.

---

### 📱 User-Friendly Interface

The application provides a clean and intuitive mobile experience for:

- Booking rides
- Managing orders
- Tracking services
- Viewing ride and delivery information

---

## 🏗️ System Architecture

```text
                ┌───────────────────┐
                │   Flutter App     │
                │    Frontend       │
                └─────────┬─────────┘
                          │
                          ▼
                ┌───────────────────┐
                │   FastAPI Backend │
                │    REST APIs      │
                └─────────┬─────────┘
                          │
                          ▼
                ┌───────────────────┐
                │      MySQL        │
                │     Database      │
                └───────────────────┘
```

---

## 🛠️ Tech Stack

### 📱 Frontend

- Flutter
- Dart

### ⚙️ Backend

- Python
- FastAPI
- REST APIs
- Uvicorn

### 🗄️ Database

- MySQL

---

## 📂 Project Structure

```text
RideNServe/
│
├── frontend/
│   ├── lib/
│   ├── assets/
│   └── pubspec.yaml
│
├── backend/
│   ├── routes/
│   ├── models/
│   ├── services/
│   ├── main.py
│   └── requirements.txt
│
└── README.md
```

---

## 🚀 Getting Started

### 1. Clone the Repository

```bash
git clone https://github.com/abdul-rehmankhan123/RideNServe.git
```

```bash
cd RideNServe
```

---

## 📱 Frontend Setup

Navigate to the Flutter project:

```bash
cd frontend
```

Install dependencies:

```bash
flutter pub get
```

Run the application:

```bash
flutter run
```

Make sure a Flutter emulator or physical device is connected.

---

## ⚙️ Backend Setup

Navigate to the backend directory:

```bash
cd backend
```

Create a virtual environment:

```bash
python -m venv venv
```

Activate it on Windows:

```bash
venv\Scripts\activate
```

Install dependencies:

```bash
pip install -r requirements.txt
```

Run the FastAPI server:

```bash
uvicorn main:app --reload
```

The backend will run at:

```text
http://127.0.0.1:8000
```

API documentation:

```text
http://127.0.0.1:8000/docs
```

---

## 🗄️ Database Setup

Configure your MySQL database connection according to the project's backend configuration.

Create the required database before starting the backend server.

> ⚠️ Make sure your database credentials are configured correctly before running the application.

---

## 🔄 How It Works

### 🚗 Ride Flow

```text
User
  │
  ▼
Book a Ride
  │
  ▼
Submit Price / Negotiate
  │
  ▼
Ride Confirmation
  │
  ▼
Live Tracking
  │
  ▼
Payment
```

### 🍔 Delivery Flow

```text
Customer
  │
  ▼
Place Restaurant Order
  │
  ▼
Restaurant Receives Order
  │
  ▼
Delivery Processing
  │
  ▼
Live Tracking
  │
  ▼
Order Delivered
```

---

## 🎯 Skills Demonstrated

- Flutter Mobile Development
- Dart Programming
- FastAPI Backend Development
- Python Development
- REST API Development
- MySQL Database Integration
- Full-Stack Application Development
- Real-Time Application Features
- Mobile UI Development
- Service-Based Application Architecture

---

## 🔮 Future Improvements

- [ ] Push notifications
- [ ] Advanced driver matching
- [ ] Improved route optimization
- [ ] Ratings and reviews
- [ ] Admin dashboard
- [ ] Advanced analytics
- [ ] Enhanced payment integrations

---

## 👨‍💻 Author

**Abdulrehman Khan**

AI Engineer | Generative AI | Python | Flutter Developer

- 💼 LinkedIn: https://www.linkedin.com/in/abdulrehman-khan-49168b316/
- 🐙 GitHub: https://github.com/abdul-rehmankhan123

---

## ⭐ Support

If you find this project interesting, consider giving the repository a **star** ⭐
