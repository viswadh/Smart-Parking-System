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

    int userId = (Integer) session.getAttribute("userId");
    String vehicleType = request.getParameter("vehicleType");
    String vehicleNumber = request.getParameter("vehicleNumber");
    int slotId = Integer.parseInt(request.getParameter("slotId"));
    int hours = Integer.parseInt(request.getParameter("hours"));

    double rate = 0;
    if("Bike".equals(vehicleType) || "Scooter".equals(vehicleType)) rate = 20;
    else if("Car".equals(vehicleType)) rate = 50;
    else if("Auto".equals(vehicleType)) rate = 40;
    else if("Truck".equals(vehicleType)) rate = 80;

    double fee = rate * hours;

    try {
        PreparedStatement check = con.prepareStatement("SELECT status, vehicle_type FROM parking_slots WHERE id=?");
        check.setInt(1, slotId);
        ResultSet rs = check.executeQuery();

        if(rs.next()) {
            String slotStatus = rs.getString("status");
            String slotVehicleType = rs.getString("vehicle_type");

            if("Available".equals(slotStatus) && vehicleType.equals(slotVehicleType)) {
                PreparedStatement ps1 = con.prepareStatement(
                    "INSERT INTO bookings(user_id,slot_id,vehicle_type,vehicle_number,hours,fee,status) VALUES (?,?,?,?,?,?,'Active')"
                );
                ps1.setInt(1, userId);
                ps1.setInt(2, slotId);
                ps1.setString(3, vehicleType);
                ps1.setString(4, vehicleNumber);
                ps1.setInt(5, hours);
                ps1.setDouble(6, fee);
                ps1.executeUpdate();
                ps1.close();

                PreparedStatement ps2 = con.prepareStatement("UPDATE parking_slots SET status='Booked' WHERE id=?");
                ps2.setInt(1, slotId);
                ps2.executeUpdate();
                ps2.close();

                out.println("<script>alert('Slot booked successfully! Fee:" + "\u20B9" + fee + "');window.location='userDashboard.jsp';</script>");
                return;
            } else {
                out.println("<script>alert('Selected slot is not available for this vehicle type');window.location='userDashboard.jsp';</script>");
                return;
            }
        } else {
            out.println("<script>alert('Slot not found');window.location='userDashboard.jsp';</script>");
            return;
        }

    } catch(Exception e) {
        out.println("<script>alert('Booking error: " + e.getMessage().replace("'", "\\'") + "');window.location='userDashboard.jsp';</script>");
        return;
    } finally {
        try { if(con != null) con.close(); } catch(Exception ex) {}
    }
%>