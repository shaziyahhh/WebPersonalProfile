<%@ page import="profile.bean.ProfileBean" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    ProfileBean pb = (ProfileBean) request.getAttribute("userProfile");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Profile Saved | webProfile</title>
    <style>
        body { 
            font-family: Tahoma, Arial, sans-serif; 
            background-color: #FFF8E7; 
            color: #333; 
            margin: 20px; 
        }
        .card { 
            max-width: 650px; 
            margin: 30px auto; 
            background: #FAF0E6; 
            border-radius: 12px; 
            box-shadow: 0 8px 20px rgba(0,0,0,0.12); 
            padding: 35px 40px; 
            border: 1px solid #D3D3D3; 
        }
        .success-banner {
            background-color: #d4edda; 
            color: #155724; 
            padding: 15px;
            border-radius: 8px; 
            text-align: center; 
            margin-bottom: 25px;
            border: 1px solid #c3e6cb; 
            font-weight: bold;
            font-size: 1.1em;
        }
        h1 { 
            color: #8B4513; 
            text-align: center; 
            margin-bottom: 25px; 
            border-bottom: 2px solid #A9A9A9; 
            padding-bottom: 12px; 
        }
        table { 
            width: 100%; 
            border-collapse: collapse; 
            margin-top: 20px; 
        }
        th, td { 
            padding: 12px; 
            text-align: left; 
            border: 1px solid #D3D3D3; }
        th { 
            background-color: #EDE8D7; 
            color: #555; 
            width: 30%; 
        }
        td { 
            background-color: #FFFFFF; 
        }
        .intro-box { 
            width: 100%; 
            border: 1px solid #ccc; 
            border-radius: 8px; 
            background-color: #FFFFFF; 
            padding: 12px; 
            word-break: break-word; 
            margin-top: 10px; 
        }
        .nav-links { 
            text-align: center; 
            margin-top: 30px; 
        }
        .nav-links a { 
            color: #8B4513; 
            text-decoration: none; 
            font-weight: bold; 
            margin: 0 10px; 
        }
        .btn-group { 
            margin-top: 35px; 
            display: flex; 
            gap: 15px; 
            justify-content: center;
        }
        .btn {
            padding: 12px 30px; 
            border-radius: 8px; 
            text-decoration: none;
            font-weight: bold; 
            transition: 0.3s; 
            color: white;
            text-align: center;
        }
        .btn-primary { background-color: #8B4513; }
        .btn-secondary { background-color: #A0522D; }
        
        .btn:hover { 
            transform: translateY(-3px); 
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
            opacity: 0.9; 
    </style>
</head>
<body>
    <div class="card">
        <div class="success-banner">
            ✅ Profile for <%= request.getAttribute("profileName") %> has been saved!
        </div>
        <h1>PROFILE SAVED</h1>
        <table>
            <tr><th>Name</th><td><%= pb.getName() %></td></tr>
            <tr><th>Student ID</th><td><%= pb.getStudentId() %></td></tr>
            <tr><th>Program</th><td><%= pb.getProgram() %></td></tr>
            <tr><th>Email</th><td><%= pb.getEmail() %></td></tr>
            <tr><th>Hobbies</th><td><%= pb.getHobbies() %></td></tr>
        </table>
        <h2>Self-Introduction</h2>
        <div class="intro-box"><%= pb.getIntroduction() %></div>
        <div class="btn-group">
            <a href="profile_form.html" class="btn btn-primary">Add Another Student</a>
            <a href="viewProfiles.jsp" class="btn btn-secondary">View All Profiles</a>
        </div>
    </div>
</body>
</html>