<%@ include file="db.jsp" %>
<%
    if(session.getAttribute("role") == null || !"admin".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <style>
        *{box-sizing:border-box}
        body{font-family:Arial,sans-serif;background:#eef3f8;margin:0;padding:0}
        .container{width:92%;max-width:1220px;margin:28px auto}
        .topbar{display:flex;justify-content:space-between;align-items:center;margin-bottom:22px}
        .topbar h2{margin:0;color:#111827}
        .logout-btn{background:#dc2626;color:white;text-decoration:none;padding:10px 16px;border-radius:10px}
        .card{background:#fff;border-radius:18px;box-shadow:0 8px 24px rgba(0,0,0,.07);padding:24px;margin-bottom:22px}
        h3{margin:0 0 18px;color:#111827}
        form{display:grid;grid-template-columns:1fr 1fr auto;gap:14px;align-items:end}
        label{display:block;font-weight:bold;color:#374151;margin-bottom:6px}
        input,select{width:100%;padding:12px;border:1px solid #cbd5e1;border-radius:10px}
        button,.btn{background:#2563eb;color:#fff;border:none;padding:11px 16px;border-radius:10px;text-decoration:none;cursor:pointer;display:inline-block}
        table{width:100%;border-collapse:collapse}
        th,td{border:1px solid #d1d5db;padding:11px;text-align:center}
        th{background:#f3f4f6}
        @media(max-width:900px){form{grid-template-columns:1fr}}
    </style>
</head>
<body>
<div class="container">
    <div class="topbar">
        <h2>Welcome Admin, <%= session.getAttribute("userName") %></h2>
        <a class="logout-btn" href="logout.jsp">Logout</a>
    </div>

    <div class="card">
        <h3>Add Parking Slot</h3>
        <form action="addSlot.jsp" method="post">
            <div>
                <label>Slot Number</label>
                <input type="text" name="slot_number" placeholder="Example: C4" required>
            </div>
            <div>
                <label>Vehicle Type</label>
                <select name="vehicle_type" required>
                    <option value="Bike">Bike</option>
                    <option value="Scooter">Scooter</option>
                    <option value="Car">Car</option>
                    <option value="Auto">Auto</option>
                    <option value="Truck">Truck</option>
                </select>
            </div>
            <div>
                <button type="submit">Add Slot</button>
            </div>
        </form>
    </div>

    <div class="card">
        <h3>All Parking Slots</h3>
        <table>
            <tr>
                <th>ID</th>
                <th>Slot Number</th>
                <th>Vehicle Type</th>
                <th>Status</th>
                <th>Action</th>
            </tr>
            <%
                if(con != null) {
                    Statement st1 = con.createStatement();
                    ResultSet rs1 = st1.executeQuery("SELECT * FROM parking_slots ORDER BY id");
                    while(rs1.next()) {
            %>
            <tr>
                <td><%= rs1.getInt("id") %></td>
                <td><%= rs1.getString("slot_number") %></td>
                <td><%= rs1.getString("vehicle_type") %></td>
                <td><%= rs1.getString("status") %></td>
                <td><a class="btn" onclick="return confirm('Are you sure you want to delete this slot?')" href="deleteSlot.jsp?id=<%= rs1.getInt("id") %>">Delete</a></td>
            </tr>
            <%
                    }
                    rs1.close();
                    st1.close();
                }
            %>
        </table>
    </div>

    <div class="card">
        <h3>All Bookings</h3>
        <table>
            <tr>
                <th>ID</th>
                <th>User</th>
                <th>Email</th>
                <th>Slot</th>
                <th>Vehicle Type</th>
                <th>Vehicle Number</th>
                <th>Hours</th>
                <th>Fee</th>
                <th>Booking Time</th>
                <th>Status</th>
            </tr>
            <%
                if(con != null) {
                    Statement st2 = con.createStatement();
                    ResultSet rs2 = st2.executeQuery(
                        "SELECT b.id, u.name, u.email, p.slot_number, b.vehicle_type, b.vehicle_number, b.hours, b.fee, b.booking_time, b.status " +
                        "FROM bookings b JOIN users u ON b.user_id=u.id JOIN parking_slots p ON b.slot_id=p.id ORDER BY b.id DESC"
                    );
                    while(rs2.next()) {
            %>
            <tr>
                <td><%= rs2.getInt("id") %></td>
                <td><%= rs2.getString("name") %></td>
                <td><%= rs2.getString("email") %></td>
                <td><%= rs2.getString("slot_number") %></td>
                <td><%= rs2.getString("vehicle_type") %></td>
                <td><%= rs2.getString("vehicle_number") %></td>
                <td><%= rs2.getInt("hours") %></td>
                <td>&#8377;<%= rs2.getDouble("fee") %></td>
                <td><%= rs2.getString("booking_time") %></td>
                <td><%= rs2.getString("status") %></td>
            </tr>
            <%
                    }
                    rs2.close();
                    st2.close();
                    con.close();
                }
            %>
        </table>
    </div>
</div>
</body>
</html>