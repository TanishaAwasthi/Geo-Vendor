<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Locations Map</title>
    <!-- Leaflet CSS -->
    <link rel="stylesheet" href="https://unpkg.com/leaflet/dist/leaflet.css" />
    
    <%@include file="/common_html/all_css.html"%>
    

    <!-- Google Fonts for nice font styles -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <style>
        /* Basic reset and global styles */
      
        h1 {
            text-align: center;
            margin-top: 100px;
            color: #333;
            font-weight: 600;
        }

        /* Container for the map and form */
        .container {
            margin: 0px auto;
            width: 100%;
            max-width: 1200px;
            padding: 10px;
            border: #e4ba60 solid 2px;
            color:#e4ba60;
            border-radius: 10px;
            box-shadow: 0 0 19px #e4ba60;
            margin-top: 60px;
        }

        /* Map styling */
        #map {
            height: 500px;
            border-radius: 8px;
            border: 2px solid black;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }

        /* Styling for the search container */
        .search-container {
            position: absolute;
            top: 130px;
            left: 50%;
            transform: translateX(-50%);
            z-index: 1000;
           box-shadow: 0 0 19px #e4ba60;
            padding: 12px 20px;
            border-radius: 30px;
            border: #e4ba60 solid 2px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            width: 60%;
        }

        .search-container input {
            width: 70%;
            padding: 10px;
            font-size: 16px;
            border: 1px solid #ddd;
            border-radius: 30px;
            outline: none;
        }

        .search-container input:focus {
            border-color: #0066ff;
        }

        .search-container button {
            background-color: #0066ff;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 30px;
            cursor: pointer;
            font-weight: 600;
            transition: background-color 0.3s ease;
        }

        .search-container button:hover {
            background-color: #0055cc;
        }

        /* Form styling */
        .form-container {
            text-align: center;
            margin-top: 20px;
        }

        .form-container input[type="submit"] {
            background-color: #28a745;
            color: white;
            border: none;
            padding: 12px 20px;
            font-size: 16px;
            border-radius: 30px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        .form-container input[type="submit"]:hover {
            background-color: #218838;
        }

        /* Style for hidden inputs */
        input[type="text"][hidden] {
            display: none;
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
<%@include file="/jsp/vendor_header.html" %>

<video autoplay muted loop id="bg-video">

  <source src="<%= request.getContextPath() %>/videos/bg_video.mp4" type="video/mp4">
</video>

<% String mess=(String) request.getAttribute("mess"); %>
<h2 style="color: black;"><%=mess %></h2>
<%-- <% String email=(String)session.getAttribute("sessionEmail");
if(email==null||session.isNew()){
	request.setAttribute("message",CustomMessages.AUTHORISE_ERROR);
	RequestDispatcher rd=request.getRequestDispatcher("user/user_login.jsp");
	rd.forward(request, response);
}
else{%> --%>

    <div class="container">
        <h1>Add location</h1>

        <!-- Search bar and button -->
        <div class="search-container">
            <input type="text" id="search" placeholder="Search for a location..." />
            <button id="search-button" class="btn" style="background-color: #83afd4;">Search</button>
        </div>

        <!-- Form to send the coordinates -->
        <form method="POST" onsubmit="return checkValue()" action="/GeoVendor/Add_Location">
            <input type="text" hidden id="long" name="long">
            <input type="text" hidden id="lat" name="lat">
            <div class="form-container">
                <input type="submit" value="Submit">
            </div>
        </form>

        <!-- Map container -->
        <div id="map"></div>
    </div>

    <!-- Leaflet JS -->
    <script src="https://unpkg.com/leaflet/dist/leaflet.js"></script>
    <script>
        var marker;
        var clickedLat;
        var clickedLng;
        var long = document.getElementById("long");
        var lati = document.getElementById("lat");

        var map = L.map('map').setView([20.5937, 78.9629], 5); // Centered on India, adjust as necessary

        // Add OpenStreetMap tiles
        L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
            maxZoom: 19,
            attribution: '© OpenStreetMap contributors'
        }).addTo(map);

        // Function to search for a location
        document.getElementById('search-button').addEventListener('click', function() {
            var query = document.getElementById('search').value;
            var url = 'https://nominatim.openstreetmap.org/search?format=json&q=' + encodeURIComponent(query);

            fetch(url)
                .then(response => response.json())
                .then(data => {
                    if (data.length > 0) {
                        // Get the first result
                        var result = data[0];
                        var lat = result.lat;
                        var lon = result.lon;

                        // Move the map to the new location
                        map.setView([lat, lon], 13);

                        // Clear previous markers (if any)
                        map.eachLayer(function(layer) {
                            if (layer instanceof L.Marker) {
                                map.removeLayer(layer);
                            }
                        });

                        // Add click event on the map to place a marker
                        map.on('click', function(e) {
                            clickedLat = e.latlng.lat;
                            clickedLng = e.latlng.lng;

                            // Remove the existing marker if it exists
                            if (marker) {
                                map.removeLayer(marker);
                            }

                            // Add a new marker
                            marker = L.marker([clickedLat, clickedLng]).addTo(map)
                                .bindPopup('You are here!')
                                .openPopup();

                            console.log(clickedLat, clickedLng);
                            long.value = clickedLng;
                            lati.value = clickedLat;
                        });
                    } else {
                        alert('Location not found. Please try again.');
                    }
                })
                .catch(error => console.error('Error:', error));
        });
    </script>

    <script>
        function checkValue()
        {
            if(document.getElementById("lat").value==="" ||document.getElementById("long").value==="")
        {
            alert("please choose location .")
        
            return false
        }
        return true
        }
        <%--  <%}%> --%>
    </script>
<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz"
		crossorigin="anonymous"></script>

</body>
</html>