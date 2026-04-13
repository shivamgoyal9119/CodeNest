💻 CodeNest – Coding Contest Management System:
A Java-based web application for managing and organizing coding contests in colleges and universities, built using Servlets, 
JSP, JDBC, and MySQL, following a structured MVC architecture.

------------------------------------------------------------------------------------------------------------------------------------------
🚀 Overview:
CodeNest is a web platform designed to streamline the process of conducting coding contests within academic institutions.
It provides dedicated Admin and User panels to manage contests,participants, and scheduling efficiently.
This project highlights strong fundamentals in Java backend development, including Servlet lifecycle, 
JSP rendering, JDBC integration, and CRUD-based database operations.
------------------------------------------------------------------------------------------------------------------------------------------

✨ Key Features:
 👨‍💼 Admin Panel
 📝 Create, update, and delete contests (CRUD operations)
 📅 Schedule contests with date, time, and duration
 👥 Manage participants and user data
 📊 View contest details and activity
 👨‍💻 User Panel
 🔐 User registration and login
 📅 View upcoming and ongoing contests
 🏁 Participate in contests
 📄 Access contest information

------------------------------------------------------------------------------------------------------------------------------------------

🛠️ Tech Stack:
🔹 Backend: ☕ Java Servlets – Controller layer handling HTTP requests, 📄 JSP (Java Server Pages) – Dynamic content rendering,
            🔗 JDBC (Java Database Connectivity) – Database interaction, 🔄 Full CRUD operations implementation
🔹 Frontend: 🌐 HTML5, 🎨 CSS3
🔹 Database: 🛢️ MySQL – Relational database for persistent storage

------------------------------------------------------------------------------------------------------------------------------------------
🧠 Core Concepts Implemented
. MVC Architecture (Model-View-Controller)
. Servlet lifecycle & request handling
. JSP-based dynamic UI rendering
. JDBC-based database connectivity
. CRUD operations (Create, Read, Update, Delete)
. Session management (authentication flow)
. Form handling and validation

------------------------------------------------------------------------------------------------------------------------------------------
🏗️ System Architecture:

Client (Browser)                                                                              
        ↓                                                                                                        
JSP (View Layer)                                                                                           
        ↓                                                                              
Servlets (Controller Layer)                                                                                           
        ↓                                                                                                        
DAO Layer (JDBC)                                                                                           
        ↓                                                                                                                     
MySQL Database                                                                                                                                  

------------------------------------------------------------------------------------------------------------------------------------------
📂 Project Structure:

codenest/                                                                                                                                    
│── src/                                                                                        
│   ├── servlet/        # Controllers (Servlets)                                                                                        
│   ├── dao/            # Database access layer (JDBC)                                                                                        
│   ├── model/          # Entity classes                                                                                        
│                                                                                                                                    
│── webapp/                                                                                                                                    
│   ├── jsp/            # JSP views                                                                                        
│   ├── css/            # Styling                                                                                        
│                                                                                                                                    
│── WEB-INF/                                                                                                                                    
│   ├── web.xml         # Deployment descriptor                                                                                        
│                                                                                                                                    
│── README.md                                                                                                                                    

------------------------------------------------------------------------------------------------------------------------------------------
⚙️ Setup & Installation:
1️⃣ Clone Repository
   git clone https://github.com/shivamgoyal9119/codenest.git
   cd codenest

------------------------------------------------------------------------------------------------------------------------------------------
2️⃣ Configure MySQL Database
-> CREATE DATABASE codenest;

Update JDBC configuration:
String url = "jdbc:mysql://localhost:3306/codenest";
String username = "your_username";
String password = "your_password";

------------------------------------------------------------------------------------------------------------------------------------------
3️⃣ Run on Apache Tomcat
    Import project into IDE (Eclipse / IntelliJ)
    Configure Apache Tomcat Server
    Deploy project
Open:
    http://localhost:8080/codenest

------------------------------------------------------------------------------------------------------------------------------------------
🔄 Application Workflow
🔹 Admin Flow
    Admin logs in
    Creates or manages contests
    Schedules contest events
    Monitors participants
🔹 User Flow
    User registers/logs in
    Views contests
    Participates in contests
 
