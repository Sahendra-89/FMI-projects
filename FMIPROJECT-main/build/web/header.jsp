<%@page import="java.sql.ResultSet"%>
<%@page import="dbpack.DbManager"%>
<%
    String uri = request.getRequestURI();
%>

<div class="row fw-semibold" id="navbar2">
    <nav class="navbar navbar-expand-lg navbar-light bg-transparent">
        <div class="container-fluid">
            <a class="navbar-brand d-flex align-items-center gap-2 fw-bold text-dark" href="index.jsp">
                <img src="images/logo.png" alt="FMI Logo" width="40" height="40" class="rounded"/>
                <span class="d-none d-sm-inline">FMI Portal</span>
            </a>
            <button class="navbar-toggler border-0 shadow-none" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarSupportedContent">
                <ul class="navbar-nav me-auto mb-2 mb-lg-0 gap-1">
                    <li class="nav-item">
                        <a class="nav-link fw-bold <%= uri.endsWith("index.jsp") || uri.endsWith("/fmiproject/") ? "active" : "" %>" href="index.jsp">Home</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link fw-bold <%= uri.endsWith("about.jsp") ? "active" : "" %>" href="about.jsp">About Us</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link fw-bold <%= uri.endsWith("registration.jsp") ? "active" : "" %>" href="registration.jsp">Registration</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link fw-bold <%= uri.endsWith("login.jsp") ? "active" : "" %>" href="login.jsp">Admin Login</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link fw-bold <%= uri.endsWith("contactus.jsp") ? "active" : "" %>" href="contactus.jsp">Contact Us</a>
                    </li>
                </ul>
                <form class="d-flex mt-2 mt-lg-0" action="about.jsp" method="get">
                    <input class="form-control me-2" type="search" placeholder="Search..." aria-label="Search">
                    <button class="btn btn-success text-light" type="submit">Search</button>
                </form>
            </div>
        </div>
    </nav>
</div>
