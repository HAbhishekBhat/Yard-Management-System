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
public class c_view extends HttpServlet {
     private static final long serialVersionUID = 1L;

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
            String jdbcURL = "jdbc:mysql://localhost:3306/mysql";
        String dbUser = "root";
        String dbPassword = "root123";

        String sql = "SELECT * FROM containers";

        

        out.println("<html><head><title>Container Records</title></head><body>");
        out.println("<div class='container'>");
        out.println("<h2>Container Records</h2>");
        out.println("<table>");
        out.println("<tr><th>ID</th><th>Container Number</th><th>Container Type</th><th>Owner Name</th><th>Owner Email</th><th>Owner Phone</th><th>Registration Date</th></tr>");

        try (Connection connection = DriverManager.getConnection(jdbcURL, dbUser, dbPassword);
             Statement statement = connection.createStatement();
             ResultSet resultSet = statement.executeQuery(sql)) {

            while (resultSet.next()) {
                int id = resultSet.getInt("id");
                String containerNumber = resultSet.getString("container_number");
                String containerType = resultSet.getString("container_type");
                String ownerName = resultSet.getString("owner_name");
                String ownerEmail = resultSet.getString("owner_email");
                String ownerPhone = resultSet.getString("owner_phone");
                String registrationDate = resultSet.getString("registration_date");

                out.println("<tr>");
                out.println("<td>" + id + "</td>");
                out.println("<td>" + containerNumber + "</td>");
                out.println("<td>" + containerType + "</td>");
                out.println("<td>" + ownerName + "</td>");
                out.println("<td>" + ownerEmail + "</td>");
                out.println("<td>" + ownerPhone + "</td>");
                out.println("<td>" + registrationDate + "</td>");
                out.println("</tr>");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        out.println("</table>");
        out.println("</div>");
        out.println("</body></html>");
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
