<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.7.1/jquery.min.js" integrity="sha512-v2CJ7UaYy4JwqLDIrZUI/4hqeoQieOmAZNXBeQyjo21dadnwR+8ZaIJVT8EE2iyI61OV8e6M8PP2/4hpQINQ/g==" crossorigin="anonymous" referrerpolicy="no-referrer"></script>
    
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    
    <script>
    $(document).ready(function(){
    	
    	$("#email").change(function(){

    		 let userEmail=$(this).val()
    		    /* alert(userEmail) */
    	
    

   
 $.ajax({

	url:"/GeoVendor/User_Registration",
	type:"GET",//method
	data:{"uEmail":userEmail},
	success:function(responseData){
/* alert(responseData) */
	if(responseData=="true")
		{
		 $("#ajaxMsg").text("User Email already exists Please take Another One") 
	/* alert(userEmail+ "already exists") */
		 setTimeout(function(){

		$("#email").val("")
		/* $("#ajaxMsg").text("") */
		},1000) 
		}//if close
	}//success  object function close

 })//ajax fucntion close 

  
 }) //on change close
 
    
    });//documentReady close
    

 //pure java script code   
    function checkAlpha(event)
    {
       
    let data=event.target.value

    //const regex = /^[a-z ]*$/i; /
    const regEx=/^[a-zA-Z ]*$/			//^means start of string and$means End * means 0 or more times
    if(!regEx.test(data))
    {
    event.target.value=data.replace(/[^a-zA-Z ]/g, '');//^means apart from these charachers
   // alert("only alphabets are allowed ") 
     
     
    Swal.fire({
    	  title: "Format Error",
    	  text: "Only Alphabets are allowed?",
    	  icon: "error"
    	});
    }

    }

    function checkDigit(event) {
        let data = event.target.value;
        
      
        if (event.key === "Backspace" || event.key === "Delete" || event.key === "ArrowLeft" || event.key === "ArrowRight") {
            return;
        }

        
        if (data.length >= 10 && event.key !== "Backspace" && event.key !== "Delete") {
            alert("Only 10 digits are allowed");
            event.preventDefault();  
            return;
        }

       
        const regEx = /^[0-9]*$/;
        if (!regEx.test(data + event.key)) {
            alert("Only digits are allowed");
            event.preventDefault(); //if will prevent the task to execute 
        }
    }
    
    
    </script>

    <meta charset="UTF-8">

    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Registration Form</title>

   

    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">

    <style>

        body {

            
            background-size: cover;

            display: flex;

            flex-direction: column;

            min-height: 100vh;

        }

        .container {

            flex: 1;

            display: flex;

            justify-content: center;

            align-items: center;

        }

        .form-container {

       padding: 20px;

            background: transparent;
    border: #e4ba60 solid 4px;
    border-radius: 20px;
   box-shadow: 0 0 19px #e4ba60; 

            width: 350px;

        }

        .footer {

            background: #343a40;

            color: white;

            text-align: center;

            padding: 10px 0;

            position: relative;

            bottom: 0;

            width: 100%;

        }
        .form-label{
        color:white;
        
        }
        .lead{
        color:white;
        text-align: center; 
        font-size: 30px;
        font-style: bold;
        }
        
        .navbar { 
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 10px;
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
      color:#e4ba60;
      padding-left: 20px;
      
    }
    .nav-links {
      list-style: none;
      display: flex;
      gap: 20px;
      padding-right: 60px;
      padding-top: 15px;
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

#bg-video {
  position: fixed;
  top: 0;
  left: 0;
  min-width: 100%;
  min-height: 100%;
  object-fit: cover;
  z-index: -2;
  }
    </style>

</head>
<body>

<video autoplay muted loop id="bg-video">
  <source src="<%= request.getContextPath() %>/videos/bg_video.mp4" type="video/mp4">
</video>
<div class="overlay"></div>

<div class="container">
<%
String m=(String)request.getAttribute("message");
%>
<%if(m!=null){%>
 <div class="message-box">
<h2>
<%=m%></h2>
</div>
<%}%>

