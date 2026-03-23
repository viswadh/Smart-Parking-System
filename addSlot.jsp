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

    String slotNumber = request.getParameter("slot_number");
    String vehicleType = request.getParameter("vehicle_type");

    try {
        PreparedStatement ps = con.prepareStatement(
            "INSERT INTO parking_slots(slot_number, vehicle_type, status) VALUES (?, ?, 'Available')"
        );
        ps.setString(1, slotNumber);
        ps.setString(2, vehicleType);
        ps.executeUpdate();
        ps.close();

        out.println("<script>alert('Slot added successfully');window.location='adminDashboard.jsp';</script>");
        return;
    } catch(Exception e) {
        out.println("<script>alert('Add slot error: " + e.getMessage().replace("'", "\\'") + "');window.location='adminDashboard.jsp';</script>");
        return;
    } finally {
        try { if(con != null) con.close(); } catch(Exception ex) {}
    }
%>