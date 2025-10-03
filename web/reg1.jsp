<%-- 
    Document   : reg1
    Created on : 07-Jun-2024, 7:26:22 pm
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Register vehicle</title>
        <style>
            body {
                font-family: Arial, sans-serif;
                background-color: #f4f4f4;
                margin: 0;
                padding: 0;
            }
            .container {
                width: 80%;
                margin: 20px auto;
                padding: 20px;
                background-color: #fff;
                border-radius: 5px;
                box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            }
            h2 {
                text-align: center;
                margin-bottom: 20px;
            }
            label, input {
                display: block;
                margin-bottom: 10px;
            }
            input[type="text"], input[type="email"], input[type="tel"], select, input[type="datetime-local"], input[type="file"] {
                width: 100%;
                padding: 10px;
                border: 1px solid #ccc;
                border-radius: 4px;
                box-sizing: border-box;
            }
            input[type="submit"] {
                background-color: #4CAF50;
                color: white;
                padding: 10px 20px;
                border: none;
                border-radius: 4px;
                cursor: pointer;
                float: right;
            }
            input[type="submit"]:hover {
                background-color: #45a049;
            }
</style>
    </head>
    <body>
       <div class="container">
        <h2>Vehicle Registration Form</h2>
        <form action="reg1" method="post" enctype="multipart/form-data">
            <label for="vehicle_make">Vehicle Make:</label>
            <input type="text" id="vehicle_make" name="vehicle_make" required>
            <label for="vehicle_model">Vehicle Model:</label>
            <input type="text" id="vehicle_model" name="vehicle_model" required>
            <label for="vehicle_year">Vehicle Year:</label>
            <input type="text" id="vehicle_year" name="vehicle_year" required>
            <label for="license_plate">License Plate Number:</label>
            <input type="text" id="license_plate" name="license_plate" required>
            <label for="engine_number">Engine Number:</label>
            <input type="text" id="engine_number" name="engine_number" required>
            <label for="chassis_number">Chassis Number:</label>
            <input type="text" id="chassis_number" name="chassis_number" required>
            <label for="owner_name">Owner's Name:</label>
            <input type="text" id="owner_name" name="owner_name" required>
            <label for="owner_email">Owner's Email:</label>
            <input type="email" id="owner_email" name="owner_email" required>
            <label for="owner_phone">Owner's Phone Number:</label>
            <input type="tel" id="owner_phone" name="owner_phone" required>
            <label for="registration_date">Registration Date and Time:</label>
            <input type="datetime-local" id="registration_date" name="registration_date" required>
            <label for="vehicle_image">Vehicle Image:</label>
            <input type="file" id="vehicle_image" name="vehicle_image" accept="image/*" required>
            <input type="submit" value="Submit">
        </form>
    </div>
        <a href="AH.jsp">Go Back</a>
    </body>
</html>
