<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Geo Vendor</title>
<%@include file="/common_html/all_css.html"%>
</head>
<style>

video#bgVideo {
    position: fixed;
    right: 0;
    bottom: 0;
    min-width: 100%; 
    min-height: 100%;
    z-index: -1;
    object-fit: cover;
}

h1{

color:#e4ab60;
text-align: center;
margin-top: 300px;
font-size: 40px; 
font-family: 'Segoe UI', sans-serif; 
background: transparent;
    border: #e4ba60 solid 1px;
    border-radius: 20px;
   box-shadow: 0 0 19px #e4ba60;               

}

</style>
<body>
<%@include file="/admin/admin_header.html" %>
<h1>Welcome Admin.</h1>
<video autoplay muted loop id="bgVideo">
    <source src="/GeoVendor/videos/bg_video.mp4" type="video/mp4">
</video>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz"crossorigin="anonymous"></script>
</body>
</html>