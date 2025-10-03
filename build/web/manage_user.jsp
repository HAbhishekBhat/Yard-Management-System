<%-- 
    Document   : manage_user
    Created on : 07-Jun-2024, 5:23:25 pm
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Manage Page</title>
        <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f7f7f7;
        }

        .container {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            margin-top: 20px;
        }

        .box {
            width: 200px;
            height: 100px;
            background-color: #f2f2f2;
            border: 1px solid #ccc;
            margin: 10px;
            text-align: center;
            line-height: 100px;
            font-size: 18px;
            transition: background-color 0.3s;
        }

        .box a {
            text-decoration: none;
            color: #333;
            display: block;
            height: 100%;
        }

        .box:hover {
            background-color: #ddd;
        }

        h2 {
            text-align: center;
            margin-top: 50px;
            color: #333;
        }

        .marquee {
            width: 100%;
            height: 50px;
            overflow: hidden;
            white-space: nowrap;
            box-sizing: border-box;
            animation: marquee 15s linear infinite;
        }

        @keyframes marquee {
            0% { transform: translateX(100%); }
            100% { transform: translateX(-100%); }
        }

        .marquee-text {
            display: inline-block;
            padding-left: 100%;
            text-indent: 0;
        }
    </style>
    </head>
    <body>
        <marquee> Welcome to Tech Mahindra Yard Management System!</marquee>
        <h2>USER MANAGEMENT</h2>
        <center>
        <p>Please select an option below:</p>
        </center>
        <div class="container">
        <div class="box">
            <a href="view_user.jsp">View User</a>
        </div>
        <div class="box">
            <a href="edit_user.jsp">Manage User</a>
        </div>
           
    </div> 
         <a href="admin_home.jsp"> Home Page</a>
    </body>
</html>
