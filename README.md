# Student Management System

A comprehensive, enterprise-ready Java web application designed to manage student academic records, attendance, courses, faculty assignments, and payment processing. 

*(Formerly known as SmartFee)*

---

## 🚀 Key Features

### 👤 Student Portal
- **Interactive Dashboard**: View real-time statistics and summary details.
- **Academics**: Access academic transcripts, check grades/marks, and review course enrolments.
- **Payments**: View fee billing details, outstanding balances, and generate PDF fee receipts (integrated with email confirmations).

### 🎓 Faculty Portal
- **Dashboard**: Quick metrics overview of courses and students.
- **Attendance Management**: Check and mark daily student attendance.
- **Grades & Marks**: Input and edit student marks for exams.

### 💼 Administrative Portal
- **User Management**: Add, update, and manage students and faculty.
- **Course Administration**: Create, modify, and schedule academic courses.
- **Financial Controls**: Set fee templates, manage payments, and generate overall fee collection reports.

---

## 🛠️ Technology Stack

- **Backend Logic**: Java JDK 8, Spring Framework 5.3.30 (MVC, Context, JDBC)
- **Object-Relational Mapping (ORM)**: Hibernate ORM 4.3.11.Final
- **Database**: MySQL 8.0
- **Frontend Layer**: JSP, JSTL, HTML5, Vanilla CSS, PrimeFaces 12.0.0, Bootstrap
- **Build Tool**: Apache Maven
- **Server Platform**: Apache Tomcat 9.0

---

## 📋 Prerequisites

Ensure you have the following installed on your machine:
- **Java SE Development Kit 8 (JDK 8)**
- **Apache Tomcat 9.0**
- **MySQL Server 8.x**
- **Apache Maven**
- **Eclipse IDE for Enterprise Java Developers** (Optional, for IDE deployment)

---

## ⚙️ Configuration & Database Setup

### 1. Database Creation
Create a MySQL database named `smartfee`:
```sql
CREATE DATABASE smartfee;
```

### 2. Connection Settings
Connection settings are managed in two places. Update the credentials if they differ from the default values:

- **JDBC Native Connection**: [DBConnection.java](file:///C:/Users/rajjr/eclipse-workspace1/Student_Management_System/src/main/java/com/smartfee/util/DBConnection.java#L14-L18)
- **Hibernate Session Configuration**: [hibernate.cfg.xml](file:///C:/Users/rajjr/eclipse-workspace1/Student_Management_System/src/main/resources/hibernate.cfg.xml#L15-L20)

By default, the connection configurations are:
* **Host/Port**: `localhost:3306`
* **Database**: `smartfee`
* **Username**: `root`
* **Password**: `root123`

*Note: Hibernate is configured with `hibernate.hbm2ddl.auto = update`, which automatically generates and registers tables on application startup.*

---

## 🖥️ Run the Project

### Method A: Standalone Tomcat 9 (Recommended Command Line)

1. **Build and Package the WAR**:
   In the root directory of the project, run:
   ```powershell
   $env:JAVA_HOME="C:\Program Files\Java\jdk1.8.0_202"
   & "C:\Users\rajjr\Downloads\netbeans-29-bin\netbeans\java\maven\bin\mvn.cmd" clean package
   ```
2. **Deploy to Tomcat**:
   Copy the generated WAR from `target/Student_Management_System-0.0.1-SNAPSHOT.war` to the Tomcat `webapps/` folder as `Student_Management_System.war`.
3. **Start the Server**:
   ```powershell
   $env:JAVA_HOME="C:\Program Files\Java\jdk1.8.0_202"
   & "C:\Users\rajjr\Downloads\apache-tomcat-9.0.115\apache-tomcat-9.0.115\bin\startup.bat"
   ```
4. **Access the App**:
   Navigate to [http://localhost:8080/Student_Management_System/](http://localhost:8080/Student_Management_System/)

### Method B: Run via Eclipse IDE
1. Open Eclipse and select the workspace containing the project.
2. Import the project: **File** > **Import...** > **Existing Maven Projects** and select the `Student_Management_System` folder.
3. Configure the Tomcat Server:
   - Go to the **Servers** tab.
   - Set up **Tomcat v9.0** and configure its path to point to your Tomcat installation.
4. Right-click the project -> **Run As** -> **Run on Server**.

---

## 🔍 Troubleshooting

### LinkageError (loader constraint violation)
If you run the project via Maven's Tomcat plugin (`mvn tomcat7:run`), you might encounter a `LinkageError` related to `addELResolver` and `javax.el.ELResolver`.
- **Cause**: The plugin runs within Maven's JVM runtime classpath which pollutes the application classloader.
- **Solution**: Avoid running via the Maven tomcat7 plugin. Instead, deploy the packaged `.war` file directly into a standalone Tomcat 9 container (using **Method A** or **Method B**).
