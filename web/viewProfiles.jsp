<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>View All Profiles | Student System</title>
    <style>
        body { 
            margin: 0; 
            font-family: Tahoma, Arial, sans-serif; 
            background-color: #FFF8E7; 
            display: flex;
            color: #333;
        }

        .sidebar {
            width: 250px;
            background-color: #8B4513; 
            color: white;
            height: 100vh;
            position: fixed;
            padding-top: 30px;
            box-shadow: 4px 0 15px rgba(0,0,0,0.1);
        }
        .sidebar h2 {
            text-align: center; font-size: 20px; margin-bottom: 30px;
            border-bottom: 1px solid rgba(255,255,255,0.2); padding-bottom: 15px;
        }
        .sidebar a {
            padding: 15px 25px; text-decoration: none; font-size: 16px;
            color: #FAF0E6; display: block; transition: 0.3s; border-left: 4px solid transparent;
        }
        .sidebar a:hover, .sidebar a.active {
            background-color: #A0522D; border-left: 4px solid #EDE8D7; color: #fff;
        }

        .main-content {
            margin-left: 250px; 
            flex: 1;
            padding: 40px;
        }

        .table-card { 
            background: #FAF0E6; 
            border-radius: 12px; 
            box-shadow: 0 8px 20px rgba(0,0,0,0.12); 
            padding: 30px; 
            border: 1px solid #D3D3D3; 
        }
        h1 { color: #8B4513; border-bottom: 2px solid #A9A9A9; padding-bottom: 12px; }

        table { 
            width: 100%; border-collapse: collapse; background-color: white; margin-top: 20px;
        }
        th, td { 
            padding: 12px; text-align: left; border: 1px solid #D3D3D3; 
        }
        th { background-color: #8B4513; color: white; }
        tr:nth-child(even) { background-color: #f9f9f9; }

        .btn-delete {
            color: #d9534f; text-decoration: none; font-weight: bold;
        }
        .btn-delete:hover { color: #c9302c; text-decoration: underline; }
    </style>
</head>
<body>

    <div class="sidebar">
        <h2>STUDENT HUB</h2>
        <a href="profile_form.html">📝 Add New Profile</a>
        <a href="viewProfiles.jsp" class="active">📋 View All Profiles</a>
    </div>

    <div class="main-content">
        <div class="table-card">
            <h1>ReEGISTERED STUDENT PROFILES</h1>
            
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Program</th>
                        <th>Email</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        try {
                            Class.forName("org.apache.derby.jdbc.ClientDriver");
                            Connection conn = DriverManager.getConnection("jdbc:derby://localhost:1527/student_profiles", "app", "app");
                            Statement stmt = conn.createStatement();
                            ResultSet rs = stmt.executeQuery("SELECT * FROM profile");

                            while(rs.next()) {
                    %>
                                <tr>
                                    <td><%= rs.getString("studentId") %></td>
                                    <td><%= rs.getString("name") %></td>
                                    <td><%= rs.getString("program") %></td>
                                    <td><%= rs.getString("email") %></td>
                                    <td>
                                        <a href="DeleteServlet?id=<%= rs.getString("studentId") %>" 
                                           class="btn-delete" 
                                           onclick="return confirm('Are you sure you want to delete this profile?')">Delete</a>
                                    </td>
                                </tr>
                    <%
                            }
                            conn.close();
                        } catch (Exception e) {
                            out.println("<tr><td colspan='5'>Error: " + e.getMessage() + "</td></tr>");
                        }
                    %>
                </tbody>
            </table>
        </div>
    </div>

</body>
</html>