<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Login</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.9.0/css/all.min.css" integrity="sha512-q3eWabyZPc1XTCmF+8/LuE1ozpg5xxn7iO89yfSOd5/oKvyqLngoNGsx8jq92Y8eXJ/IRxQbEC+FGSYxtk2oiw==" crossorigin="anonymous" referrerpolicy="no-referrer" />
<style>



html,body{



height:100%



}
{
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
    height: 450px;
    background: transparent;
    border: #e4ba60 solid 2px;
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
/* 
.login-form{

border:4px dotted black;

/* box-shadow:-10px -5px 4px red; / / xoffset yoffset blur radius color */






</style>



</head>

<body>
<video autoplay muted loop id="bg-video">
  <source src="<%= request.getContextPath() %>/videos/bg_video.mp4" type="video/mp4">
</video>

<div class="overlay"></div>
<section>
<div class="form-box">
                <div class="form-value">
<div >
<h1 class="text-center" style="color:#e4ba60">Admin Login </h1>
</div>
<!-- create form start here --> 


<form action="/GeoVendor/AdminLogin" method="post">
<div class="inputbox"><ion-icon name="mail-outline"></ion-icon> 

<input type="email" name="email" required>
<label for="email" > Email Id</label>

</div>
<div class="inputbox"><ion-icon name="lock-closed-outline"></ion-icon>

<input type="password" name="password" required>
<label for="password" > Password</label>
</div>
 <div class="forget " >  <a href="">Forgot
                                Password </a> </div> 
                                
 <div class="register">
  <p>Don't have an account? <a href="/GeoVendor/user/user_registration.jsp">Sign Up</a></p>
                        </div>
<div class="text-center">
<button > Submit</button>
</div>
</form>
</div>

</div> 

</section> 
<!-- <div class="container-fluid bg-black ">

<h1 class="text-center" style="color:white">Login form</h1>

</div>

create form start here 

<div class="row justify-content-center align-items-center h-75">

<div class="col-md-4 login-form text-center" style="background-color:black">it is a container



<form action="/GeoVendor/AdminLogin" method="post">

<div class="mb-3 form-floating">



<input type="email" name="email" placeholder="Enter email here" class="form-control">

<label for="email" class="form-label "><b><i class="fas fa-paper-plane"></i> Email Id</b></label>



</div>

<div class="mb-3 form-floating">



<input type="password" name="password" placeholder="Enter password here" class="form-control">

<label for="password" class="form-label" ><b><i class="	fas fa-key"></i> Password</b></label>

</div>

<div class="text-center">

<button class="btn btn-light"><i class="fas fa-lock"></i> Submit</button>

</div>

</form>

</div>



</div> -->





<!-- create form end here  -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
</body>
</html>