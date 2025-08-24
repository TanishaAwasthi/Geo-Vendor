<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Contact Us</title>
<%-- <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/contact_usstyle.css"> --%>

 <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.9.0/css/all.min.css" integrity="sha512-q3eWabyZPc1XTCmF+8/LuE1ozpg5xxn7iO89yfSOd5/oKvyqLngoNGsx8jq92Y8eXJ/IRxQbEC+FGSYxtk2oiw==" crossorigin="anonymous" referrerpolicy="no-referrer" />
<style>
* {
    margin: 0;
    padding: 0;
    font-family: "Trebuchet MS", "Lucida Sans Unicode", "Lucida Grande", "Lucida Sans", Arial, sans-serif;
}

section {
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 100vh;
    width: 100%;
    /* background: url("/GeoVendor/images/Golden Black Luxurious Concept Zoom Virtual Background.jpg") no-repeat; */
    background-position: center;
    background-size: cover;
}

.form-box {
    position: relative;
    width: 400px;
    height: 500px;
    
    background: transparent;
    border: #e4ba60 solid 1px;
    border-radius: 20px;
   box-shadow: 0 0 19px #e4ba60;
    backdrop-filter: blur(15px) brightness(80%);
    display: flex;
    justify-content: center;
    align-items: center;
}

h1 {
    font-size: 2em;
    color: #fff;
    text-align: center;
}

.inputbox {
    position: relative;
    margin: 30px 0;
    width: 310px;
    border-bottom: 2px solid #e4ba60;
}

.inputbox label {
    position: absolute;
    top: 50%;
    left: 5px;
    transform: translateY(-50%);
    color: #fff;
    font-size: 1em;
    pointer-events: none;
    transition: 0.5s;
}

/* animations: start */
 input:focus~label,
input:valid~label {
    top: -5px;
}

/* animation:end */
 .inputbox input {
    width: 100%;
    height: 50px;
    background: transparent;
    border: none;
    outline: none;
    font-size: 1em;
    padding: 0 35px 0 5px;
    color: #fff;
}

.inputbox ion-icon {
    position: absolute;
    right: 8px;
    color: #fff;
    font-size: 1.2em;
    top: 20px;
}

.forget {
    margin: -10px 0 17px;
    font-size: 0.9em;
    color: #fff;
    display: flex;
    justify-content: space-between;
    
}

.forget label input {
    margin-right: 3px;
}

.forget a {
    color: #fff;
    text-decoration: none;
}

.forget a:hover {
    text-decoration: underline;
}

button {
    width: 100%;
    height: 40px;
    border-radius: 40px;
    background-color: #fff;
    border: none;
    outline: none;
    cursor: pointer;
    font-size: 1em;
    font-weight: 600;
}

.register {
    font-size: 0.9em;
    color: #fff;
    text-align: center;
    margin: 25px 0 10px;
}

.register p a {
    text-decoration: none;
    color: #fff;
    font-weight: 600;
}

.register p a:hover {
    text-decoration: underline;
}

@media screen and (max-width: 480px) {
    .form-box {
        width: 100%;
        border-radius: 0px;
    }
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
  
</style>
<script>
$(document).ready(function(){
	
	$("#email").change(function(){

		 let userEmail=$(this).val()
		    /* alert(userEmail) */
	



$.ajax({

url:"/GeoVendor/Registration",
type:"GET",//method
data:{"uEmail":userEmail},
success:function(responseData){
/* alert(responseData) */
if(responseData=="true")
	{
	 $("#ajaxMsg").text("Vendor Email already exists Please take Another One") 
/* alert(userEmail+ "already exists") */
	 setTimeout(function(){

	$("#email").val("")
	/* $("#ajaxMsg").text("") */
	},1000) 
	}//if close
}//success  object function close

})//ajax fucntion close 


}) //on change close


})//documentReady close

function checkAlpha(event)
{
let data=event.target.value
//alert(data)
//const regex = /^[a-z ]*$/i; /
const regEx=/^[a-zA-Z ]*$/			//^means start of string and$means End * means 0 or more times
if(!regEx.test(data))
{
event.target.value=data.replace(/[^a-zA-Z ]/g, '');//^means apart from these charachers
/* alert("only alphabets are allowed ") */
 
 
Swal.fire({
	  title: "Format Error",
	  text: "That thing is still around?",
	  icon: "question"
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
</head>
<body>

<video autoplay muted loop id="bg-video">
  <source src="<%= request.getContextPath() %>/videos/bg_video.mp4" type="video/mp4">
</video>

<div class="overlay"></div>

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
<section>
<div class="form-box">
<div class="form-value">
<div >
<h1 class="text-center" style="color:#e4ba60">Contact Detail</h1>
</div>
<form class="form needs-validation" action="<%= request.getContextPath() %>/Contact_us" method="post" novalidate >
  
      <div class="inputbox"><ion-icon name="outline"></ion-icon>
   
    <input type="text" name="name"  oninput="checkAlpha(event)" required>
    <label>Name</label>
    </div>
  
    
  
  
  

       <div class="inputbox"><ion-icon name="outline"></ion-icon> 
      
   
    <input type="email" name="email" required>
    <label> Email</label>
     </div>
   
    
      <div class="inputbox"><ion-icon name="outline"></ion-icon> 
  
    
    <input type="text" name="number" onkeydown="checkDigit(event)" maxlength="10" required>
    <label>Phone Number</label>
      
  
  </div>
      
      <div class="inputbox"><ion-icon name="outline"></ion-icon> 
 
  
<input type="text" name="query" rows="4" required>
<label>Query</label>
</div>

  
<button >
    Submit
</button>
  

</form>
</div>
</div>

</section>




<script src="/GeoVendor/js/validation.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz"crossorigin="anonymous"></script>
</body>
</html>