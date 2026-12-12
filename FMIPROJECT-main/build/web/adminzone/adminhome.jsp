<%-- 
    Document   : adminhome
    Created on : 15 Sep, 2023, 10:27:07 AM
    Author     : Abhijeet Rawat
--%>

<%@page import="java.sql.ResultSet"%>
<%@page import="dbpack.DbManager"%>
<%
    if(session.getAttribute("adminid")==null){
        response.sendRedirect("../login.jsp");
    }
    else{
        DbManager dm = new DbManager();
        int farmerCount = 0;
        int bookingCount = 0;
        int enquiryCount = 0;
        int newsCount = 0;
        long totalPackets = 0;
        long totalRevenue = 0;
        long totalAdvance = 0;
        long totalPending = 0;

        try {
            ResultSet r1 = dm.select("SELECT COUNT(*) FROM farmerinfo");
            if (r1 != null && r1.next()) farmerCount = r1.getInt(1);

            ResultSet r2 = dm.select("SELECT COUNT(*), COALESCE(SUM(noofpacket),0), COALESCE(SUM(totalamt),0), COALESCE(SUM(advanceamt),0), COALESCE(SUM(restamt),0) FROM booking");
            if (r2 != null && r2.next()) {
                bookingCount = r2.getInt(1);
                totalPackets = r2.getLong(2);
                totalRevenue = r2.getLong(3);
                totalAdvance = r2.getLong(4);
                totalPending = r2.getLong(5);
            }

            ResultSet r3 = dm.select("SELECT COUNT(*) FROM enquiry");
            if (r3 != null && r3.next()) enquiryCount = r3.getInt(1);

            ResultSet r4 = dm.select("SELECT COUNT(*) FROM news");
            if (r4 != null && r4.next()) newsCount = r4.getInt(1);
        } catch (Exception e) {
            e.printStackTrace();
        }
%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="../css/bootstrap.css" rel="stylesheet"/>
        <link href="../css/fontawesome.css" rel="stylesheet" type="text/css"/>
        <link href="../css/adminstyle.css" rel="stylesheet" type="text/css"/>
        <link rel="icon" type="image/x-icon" href="../images/favicon1.ico"/>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" integrity="sha512-iecdLmaskl7CVkqkXNQ/ZH/XLlvWZOJyj7Yy7tcenmpD1ypASozpmT/E0iPtmFIB46ZmdtAc9eNBvH0H/ZpiBw==" crossorigin="anonymous" referrerpolicy="no-referrer" />
        <script src="../js/bootstrap.bundle.js"></script>
        <title>Admin Dashboard | Farmer Merchant Integration</title>
    </head>
    <body>
        <div class="container-fluid d-flex flex-column min-vh-100">
            <jsp:include page="header.jsp"/>

            <!-- Main Dashboard Content -->
            <div class="row adm-main flex-grow-1">
                <div class="col-12">
                    <!-- Welcome Header -->
                    <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center mb-4 gap-2">
                        <div>
                            <h2 class="fw-bold mb-1 text-dark">Dashboard Overview</h2>
                            <p class="text-muted mb-0">Welcome back, <strong><%= session.getAttribute("adminid") %></strong>. Here is a live summary of your cold storage operations.</p>
                        </div>
                        <div class="d-flex gap-2 flex-wrap">
                            <a href="booking.jsp" class="btn btn-success">
                                <i class="fa-solid fa-plus me-1"></i> New Booking
                            </a>
                            <a href="news.jsp" class="btn btn-outline-primary">
                                <i class="fa-solid fa-bullhorn me-1"></i> Post News
                            </a>
                        </div>
                    </div>

                    <!-- KPI Stat Cards -->
                    <div class="row g-3 mb-4">
                        <div class="col-12 col-sm-6 col-xl-3">
                            <a href="booking.jsp" class="adm-kpi-card">
                                <div>
                                    <div class="adm-kpi-label">Registered Farmers</div>
                                    <div class="adm-kpi-value"><%= farmerCount %></div>
                                    <span class="small text-success fw-semibold">Manage farmers &rarr;</span>
                                </div>
                                <div class="adm-kpi-icon" style="background: linear-gradient(135deg, #10b981, #059669);">
                                    <i class="fa-solid fa-users"></i>
                                </div>
                            </a>
                        </div>

                        <div class="col-12 col-sm-6 col-xl-3">
                            <a href="closing.jsp" class="adm-kpi-card">
                                <div>
                                    <div class="adm-kpi-label">Active Bookings</div>
                                    <div class="adm-kpi-value"><%= bookingCount %></div>
                                    <span class="small text-primary fw-semibold"><%= totalPackets %> packets stored</span>
                                </div>
                                <div class="adm-kpi-icon" style="background: linear-gradient(135deg, #3b82f6, #1d4ed8);">
                                    <i class="fa-solid fa-boxes-stacked"></i>
                                </div>
                            </a>
                        </div>

                        <div class="col-12 col-sm-6 col-xl-3">
                            <a href="enquiry.jsp" class="adm-kpi-card">
                                <div>
                                    <div class="adm-kpi-label">Enquiries</div>
                                    <div class="adm-kpi-value"><%= enquiryCount %></div>
                                    <span class="small text-warning fw-semibold">View messages &rarr;</span>
                                </div>
                                <div class="adm-kpi-icon" style="background: linear-gradient(135deg, #f59e0b, #d97706);">
                                    <i class="fa-solid fa-envelope-open-text"></i>
                                </div>
                            </a>
                        </div>

                        <div class="col-12 col-sm-6 col-xl-3">
                            <a href="news.jsp" class="adm-kpi-card">
                                <div>
                                    <div class="adm-kpi-label">News &amp; Events</div>
                                    <div class="adm-kpi-value"><%= newsCount %></div>
                                    <span class="small text-info fw-semibold">Manage updates &rarr;</span>
                                </div>
                                <div class="adm-kpi-icon" style="background: linear-gradient(135deg, #8b5cf6, #6d28d9);">
                                    <i class="fa-solid fa-newspaper"></i>
                                </div>
                            </a>
                        </div>
                    </div>

                    <!-- Financial Summary + Quick Actions -->
                    <div class="row g-3 mb-4">
                        <div class="col-12 col-lg-8">
                            <div class="adm-card h-100">
                                <div class="d-flex justify-content-between align-items-center mb-3">
                                    <h5 class="fw-bold mb-0"><i class="fa-solid fa-indian-rupee-sign text-success me-2"></i>Financial &amp; Storage Summary</h5>
                                    <a href="closing.jsp" class="btn btn-sm btn-outline-secondary">Open Closing</a>
                                </div>
                                <div class="row g-3 text-center">
                                    <div class="col-12 col-md-4">
                                        <div class="p-3 rounded-3 bg-light border">
                                            <div class="small text-muted fw-semibold text-uppercase">Total Billing</div>
                                            <div class="fs-4 fw-bold text-dark mt-1">&#8377; <%= totalRevenue %></div>
                                        </div>
                                    </div>
                                    <div class="col-12 col-md-4">
                                        <div class="p-3 rounded-3 bg-success-subtle border border-success-subtle">
                                            <div class="small text-success-emphasis fw-semibold text-uppercase">Advance Received</div>
                                            <div class="fs-4 fw-bold text-success mt-1">&#8377; <%= totalAdvance %></div>
                                        </div>
                                    </div>
                                    <div class="col-12 col-md-4">
                                        <div class="p-3 rounded-3 bg-danger-subtle border border-danger-subtle">
                                            <div class="small text-danger-emphasis fw-semibold text-uppercase">Pending Balance</div>
                                            <div class="fs-4 fw-bold text-danger mt-1">&#8377; <%= totalPending %></div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="col-12 col-lg-4">
                            <div class="adm-card h-100">
                                <h5 class="fw-bold mb-3"><i class="fa-solid fa-bolt text-warning me-2"></i>Quick Actions</h5>
                                <div class="d-flex flex-column gap-2">
                                    <a href="booking.jsp" class="adm-action-btn">
                                        <i class="fa-solid fa-box-open text-primary"></i>
                                        <span>Book Cold Storage</span>
                                    </a>
                                    <a href="closing.jsp" class="adm-action-btn">
                                        <i class="fa-solid fa-receipt text-success"></i>
                                        <span>Settle Payments &amp; Closing</span>
                                    </a>
                                    <a href="enquiry.jsp" class="adm-action-btn">
                                        <i class="fa-solid fa-comments text-warning"></i>
                                        <span>Review Farmer Enquiries</span>
                                    </a>
                                    <a href="changepassword.jsp" class="adm-action-btn">
                                        <i class="fa-solid fa-shield-halved text-secondary"></i>
                                        <span>Update Admin Password</span>
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Recent Bookings & Recent Enquiries -->
                    <div class="row g-3">
                        <div class="col-12 col-lg-7">
                            <div class="adm-card">
                                <div class="d-flex justify-content-between align-items-center mb-3">
                                    <h5 class="fw-bold mb-0"><i class="fa-solid fa-clock-rotate-left text-primary me-2"></i>Recent Bookings</h5>
                                    <a href="closing.jsp" class="small fw-semibold text-decoration-none">View all &rarr;</a>
                                </div>
                                <div class="table-responsive">
                                    <table class="table table-hover align-middle mb-0">
                                        <thead>
                                            <tr>
                                                <th>Farmer</th>
                                                <th>Packets</th>
                                                <th>Total</th>
                                                <th>Pending</th>
                                                <th>Date</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <%
                                                boolean hasBookings = false;
                                                ResultSet rb = dm.select("SELECT name, noofpacket, totalamt, restamt, bookingdate FROM booking ORDER BY bookingdate DESC LIMIT 5");
                                                while (rb != null && rb.next()) {
                                                    hasBookings = true;
                                            %>
                                            <tr>
                                                <td class="fw-semibold"><%= rb.getString("name") %></td>
                                                <td><span class="badge bg-primary-subtle text-primary-emphasis"><%= rb.getString("noofpacket") %></span></td>
                                                <td>&#8377; <%= rb.getString("totalamt") %></td>
                                                <td class="text-danger fw-semibold">&#8377; <%= rb.getString("restamt") %></td>
                                                <td class="text-muted small"><%= rb.getString("bookingdate") %></td>
                                            </tr>
                                            <%
                                                }
                                                if (!hasBookings) {
                                            %>
                                            <tr>
                                                <td colspan="5" class="text-center text-muted py-4">No bookings recorded yet.</td>
                                            </tr>
                                            <% } %>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>

                        <div class="col-12 col-lg-5">
                            <div class="adm-card">
                                <div class="d-flex justify-content-between align-items-center mb-3">
                                    <h5 class="fw-bold mb-0"><i class="fa-solid fa-inbox text-warning me-2"></i>Latest Enquiries</h5>
                                    <a href="enquiry.jsp" class="small fw-semibold text-decoration-none">View all &rarr;</a>
                                </div>
                                <div class="table-responsive">
                                    <table class="table table-hover align-middle mb-0">
                                        <thead>
                                            <tr>
                                                <th>Name</th>
                                                <th>Contact</th>
                                                <th>Date</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <%
                                                boolean hasEnq = false;
                                                ResultSet re = dm.select("SELECT name, contactno, enquirydate FROM enquiry ORDER BY id DESC LIMIT 5");
                                                while (re != null && re.next()) {
                                                    hasEnq = true;
                                            %>
                                            <tr>
                                                <td class="fw-semibold"><%= re.getString("name") %></td>
                                                <td><%= re.getString("contactno") %></td>
                                                <td class="text-muted small"><%= re.getString("enquirydate") %></td>
                                            </tr>
                                            <%
                                                }
                                                if (!hasEnq) {
                                            %>
                                            <tr>
                                                <td colspan="3" class="text-center text-muted py-4">No enquiries yet.</td>
                                            </tr>
                                            <% } %>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <jsp:include page="footer.jsp"/>
        </div>
    </body>
</html>
<%
    }
%>
