<%@ page import="java.sql.*" contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String dbURL = "jdbc:mysql://localhost:3306/smart_parking?useUnicode=true&characterEncoding=UTF-8&serverTimezone=Asia/Kolkata";
    String dbUser = "root";
    String dbPass = "varsha@17"; // change if your MySQL password is set

    Connection con = null;
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection(dbURL, dbUser, dbPass);
    } catch(Exception e) {
        out.println("<div style='margin:20px;padding:15px;background:#fee2e2;border:1px solid #ef4444;border-radius:8px;color:#991b1b;font-family:Arial;'>Database Connection Error: " + e.getMessage() + "</div>");
    }
%>