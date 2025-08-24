<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.7.1/jquery.min.js" integrity="sha512-v2CJ7UaYy4JwqLDIrZUI/4hqeoQieOmAZNXBeQyjo21dadnwR+8ZaIJVT8EE2iyI61OV8e6M8PP2/4hpQINQ/g==" crossorigin="anonymous" referrerpolicy="no-referrer"></script>
<script>
$(document).ready(
		function(){
		$("#div1").click(function(){
		
		//$("#div2").slideDown(2000)//slide up
		$("#div2").slideToggle(2000)
		
		
		});//div1 function close
			
			$("#goal").fadeIn(4000)
			//$("#img1").fadeOut(3000)
			$("#img1").fadeTo(2000,.25)
			
			
			$("#btnmsg").click(function(){
			$("#message").css({ "font-size":"30px",
								"color":"cyan",

			
								})	
			
			
			
			})

		});//ready close

</script>
</head>
<body>
<div id="div1" style="width:100%; height:50px;background-color:red">


</div>

<div id="div2" style="width:80%; height:100px;background-color:green; margin:auto; display:none">


</div>

<div id="about">
<h1 id="goal" style=display:none>Our Goals</h1>


</div>
<img alt=""src="/VoiceNotes/images/pexels-maoriginalphotography-1485894.jpg" style="width:200px;height:200px">
<p id="message" style="color:red;font-size:20px">Use Of J Query</p>
<button id= "btnmsg">Change style</button>
</body>
</html>