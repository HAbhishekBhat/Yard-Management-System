<%-- 
    Document   : upt_gate
    Created on : 08-Jun-2024, 9:27:56 am
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Gate Update</title>
        <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f2f2f2;
            margin: 0;
            padding: 0;
        }
        .container {
            width: 80%;
            margin: 50px auto;
            background-color: #fff;
            padding: 20px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }
        h2 {
            text-align: center;
            color: #333;
        }
        form {
            display: flex;
            flex-direction: column;
        }
        label {
            margin-top: 10px;
        }
        input, select, button {
            padding: 10px;
            margin-top: 5px;
            font-size: 16px;
        }
        button {
            margin-top: 20px;
            background-color: #4CAF50;
            color: white;
            border: none;
            cursor: pointer;
        }
        button:hover {
            background-color: #45a049;
        }
    </style>
    </head>
    <body>
        <div class="container">
        <h2>Update Gate Movement Record</h2>
        <form action="up_gate" method="post">
            <label for="movement_id">Movement ID:</label>
            <input type="text" id="movement_id" name="movement_id" required>
            <label for="gate">Gate:</label>
            <select id="gate" name="gate" required>
                <option value="">Select Gate</option>
                <option value="Gate 1">Gate 1</option>
                <option value="Gate 2">Gate 2</option>
            </select>
            <label for="movement_type">Movement Type:</label>
            <select id="movement_type" name="movement_type" required>
                <option value="">Select Type</option>
                <option value="Entry">Entry</option>
                <option value="Exit">Exit</option>
            </select>
            <label for="vehicle_id">Vehicle ID:</label>
            <input type="text" id="vehicle_id" name="vehicle_id" required>
            <label for="vehicle_type">Vehicle Type:</label>
            <select id="vehicle_type" name="vehicle_type" required>
                <option value="">Select Type</option>
                <option value="Car">Car</option>
                <option value="Truck">Truck</option>
                <option value="Container">Container</option>
            </select>
            <label for="driver_name">Driver Name:</label>
            <input type="text" id="driver_name" name="driver_name">
            <label for="container_number">Container Number (if applicable):</label>
            <input type="text" id="container_number" name="container_number">
            <label for="movement_time">Movement Time:</label>
            <input type="datetime-local" id="movement_time" name="movement_time" required>
            <button type="submit">Update Record</button>
        </form>
    </div>
         <a href="gateman1.jsp">Go back</a>
    </body>
</html>
