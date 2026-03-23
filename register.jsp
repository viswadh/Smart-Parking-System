<%@ include file="db.jsp" %>
<%
    if("POST".equalsIgnoreCase(request.getMethod()) && con != null) {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {
            PreparedStatement check = con.prepareStatement("SELECT id FROM users WHERE email=?");
            check.setString(1, email);
            ResultSet rs = check.executeQuery();

            if(rs.next()) {
                out.println("<script>alert('Email already registered');window.location='register.jsp';</script>");
                return;
            } else {
                PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO users(name,email,password,role) VALUES(?,?,?,'user')"
                );
                ps.setString(1, name);
                ps.setString(2, email);
                ps.setString(3, password);
                ps.executeUpdate();
                ps.close();
                out.println("<script>alert('Registration successful. Please login.');window.location='login.jsp';</script>");
                return;
            }

        } catch(Exception e) {
            out.println("<script>alert('Registration error: " + e.getMessage().replace("'", "\\'") + "');window.location='register.jsp';</script>");
            return;
        } finally {
            try { if(con != null) con.close(); } catch(Exception ex) {}
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register - Smart Parking</title>
    <style>
        *{box-sizing:border-box}
        body{margin:0;font-family:Arial,sans-serif;background:#eff6ff;min-height:100vh;display:flex;align-items:center;justify-content:center}
        .box{width:92%;max-width:460px;background:#fff;padding:32px;border-radius:18px;box-shadow:0 12px 30px rgba(0,0,0,.08)}
        h2{margin:0 0 8px;color:#111827}
        p{margin:0 0 18px;color:#6b7280}
        label{display:block;margin:12px 0 6px;font-weight:bold;color:#374151}
        input{width:100%;padding:13px;border:1px solid #cbd5e1;border-radius:10px}
        button{width:100%;margin-top:18px;padding:13px;background:#16a34a;border:none;color:#fff;border-radius:10px;font-weight:bold;cursor:pointer}
        .links{margin-top:15px;text-align:center}
        a{text-decoration:none;color:#2563eb}
    </style>
</head>
<body>
    <div class="box">
        <center><h2>Create Account</h2></center>
        <form method="post">
            <label>Name</label>
            <input type="text" name="name" required>

            <label>Email</label>
            <input type="email" name="email" required>

            <label>Password</label>
            <input type="password" name="password" required>

            <button type="submit">Register</button>
        </form>
        <div class="links">Already have an account? <a href="login.jsp">Login</a></div>
    </div>
</body>
</html>