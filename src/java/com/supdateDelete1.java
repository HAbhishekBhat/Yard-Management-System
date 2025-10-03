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
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

/**
 *
 * @author User
 */
public class supdateDelete1 extends HttpServlet {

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
           String username = request.getParameter("username");
            String newPassword = request.getParameter("newPassword");
            String email = request.getParameter("email");
            String role = request.getParameter("role");
            boolean update = request.getParameter("update") != null;

            Class.forName("com.mysql.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/mysql", "root", "root123");

            if (update) {
                PreparedStatement ps = con.prepareStatement("UPDATE test1 SET password=?, email=?, role=? WHERE username=?");
                ps.setString(1, newPassword);
                ps.setString(2, email);
                ps.setString(3, role);
                ps.setString(4, username);
                int rowsUpdated = ps.executeUpdate();
                if (rowsUpdated > 0) {
                    out.println("User updated successfully.");
                } else {
                    out.println("Error updating user. Please try again.");
                }
            } else {
                PreparedStatement ps = con.prepareStatement("DELETE FROM test1 WHERE username=?");
                ps.setString(1, username);
                int rowsDeleted = ps.executeUpdate();
                if (rowsDeleted > 0) {
                    out.println("User deleted successfully. <a href='view_users.jsp'>Go Back</a>");
                } else {
                    out.println("Error deleting user. Please try again. <a href='view_users.jsp'>Go Back</a>");
                }
        }


            con.close();
        } catch (Exception e) {
            e.printStackTrace();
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
