<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%


response.setHeader("Cache-Control","no-cache,no-store,must-revalidate");//HTTP 1.1
response.setHeader("Pragma","no-cache"); //HTTP 1.0
response.setDateHeader ("Expires", 0); //prevents caching at theproxyserver
%>
   <%@page import="geovendor.dao.*,geovendor.beans.*,geovendor.utilities.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Vendor Home</title>
<%@include file="/common_html/all_css.html"%>

<style>
body, html {
    margin: 0;
    padding: 0;
    height: 100%;
    font-family: 'Segoe UI', sans-serif;
    overflow: hidden;
}

/* Background video styling */
video#bgVideo {
    position: fixed;
    right: 0;
    bottom: 0;
    min-width: 100%; 
    min-height: 100%;
    z-index: -1;
    object-fit: cover;
}

/* Transparent card */
.card {
    background: rgba(255, 255, 255, 0.1);
    border: #e4ba60 solid 2px;
    backdrop-filter: blur(12px);
    box-shadow: 0 8px 32px 0 rgba(31, 38, 135, 0.37);
    border-radius: 20px;
    padding: 20px;
    transition: all 0.3s ease-in-out;
}

.card:hover {
    transform: scale(1.03);
    box-shadow: 0 10px 40px #e4ba60 ;
}

.profile-image {
    border-radius: 50%;
    width: 120px;
    height: 120px;
    margin: auto;
    object-fit: cover;
    border:  #e4ba60 solid 3px;
}

.card-text {
    color:  #e4ba60;
    font-size: 16px;
    font-family: cursive;
}
.card-title {
    color:  #e4ba60;
    font-weight: bold;
}
</style>


</head>
<body>
<video autoplay muted loop id="bgVideo">
    <source src="/GeoVendor/videos/bg_video.mp4" type="video/mp4">
</video>
<h2 style="color:white; text-align:center; margin-top:20px;">${requestScope.message}</h2>

<!-- include side nav bar -->
<!-- this code for invalide cradential start here -->
<% 
String email=(String)session.getAttribute("sessionEmail");

if(email==null ||session.isNew()){
	request.setAttribute("message",CustomMessage.Authorised_Error);
	RequestDispatcher rd=request.getRequestDispatcher("/jsp/vendorlogin.jsp");
	rd.forward(request, response);
	
	
}
/*  this code for invalide cradential end here */
else{
VenderDao dao=new VenderDao();

Vendor v= dao.vendorProfile(email);
String uploadPath=request.getContextPath();
//System.out.println("path is" +uploadPath); for path of your project
String imagePath=uploadPath+"/"+v.getProfile_pic();//databasepath+uploadpath 
//System.out.println("actual image path is " +imagePath);




%>

<%@include file="/jsp/vendor_header.html" %>
<%-- <div class ="main-body">

<div class="card mx-auto text-center" style="width: 18rem; margin-top: 100px;">
  <img src="<%=imagePath%>" class="card-img-top profile-image" alt="...">
  <div class="card-body">
    <h5 class="card-title">Hello<%=v.getName() %></h5>
    <p class="card-text">Email:<%=v.getEmail() %>
    </p>
    
     <p class="card-text">PhoneNumber:<%=v.getPhone()%>
    </p>
    
     <p class="card-text">Address:<%=v.getAddress()%>
    </p>
    
  </div>
</div>






</div> --%>
<div class="d-flex justify-content-center align-items-center" style="height: 90vh;">
    <div class="card text-center" style="width: 22rem;">
        <img src="<%=imagePath%>" class="card-img-top profile-image" alt="Profile Picture">
        <div class="card-body">
            <h5 class="card-title">Hello, <%=v.getName()%></h5>
            <p class="card-text">Email: <%=v.getEmail()%></p>
            <p class="card-text">Phone Number: <%=v.getPhone()%></p>
            <p class="card-text">Address: <%=v.getAddress()%></p>
        </div>
    </div>
</div>





<%} %><!-- else close -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz"crossorigin="anonymous"></script>
</body>
</html>