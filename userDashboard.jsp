<%@ include file="db.jsp" %>
<%
    if(session.getAttribute("role") == null || !"user".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return;
    }

    Integer userId = (Integer) session.getAttribute("userId");
    String selectedVehicleType = request.getParameter("vehicleType");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Dashboard</title>
    <style>
        *{box-sizing:border-box}
        body{font-family:Arial,sans-serif;background:#eef3f8;margin:0;padding:0}
        .container{width:92%;max-width:1180px;margin:28px auto}
        .topbar{display:flex;justify-content:space-between;align-items:center;margin-bottom:22px}
        .topbar h2{margin:0;color:#111827}
        .logout-btn{background:#dc2626;color:white;text-decoration:none;padding:10px 16px;border-radius:10px}
        .grid{display:grid;grid-template-columns:1.1fr .9fr;gap:22px}
        .card{background:white;border-radius:18px;box-shadow:0 8px 24px rgba(0,0,0,.07);padding:24px;margin-bottom:22px}
        .card h3{margin:0 0 18px;color:#111827}
        label{display:block;font-weight:bold;color:#374151;margin-bottom:6px}
        input,select{width:100%;padding:12px;border:1px solid #cbd5e1;border-radius:10px}
        .form-grid{display:grid;grid-template-columns:1fr 1fr;gap:16px}
        .full{grid-column:1/-1}
        button{background:#2563eb;color:#fff;border:none;padding:13px 18px;border-radius:10px;font-weight:bold;cursor:pointer}
        .info-box{background:#eff6ff;border-left:4px solid #2563eb;padding:14px;border-radius:10px;color:#1f2937;line-height:1.7}
        table{width:100%;border-collapse:collapse}
        th,td{border:1px solid #d1d5db;padding:11px;text-align:center}
        th{background:#f3f4f6}
        .badge-active{background:#dcfce7;color:#166534;padding:6px 10px;border-radius:999px;font-size:13px}
        .badge-completed{background:#e0e7ff;color:#3730a3;padding:6px 10px;border-radius:999px;font-size:13px}
        .unbook-btn{text-decoration:none;background:#f59e0b;color:white;padding:8px 12px;border-radius:8px;display:inline-block}
        .small-note{margin-top:10px;color:#6b7280;font-size:14px}
        @media(max-width:900px){.grid{grid-template-columns:1fr}.form-grid{grid-template-columns:1fr}}
    </style>
    <script>
        function updateSlotsAndFee(){
            const vehicleType = document.getElementById("vehicleType").value;
            const url = "userDashboard.jsp" + (vehicleType ? "?vehicleType=" + encodeURIComponent(vehicleType) : "");
            window.location = url;
        }
        function calculateFee(){
            const vehicleType = document.getElementById("vehicleType").value;
            const hours = parseInt(document.getElementById("hours").value || "0", 10);
            let rate = 0;
            if(vehicleType === "Bike" || vehicleType === "Scooter") rate = 20;
            else if(vehicleType === "Car") rate = 50;
            else if(vehicleType === "Auto") rate = 40;
            else if(vehicleType === "Truck") rate = 80;
            const fee = rate * hours;
            document.getElementById("feePreview").innerHTML = fee > 0 ? ("Estimated Fee: &#8377;" + fee) : "Estimated Fee: &#8377;0";
        }
    </script>
</head>
<body>
<div class="container">
    <div class="topbar">
        <h2>Welcome, <%= session.getAttribute("userName") %></h2>
        <a class="logout-btn" href="logout.jsp">Logout</a>
    </div>

    <div class="grid">
        <div>
            <div class="card">
                <h3>Book Parking Slot</h3>
                <form action="bookSlot.jsp" method="post" class="form-grid">
                    <div>
                        <label>Vehicle Type</label>
                        <select name="vehicleType" id="vehicleType" onchange="updateSlotsAndFee()" required>
                            <option value="">Select Vehicle Type</option>
                            <option value="Bike" <%= "Bike".equals(selectedVehicleType) ? "selected" : "" %>>Bike</option>
                            <option value="Scooter" <%= "Scooter".equals(selectedVehicleType) ? "selected" : "" %>>Scooter</option>
                            <option value="Car" <%= "Car".equals(selectedVehicleType) ? "selected" : "" %>>Car</option>
                            <option value="Auto" <%= "Auto".equals(selectedVehicleType) ? "selected" : "" %>>Auto</option>
                            <option value="Truck" <%= "Truck".equals(selectedVehicleType) ? "selected" : "" %>>Truck</option>
                        </select>
                    </div>

                    <div>
                        <label>Suitable Available Slot</label>
                        <select name="slotId" required>
                            <option value="">Select Slot</option>
                            <%
                                if(selectedVehicleType != null && !selectedVehicleType.trim().equals("") && con != null) {
                                    PreparedStatement psSlots = con.prepareStatement(
                                        "SELECT * FROM parking_slots WHERE vehicle_type=? AND status='Available' ORDER BY slot_number"
                                    );
                                    psSlots.setString(1, selectedVehicleType);
                                    ResultSet rsSlots = psSlots.executeQuery();
                                    while(rsSlots.next()) {
                            %>
                            <option value="<%= rsSlots.getInt("id") %>"><%= rsSlots.getString("slot_number") %> - <%= rsSlots.getString("vehicle_type") %></option>
                            <%
                                    }
                                    rsSlots.close();
                                    psSlots.close();
                                }
                            %>
                        </select>
                    </div>

                    <div>
                        <label>Vehicle Number</label>
                        <input type="text" name="vehicleNumber" placeholder="Example: TS09AB1234" required>
                    </div>

                    <div>
                        <label>Parking Hours</label>
                        <input type="number" name="hours" id="hours" min="1" oninput="calculateFee()" required>
                    </div>

                    <div class="full">
                        <div class="info-box">
                            <strong>Fee Rules</strong><br>
                            Bike = &#8377;20/hour, Scooter = &#8377;20/hour, Car = &#8377;50/hour, Auto = &#8377;40/hour, Truck = &#8377;80/hour
                            <div id="feePreview" style="margin-top:8px;font-weight:bold;">Estimated Fee: &#8377;0</div>
                        </div>
                    </div>

                    <div class="full">
                        <button type="submit">Confirm Booking</button>
                    </div>
                </form>
                <div class="small-note">Select vehicle type first to see only suitable available slots.</div>
            </div>

            <div class="card">
                <h3>My Active Bookings</h3>
                <table>
                    <tr>
                        <th>ID</th>
                        <th>Slot</th>
                        <th>Vehicle</th>
                        <th>Number</th>
                        <th>Hours</th>
                        <th>Fee</th>
                        <th>Time</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                    <%
                        if(con != null) {
                            PreparedStatement ps1 = con.prepareStatement(
                                "SELECT b.id, p.slot_number, b.vehicle_type, b.vehicle_number, b.hours, b.fee, b.booking_time, b.status, p.id AS slot_id " +
                                "FROM bookings b JOIN parking_slots p ON b.slot_id = p.id " +
                                "WHERE b.user_id=? AND b.status='Active' ORDER BY b.id DESC"
                            );
                            ps1.setInt(1, userId);
                            ResultSet rs1 = ps1.executeQuery();
                            while(rs1.next()) {
                    %>
                    <tr>
                        <td><%= rs1.getInt("id") %></td>
                        <td><%= rs1.getString("slot_number") %></td>
                        <td><%= rs1.getString("vehicle_type") %></td>
                        <td><%= rs1.getString("vehicle_number") %></td>
                        <td><%= rs1.getInt("hours") %></td>
                        <td>&#8377;<%= rs1.getDouble("fee") %></td>
                        <td><%= rs1.getString("booking_time") %></td>
                        <td><span class="badge-active"><%= rs1.getString("status") %></span></td>
                        <td><a class="unbook-btn" onclick="return confirm('Are you sure you want to unbook this slot?')" href="cancelBooking.jsp?bookingId=<%= rs1.getInt("id") %>&slotId=<%= rs1.getInt("slot_id") %>">Unbook</a></td>
                    </tr>
                    <%
                            }
                            rs1.close();
                            ps1.close();
                        }
                    %>
                </table>
            </div>
        </div>

        <div>
            <div class="card">
                <h3>My Completed Bookings</h3>
                <table>
                    <tr>
                        <th>ID</th>
                        <th>Slot</th>
                        <th>Vehicle</th>
                        <th>Number</th>
                        <th>Hours</th>
                        <th>Fee</th>
                        <th>Status</th>
                    </tr>
                    <%
                        if(con != null) {
                            PreparedStatement ps2 = con.prepareStatement(
                                "SELECT b.id, p.slot_number, b.vehicle_type, b.vehicle_number, b.hours, b.fee, b.status " +
                                "FROM bookings b JOIN parking_slots p ON b.slot_id = p.id " +
                                "WHERE b.user_id=? AND b.status='Completed' ORDER BY b.id DESC"
                            );
                            ps2.setInt(1, userId);
                            ResultSet rs2 = ps2.executeQuery();
                            while(rs2.next()) {
                    %>
                    <tr>
                        <td><%= rs2.getInt("id") %></td>
                        <td><%= rs2.getString("slot_number") %></td>
                        <td><%= rs2.getString("vehicle_type") %></td>
                        <td><%= rs2.getString("vehicle_number") %></td>
                        <td><%= rs2.getInt("hours") %></td>
                        <td>&#8377;<%= rs2.getDouble("fee") %></td>
                        <td><span class="badge-completed"><%= rs2.getString("status") %></span></td>
                    </tr>
                    <%
                            }
                            rs2.close();
                            ps2.close();
                            con.close();
                        }
                    %>
                </table>
            </div>
        </div>
    </div>
</div>
</body>
</html>