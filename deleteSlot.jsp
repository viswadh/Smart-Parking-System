<%@ include file="db.jsp" %>
<%
    if(session.getAttribute("role") == null || !"admin".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return;
    }

    if(con == null) {
        out.println("<script>alert('Database connection error');window.location='adminDashboard.jsp';</script>");
        return;
    }

    int id = Integer.parseInt(request.getParameter("id"));

    try {
        PreparedStatement ps = con.prepareStatement("DELETE FROM parking_slots WHERE id=?");
        ps.setInt(1, id);
        ps.executeUpdate();
        ps.close();

        out.println("<script>alert('Slot deleted successfully');window.location='adminDashboard.jsp';</script>");
        return;
    } catch(Exception e) {
        out.println("<script>alert('Delete slot error: " + e.getMessage().replace("'", "\\'") + "');window.location='adminDashboard.jsp';</script>");
        return;
    } finally {
        try { if(con != null) con.close(); } catch(Exception ex) {}
    }
%>