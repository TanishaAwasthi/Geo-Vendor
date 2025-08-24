<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>About us</title>
<%@include file="/common_html/all_css.html" %>
<link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/aboutus_style.css">
</head>
<body>
<%@include file="/WEB-INF/common/nav_bar.html" %>
<div class="main-body">
<div class="left-section">
<div id="carouselExampleFade" class="carousel slide carousel-fade">
  <div class="carousel-inner">
    <div class="carousel-item active">
      <img src="/GeoVendor/images/favicon.jpg" class="d-block w-100" alt="...">
    </div>
    <div class="carousel-item">
      <img src="/GeoVendor/images/353018.jpg" class="d-block w-100" alt="...">
    </div>
    <div class="carousel-item">
      <img src="/GeoVendor/images/download.jfif" class="d-block w-100" alt="...">
    </div>
  </div>
  <button class="carousel-control-prev" type="button" data-bs-target="#carouselExampleFade" data-bs-slide="prev">
    <span class="carousel-control-prev-icon" aria-hidden="true"></span>
    <span class="visually-hidden">Previous</span>
  </button>
  <button class="carousel-control-next" type="button" data-bs-target="#carouselExampleFade" data-bs-slide="next">
    <span class="carousel-control-next-icon" aria-hidden="true"></span>
    <span class="visually-hidden">Next</span>
  </button>
</div>


</div>
<div class="right-section">
<div class="card1">
  <div class="content">
    <svg
      fill="currentColor"
      viewBox="0 0 24 24"
      xmlns="http://www.w3.org/2000/svg"
    >
      <path
        d="M20 9V5H4V9H20ZM20 11H4V19H20V11ZM3 3H21C21.5523 3 22 3.44772 22 4V20C22 20.5523 21.5523 21 21 21H3C2.44772 21 2 20.5523 2 20V4C2 3.44772 2.44772 3 3 3ZM5 12H8V17H5V12ZM5 6H7V8H5V6ZM9 6H11V8H9V6Z"
      ></path>
    </svg>
    <p class="para">
      The "GeoVendor" platform is an online system designed to help users easily locate shops, hospitals, 
and other essential services based on their geographical location. Users can search for various 
businesses and services nearby, view details like contact information and reviews, and get directions 
through integrated maps. As more people rely on technology for navigation and convenience, this 
platform provides easy access to a wide range of services. 
    </p>
  </div>
</div>

</div>

</div>

<%@include file="/WEB-INF/common/footer.html" %>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
</body>
</html>