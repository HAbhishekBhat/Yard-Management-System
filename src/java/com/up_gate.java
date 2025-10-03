/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.sql.*;

/**
 *
 * @author User
 */
public class up_gate extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Database connection settings
    private String dbURL = "jdbc:mysql://localhost:3306/mysql";
    private String dbUser = "root";
    private String dbPass = "root123";

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            int movementId = Integer.parseInt(request.getParameter("movement_id"));
        String gate = request.getParameter("gate");
        String movementType = request.getParameter("movement_type");
        String vehicleId = request.getParameter("vehicle_id");
        String vehicleType = request.getParameter("vehicle_type");
        String driverName = request.getParameter("driver_name");
        String containerNumber = request.getParameter("container_number");
        String movementTime = request.getParameter("movement_time");

        Connection conn = null; // connection to the database
        String message = null;  // message will be sent back to client

        try {
            // Register JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Open a connection
            conn = DriverManager.getConnection(dbURL, dbUser, dbPass);

            // Constructs SQL statement
            String sql = "UPDATE test4 SET gate = ?, movement_type = ?, vehicle_id = ?, vehicle_type = ?, driver_name = ?, container_number = ?, movement_time = ? WHERE movement_id = ?";
            PreparedStatement statement = conn.prepareStatement(sql);
            statement.setString(1, gate);
            statement.setString(2, movementType);
            statement.setString(3, vehicleId);
            statement.setString(4, vehicleType);
            statement.setString(5, driverName);
            statement.setString(6, containerNumber);
            statement.setString(7, movementTime);
            statement.setInt(8, movementId);

            // Sends the statement to the database server
            int row = statement.executeUpdate();
            if (row > 0) {
                message = "Record updated successfully!";
            }
        } catch (Exception ex) {
            message = "ERROR: " + ex.getMessage();
            ex.printStackTrace();
        } finally {
            if (conn != null) {
                try {
                    conn.close();
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
            // Set message in request scope
            request.setAttribute("Message", message);

            // Forward to message page
            getServletContext().getRequestDispatcher("/message.jsp").forward(request, response);
        }
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
