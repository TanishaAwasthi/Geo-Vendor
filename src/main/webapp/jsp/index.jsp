<%@page import="geovendor.beans.Feedback" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="geovendor.dao.*,geovendor.beans.*,java.util.*" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>GeoVendor</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/aboutus_style.css">
  <style>
    body {
      margin: 0;
      font-family: Arial, sans-serif;
      background-color: #000;
      color: #fff;
    }
    .navbar {
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 20px;
      position: fixed;
      width: 100%;
      top: 0;
      left: 0;
      background: rgba(0, 0, 0, 0.13);
      backdrop-filter: blur(10px);
      z-index: 1000;
    }
    .logo {
      font-size: 24px;
      font-weight: bold;
    }
    .nav-links {
      list-style: none;
      display: flex;
      gap: 20px;
    }
    .nav-links li {
      display: inline;
    }
    .nav-links a {
      text-decoration: none;
      color: #fff;
      font-size: 16px;
      transition: color 0.3s;
    }
    .nav-links a:hover {
      color: #00c4ff;
    }
    .cta {
      background: #00c4ff;
      border: none;
      padding: 10px 20px;
      color: #000;
      font-size: 16px;
      cursor: pointer;
      border-radius: 5px;
    }
    .landing {
      display: flex;
      flex-direction: column;
      justify-content: center;
      align-items: center;
      height: 100vh;
      width:100%;
      text-align: center;
      background: url("/GeoVendor/images/Good Night Greeting Youtube Thumbnail (2).png") no-repeat center;
      background-size:cover;
      padding-top: 80px;
    }
    .landing-content h1 {
      font-size: 48px;
      margin-bottom: 20px;
       background: transparent;
    border: #e4ba60 solid 1px;
    border-radius: 20px;
   box-shadow: 0 0 19px #e4ba60  ;
    }
    .landing-content p {
      font-size: 20px;
      margin-bottom: 20px;
    }
    .div-item {
  width: 300px;
  height: auto;
  background-color: transparent !important;
  margin-left: 2%;
  border-radius: 20px;
  border:#e4ab60 solid 2px;
  padding: 15px;
   color: #e4ab60;
  box-shadow: 0 0 10px white; 
}
   
    .about-section {
      display: flex;
      margin: 60px 5% 0 5%;
      padding-top: 80px;
    }
 .card-body {
 background: transparent;
    border: #e4ba60 solid 1px;
    border-radius: 20px;
   box-shadow: 0 0 19px #e4ba60  ;
  
}
.card-body p {
  color: white;
}
#bg-video {
  position: fixed;
  top: 0;
  left: 0;
  min-width: 100%;
  min-height: 100%;
  object-fit: cover;
  z-index: -2;
}

.overlay {
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(0, 0, 0, 0.6); /* dark overlay for contrast */
  z-index: -1;
}

.main-content {
  position: relative;
  z-index: 1;
}

 
  </style>
</head>
<body>
<video autoplay muted loop id="bg-video">
  <source src="<%= request.getContextPath() %>/videos/bg_video.mp4" type="video/mp4">
</video>
<div class="overlay"></div>
<div class="main-content">

  <header>
    <nav class="navbar">
      <div class="logo">Geo Vendor</div>
      <ul class="nav-links">
        <li><a href="/GeoVendor/jsp/index.jsp">Home</a></li>
        <li><a href="#about">About us</a></li>
        <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">
            Registration
          </a>
          <ul class="dropdown-menu" style="background-color:black">
            <li><a class="dropdown-item" href="/GeoVendor/user/user_registration.jsp">User</a></li>
            <li><a class="dropdown-item" href="/GeoVendor/jsp/registration.jsp">Vendor</a></li>
          </ul>
        </li>
        <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">
            Login
          </a>
          <ul class="dropdown-menu" style="background-color:black">
            <li><a class="dropdown-item" href="/GeoVendor/user/userlogin.jsp">User</a></li>
            <li><a class="dropdown-item" href="/GeoVendor/jsp/vendorlogin.jsp">Vendor</a></li>
          </ul>
        </li>
      </ul>
      <button class="cta">
      <a href="/GeoVendor/jsp/contact_us.jsp">Contact Us</a> </button>
    </nav>
  </header>

  <section id="home" class="landing">
    <div class="landing-content">
      <h1>Everything You Need Just Near to You!</h1>
      <p>Geo Vendor.</p>
    </div>
  </section>
