<%-- 
    Document   : Locate_veh
    Created on : 08-Jun-2024, 7:50:18 pm
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Get Vehicle Address</title>
        <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f4f4f4;
        }

        .container {
            max-width: 600px;
            margin: 50px auto;
            padding: 20px;
            background-color: #fff;
            border-radius: 5px;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
        }

        h1 {
            text-align: center;
            margin-bottom: 20px;
        }

        #location {
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 3px;
            background-color: #f9f9f9;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Get Vehicle Location</h1>
        <label for="vehicle_id">Vehicle ID:</label>
        <input type="text" id="vehicle_id" name="vehicle_id" required>
        <div id="location"></div>
    </div>

    <script>
        const locationElement = document.getElementById("location");

        function getLocation() {
            if (navigator.geolocation) {
                navigator.geolocation.getCurrentPosition(showPosition, showError);
            } else {
                locationElement.innerHTML = "Geolocation is not supported by this browser.";
            }
        }

        function showPosition(position) {
            const latitude = position.coords.latitude;
            const longitude = position.coords.longitude;
            locationElement.innerHTML = `<strong>Latitude:</strong> ${latitude}<br><strong>Longitude:</strong> ${longitude}`;

            // Call the function to convert latitude and longitude to address
            convertToAddress(latitude, longitude);
        }

        function convertToAddress(latitude, longitude) {
            fetch(`https://api.opencagedata.com/geocode/v1/json?q=${latitude}+${longitude}&key=c52262d58f404dcd91c9f55154238ccf`)
                .then(response => response.json())
                .then(data => {
                    if (data.results && data.results.length > 0) {
                        const address = data.results[0].formatted;
                        locationElement.innerHTML += `<br><strong>Address:</strong> ${address}`;
                    } else {
                        locationElement.innerHTML += "<br>Address not found.";
                    }
                })
                .catch(error => {
                    console.error('Error:', error);
                    locationElement.innerHTML += "<br>An error occurred while fetching the address.";
                });
        }

        function showError(error) {
            switch (error.code) {
                case error.PERMISSION_DENIED:
                    locationElement.innerHTML = "User denied the request for Geolocation.";
                    break;
                case error.POSITION_UNAVAILABLE:
                    locationElement.innerHTML = "Location information is unavailable.";
                    break;
                case error.TIMEOUT:
                    locationElement.innerHTML = "The request to get user location timed out.";
                    break;
                case error.UNKNOWN_ERROR:
                    locationElement.innerHTML = "An unknown error occurred.";
                    break;
            }
        }

        // Call the getLocation function when the page loads
        getLocation();
    </script>
    <a href="AH.jsp">Go Back</a>
    </body>
</html>
