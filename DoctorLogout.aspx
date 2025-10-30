<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DoctorLogout.aspx.cs" Inherits="clinic1.DoctorLogout" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <%

        Session["sp"] = null;
        Response.Redirect("doctor_login.aspx");


        %>
    
</body>
</html>
