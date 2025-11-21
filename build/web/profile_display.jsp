<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Profile Display | webProfile</title>
    <style>
        body { 
            font-family: Tahoma, Arial, sans-serif; 
            background-color: #FFF8E7; 
            color: #333; 
            margin: 20px; 
        }

        table, th, td, a {
            font-family: Tahoma, sans-serif;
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
            border: 1px solid #D3D3D3; 
        }
        th { 
            background-color: #EDE8D7; 
            color: #555; 
            width: 30%; 
        } 
        td { 
            background-color: #FFFFFF; 
        } 
        
        h2 { 
            color: #555; 
            margin-top: 30px; 
            font-size: 1.2em; 
            border-bottom: 1px solid #D3D3D3; 
            padding-bottom: 5px; 
        }
        
        .intro-box { 
            width: 100%;
            border: 1px solid #ccc; 
            border-radius: 8px; 
            background-color: #FFFFFF; 
            font-family: Tahoma, sans-serif; 
            font-size: 1em; 
            box-shadow: inset 0 2px 4px rgba(0,0,0,0.05);
            line-height: 1.4em;
            margin: 10px 0;
            padding: 12px 12px 12px 18px;
            word-break: break-word; 
            overflow-wrap: break-word;
        }
        
        .back-link { 
            display: block; 
            text-align: center; 
            margin-top: 30px; 
            color: #8B4513; 
            text-decoration: none;
        }
        .back-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="card">
        <h1>YOUR PROFILE</h1>
        
        <table>
            <tr>
                <th>Name</th>
                <td><%= request.getAttribute("profileName") %></td>
            </tr>
            <tr>
                <th>Student ID</th>
                <td><%= request.getAttribute("profileId") %></td>
            </tr>
            <tr>
                <th>Program</th>
                <td><%= request.getAttribute("profileProgram") %></td>
            </tr>
            <tr>
                <th>Email</th>
                <td><%= request.getAttribute("profileEmail") %></td>
            </tr>
            <tr>
                <th>Hobbies</th>
                <td><%= request.getAttribute("profileHobbies") %></td>
            </tr>
        </table>
        
        <h2>Self-Introduction</h2>
        <div class="intro-box">
            <%= request.getAttribute("profileIntro") %>
        </div>
        
        <a class="back-link" href="profile_form.html">Return to Form</a>
    </div>
</body>
</html>
