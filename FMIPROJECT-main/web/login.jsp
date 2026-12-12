<%-- 
    Document   : login
    Created on : 14 Sep, 2023, 10:25:15 AM
    Author     : Abhijeet Rawat
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Admin Login | Farmer Merchant Integration</title>
        <link href="css/bootstrap.css" rel="stylesheet" type="text/css"/>
        <link href="css/fontawesome.css" rel="stylesheet" type="text/css"/>
        <link href="css/style.css" rel="stylesheet" type="text/css"/>
        <link rel="icon" type="image/x-icon" href="images/favicon1.ico"/>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" integrity="sha512-iecdLmaskl7CVkqkXNQ/ZH/XLlvWZOJyj7Yy7tcenmpD1ypASozpmT/E0iPtmFIB46ZmdtAc9eNBvH0H/ZpiBw==" crossorigin="anonymous" referrerpolicy="no-referrer" />
        <script src="js/bootstrap.bundle.js"></script>
        <style>
            .login-hero {
                background: linear-gradient(135deg, #0f172a 0%, #1e293b 55%, #065f46 100%);
                min-height: calc(100vh - 180px);
            }
            .login-card {
                border: none;
                border-radius: 20px;
                overflow: hidden;
                box-shadow: 0 20px 50px rgba(0, 0, 0, 0.35);
            }
            .login-side {
                background: linear-gradient(160deg, #064e3b 0%, #0f172a 100%);
                color: #ffffff;
            }
            .login-side img {
                max-height: 220px;
                object-fit: contain;
            }
        </style>
    </head>
    <body>
        <div class="container-fluid">
            <jsp:include page="header.jsp"/>

            <div class="row login-hero align-items-center justify-content-center py-5 px-2">
                <div class="col-12 col-md-10 col-lg-8 col-xl-7">
                    <div class="card login-card">
                        <div class="row g-0">
                            <!-- Left Visual Panel -->
                            <div class="col-12 col-md-5 login-side d-flex flex-column justify-content-center align-items-center text-center p-4">
                                <img src="images/img-login.png" alt="Admin Login" class="img-fluid mb-3"/>
                                <h4 class="fw-bold mb-2">Admin Portal</h4>
                                <p class="small text-light opacity-75 mb-0">
                                    Sign in to manage farmer registrations, cold storage bookings, payments, and enquiries.
                                </p>
                            </div>

                            <!-- Right Login Form -->
                            <div class="col-12 col-md-7 bg-white p-4 p-md-5 d-flex flex-column justify-content-center">
                                <div class="mb-4">
                                    <span class="badge bg-success-subtle text-success-emphasis px-3 py-2 rounded-pill mb-2">
                                        <i class="fa-solid fa-shield-halved me-1"></i> Secure Access
                                    </span>
                                    <h2 class="fw-bold text-dark mb-1">Admin Login</h2>
                                    <p class="text-muted small mb-0">Enter your administrator credentials to continue</p>
                                </div>

                                <form method="post" action="controller.jsp" id="loginform">
                                    <input type="hidden" name="page" value="login"/>

                                    <div class="mb-3">
                                        <label for="userid" class="form-label fw-semibold">User ID</label>
                                        <div class="input-group">
                                            <span class="input-group-text bg-light"><i class="fa-solid fa-user text-muted"></i></span>
                                            <input type="text" id="userid" name="userid" class="form-control" placeholder="Enter user ID" autocomplete="username" required/>
                                        </div>
                                    </div>

                                    <div class="mb-4">
                                        <label for="password" class="form-label fw-semibold">Password</label>
                                        <div class="input-group">
                                            <span class="input-group-text bg-light"><i class="fa-solid fa-lock text-muted"></i></span>
                                            <input type="password" id="password" name="password" class="form-control" placeholder="Enter password" autocomplete="current-password" required/>
                                            <button class="btn btn-outline-secondary" type="button" onclick="toggleLoginPassword()" aria-label="Toggle password">
                                                <i class="fa-solid fa-eye" id="togglePwdIcon"></i>
                                            </button>
                                        </div>
                                    </div>

                                    <button type="submit" class="btn btn-success w-100 py-2 fw-bold">
                                        <i class="fa-solid fa-right-to-bracket me-2"></i> Login to Dashboard
                                    </button>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <jsp:include page="footer.jsp"/>
        </div>
        <script>
            function toggleLoginPassword() {
                var pwd = document.getElementById('password');
                var icon = document.getElementById('togglePwdIcon');
                if (pwd.type === 'password') {
                    pwd.type = 'text';
                    icon.classList.replace('fa-eye', 'fa-eye-slash');
                } else {
                    pwd.type = 'password';
                    icon.classList.replace('fa-eye-slash', 'fa-eye');
                }
            }
        </script>
    </body>
</html>
