import java.io.*;
import java.sql.*;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;


@WebServlet("/EmployeeServlet")
public class EmployeeServlet extends HttpServlet {


    String url =
    "jdbc:mysql://localhost:3306/employeedb";

    String user = "root";
    String password = "root123";


    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {


        try {

            Class.forName("com.mysql.cj.jdbc.Driver");


            Connection con =
            DriverManager.getConnection(
                    url, user, password);



            int id =
            Integer.parseInt(
            request.getParameter("id"));


            String name =
            request.getParameter("name");


            double salary =
            Double.parseDouble(
            request.getParameter("salary"));


            String department =
            request.getParameter("department");


            String action =
            request.getParameter("action");



            if(action.equals("Insert"))
            {

                PreparedStatement ps =
                con.prepareStatement(
                "INSERT INTO employee VALUES(?,?,?,?)");


                ps.setInt(1,id);
                ps.setString(2,name);
                ps.setDouble(3,salary);
                ps.setString(4,department);


                ps.executeUpdate();

            }


            else if(action.equals("Update"))
            {

                PreparedStatement ps =
                con.prepareStatement(
                "UPDATE employee SET name=?, salary=?, department=? WHERE id=?");


                ps.setString(1,name);
                ps.setDouble(2,salary);
                ps.setString(3,department);
                ps.setInt(4,id);


                ps.executeUpdate();

            }


            else if(action.equals("Delete"))
            {

                PreparedStatement ps =
                con.prepareStatement(
                "DELETE FROM employee WHERE id=?");


                ps.setInt(1,id);


                ps.executeUpdate();

            }



            response.sendRedirect("EmployeeManagement.jsp");


            con.close();


        }

        catch(Exception e)
        {
            e.printStackTrace();

            response.getWriter()
            .println("Error : " + e.getMessage());
        }

    }

}