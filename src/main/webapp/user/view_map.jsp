<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%


response.setHeader("Cache-Control","no-cache,no-store,must-revalidate");//HTTP 1.1
response.setHeader("Pragma","no-cache"); //HTTP 1.0
response.setDateHeader ("Expires", 0); //prevents caching at theproxyserver
%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Locations Map</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <link rel="stylesheet" href="https://unpkg.com/leaflet/dist/leaflet.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    
    <style>
    body, html {
    height:100%;
    margin: 0;
    padding: 0;
    overflow: auto;
    
    }
        #map {
            height: 100%;
            width: 100%;
            margin-top:6px;
            z-index:0;
        }
        
        .search-container {
            position: absolute;
            top: 70px;
            left: 50%;
            transform: translateX(-50%);
            z-index: 1000;
            background: white;
            padding: 10px;
            border-radius: 5px;
            box-shadow: 0 0 5px rgba(0, 0, 0, 0.3);
        }
        .custom-marker i {
            font-size: 24px;
            color: red;
        }
        .location-button {
            position: absolute;
            left: 70%;
            top: 70px;
            transform: translateX(-50%);
            z-index: 1000;
            background: #007bff;
            color: white;
            padding: 10px;
            border-radius: 5px;
            border: none;
            cursor: pointer;
        }
    </style>
</head>
<body>
<%@include file="/user/user_header.html" %>
    <h1>User Locations</h1>

    <div class="search-container">
        <input type="text" id="search" placeholder="Search for a location..." />
        <button id="search-button">Search</button>
    </div>

    <button class="location-button" id="current-location-button">Get Current Location</button>

    <div id="map"></div>

    <script src="https://unpkg.com/leaflet/dist/leaflet.js"></script>
    <script>
   
        var circle;
        var userLocationMarker;
        var map = L.map('map').setView([20.5937, 78.9629], 5); 

        L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
            maxZoom: 19,
            attribution: '© OpenStreetMap contributors'
        }).addTo(map);

        function createCustomIcon(iconClass) {

            return L.divIcon({
                html: "<i class='"+iconClass+"'></i>",
                className: 'custom-marker',
                iconSize: [30, 42],
                iconAnchor: [15, 42]
            });
        }

        
        var userMarkers = [];
        
        <c:forEach var="user" items="${bData}">
            var googleMapsLink = `https://www.google.com/maps?q=${user.location_lat},${user.location_long}`;
            
            var marker = L.marker([${user.location_lat}, ${user.location_long}], {
                icon: createCustomIcon('${user.business_icon}')
            }).bindPopup("<b>Name:<c:out value='${user.bname}' /></b><br>" +
            		"<b>Contact:<c:out value='${user.bphone}' /></b><br>"+
            		"<b>About:<c:out value='${user.bdescription}' /></b><br>"+
            		"<a href='https://wa.me/+91${user.bphone}?text=' target='_blank'>Chat with Vendor</a><br>"+
            		"<a href='" + googleMapsLink + "' target='_blank'>Follow on Google map <i class='fas fa-map-marker-alt'></i></a>");

            userMarkers.push({
                name: '${user.bname}',
                phone: '${user.bphone}',
                description: '${user.bdescription}',
                
                lat: ${user.location_lat},
                log: ${user.location_long},
                
                marker: marker
            });
        </c:forEach>
        
        function speakText(text) {
            var utterance = new SpeechSynthesisUtterance(text);
            speechSynthesis.speak(utterance);
        }


        function calculateDistance(lat1, lon1, lat2, lon2) {
            const R = 6371;
            const dLat = (lat2 - lat1) * Math.PI / 180;
            const dLon = (lon2 - lon1) * Math.PI / 180;
            const a = 
                Math.sin(dLat / 2) * Math.sin(dLat / 2) +
                Math.cos(lat1 * Math.PI / 180) * Math.cos(lat2 * Math.PI / 180) * 
                Math.sin(dLon / 2) * Math.sin(dLon / 2);
            const c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
            return R * c;
        }
        

        document.getElementById('current-location-button').addEventListener('click', function() {
            if (navigator.geolocation) {
                navigator.geolocation.getCurrentPosition(function(position) {
                    var userLat = position.coords.latitude;
                    var userLon = position.coords.longitude;
                    map.setView([userLat, userLon], 12);
                    if (circle) {
                        map.removeLayer(circle);
                    }
                    circle = L.circle(
                        [userLat, userLon],
                        { color: "#3388ff", fillColor: "#3388ff", fillOpacity: 0.4, radius: 5000 }
                    ).addTo(map);
                    if (userLocationMarker) {
                        map.removeLayer(userLocationMarker);
                    }
                    userLocationMarker = L.marker([userLat, userLon]).addTo(map)
                        .bindPopup("<b>You are here!</b>").openPopup();
                    userMarkers.forEach(function(user) {
                        map.removeLayer(user.marker);
                    });
                    userMarkers.forEach(function(user) {
                        var distance = calculateDistance(userLat, userLon, user.lat, user.log);
                        if (distance <= 5) {
                            user.marker.addTo(map);
                        }
                    });
                }, function(error) {
                    alert("Geolocation error: " + error.message);
                });
            } else {
                alert("Geolocation is not supported by this browser.");
            }
        });
        
        //search Code
        
        
        document.getElementById('search-button').addEventListener('click', function() {
            var query = document.getElementById('search').value;
            var url = 'https://nominatim.openstreetmap.org/search?format=json&q=' + encodeURIComponent(query);
            
            fetch(url)
                .then(response => response.json())
                .then(data => {
                    if (data.length > 0) {
                        var result = data[0];
                        var searchLat = result.lat;
                        var searchLon = result.lon;

                        map.setView([searchLat, searchLon], 12);

                        if (circle) {
                            map.removeLayer(circle);
                        }

                        circle = L.circle(
                            [searchLat, searchLon],
                            { color: "#3388ff", fillColor: "#3388ff", fillOpacity: 0.4, radius: 10000 }
                        ).addTo(map);

                        userMarkers.forEach(user => map.removeLayer(user.marker));

                        if (userLocationMarker) {
                            map.removeLayer(userLocationMarker);
                        }

                        userMarkers.forEach(user => {
                            var distance = calculateDistance(searchLat, searchLon, user.lat, user.log);
                            if (distance <= 10) {
                                user.marker.addTo(map);
                                user.marker.on('click', function() {
                                    speakText(user.description); // Call the speak function
                                });
                            }
                        });
                    } else {
                        alert('Location not found. Try again.');
                    }
                })
                .catch(error => console.error('Error:', error));
        });
        
        
    </script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz"crossorigin="anonymous"></script>
</body>
</html>