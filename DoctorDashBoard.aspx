<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DoctorDashBoard.aspx.cs" Inherits="clinic1.DoctorDashBoard" %>

<%
if (Session["sp"] != null)
   {
        %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
      <style>
    body {
      font-family: Arial, sans-serif;
      background: #f4f6f9;
      margin: 0;
      padding: 0;
    }
    .navbar {
      background: #007bff;
      color: white;
      padding: 15px;
      text-align: center;
      font-size: 22px;
      font-weight: bold;
    }
    .dashboard {
      max-width: 800px;
      margin: 40px auto;
      padding: 30px;
      background: white;
      border-radius: 12px;
      box-shadow: 0px 4px 10px rgba(0,0,0,0.1);
      text-align: center;
    }
    .dashboard h2 {
      margin-bottom: 20px;
      color: #007bff;
    }
    .cards {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
      gap: 20px;
    }
    .card {
      background: #f9f9f9;
      padding: 20px;
      border-radius: 10px;
      text-align: center;
      transition: 0.3s;
      cursor: pointer;
    }
    .card:hover {
      background: #007bff;
      color: white;
      transform: translateY(-5px);
    }
    .card h3 {
      margin: 10px 0;
    }
    .logout {
      display: inline-block;
      margin-top: 30px;
      padding: 10px 20px;
      background: red;
      color: white;
      text-decoration: none;
      border-radius: 8px;
      font-weight: bold;
    }
    .logout:hover {
      background: darkred;
    }
  </style>
</head>
<body>

  <div class="navbar">👨‍⚕️ Doctor Dashboard</div>

<div class="dashboard">
  <h2>Welcome <%Response.Write(Session["sp"]); %></h2>

  <div class="cards">
    <a href="ViewAppointments.aspx" class="card">
      <h3>📅 View Appointments</h3>
      <p>Check your scheduled appointments.</p>
    </a>

    <a href="Profile.html" class="card">
      <h3>📝 Update Profile</h3>
      <p>Edit your personal and professional info.</p>
    </a>

    <a href="Prescriptions.html" class="card">
      <h3>💊 Prescriptions</h3>
      <p>Manage patient prescriptions.</p>
    </a>

    <a href="Reports.html" class="card">
      <h3>📊 Reports</h3>
      <p>View medical reports and analytics.</p>
    </a>
  </div>
    <a href="DoctorLogout.aspx" class="logout">🚪 Logout</a>
  </div>


</body>
</html>


<%
    }
    %>