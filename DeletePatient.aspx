<%@ Import Namespace="System.Data.SqlClient" %>
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DeletePatient.aspx.cs" Inherits="clinic1.DeletePatient" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
   <%
       string k = Request.Params["x"];

       string path = "Data Source=DESKTOP-CC33II1\\SQLEXPRESS;Initial Catalog=clinic2;Trusted_Connection=True;";

       SqlConnection con = new SqlConnection(path);

       con.Open();

       SqlCommand cmd = new SqlCommand("Delete from patient2 where pid='" + k + "'", con);

       cmd.ExecuteNonQuery();

       Response.Redirect("ViewAppointments.aspx");

       %>
</body>
</html>
