<%-- 
    Document   : cup
    Created on : 09-Jun-2024, 5:55:04 pm
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Update Container Record</title>
        <style>
            .container {
                width: 50%;
                margin: auto;
                padding: 20px;
                border: 1px solid #ccc;
                border-radius: 10px;
            }
            h2 {
                text-align: center;
            }
            form {
                display: flex;
                flex-direction: column;
            }
            label, input, select {
                margin-bottom: 10px;
            }
            input[type="submit"] {
                align-self: center;
                padding: 10px 20px;
                background-color: #4CAF50;
                color: white;
                border: none;
                border-radius: 5px;
                cursor: pointer;
            }
        </style>
    </head>
    <body>
    <div class="container">
        <h2>Update Container Record</h2>
        <form action="c_up" method="post">
            <label for="container_id">Container ID:</label>
            <input type="text" id="container_id" name="container_id" required>
            
            <label for="container_number">Container Number:</label>
            <input type="text" id="container_number" name="container_number" required>
            
            <label for="container_type">Container Type:</label>
            <select id="container_type" name="container_type" required>
                <option value="dry">Dry</option>
                <option value="reefer">Reefer</option>
                <option value="tank">Tank</option>
                <option value="flatrack">Flat Rack</option>
            </select>
            
            <label for="owner_name">Owner's Name:</label>
            <input type="text" id="owner_name" name="owner_name" required>
            
            <label for="owner_email">Owner's Email:</label>
            <input type="email" id="owner_email" name="owner_email" required>
            
            <label for="owner_phone">Owner's Phone Number:</label>
            <input type="tel" id="owner_phone" name="owner_phone" required>
            
            <label for="registration_date">Registration Date and Time:</label>
            <input type="datetime-local" id="registration_date" name="registration_date" required>
            
            <input type="submit" value="Update">
        </form>
    </div> 
        <a href="AH.jsp">Go Back</a>
    </body>
</html>
