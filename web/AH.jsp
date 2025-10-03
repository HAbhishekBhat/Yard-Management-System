<%-- 
    Document   : AH
    Created on : 07-Jun-2024, 7:50:11 pm
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Vehicle Home</title>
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

                    h2 {
                        text-align: center;
                    }
    </style>
    </head>
    <body>
         <h2>Vehicle/Container Registration</h2>
    <div class="container">
        <div class="box">
            <a href="reg1.jsp">Vehicle Register</a>
        </div>
        <div class="box">
            <a href="view_updt.jsp">Update Vehicle Details</a>
            
        </div>
        <div class="box">
            <a href="del_veh.jsp">Delete Vehicle Details</a>
            
        </div>
        
        <div class="box">
            <a href="cin1.jsp">Container Register</a>
        </div>
        <div class="box">
            <a href="cup.jsp">Update Container Details</a>
            
        </div>
        <div class="box">
            <a href="cdel.jsp">Delete Container Details</a>
            
        </div>
        <div class="box">
            <a href="Locate_veh.jsp">Locate Vehicle</a>
        </div>
        <div class="box">
            <a href="vieww1.jsp">View Vehicle Details</a>
            
        </div>
        <div class="box">
            <a href="cview.jsp">View Container Details</a>
        </div>
        <a href="admin_home.jsp">Go back</a>
    </div>
    </body>
</html>
