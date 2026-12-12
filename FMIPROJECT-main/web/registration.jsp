<%-- 
    Document   : registration
    Created on : 13 Sep, 2023, 11:01:10 AM
    Author     : Abhijeet Rawat
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Farmer Registration | Farmer Merchant Integration</title>
        <link href="css/bootstrap.css" rel="stylesheet" type="text/css"/>
        <link href="css/fontawesome.css" rel="stylesheet" type="text/css"/>
        <link href="css/style.css" rel="stylesheet" type="text/css"/>
        <link rel="icon" type="image/x-icon" href="images/favicon1.ico"/>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" integrity="sha512-iecdLmaskl7CVkqkXNQ/ZH/XLlvWZOJyj7Yy7tcenmpD1ypASozpmT/E0iPtmFIB46ZmdtAc9eNBvH0H/ZpiBw==" crossorigin="anonymous" referrerpolicy="no-referrer" />
        <script src="js/bootstrap.bundle.js"></script>
        <style>
            .reg-section {
                background: linear-gradient(135deg, #0f172a 0%, #1e293b 60%, #065f46 100%);
            }
            .reg-card {
                border: none;
                border-radius: 18px;
                box-shadow: 0 18px 45px rgba(0, 0, 0, 0.25);
            }
            .reg-quote-panel {
                background: rgba(255, 255, 255, 0.08);
                border: 1px solid rgba(255, 255, 255, 0.14);
                border-radius: 18px;
                backdrop-filter: blur(8px);
            }
        </style>
    </head>
    <body>
        <div class="container-fluid">
            <jsp:include page="header.jsp"/>

            <!-- Registration Section (Top of Page) -->
            <div class="row reg-section py-4 px-2 px-md-4 align-items-stretch">
                <!-- Left Info Panel -->
                <div class="col-12 col-lg-4 mb-4 mb-lg-0 d-flex">
                    <div class="reg-quote-panel p-4 text-white d-flex flex-column justify-content-between w-100">
                        <div>
                            <span class="badge bg-success px-3 py-2 rounded-pill mb-3">
                                <i class="fa-solid fa-seedling me-1"></i> Farmer Onboarding
                            </span>
                            <h3 class="fw-bold mb-3">Farmer Registration</h3>
                            <p class="fs-5 fst-italic text-light opacity-90 mb-4">
                                "वो तपती धूप में गेहूं काटता है खेतों में, फिर आटा मिलता है दुकानों में।"
                            </p>
                        </div>
                        <img src="images/rs_slide/slide_c.jpg" alt="Farmer Support" class="img-fluid rounded-3 shadow-sm mb-3" style="max-height: 260px; object-fit: cover;"/>
                        <div class="small text-light opacity-75">
                            <i class="fa-solid fa-circle-check text-success me-1"></i> Instant Registration ID generation<br/>
                            <i class="fa-solid fa-circle-check text-success me-1"></i> Easy cold storage booking &amp; tracking
                        </div>
                    </div>
                </div>

                <!-- Right Registration Form -->
                <div class="col-12 col-lg-8 d-flex">
                    <div class="card reg-card bg-white p-4 p-md-5 w-100">
                        <div class="d-flex justify-content-between align-items-center mb-4 border-bottom pb-3">
                            <div>
                                <h2 class="fw-bold text-dark mb-1">Registration Form</h2>
                                <p class="text-muted small mb-0">Fill in the farmer details below to register</p>
                            </div>
                            <i class="fa-solid fa-id-card fs-2 text-success d-none d-sm-block"></i>
                        </div>

                        <form method="post" action="controller.jsp">
                            <input type="hidden" name="page" value="register" />
                            <div class="row g-3">
                                <div class="col-12 col-md-6">
                                    <label class="form-label fw-semibold">Full Name</label>
                                    <input type="text" name="name" class="form-control" placeholder="Enter Name" required/>
                                </div>
                                <div class="col-12 col-md-6">
                                    <label class="form-label fw-semibold">Father Name</label>
                                    <input type="text" name="fname" class="form-control" placeholder="Enter Father Name" required/>
                                </div>
                                <div class="col-12 col-md-6">
                                    <label class="form-label fw-semibold">Mother Name</label>
                                    <input type="text" name="mname" class="form-control" placeholder="Enter Mother Name" required/>
                                </div>
                                <div class="col-12 col-md-6">
                                    <label class="form-label fw-semibold d-block">Gender</label>
                                    <div class="d-flex gap-4 pt-2">
                                        <div class="form-check">
                                            <input type="radio" id="genderMale" name="gender" value="Male" class="form-check-input" required/>
                                            <label class="form-check-label" for="genderMale">Male</label>
                                        </div>
                                        <div class="form-check">
                                            <input type="radio" id="genderFemale" name="gender" value="Female" class="form-check-input"/>
                                            <label class="form-check-label" for="genderFemale">Female</label>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-12 col-md-6">
                                    <label class="form-label fw-semibold">Village</label>
                                    <input type="text" name="village" class="form-control" placeholder="Enter Village" required/>
                                </div>
                                <div class="col-12 col-md-6">
                                    <label class="form-label fw-semibold">Post</label>
                                    <input type="text" name="post" class="form-control" placeholder="Enter Post" required/>
                                </div>
                                <div class="col-12 col-md-6">
                                    <label class="form-label fw-semibold">District</label>
                                    <input type="text" name="district" class="form-control" placeholder="Enter District" required/>
                                </div>
                                <div class="col-12 col-md-6">
                                    <label class="form-label fw-semibold">State</label>
                                    <input type="text" name="state" class="form-control" placeholder="Enter State" required/>
                                </div>
                                <div class="col-12 col-md-6">
                                    <label class="form-label fw-semibold">Pin Code</label>
                                    <input type="number" name="pincode" class="form-control" placeholder="Enter Pin Code" required/>
                                </div>
                                <div class="col-12 col-md-6">
                                    <label class="form-label fw-semibold">Contact No</label>
                                    <input type="number" name="contactno" class="form-control" placeholder="Enter 10-digit Mobile No" required/>
                                </div>
                                <div class="col-12 col-md-6">
                                    <label class="form-label fw-semibold">Aadhaar No</label>
                                    <input type="number" name="aadharno" class="form-control" placeholder="Enter Aadhaar No" required/>
                                </div>
                                <div class="col-12 col-md-6">
                                    <label class="form-label fw-semibold">PAN No</label>
                                    <input type="text" name="panno" class="form-control" placeholder="Enter PAN No"/>
                                </div>
                                <div class="col-12 mt-4">
                                    <button type="submit" class="btn btn-success w-100 py-2 fw-bold">
                                        <i class="fa-solid fa-paper-plane me-2"></i> Submit Registration
                                    </button>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>

            <jsp:include page="footer.jsp"/>
        </div>
    </body>
</html>
