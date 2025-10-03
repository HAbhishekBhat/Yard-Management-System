<%-- 
    Document   : admin_home
    Created on : 07-Jun-2024, 5:20:17 pm
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Welcome Admin</title>
        <style>
                body {
                    font-family: Arial, sans-serif;
                    margin: 0;
                    padding: 0;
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

                marquee {
                    background-color: #333;
                    color: white;
                    padding: 10px;
                    font-size: 20px;
                    text-align: center;
                }

                h2 {
                    text-align: center;
                }
    </style>  
    </head>
    <body>
        <marquee> Login Successful  ADMIN !!</marquee>
        <h2>Welcome Admin</h2>
        <div class="container">
            <div class="box">
                <a href="AH.jsp">Vehicle/Container</a>
            </div>
            <div class="box">
                <a href="gateman1.jsp">Gate Management</a>
            </div>
            <div class="box">
                <a href="#">Inventory Management</a>
            </div>
            <div class="box">
                <a href="report.jsp">Report and Analytics</a>
            </div>
            <div class="box">
                <a href="manage_user.jsp">User Management</a>
            </div>
        </div>
         <a href="login.jsp">Go back</a>
    </body>
</html>
