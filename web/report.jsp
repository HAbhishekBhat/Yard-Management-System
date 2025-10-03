<%-- 
    Document   : report
    Created on : 08-Jun-2024, 7:01:11 pm
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Report Page</title>
        <style>
        body {
            font-family: Arial, sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
            background-color: #f0f0f0;
        }

        .container {
            text-align: center;
        }

        h1 {
            margin-bottom: 20px;
        }

        .box {
            width: 200px;
            height: 100px;
            background-color: #4CAF50;
            color: white;
            margin: 10px;
            display: inline-block;
            vertical-align: middle;
            line-height: 100px; /* Center text vertically */
            cursor: pointer;
            transition: transform 0.3s, background-color 0.3s;
        }

        .box:hover {
            transform: scale(1.1);
            background-color: #45a049;
        }
    </style>
    </head>
    <body>
        <div class="container">
        <h1>Please Select The Module</h1>
        <div class="box" onclick="location.href='vieww1.jsp'">
            <p>View Vehicle Records</p>
        </div>
        <div class="box" onclick="location.href='cview.jsp'">
            <p>View Container Records</p>
        </div>
        <div class="box" onclick="location.href='view_gate1.jsp'">
            <p>View Gate Records</p>
        </div>
        <div class="box" onclick="location.href='link4.jsp'">
            <p>View Inventory Records</p>
        </div>
        <div class="box" onclick="location.href='view_user.jsp'">
            <p>View User Records</p>
        </div>
    </div>
         <a href="admin_home.jsp">Go back</a>
    </body>
</html>
