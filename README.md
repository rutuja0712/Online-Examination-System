# Online Examination System

## Project Overview

The Online Examination System is a web-based application developed using Java, JSP, Servlets and MySQL. It provides an online platform where students can log in and participate in examinations, while administrators can manage examination-related activities.

The project aims to simplify the examination process and provide an organized way to conduct online tests.

## Technologies Used

- Java
- JSP (JavaServer Pages)
- Java Servlets
- JDBC
- MySQL
- HTML and CSS
- Apache Tomcat 9.0
- Eclipse IDE
- MySQL Connector/J 8.0.11

## Features

### Student Module
- Student login
- Student dashboard
- Access to examination questions
- Online examination functionality

### Admin Module
- Admin login
- Admin access to examination management
- View and manage examination questions

## Project Structure

```text
OnlineExaminationSystem/
│
├── src/
│   └── main/
│       └── java/
│           └── com/
│               └── exam/
│                   ├── servlet/
│                   └── util/
│
├── webapp/
│   ├── META-INF/
│   └── WEB-INF/
│       ├── lib/
│       │   └── mysql-connector-java-8.0.11.jar
│       └── web.xml
│
├── .classpath
└── .project
```

*Note: The structure above shows the main project components. Additional JSP, CSS and Java files are included in their respective folders.*

## Database

The application uses MySQL as its database and JDBC for database connectivity.

To configure the database:

1. Install and open MySQL Workbench.
2. Create the database required by the project.
3. Create the required tables.
4. Configure the database URL, username and password in the DBConnection.java file.
5. Ensure MySQL Connector/J is available in the project libraries.

## Software Requirements

- JDK
- Eclipse IDE
- MySQL Server
- MySQL Workbench
- Apache Tomcat 9.0

## How to Run the Project

1. Clone or download this repository.
2. Import the project into Eclipse as an existing Dynamic Web Project.
3. Configure the JDK and Apache Tomcat 9.0 server.
4. Configure the MySQL database connection.
5. Ensure the MySQL Connector/J library is added.
6. Run the project on the Tomcat server.
7. Open the application in a web browser.
8. Use the student or administrator login to access the respective modules.

## Project Purpose

This project was developed as an academic project to understand Java web development, database connectivity, server-side programming and the implementation of an online examination platform.

---

**Developed using Java, JSP, Servlets, JDBC and MySQL.**
