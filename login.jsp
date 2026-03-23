<%@ include file="db.jsp" %>
<%
    if("POST".equalsIgnoreCase(request.getMethod()) && con != null) {
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {
            PreparedStatement ps = con.prepareStatement("SELECT * FROM users WHERE email=? AND password=?");
            ps.setString(1, email);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();

            if(rs.next()) {
                session.setAttribute("userId", rs.getInt("id"));
                session.setAttribute("userName", rs.getString("name"));
                session.setAttribute("role", rs.getString("role"));

                if("admin".equals(rs.getString("role"))) {
                    response.sendRedirect("adminDashboard.jsp");
                    return;
                } else {
                    response.sendRedirect("userDashboard.jsp");
                    return;
                }
            } else {
                out.println("<script>alert('Invalid email or password');window.location='login.jsp';</script>");
                return;
            }

        } catch(Exception e) {
            out.println("<script>alert('Login error: " + e.getMessage().replace("'", "\\'") + "');window.location='login.jsp';</script>");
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
    <title>Login - Smart Parking</title>
    <style>
        *{box-sizing:border-box}
        body{margin:0;font-family:Arial,sans-serif;background:#eff6ff;min-height:100vh;display:flex;align-items:center;justify-content:center}
        .box{width:92%;max-width:430px;background:#fff;padding:32px;border-radius:18px;box-shadow:0 12px 30px rgba(0,0,0,.08)}
        h2{margin:0 0 8px;color:#111827}
        p{margin:0 0 18px;color:#6b7280}
        label{display:block;margin:12px 0 6px;font-weight:bold;color:#374151}
        input{width:100%;padding:13px;border:1px solid #cbd5e1;border-radius:10px}
        button{width:100%;margin-top:18px;padding:13px;background:#2563eb;border:none;color:#fff;border-radius:10px;font-weight:bold;cursor:pointer}
        .links{margin-top:15px;text-align:center}
        a{text-decoration:none;color:#2563eb}
    </style>
</head>
<body>
    <div class="box">
        <center><h2>Login</h2></center>
        <form method="post">
            <label>Email</label>
            <input type="email" name="email" required>

            <label>Password</label>
            <input type="password" name="password" required>

            <button type="submit">Login</button>
        </form>
        <div class="links">New user? <a href="register.jsp">Create account</a></div>
    </div>
</body>
</html>