# Broadcast API (Rails 8)

This is a Ruby on Rails API used for managing users, device tokens, and sending broadcast notifications through Firebase Cloud Messaging (FCM).

---

## 🚀 Features

- User login with JWT authentication  
- Device token registration (Android / iOS)  
- Broadcast creation, update, delete  
- Status tracking (pending, sent, failed)

---

## 🛠️ Requirements

- Ruby 3.4.7+
- Rails 8.1.1+
- PostgreSQL - Bundler  
- Node.js + Yarn (optional, only for Rails asset pipeline)

---

## 📦 Installation

### 1. Clone the repository
```bash
git clone https://github.com/your-org/broadcast-api.git
cd broadcast-api

### 2. Install bundle and migration
bundle install
rails db:create
rails db:migrate

### 3. Run the repository
rails s


API ENDPOINTS

Auth
POST api/v1/signup - For signup
POST api/v1/login - login

Broadcast Message
GET api/v1/broadcast_message - Get current user broadcast messages
GET api/v1/broadcast_message/:id -  Show specific broadcast message by id

PUT api/v1/broadcast_message/:id - Update a broadcast message
DELETE api/v1/broadcast_message/:Id - Delete a broadcast message

Send Broadcast
POST api/v1/broadcast_message/:id/send - Send broadcast

 









