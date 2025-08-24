<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	     <%@page import="geovendor.dao.*,geovendor.beans.*,java.util.*,geovendor.utilities.*" %>
<!DOCTYPE html>
<html>
<head>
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
<meta charset="UTF-8">
<title>Business Details</title>

<%@include file="/common_html/all_css.html"%>
<style>
.main-cont {
	border: 4px solid #e4ba60;
	box-shadow: 2px 2px 10px #e4ba60;
	
}
h2{
color:#e4ba60;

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
<%@include file="/jsp/vendor_header.html" %>

<video autoplay muted loop id="bg-video">
  <source src="<%= request.getContextPath() %>/videos/bg_video.mp4" type="video/mp4">
</video>
<div class="overlay"></div>

<%
String email=(String)session.getAttribute("sessionEmail");
if(email==null||session.isNew()){
	request.setAttribute("message",CustomMessage.Authorised_Error);
	RequestDispatcher rd=request.getRequestDispatcher("/jsp/vendorlogin.jsp");
	rd.forward(request, response);
}
else{
VenderDao dao=new VenderDao();
Vendor v=dao.vendorProfile(email);
String uploadPath=request.getContextPath();
System.out.println(uploadPath);
String imagePath=uploadPath+"/"+v.getProfile_pic();

%>
	<div class="main_body">
		<div class="container-fluid w-50 mt-5 mb-5 main-cont">
			<h2 class="text-center mt-3">Business Details</h2>
			<div class="container-fluid w-100">
				<form action="/GeoVendor/Business_Details" method="post">
					<div class="form-container  w-100 ">
						<div class="mb-3 mt-3 input-group ">
							<span class="input-group-text "><i
								class="far fa-address-card"></i></span>
							<div class=" form-floating w-75">
								<input type="text" name="name" placeholder="Enter BusinessName"
									class="form-control" oninput="checkAlpha(event)" required>
									 <label for="name">Business
									Name</label>
								<div class="invalid-feedback">Please Provide Your Business
									Name</div>
							</div>
						</div>
						<div class="mb-3  input-group">
							<span class="input-group-text "><i class="	fas fa-list"></i></span>
							<select name="category" class="form-select" required>
								<option value="" selected disabled>Business Category</option>
								<option value="shop">Shop</option>
								<option value="school">School</option>
								<option value="hospital">Hospital</option>
								<option value="hotel">Hotel</option>
								<option value="resturant">Resturant</option>
								<option value="private_office">Private Office</option>
								<option value="other">Others..</option>
							</select>
							<div class="invalid-feedback">Please Provide Category</div>
						</div>
						<div class="mb-3  input-group">
							<span class="input-group-text "><i class="	far fa-comment"></i></span>
							<div class="form-floating">
								<textarea class="form-control" placeholder="description"
									name="description" required></textarea>
								<label for="address">Description</label>
								<div class="invalid-feedback">Please Provide Description</div>
							</div>
						</div>
						<div class="mb-3  input-group">
							<span class="input-group-text "><i class="	fas fa-phone"></i></span>

							<div class=" form-floating">
								<input type="tel" name="phone" placeholder="Enter Ph-No"
									class="form-control" onkeydown="checkDigit(event)" maxlength="10" required> <label for="phone">Phone-No</label>
								<div class="invalid-feedback">Please Provide Your Phone-No</div>
							</div>
						</div>
						<div class="mb-3  input-group">
							<span class="input-group-text "><i class="	fa fa-home"></i></span>
							<div class="form-floating">
								<textarea class="form-control" placeholder="address"
									name="address" required></textarea>
								<label for="address">Address</label>
								<div class="invalid-feedback">Please Provide Your Address</div>
							</div>
						</div>
						<div class="mb-3  input-group">
							<span class="input-group-text "><i class="	fas fa-receipt"></i></span>

							<div class=" form-floating">
								<input type="tel" name="gst" placeholder="Enter Ph-No"
									class="form-control" required> <label for="gst">GST-No</label>
								<div class="invalid-feedback">Please Provide Your GST-No</div>
							</div>
						</div>

						<div class="text-center mb-3">
							<button type="submit" class="btn"
								style="background-color: #83afd4;">
								<i class="fas fa-lock"></i> Submit
							</button>
						</div>
				</form>
				
			</div>
		</div>
	</div>
	

	<%-- <%@ include file="/WEB-INF/common/footer.html"%> --%>
	<%} %>
	<script src="/GeoVendor/js/validation.js"></script>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz"
		crossorigin="anonymous"></script>

	</div>

</body>
</html>