<div class="container my-5">
  <div class="row g-4 justify-content-center">

  <!-- <div class="d-flex flex-wrap justify-content-center mx-5 mt-3" style="gap:30px;"> -->
    <% GuestDao dao = new GuestDao();
       ArrayList<User> userList = dao.allFeedback();
       for (User u : userList) {
         String picName = u.getUserImage();
         String picPath = request.getContextPath() + "/" + picName;
         Feedback f = u.getFb();
         String rating = f.getRating();
    %>
     <div class="col-md-4 d-flex justify-content-center">
     <div class="div-item text-center" >
      <img alt="" src="<%=picPath%>"style="width:60px; height:60px; border-radius:50%; object-fit:cover; margin-bottom:10px;">
    <p><strong>Rating:</strong> <%= rating %></p>
    <p><strong>Remarks:</strong> <%= f.getRemark() %></p>
    <p><strong>Posted By:</strong> <%= f.getName() %></p>
      <%-- <p>Rating: <%= rating %></p>
      <p>Remarks: <%= u.getFb().getRemark() %></p>
      <p>Posted By: <%= u.getFb().getName() %></p> --%>
    </div>
    <% } %>
  </div>

  <section id="about" class="about-section">
  <div class="container my-5">
    <h2 class="text-center mb-4">About Us</h2>
    <div class="text-center">
      <button class="btn btn-info mb-3" type="button" data-bs-toggle="collapse" data-bs-target="#aboutContent" aria-expanded="false" aria-controls="aboutContent">
        Learn More
      </button>
    </div>
    <div class="collapse" id="aboutContent">
      <div class="card card-body text-dark">
      
        <p>
          <strong>GeoVendor</strong> is a smart, user-centric platform that bridges the gap between customers and nearby service providers.
          It uses real-time geolocation to guide users to shops, hospitals, restaurants, and more—right from their current position.
        </p>
        <p>
          This platform empowers users to explore trusted services in unfamiliar locations and gives vendors the opportunity to be
          discovered by potential local customers. Each listing includes contact information, customer reviews, business hours,
          and live navigation using embedded maps.
        </p>
        <p>
          Whether you’re looking for urgent medical help, your next meal, or a tailor down the block, GeoVendor is designed to make
          the search easier, faster, and more reliable. With secure registration, two distinct panels (user/vendor), and continuous feedback integration,
          GeoVendor aims to become the go-to platform for hyperlocal discovery.
        </p>
        
      </div>
    </div>
  </div>
</section>
<section id="team" class="team-section my-5">

  <div class="container">

    <h2 class="text-center mb-4">Our Members</h2>

    <div class="text-center">

      <button class="btn btn-info mb-3" type="button" data-bs-toggle="collapse" data-bs-target="#teamContent" aria-expanded="false" aria-controls="teamContent">

        Show Team

      </button>

    </div>

    <div class="collapse" id="teamContent">

      <div class="row justify-content-center">

        

        <!-- Member 1: Tanisha -->

        <div class="col-md-4 d-flex justify-content-center mb-4">

          <div class="card text-center bg-dark text-light border-warning" style="width: 18rem; box-shadow: 0 0 15px #e4ba60;">

            <img src="<%= request.getContextPath() %>/images/tanisha.jpg" class="card-img-top rounded-circle mx-auto mt-3" alt="Tanisha" style="width: 120px; height: 120px; object-fit: cover; border: 3px solid #e4ba60;">

            <div class="card-body">

              <h5 class="card-title">Tanisha</h5>

              <p class="card-text">Team member</p>

            </div>

          </div>

        </div>

        

        <!-- Member 2: Arihant -->

        <div class="col-md-4 d-flex justify-content-center mb-4">

          <div class="card text-center bg-dark text-light border-warning" style="width: 18rem; box-shadow: 0 0 15px #e4ba60;">

            <img src="<%= request.getContextPath() %>/images/Rename.jpg" class="card-img-top rounded-circle mx-auto mt-3" alt="Arihant" style="width: 120px; height: 120px; object-fit: cover; border: 3px solid #e4ba60;">

            <div class="card-body">

              <h5 class="card-title">Arihant</h5>

              <p class="card-text">Team member</p>

            </div>

          </div>

        </div>

        

      </div>

    </div>

  </div>

</section>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous"></script>

</div>
</body>
</html>