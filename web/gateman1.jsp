<%-- 
    Document   : gateman1
    Created on : 08-Jun-2024, 9:37:16 am
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Gate Management System</title>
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
        <h2>Welcome Admin</h2>
        <div class="container">
            <div class="box">
                <a href="g_ins1.jsp">Insert Gate Record</a>
            </div>
            <div class="box">
                <a href="upt_gate.jsp">Update Gate Record</a>
            </div>
            <div class="box">
                <a href="view_gate1.jsp">View Gate Record</a>
            </div>
            <div class="box">
                <a href="dl_gate.jsp">Delete Gate Record</a>
            </div>
            
        </div>
         <a href="admin_home.jsp">Go back</a>
    </body>
</html>