<header>
    <nav class="navbar">
      <div class="logo">Geo Vendor</div>
      <ul class="nav-links">
        <li><a href="/GeoVendor/jsp/index.jsp">Home</a></li>
        <li><a href="/GeoVendor/jsp/index.jsp#about">About us</a></li>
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
      
    </nav>
  </header>

<%-- <div class="form-container">
<form class="form needs-validation" action="<%= request.getContextPath() %>/User_Registration" method="post" 
novalidate enctype="multipart/form-data"><!-- for uploading any thing do write this code enctype="multi/form-data" -->
  
  <header>
    Your Information
  </header>
  
  
  
  <div class="invalid-feedback">
        Please Provide Your Email
      </div>
      
      
  <label>
    <span>Email</span>
    <input type="email" name="email" placeholder="Enter your email" class="form-control" required>
      <!--  validation start here -->
   
    <!-- end here -->
    
  </label>
   <div class="invalid-feedback">
        Please Provide Your Password
      </div>
      
      
  <label>
    <span>Password</span>
    <input type="text" name="pass" placeholder="Enter your password" class="form-control" required>
      <!--  validation start here -->
   
    <!-- end here -->
    
  </label>
  
      <div class="invalid-feedback">
        Please Provide Your Phone number
      </div>
      
  <label>
    <span>Phone number</span>
    <input type="tel" name="number" placeholder="Your phone number"class="form-control" required>
      <!--  validation start here -->
    
    <!-- end here -->
    
  </label>
  
      <div class="invalid-feedback">
        Please Provide Your Name
      </div>
  <label>
    <span>Name</span>
    <input type="text" name="name" placeholder="Your name" class="form-control" required>
   <!--  validation start here -->
     
    <!-- end here -->
    
  </label>
      <div class="invalid-feedback">
        Please Provide Your Address
      </div>
  <label>
  <span>Address</span>
<input type="text" name="address" rows="4" placeholder="Enter your address here"class="form-control"required>
  <!--  validation start here -->
    
    <!-- end here -->
</label>
<label>
<span>UserImage</span>
<input type="file" name="userimage" placeholder="Upload User here"class="form-control"required>

</label>


 
    <div class="text-center"> 
<button >
    <span>Button</span>
</button>
  </div>

</form>
</div> --%>
<div class="form-container p-4 shadow rounded">

            <h2 class="lead" >Register Here</h2>

            <form action="/GeoVendor/User_Registration" method="post"novalidate enctype="multipart/form-data" novalidate="novalidate" class="needs-validation">

                <div class="mb-1">

                    <label for="email" class="form-label">Email</label>

                    <input type="email" id="email" name="email" class="form-control" required>
<span id="ajaxMsg" style="color:red"></span>
                </div>

                <div class="mb-1">

                    <label for="password" class="form-label">Password</label>
                   

                    <input type="password" id="password" name="password" class="form-control" required>
 
                </div>

                <div class="mb-1">

                    <label for="phone" class="form-label">Phone Number</label>

                    <input type="tel" id="phone" name="number" class="form-control" onkeydown="checkDigit(event)" maxlength="10" required>

                </div>

                <div class="mb-1">
                    <label for="name" class="form-label">Name</label>

                    <input type="text" id="name" name="name" class="form-control" oninput="checkAlpha(event)" required>

                </div>

                <div class="mb-1">

                    <label for="address" class="form-label">Address</label>

                    <textarea id="address" name="address" rows="3" class="form-control" required></textarea>

                </div>

                <div class="mb-1">

                   <label>



<span class="form-label">User Image</span>



<input type="file" name="userimage" placeholder="Upload user here"class="form-control"required>







</label>

                </div>

                <button type="submit" class="btn btn-success w-100">Register</button>

            </form>

        </div>
</div>





<script src="/GeoVendor/js/validation.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz"crossorigin="anonymous"></script>
</body>
</html>