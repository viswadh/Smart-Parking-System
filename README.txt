SMART PARKING SYSTEM - SETUP

1. Create database:
   - Open MySQL
   - Run database.sql

2. Copy this SmartParkingSystem_Advanced folder into:
   apache-tomcat/webapps/
   Rename folder to SmartParkingSystem if you want shorter URL.

3. Put MySQL JDBC driver jar into:
   apache-tomcat/lib/
   Example: mysql-connector-j-9.x.x.jar

4. If your MySQL password is not empty, open db.jsp and change:
   String dbPass = "";

5. Start Tomcat using:
   apache-tomcat/bin/startup.bat

6. Open browser:
   http://localhost:8080/SmartParkingSystem_Advanced/
   or if renamed:
   http://localhost:8080/SmartParkingSystem/

Admin Login:
Email: admin@gmail.com
Password: admin123


This version includes JavaScript alert popups for login, registration, booking, unbooking, adding slot, and deleting slot.
