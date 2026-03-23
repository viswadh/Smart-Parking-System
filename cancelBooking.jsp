<%@ include file="db.jsp" %>
<%
    if(session.getAttribute("role") == null || !"user".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return;
    }

    if(con == null) {
        out.println("<script>alert('Database connection error');window.location='userDashboard.jsp';</script>");
        return;
    }

    int bookingId = Integer.parseInt(request.getParameter("bookingId"));
    int slotId = Integer.parseInt(request.getParameter("slotId"));

    try {
        PreparedStatement ps1 = con.prepareStatement("UPDATE bookings SET status='Completed' WHERE id=?");
        ps1.setInt(1, bookingId);
        ps1.executeUpdate();
        ps1.close();

        PreparedStatement ps2 = con.prepareStatement("UPDATE parking_slots SET status='Available' WHERE id=?");
        ps2.setInt(1, slotId);
        ps2.executeUpdate();
        ps2.close();

        out.println("<script>alert('Parking completed and slot is now available');window.location='userDashboard.jsp';</script>");
        return;
    } catch(Exception e) {
        out.println("<script>alert('Unbook error: " + e.getMessage().replace("'", "\\'") + "');window.location='userDashboard.jsp';</script>");
        return;
    } finally {
        try { if(con != null) con.close(); } catch(Exception ex) {}
    }
%>