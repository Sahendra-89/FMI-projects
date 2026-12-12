<%-- 
    Document   : header
    Created on : 16 Sep, 2023, 10:07:41 AM
    Author     : Abhijeet Rawat
--%>
<%
    String adminUri = request.getRequestURI();
%>
<!-- Admin Top Banner -->
<div class="row adm-banner align-items-center">
    <div class="col-12 col-md-8 d-flex align-items-center gap-3">
        <img src="../images/logo.png" alt="FMI Logo" class="adm-banner-logo"/>
        <div>
            <h1 class="adm-banner-title">Farmer Merchant Integration</h1>
            <p class="adm-banner-sub">Cold Storage &amp; Merchant Operations Console</p>
        </div>
    </div>
    <div class="col-12 col-md-4 d-flex justify-content-md-end align-items-center gap-2 mt-2 mt-md-0">
        <a href="../index.jsp" class="btn btn-sm btn-outline-light">
            <i class="fa-solid fa-globe me-1"></i> Public Site
        </a>
        <span class="badge bg-success-subtle text-success-emphasis px-3 py-2 rounded-pill">
            <i class="fa-solid fa-user-shield me-1"></i> Admin
        </span>
    </div>
</div>

<!-- Sticky Admin Navbar -->
<div class="row sticky-top">
    <nav class="navbar navbar-expand-lg navbar-light adm-navbar" id="Navbar">
        <div class="container-fluid">
            <a class="navbar-brand fw-bold d-lg-none text-dark" href="adminhome.jsp">
                <i class="fa-solid fa-gauge-high text-success me-1"></i> Admin Menu
            </a>
            <button class="navbar-toggler border-0 shadow-none" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarSupportedContent">
                <ul class="navbar-nav me-auto mb-2 mb-lg-0 gap-1">
                    <li class="nav-item">
                        <a class="nav-link <%= adminUri.endsWith("adminhome.jsp") ? "active" : "" %>" href="adminhome.jsp">
                            <i class="fa-solid fa-gauge-high"></i> Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link <%= adminUri.endsWith("news.jsp") ? "active" : "" %>" href="news.jsp">
                            <i class="fa-solid fa-newspaper"></i> News &amp; Events
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link <%= adminUri.endsWith("enquiry.jsp") ? "active" : "" %>" href="enquiry.jsp">
                            <i class="fa-solid fa-envelope-open-text"></i> Enquiries
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link <%= adminUri.endsWith("booking.jsp") || adminUri.endsWith("book.jsp") ? "active" : "" %>" href="booking.jsp">
                            <i class="fa-solid fa-boxes-packing"></i> Booking
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link <%= adminUri.endsWith("closing.jsp") || adminUri.endsWith("payment.jsp") ? "active" : "" %>" href="closing.jsp">
                            <i class="fa-solid fa-file-invoice-dollar"></i> Closing
                        </a>
                    </li>
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle <%= adminUri.endsWith("changepassword.jsp") ? "active" : "" %>" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                            <i class="fa-solid fa-sliders"></i> Admin Controls
                        </a>
                        <ul class="dropdown-menu" aria-labelledby="navbarDropdown">
                            <li>
                                <a class="dropdown-item fw-semibold" href="changepassword.jsp">
                                    <i class="fa-solid fa-key me-2 text-primary"></i> Change Password
                                </a>
                            </li>
                            <li><hr class="dropdown-divider"></li>
                            <li>
                                <a class="dropdown-item fw-semibold text-danger" href="logout.jsp">
                                    <i class="fa-solid fa-right-from-bracket me-2"></i> Logout
                                </a>
                            </li>
                        </ul>
                    </li>
                </ul>
                <div class="d-flex align-items-center gap-2 mt-2 mt-lg-0">
                    <a href="logout.jsp" class="btn btn-sm btn-outline-danger">
                        <i class="fa-solid fa-power-off me-1"></i> Logout
                    </a>
                </div>
            </div>
        </div>
    </nav>
</div>
