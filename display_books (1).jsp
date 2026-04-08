<%@ page import="java.sql.*" %>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<html>

<head>

  <title>Library Books List</title>

  <style>

    table {

      border-collapse: collapse;

      width: 90%;

      margin: 20px auto;

    }

    th, td {

      border: 1px solid #333;

      padding: 10px;

      text-align: center;

    }

    th {

      background-color: #f2f2f2;

    }

    h2 {

      text-align: center;

    }

  </style>

</head>

<body>

  <h2>All Books in Library</h2>

  <%

    try {

      Class.forName("com.mysql.cj.jdbc.Driver");

      Connection conn = DriverManager.getConnection(

        "jdbc:mysql://localhost:3306/library_management", "root", "");



      Statement stmt = conn.createStatement();

      ResultSet rs = stmt.executeQuery("SELECT * FROM books");



      out.println("<table>");

      out.println("<tr><th>Book ID</th><th>Title</th><th>Author</th><th>Year</th><th>Category</th><th>Copies</th></tr>");



      while (rs.next()) {

        out.println("<tr>");

        out.println("<td>" + rs.getString("book_id") + "</td>");

        out.println("<td>" + rs.getString("title") + "</td>");

        out.println("<td>" + rs.getString("author") + "</td>");

        out.println("<td>" + rs.getInt("year") + "</td>");

        out.println("<td>" + rs.getString("category") + "</td>");

        out.println("<td>" + rs.getInt("copies") + "</td>");

        out.println("</tr>");

      }



      out.println("</table>");

      rs.close();

      stmt.close();

      conn.close();

    } catch (Exception e) {

      out.println("<p style='color:red;text-align:center;'>Error: " + e.getMessage() + "</p>");

    }

  %>

</body>

</html>